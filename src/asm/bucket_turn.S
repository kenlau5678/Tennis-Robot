.option nopic
.option norelax
.option rvc
.section .hook,"ax",@progbits
.globl route
route:
  j flip
.text
.globl flip
flip:
  ld a0,0x20(sp)
  beqz a0, normal
  lbu a0,0xe8(s0)
  li a1,3
  bne a0,a1, normal
  lbu a0,0x139(s0)
  li a1,2
  bne a0,a1, normal
  ld a0,0x198(sp)
  li a1,28000
  bne a0,a1, normal
  ld a1,0x50(s0)
  lw a2,0x58(s0)
  bltz a2, normal
  addi a0,sp,0x270
  jal ra, elapsed
  li a1,7
  bltu a0,a1, normal
  lla a3,state
  lw a0,12(a3)
  beqz a0, first
  ld a0,0(a3)
  ld a1,0x50(s0)
  bne a0,a1, first
  lw a0,8(a3)
  lw a1,0x58(s0)
  bne a0,a1, first
  ld a1,16(a3)
  lw a2,24(a3)
  addi a0,sp,0x270
  jal ra, elapsed
  bnez a0, inverted
  li a0,150000000
  bgeu a1,a0, inverted
  j wait_stop
first:
  mv a0,s7
  jal ra, brake
  jal ra, now
  lla a3,state
  sd a0,16(a3)
  sw a1,24(a3)
  ld a0,0x50(s0)
  lw a1,0x58(s0)
  sd a0,0(a3)
  sw a1,8(a3)
  li a0,1
  sw a0,12(a3)
  li a0,0
  j finish
inverted:
  lla a0,stop_flag
  fence rw,rw
  lb a0,0(a0)
  fence r,rw
  beqz a0,proceed
  j abort_search
proceed:
  xori s4,s4,1
normal:
  mv a0,s0
  mv a1,s2
  j onward
