ENTRY(next)
SECTIONS {
 .space 0x31b8e : { *(.space) }
 .hook 0x3200c : { *(.hook) }
 diff = 0x6853a;
}
