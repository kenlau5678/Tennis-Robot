.option nopic
.option norelax
.option rvc
.section .hook,"ax"
 j qualify
.section .body,"ax"
.globl body
body:
 j inner_done
.globl qualify
qualify:
 lbu a0,0xe8(s0)
 addi a0,a0,-7
 bnez a0,done
 lbu a0,0x130(s0)
 addi a0,a0,-1
 bnez a0,done
 lw a0,0x2a0(sp)
 beqz a0,done
 lw a0,0x2a4(sp)
 lui a1,0x3f000
 subw a0,a0,a1
 lui a1,0x800
 bltu a1,a0,done
 lw a0,0x2a8(sp)
 ld a1,0x40(sp)
 bgeu a0,a1,done
 jal ra,now
 ld a2,0xb0(s0)
 lwu a3,0xb8(s0)
 sub a0,a0,a2
 li a2,1000000000
 mul a0,a0,a2
 add a0,a0,a1
 sub a0,a0,a3
 li a2,180000000
 bgeu a0,a2,done
 fence rw,rw
 ld a0,0x28(sp)
 lb a0,-0x314(a0)
 fence r,rw
 bnez a0,abort
 j release
abort:
 j stop
done:
 j resume
