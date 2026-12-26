.option nopic
.option norelax
.option rvc
.section .capture,"ax",@progbits
.globl stash
stash: j save_frame
.section .left,"ax",@progbits
.4byte 0x00000013
jal ra,check_bin
.section .right,"ax",@progbits
.4byte 0x00000013
jal ra,check_bin
.text
.globl save_frame
save_frame:
 mv s11,a1
 mv s0,a0
 lla t0,watch
 sd a1,8(t0)
 j captured
check_bin:
 lla a3,watch
 ld a4,8(a3)
 beqz a4,invalid
 lw t0,16(a4)
 lw t1,20(a4)
 ld a5,0x270(sp)
 lwu a6,0x278(sp)
 ld t2,0x50(s0)
 lwu t3,0x58(s0)
 li t4,2
 j validate
check_ball:
 lla a3,watch
 lui a4,1
 add a4,a4,sp
 ld t2,-0x748(a4)
 lwu t3,-0x740(a4)
 addi a4,a4,-0x718
 ld t0,0x190(sp)
 ld t1,0x1d8(sp)
 ld a5,0x148(sp)
 lwu a6,0x140(sp)
 li t4,1
validate:
 li t5,640
 bne t0,t5,invalid
 li t5,360
 bne t1,t5,invalid
 ld t0,8(a4)
 li t1,230400
 bltu t0,t1,invalid
 ld a4,0(a4)
 beqz a4,invalid
 add t0,a4,t1
 bltu t0,a4,invalid
 li t0,1000000000
 bgeu a6,t0,invalid
 mul a5,a5,t0
 add a5,a5,a6
 mul t2,t2,t0
 add t2,t2,t3
 ld t0,56(a3)
 lbu t1,16(a3)
 sd t2,56(a3)
 sb t4,16(a3)
 ld a6,24(a3)
 sd a5,24(a3)
 bne t2,t0,reset
 bne t1,t4,reset
 bltu a5,a6,invalid
 lbu t0,19(a3)
 bnez t0,sample
 sub a6,a5,a6
 li t0,400000000
 bltu a6,t0,sample
 sd a5,32(a3)
 sd a5,40(a3)
 sb zero,17(a3)
 j sample
reset:
 sd a5,32(a3)
 sd a5,40(a3)
 sb zero,17(a3)
 sw zero,20(a3)
 sb zero,19(a3)
sample:
 li t0,23080
 add a4,a4,t0
 addi a6,a3,64
 li a7,8
 li t0,0
 li t1,255
 li t2,0
 li t6,22400
row:
 li t3,8
col:
 lbu t4,0(a4)
 lbu t5,0(a6)
 sb t4,0(a6)
 addi a6,a6,1
 addi a4,a4,80
 bgeu t4,t1,1f
 mv t1,t4
1:
 bgeu t2,t4,2f
 mv t2,t4
2:
 sub t5,t5,t4
 bgez t5,3f
 neg t5,t5
3:
 add t0,t0,t5
 addi t3,t3,-1
 bnez t3,col
 add a4,a4,t6
 addi a7,a7,-1
 bnez a7,row
 sub t2,t2,t1
 lbu t1,19(a3)
 li t3,192
 bgeu t0,t3,changed
 sb zero,21(a3)
 beqz t1,observe
 li t3,2
 bne t1,t3,brake
 beqz t0,brake
 li t3,32
 bltu t2,t3,brake
 ld t3,48(a3)
 sub t3,a5,t3
 li t4,180000000
 bltu t3,t4,brake
 j recover
changed:
 beqz t1,recover
 lbu t1,21(a3)
 beqz t1,first
recover:
 sb zero,19(a3)
 sb zero,21(a3)
 sd a5,32(a3)
 sd a5,40(a3)
 sb zero,17(a3)
 j permit
first:
 li t1,1
 sb t1,21(a3)
 j brake
observe:
 lbu t1,17(a3)
 sltiu t3,t1,6
 add t1,t1,t3
 sb t1,17(a3)
 beqz t0,exact
 sd a5,40(a3)
 j texture
exact:
 li t3,4
 bltu t1,t3,permit
 ld t3,40(a3)
 sub t3,a5,t3
 li t4,800000000
 bltu t3,t4,texture
 li t3,1
 sb t3,19(a3)
 j brake
texture:
 li t3,32
 bgeu t2,t3,check_time
 sd a5,32(a3)
 j permit
check_time:
 li t3,6
 bltu t1,t3,permit
 ld t3,32(a3)
 sub t3,a5,t3
 li t4,1200000000
 bltu t3,t4,permit
 lbu t3,20(a3)
 addi t3,t3,2
 sb t3,19(a3)
 li t3,1
 sb t3,20(a3)
 sd a5,48(a3)
 j brake
invalid:
 li t0,4
 sb t0,19(a3)
 sb zero,21(a3)
brake:
 j stop_motor
permit:
 lla t0,stop_flag
 fence rw,rw
 lb t0,0(t0)
 fence r,rw
 bnez t0,brake
 j drive
