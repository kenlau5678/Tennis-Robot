.option nopic
.option norelax
.option rvc
.section .gate,"ax"
.globl next
next:
 .set newgrip,next+0x630
 lw a0,0x29c(sp)
 lw a1,0x360(s0)
 c.sub a1,a0
 flw fa5,0x35c(s0)
 fsub.s fa5,fa5,fs0
 fmv.x.w a2,fa5
 lui a3,0x3c938
 bge a2,a3,newgrip
 lui a3,0xbc938
 bltu a2,a3,same
 c.slli a1,1
 c.nop
same:
 addiw a1,a1,15
 li a2,31
 bgeu a1,a2,newgrip
