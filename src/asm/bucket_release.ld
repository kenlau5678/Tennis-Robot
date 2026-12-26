ENTRY(qualify)
SECTIONS {
 .body 0x2710a : { *(.body) }
 .hook 0x2933c : { *(.hook) }
 inner_done = 0x283dc;
 now = 0x67540;
 stop = 0x29ca2;
 release = 0x2a374;
 resume = 0x29f6a;
}
