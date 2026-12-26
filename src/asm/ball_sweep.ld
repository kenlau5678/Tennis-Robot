ENTRY(plan)
SECTIONS {
 .text 0xc0000 : { *(.text) }
 history = 0xbfdc0;
 original = 0x31ff4;
 restore = 0x32014;
 seen_cont = 0x32a04;
 reopen_cont = 0x2f31e;
}
