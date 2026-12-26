import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import struct
import subprocess
from tempfile import TemporaryDirectory

import lz4.frame

ROOT = Path(__file__).resolve().parent
RUNTIME = ROOT / "runtime"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_json(name):
    return json.loads((ROOT / name).read_text(encoding="utf-8"))


def assemble(zig, name, module, work):
    from elftools.elf.elffile import ELFFile

    output = work / (name + ".elf")
    env = dict(os.environ, ZIG_GLOBAL_CACHE_DIR=str(work / "global"),
               ZIG_LOCAL_CACHE_DIR=str(work / "local"), TMPDIR=str(work))
    subprocess.run([zig, "cc", "-target", "riscv64-freestanding", "-nostdlib",
                    "-Wl,-T," + name + ".ld", "-Wl,-e," + module["entry"],
                    name + ".S", "-o", str(output)],
                   cwd=ROOT / "asm", env=env, check=True)
    elf = ELFFile(io.BytesIO(output.read_bytes()))
    require(elf.header.e_machine == "EM_RISCV", name)
    for section, address, start, offset, code in module["sections"]:
        part = elf.get_section_by_name(section)
        require(part is not None and part["sh_addr"] == address, name + section)
        expected = bytes.fromhex(code)
        actual = part.data()[start:start + len(expected)]
        require(actual == expected, name + section + " differs from the reference build")
        yield offset, actual


def kernel(layout, zig):
    base = lz4.frame.decompress((RUNTIME / "base.lz4").read_bytes())
    require(digest(base) == layout["base_sha256"], "Unexpected base")
    result = bytearray(base)
    occupied = bytearray(len(base))

    def apply(offset, block):
        end = offset + len(block)
        require(block and 0 <= offset < end <= len(base), "Invalid region")
        require(not any(occupied[offset:end]), "Overlapping regions")
        occupied[offset:end] = bytes([1]) * len(block)
        result[offset:end] = block

    config = (ROOT / "fast15.toml").read_bytes()
    start, end = layout["config_start"], layout["config_end"]
    require(len(config) <= end - start, "Configuration too large")
    apply(start, config.ljust(end - start, b" "))
    for offset, data in read_json("patches.json"):
        apply(offset, bytes.fromhex(data))
    modules = read_json("modules.json")
    with TemporaryDirectory() as folder:
        for name, module in modules.items():
            if zig:
                for offset, block in assemble(zig, name, module, Path(folder)):
                    apply(offset, block)
            else:
                for _, _, _, offset, code in module["sections"]:
                    apply(offset, bytes.fromhex(code))
    require(digest(result) == layout["kernel_sha256"], "Unexpected kernel")
    return bytes(result)


def pack(layout, data):
    template = bytearray((RUNTIME / "fit.bin").read_bytes())
    require(digest(template) == layout["template_sha256"], "Unexpected FIT template")
    payload = lz4.frame.compress(data, compression_level=12, block_size=7,
                                 block_linked=False, store_size=False)
    padded = payload + bytes(-len(payload) % 4)
    offset = layout["digest_offset"]
    template[offset:offset + 32] = hashlib.sha256(payload).digest()
    struct.pack_into(">I", template, 192, len(payload))
    for index in (4, 12, 36):
        value = struct.unpack_from(">I", template, index)[0]
        struct.pack_into(">I", template, index, value + len(padded))
    image = bytes(template[:200]) + padded + bytes(template[200:])
    require(digest(image) == layout["firmware_sha256"], "Unexpected firmware")
    return image


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--zig", metavar="ZIG")
    args = parser.parse_args()
    layout = read_json("layout.json")
    image = pack(layout, kernel(layout, args.zig))
    destination = ROOT.parent / "build"
    destination.mkdir(exist_ok=True)
    output = destination / "starryos.uimg"
    output.write_bytes(image)
    require(output.read_bytes() == image, "Write verification failed")
    print(digest(image), output)


if __name__ == "__main__":
    main()
