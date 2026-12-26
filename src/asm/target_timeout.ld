ENTRY(expired)
SECTIONS {
 .chase 0x33516 : { *(.chase) }
 .fresh 0x335f4 : { *(.fresh) }
 now = 0x67540; brake = 0x25dae; timeout = 0x9ca4a;
 event = 0x40a02; flags = 0xbfdd1; idle_reset = 0x30dfe; exit = 0x301b0;
}
