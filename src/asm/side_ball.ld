ENTRY(next)
SECTIONS {
 .setup 0x314fc : { *(.setup) }
 .entry 0x3238c : { *(.entry) }
 normal = 0x3239c;
}
