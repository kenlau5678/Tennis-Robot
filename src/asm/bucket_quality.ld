ENTRY(quality)
SECTIONS {
 .body 0x28254 : { *(.body) }
 .scan 0x2949a : { *(.scan) }
 .approach 0x2a76a : { *(.approach) }
 inner_done = 0x283dc;
}
