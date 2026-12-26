.option norelax
.option nopic
.option rvc
.section .names,"ax",@progbits
names:
.word (0x9c9ff<<8)|10
.word (0x9ca09<<8)|12
.word (0x32d04<<8)|10
.word (0x9cab8<<8)|10
.word (0x9ca41<<8)|9
.word (0x9cb94<<8)|10
.word (0x9c9f6<<8)|9
.word 0
.section .text
.globl gate
gate:
 lb a0,0(s9)
 beqz a0,default
 lla a2,names
 lla a6,origin
loop:
 lw a3,0(a2)
 beqz a3,default
 addi a2,a2,4
 andi a4,a3,255
 bne a4,s2,loop
 srli a3,a3,8
 add a3,a3,a6
 mv a5,s3
match:
 lbu a1,0(a3)
 lbu t0,0(a5)
 bne a1,t0,loop
 addi a5,a5,1
 addi a3,a3,1
 addi a4,a4,-1
 bnez a4,match
 andi a2,a2,31
 addi a2,a2,-4
 li a1,1
 bnez a2,unknown
 addi a2,s9,8
 amoadd.w zero,a1,(a2)
 j next
unknown:
 addi a2,a2,-4
 bnez a2,next
 sw a1,12(s9)
next:
 addi s5,s2,-8
 j dedup
default:
 j resume
