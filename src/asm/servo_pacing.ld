ENTRY(pace)
SECTIONS {
 .pace 0x21d5e : { *(.pace) }
 send = 0x21fbc;
 format_error = 0xbef10;
 context = 0xa501c;
 warning = 0x97862;
 report = 0x75d4e;
 output = 0xbee38;
 report_alt = 0x7f464;
 sleep = 0x762ec;
}
