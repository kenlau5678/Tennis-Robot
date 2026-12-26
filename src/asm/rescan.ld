ENTRY(hook)
SECTIONS {
 .reset 0x30ea8 : { *(.reset) }
 .hook 0x35586 : { *(.hook) }
 .text 0xc04e0 : { *(.text) }
 history = 0xbfd90;
 accept = 0x35b62;
 abort = 0x365ba;
}
