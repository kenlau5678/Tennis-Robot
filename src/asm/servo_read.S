.option nopic
.option norelax
.option rvc
.section .text
.globl read2,read0
read2:
  li a3,2
  j shared
read0:
  li a3,0
shared:
  addi sp,sp,-0x120
  sd ra,0x118(sp)
  sd s0,0x110(sp)
  sd s1,0x108(sp)
  sd s2,0x100(sp)
  sd s3,0xf8(sp)
  sd s4,0xf0(sp)
  sd s5,0xe8(sp)
  sd s6,0xe0(sp)
  sd s7,0xd8(sp)
  sd s8,0xd0(sp)
  sd s9,0xc8(sp)
  sd s10,0xc0(sp)
  sd s11,0xb8(sp)
  mv s1,a0
  sw a3,0x24(sp)
  sd a1,0x28(sp)
  sw a2,0x30(sp)
  lla s5,cfg
  lw a1,0x1d8(s5)
  fence r,rw
  bnez a1,mode
  lbu a1,0x54(s5)
  andi a1,a1,1
  beqz a1,disabled
mode:
  lbu a1,4(s1)
  li a2,2
  bne a1,a2,enabled
disabled:
  li a0,0
  j out
  .org 90,0
enabled:
