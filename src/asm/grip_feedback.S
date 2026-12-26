.option nopic
.option norelax
.option rvc
.section .verify,"ax"
.globl gate
gate:
 mv s2,ra
 jal ra,stopped
 bnez a0,failed
 c.j resume
 .org 0x22
.globl verify
verify:
 jal ra,gate
 jal ra,read0
 andi a0,a0,1
 beqz a0,again
 addiw a1,a1,-1526
 sltiu a1,a1,171
 beqz a1,again
 jal ra,gate
 jal ra,read2
 andi a0,a0,1
 bnez a0,accepted
 c.j again
resume:
 mv ra,s2
 c.j deadline_local
failed:
 c.j failure_local
accepted:
 c.j decide_local
 .set failure_local,gate-0x26
 .set decide_local,gate-0x22
 .set deadline_local,gate-0x4c
 .org 0xf0
.globl empty
empty:
 c.j return_empty
.globl again
again:
 ld a0,0x178(sp)
 lla a1,caller
 bne a0,a1,reject
 ld a0,0x168(sp)
 jal ra,brake
 li a0,0
 li a1,150000000
 jal ra,sleep
 jal ra,gate
 jal ra,read0
 andi a0,a0,1
 beqz a0,reject
 addiw a1,a1,-1526
 sltiu a1,a1,171
 beqz a1,reject
 jal ra,gate
 li a3,1
 jal ra,readid
 andi a0,a0,1
 beqz a0,reject
 addiw a1,a1,-711
 sltiu a1,a1,171
 beqz a1,reject
 jal ra,gate
 jal ra,read2
 andi a0,a0,1
 beqz a0,reject
 addiw a0,a1,-750
 sltiu a0,a0,451
 beqz a0,reject
 c.j accepted
reject:
 c.j failed
 .set return_empty,gate+0x15c
