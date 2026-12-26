.option nopic
.option norelax
.option rvc
.section .hook,"ax"
 j clear
.section .guard,"ax"
.globl next
next:
 c.j leave
clear:
 ld a4,0x138(sp)
 beqz a4,normal
 ld a4,0x168(sp)
 bnez a4,normal
 ld a4,0x130(sp)
 beq a4,s7,normal
 lui a3,1
 add a3,a3,sp
 lbu a5,-0x728(a3)
 bnez a5,normal
 lw a5,0x638(sp)
 sltiu a5,a5,3
 beqz a5,normal
 lw a5,-0x610(a3)
 lui t0,0x3f000
 bltu a5,t0,normal
 lui t0,0x3f800
 bltu t0,a5,normal
 li t0,1000000000
 ld a5,-0x738(a3)
 mul a5,a5,t0
 add a5,a5,a4
 ld a4,0x148(sp)
 mul a4,a4,t0
 ld t1,0x140(sp)
 add a4,a4,t1
 sub a4,a4,a5
 lui t0,0xee6b
 bltu a4,t0,normal
 lui t0,0x1c040
 bgeu a4,t0,normal
 lbu t1,-0x726(a3)
 beqz t1,normal
 lla a3,slot
 ld a4,0(a3)
 bne a4,t1,first
 ld a4,8(a3)
 bne a4,a5,normal
 c.j go
first:
 sd t1,0(a3)
 sd a5,8(a3)
go:
 li a1,-26
 mv a2,a1
normal:
 j guard
leave:
