ENTRY(gate)
SECTIONS {
 .verify 0x20f36 : { *(.verify) }
 stopped = 0x20ed4;
 read0 = 0x2133e; read2 = 0x2133a; readid = 0x21340;
 brake = 0x25dae; sleep = 0x762ec; caller = 0x2efd6;
}
