ENTRY(next)
SECTIONS {
 .counterturn 0x24a04 : { *(.counterturn) }
 .microturn 0x24ac8 : { *(.microturn) }
 .delta 0x3417c : { *(.delta) }
 .wide 0xb8a98 : { *(.wide) }
 strict = 0x240c4;
 compare = 0x240c6;
 retry = 0x24474;
 legacy = 0x23cb0;
 observe = 0x34182;
}
