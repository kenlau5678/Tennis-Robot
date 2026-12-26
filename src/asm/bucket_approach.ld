ENTRY(next)
SECTIONS {
 .hook 0x27218 : { *(.hook) }
 .space 0x27d30 : { *(.space) }
 plain = 0x2781e;
 original = 0x2721c;
 done = 0x283dc;
}
