ENTRY(gate)
SECTIONS {
 .hook 0x33e2c : { *(.hook) }
 .text 0xc010c : { *(.text) }
 copy = 0x9a40;
}
