ENTRY(gate)
SECTIONS {
 .names 0xc0200 : { *(.names) }
 .text 0xc0478 : { *(.text) }
 origin = 0;
 resume = 0x40ac2;
 dedup = 0x40d42;
}
