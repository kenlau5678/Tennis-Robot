.option norelax
.option nopic
.option rvc
.section .forward,"ax"
.globl start
start:
 addi a0,s3,0x13a
 li a3,1
 bne a1,a2,yaw
 addi a0,a0,1
 sw a3,0x110(s3)
count:
 j account
.org 20
 .2byte 0xa03d
yaw:
 sb a3,0x132(s3)
 c.j count
