.option nopic
.option norelax
.option rvc
.section .scan,"ax"
 jal ra,quality
.section .approach,"ax"
 jal ra,quality
.section .body,"ax"
 j inner_done
.globl quality
quality:
 lw a0,0x2a0(sp)
 beqz a0,retained
 lwu a1,0x2a4(sp)
 li a2,0x3dcccccd
 bgeu a1,a2,retained
 li a2,0x3c03126f
 bltu a1,a2,rejected
 lw a1,0x2b8(sp)
 lw a2,0x2bc(sp)
 blez a1,rejected
 blez a2,rejected
 ld a3,0x40(sp)
 ld a4,0x38(sp)
 bltu a3,a1,rejected
 bltu a4,a2,rejected
 bgeu a2,a1,tall
 mv a5,a2
 mv a2,a1
 mv a1,a5
 mv a3,a4
 lw a4,0x2b4(sp)
 j aspect
tall:
 lw a4,0x2b0(sp)
aspect:
 slli a5,a1,1
 add a6,a5,a1
 bgeu a6,a2,retained
 add a6,a6,a5
 bltu a6,a2,rejected
 beqz a4,retained
 add a4,a4,a1
 beq a4,a3,retained
rejected:
 li a0,0
retained:
 ret
