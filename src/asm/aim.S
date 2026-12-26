.option nopic
.option norelax
.option rvc
.section .flag,"ax"
.globl flag
flag:
 auipc t3,7
 lbu a1,0x30d(t3)
.section .gate,"ax"
.globl next
next:
 .set skip,next+0x4e
 li a3,5
 bgeu a1,a3,skip
 addi a1,a6,-12
 bgeu a1,a3,skip
 lbu a1,0x34a(t3)
 bnez a1,skip
 lbu a1,0x218(s1)
 bnez a1,skip
 lbu a1,0x15d(s1)
 lw a3,0x150(s1)
 slti a3,a3,-20
 bltu a3,a1,skip
