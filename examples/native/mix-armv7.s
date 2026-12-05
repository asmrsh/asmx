.syntax unified
.arm
.text
.globl mix_armv7
.type mix_armv7,%function
mix_armv7:
    add r0, r0, r1
    eor r0, r0, r2
    mul r0, r3, r0
    bx lr
.size mix_armv7, .-mix_armv7
