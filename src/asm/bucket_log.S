.option norelax
.option rvc
.option nopic
.section .fault,"ax"
.globl fault_body
 j released
fault_body:
 sw zero,0x110(s0)
 lla a0,once
 lbu a1,0(a0)
 bnez a1,finish
 li a1,1
 sb a1,0(a0)
 lw a1,0x270(sp)
 lla a0,lost
 beqz a1,save
 lw a3,0x274(sp)
 lui a4,0x3f800
 bltu a4,a3,save
 lw a5,0x278(sp)
 ld a4,0x40(sp)
 bgeu a5,a4,save
 j stamp
save:
 li a1,8
 jal ra,event
 j flush_once
.org 0x4e
lost: .ascii "rim_lost"
flush_once:
 jal ra,flush
finish:
 j resume
.globl digits
digits:
 li a2,10
 j digit
.section .second,"ax"
.globl stamp
stamp:
 addi sp,sp,-16
 lw a0,0(a0)
 sw a0,0(sp)
 sw a0,4(sp)
 addi a1,sp,6
 jal t0,digits
 fmv.w.x fa5,a3
 lui a4,0x42c80
 fmv.w.x fa4,a4
 fmul.s fa5,fa5,fa4
 fcvt.wu.s a5,fa5,rne
 addi a1,a1,7
 jal t0,digits
 mv a0,sp
 li a1,11
 jal ra,event
 addi sp,sp,16
 j flush_once
digit:
 li a4,3
loop:
 remu a0,a5,a2
 divu a5,a5,a2
 addi a0,a0,48
 sb a0,0(a1)
 addi a1,a1,-1
 addi a4,a4,-1
 bnez a4,loop
 jr t0
