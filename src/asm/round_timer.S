.option rvc
.option nopic
.option norelax
.section .select,"ax"
.globl select
select:
 andi a0,s6,1
 beqz a0,30
 beqz s5,legacy
 j phases
legacy:
 jal ra,now
.section .phases,"ax"
.globl phases
phases:
 addi a1,a1,-8
 sltiu a0,a1,3
 bnez a0,after_open
 j capture
after_open:
 j delay
.section .delay,"ax"
.globl delay
delay:
 li a0,0
 lui a1,0x1800
 j tick
.section .tick,"ax"
.globl tick
tick:
 jal ra,sleep
 jal ra,now
 li a2,295
 bltu a0,a2,in_time
 j limit
in_time:
 j dispatch
