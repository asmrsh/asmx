.text
.globl call_pair
.type call_pair,@function
call_pair:
    addi sp, sp, -16
    sd ra, 8(sp)
    sd a1, 0(sp)
    call step
    ld a1, 0(sp)
    call step
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
.size call_pair, .-call_pair

.globl step
.type step,@function
step:
    add a2, a0, a0
    add a0, a2, a0
    add a0, a0, a1
    ret
.size step, .-step
