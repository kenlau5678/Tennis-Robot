.option norelax
.option rvc
.section .hook,"ax"
.globl gate
gate:
  jal ra, copy
  jal ra, local_profile
.section .text,"ax"
.globl local_profile
local_profile:
  li a0,0x3d6147ae
  sw a0,0x130(sp)
  sb zero,0x136(sp)
  li a0,0x3ea147ae
  sw a0,0x178(sp)
  ret
