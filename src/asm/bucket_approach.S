.option nopic
.option norelax
.option rvc
.section .hook,"ax"
 j launch
.section .space,"ax"
.globl next
next:
 j done
launch:
 beqz s10,legacy
 lbu a0,0xe8(s3)
 li a1,6
 bne a0,a1,leave
 lbu a0,0x130(s3)
 li a1,1
 bne a0,a1,leave
 flw ft0,0xa4(sp)
 flt.s a0,fs0,ft0
 beqz a0,leave
 fmv.w.x ft0,zero
 flt.s a0,ft0,fs0
 beqz a0,leave
 ld a0,0xf0(s3)
 sub a0,s7,a0
 li a1,1000000000
 mul a0,a0,a1
 add a0,a0,s1
 lwu a1,0xf8(s3)
 sub a0,a0,a1
 li a1,80000000
 slli a2,a1,1
 bgeu a0,a2,leave
 li a2,56
 bltu a0,a1,apply
 li a2,70
apply:
 lw a0,0x80(sp)
 ble a0,a2,normal
 sw a2,0x80(sp)
normal:
 lw a0,0x9c(sp)
 ble a0,a2,leave
 sw a2,0x9c(sp)
leave:
 j original
legacy:
 j plain
 .org 154
