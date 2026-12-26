ENTRY(fault_body)
SECTIONS {
 .fault 0x28576 : { *(.fault) }
 .second 0x29df8 : { *(.second) }
 released = 0x285de; resume = 0x29f44; once = 0xbff60;
 event = 0x40a02; flush = 0x413d6;
}
