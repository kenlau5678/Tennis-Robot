ENTRY(route)
SECTIONS {
 .hook 0x29d4a : { *(.hook) }
 .text 0xc0140 : { *(.text) }
 elapsed = 0x67510; now = 0x67540; brake = 0x25dae;
 wait_stop = 0x29750; finish = 0x290ac; abort_search = 0x29ca2; onward = 0x29d4e;
 stop_flag = 0xbfca0; state = 0xbfde0;
}
