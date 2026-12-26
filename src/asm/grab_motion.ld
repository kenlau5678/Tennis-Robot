ENTRY(low)
SECTIONS {
 .down0 0x2077c : { *(.down0) }
 .down1 0x2078e : { *(.down1) }
 .pre 0x2083a : { *(.pre) }
 .low 0x209a2 : { *(.low) }
 stopped = 0x20ed4;
}
