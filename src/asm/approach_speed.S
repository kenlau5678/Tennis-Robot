.option nopic
.option norelax
.option rvc
.section .scan,"ax"
.globl next
next:
 .set end,next+0x38
 mv a2,a0
 c.j compare
 c.nop
 c.lw a0,0x58(a3)
 c.j end
cruise:
 c.lw a0,0x58(a3)
 c.addi a0,5
 c.j end
 c.nop
compare:
 mv a3,s1
 bgeu a2,a1,cruise
.section .ball,"ax"
 c.addi s8,15
.section .before,"ax"
.globl before
before:
 .set stale,before+0x1fe
 mv s3,a0
 lbu a2,0x139(s0)
 addi a2,a2,-2
 beqz a2,ready
 ld a2,0x18(sp)
 beqz a2,ready
 li a2,39
 blt s3,a2,ready
 mv s3,a2
ready:
 jal ra,now
 lw a2,0xb8(s0)
 li a3,1000000000
 bgeu a2,a3,stale
 ld a4,0xb0(s0)
 sub a0,a0,a4
 mul a0,a0,a3
 add a0,a0,a1
 sub a0,a0,a2
 li a3,180000000
 .set turn,before+0x64
 c.j turn
.section .direction,"ax"
.globl direction
direction:
 .set left,direction-0x20
 .set right,direction+0x2e
 .set stop,direction+0x19a
 bgeu a0,a3,stop
 lw a0,0x1d8(s9)
 fence r,rw
 lbu a2,0x144(s9)
 seqz a0,a0
 and a0,a0,a2
 xor a0,a0,s4
 beqz a0,straight
 negw s3,s3
straight:
 mv a0,s7
 mv a1,s3
 negw a2,s3
 beqz s4,right
 c.j left
