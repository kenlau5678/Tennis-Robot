ENTRY(next)
SECTIONS {
 .guard 0x30906 : { *(.guard) }
 .hook 0x31488 : { *(.hook) }
 slot = 0xbff50; guard = 0xc025e;
}
