.option rvc
.option nopic
.option norelax
.section .chase,"ax"
.globl chase
chase:
 jal ra,now
 lui a2,1
 add a2,a2,sp
 ld a3,-0x738(a2)
 lw a4,-0x730(a2)
 j valid
.section .fresh,"ax"
.globl expired
expired:
 mv a0,s2
 jal ra,brake
 lla a0,timeout
 li a1,14
 jal ra,event
 jal ra,now
 lui a2,1
 add a2,a2,sp
 ld a3,-0x6e0(a2)
 lw a4,-0x6d8(a2)
valid:
 li a5,1000000000
 bgeu a4,a5,deny
 sub a0,a0,a3
 mul a0,a0,a5
 sub a1,a1,a4
 add a0,a0,a1
 li a5,180000000
 bltu a5,a0,deny
 lbu a5,0x735(sp)
 beqz a5,deny
 lla a3,flags
 lbu a4,66(a3)
 bnez a4,deny
 li a4,2
 sb a4,0(a3)
 j idle_reset
deny:
 j exit
