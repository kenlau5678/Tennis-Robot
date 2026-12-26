.option nopic
.option norelax
.option rvc
.text
.globl plan,remember,reopen
plan:
 lui a2,1
 add a2,a2,sp
 lbu t0,-0x728(a2)
 bnez t0,protect
 ld t0,0x138(sp)
 bnez t0,protect
 lbu t0,-0x726(a2)
 andi t0,t0,1
 li s4,46
 sltiu t1,a0,3
 bnez t1,prior
 li s4,36
prior:
 ld t1,0x130(sp)
 beq t1,s7,parity
 lla t1,history
 ld t2,8(t1)
 beqz t2,normal_loss
 ld t3,0x148(sp)
 li t4,1000000000
 mul t3,t3,t4
 ld t4,0x140(sp)
 add t3,t3,t4
 sub t3,t3,t2
 ld t4,0xf0(sp)
 bltu t3,t4,local
 j parity
normal_loss:
 lw t2,4(t1)
 beqz t2,parity
 beqz a0,local
 li t2,1
 bne a0,t2,parity
 li t2,250000000
 bgeu a1,t2,parity
local:
 li s4,28
 lw t1,0(t1)
 beqz t1,parity
 sltz t0,t1
parity:
 beqz t0,ready
 neg s4,s4
ready:
 j restore
protect:
 j original
.balign 4
remember:
 lla a0,history
 srli t0,s3,1
 fcvt.s.w ft0,t0
 flt.s t0,ft0,fs6
 flt.s t1,fs6,ft0
 sub t0,t0,t1
 sw t0,0(a0)
 ld t0,0x1d8(sp)
 mul t0,t0,s3
 fcvt.s.w ft0,t0
 fmul.s ft1,fs7,fs8
 li t0,10
 fcvt.s.w ft2,t0
 fmul.s ft1,ft1,ft2
 fle.s t0,ft0,ft1
 sw t0,4(a0)
 sd zero,8(a0)
 lui a0,1
 add a0,a0,sp
 j seen_cont
.balign 4
reopen:
 sd a2,0x18(s0)
 sd a0,0x20(s0)
 li t0,1000000000
 mul t0,a0,t0
 addw t1,a1,zero
 add t0,t0,t1
 lla t1,history
 sd t0,8(t1)
 j reopen_cont
