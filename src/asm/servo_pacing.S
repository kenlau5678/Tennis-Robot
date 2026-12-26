.option nopic
.option norelax
.option rvc
.section .pace,"ax"
.globl pace
pace:
 jal ra,send
 c.lwsp a1,0x80(sp)
 c.srli a1,1
 c.beqz a0,success
err:
.Lelf:
 auipc a1,%pcrel_hi(format_error)
 ld s0,%pcrel_lo(.Lelf)(a1)
 sd a0,0x50(sp)
 addi a0,sp,0x50
.Lstr:
 auipc a1,%pcrel_hi(context)
 li a2,6
 addi a1,a1,%pcrel_lo(.Lstr)
 sd a0,0x58(sp)
 sd s0,0x60(sp)
 sd a1,0x68(sp)
 sd a2,0x70(sp)
 lla a0,warning
 addi a1,sp,0x58
 jal ra,report
 bnez a0,dispose
.Lfallback:
 auipc a0,%pcrel_hi(output)
 ld a0,%pcrel_lo(.Lfallback)(a0)
 addi a1,sp,0x78
 sd a0,0x78(sp)
 sd a1,0x20(sp)
 lla a1,warning
 addi a0,sp,0x20
 addi a2,sp,0x58
 jal ra,report_alt
 c.bnez a0,panic_local
dispose:
 ld a0,0x50(sp)
 andi a1,a0,3
 addi a1,a1,-1
 bnez a1,free
 ld a1,0x17(a0)
 addi a0,a0,-1
 jalr a1
 j free
success:
 bnez a1,free
 li a1,4000000
 jal ra,sleep
free:
.set panic_local,pace+0xf8
