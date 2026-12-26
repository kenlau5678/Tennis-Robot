ENTRY(next)
SECTIONS {
 .ball 0x23fdc : { *(.ball) }
 .scan 0x26dfe : { *(.scan) }
 .before 0x29d5a : { *(.before) }
 .direction 0x29dbe : { *(.direction) }
 now = 0x67540;
}
