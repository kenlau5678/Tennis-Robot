ENTRY(stash)
SECTIONS {
 .capture 0x28d82 : { *(.capture) }
 .left 0x29d9e : { *(.left) }
 .right 0x29dec : { *(.right) }
 .text 0xc0220 : { *(.text) }
 watch = 0xbfe00;
 captured = 0x28d86;
 stop_flag = 0xbfca0;
 stop_motor = 0x25dae;
 drive = 0x25eca;
}
