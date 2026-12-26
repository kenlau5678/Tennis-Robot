ENTRY(select)
SECTIONS {
 .phases 0x2914a : { *(.phases) }
 .delay 0x2a310 : { *(.delay) }
 .tick 0x2d788 : { *(.tick) }
 .select 0x307a4 : { *(.select) }
 capture = 0x307c6;
 now = 0x67540;
 sleep = 0x762ec;
 limit = 0x334c6;
 dispatch = 0x30d3a;
}
