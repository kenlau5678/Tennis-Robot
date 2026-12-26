ENTRY(view_skip)
SECTIONS {
 . = 0x32c68;
 .text : { *(.text*) }
 view_resume = 0x32d24;
 reject = 0x41322;
 accept = 0x41294;
 trim = 0x32d16;
 frame = 0x9cad9;
 retry = 0x97e01;
 unverified = 0x9c4fb;
 loss = 0x9ca41;
 stall = 0x9cb89;
 comp = 0x9dd0;
 reset = 0x36f2e;
 ev = 0x40a02;
 errorresume = 0x30906;
}
