.option nopic
.option norelax
.option rvc
.section .down0,"ax"
 addi a2,s0,170
.section .down1,"ax"
 addi a2,s0,170
.section .pre,"ax"
 jal ra,wait_time
.section .low,"ax"
.globl low,wait_time
low:
.set skip,low+0x13e
.set probe,low+0x24
 beqz s8,skip
 addi a0,s2,40
 bltu s9,a0,skip
 jal ra,stopped
 bnez a0,skip
 j probe
wait_time:
 ld a3,8(s4)
 addi a3,a3,130
 ret
.org 0x24
