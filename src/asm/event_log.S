.option norelax
.option nopic
.option rvc
.section .text
.globl view_skip,priority,report
view_skip:
 j view_resume
priority:
 bltu s9,s4,1f
 j reject
1:
 addi a0,s11,-335
 bnez a0,keep
 addi a0,s4,-40
 beqz a0,keep
 li s11,223
 li a0,6
 bltu s2,a0,keep
 lla s5,frame
 lbu a0,0(s3)
 li a1,102
 bne a0,a1,2f
 mv a1,s5
 j match6
2:
 lla a1,retry
match6:
 li a2,6
 mv a0,s3
 jal comp
 beqz a0,high
 li a0,7
 lla a1,trim
 beq s2,a0,3f
 li a0,15
 addi a1,s5,-1502
 beq s2,a0,3f
 li a0,9
 addi a1,s5,-152
 beq s2,a0,3f
 li a0,11
 bne s2,a0,keep
 addi a1,s5,176
3:
 mv a2,s2
 mv a0,s3
 jal comp
 bnez a0,keep
high:
 li s11,637
keep:
 j accept
report:
 lla a0,errtext
 li a1,10
 jal ev
 j errorresume
errtext:
 .ascii "frame_fail"
