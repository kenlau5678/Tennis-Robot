.option nopic
.option norelax
.option rvc
.section .wide,"ax"
.globl next
next:
 lw a1,0x118(sp)
 lui a3,0x43940
 bgeu a1,a3,standard
 lw a1,0x1e8(s1)
 c.srli a1,1
 bnez a1,standard
 addi a1,a5,-5
 sltiu a1,a1,36
 beqz a1,edge
 addi a1,a6,-5
 sltiu a1,a1,36
 beqz a1,edge
 li a1,19
finish:
 j compare
 .org 46
.globl drift
drift:
 auipc a1,7
 lbu a1,0x2cd(a1)
 beqz a1,normal
 addiw a0,a0,6
 sltiu a0,a0,13
 c.j join
normal:
 addiw a0,a0,4
 sltiu a0,a0,9
join:
 j observe
 .org 74
edge:
 lw a1,0x150(s1)
 addi a3,a5,-21
 mulw a1,a1,a3
 c.j sign
 .org 88
standard:
 j strict
 j legacy
sign:
 bgez a1,standard
 li a1,21
 c.j finish
.section .delta,"ax"
 j drift
 c.nop
.section .counterturn,"ax"
 li a5,36
.section .microturn,"ax"
 li a5,48
