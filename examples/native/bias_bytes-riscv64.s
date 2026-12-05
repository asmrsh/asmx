.text
.globl bias_bytes
.type bias_bytes,@function
bias_bytes:
    li a3, 0
    beqz a1, .Ldone
.Lloop:
    lbu t0, 0(a0)
    add a3, a3, t0
    addw t0, t0, a2
    sb t0, 0(a0)
    addi a0, a0, 1
    addi a1, a1, -1
    bnez a1, .Lloop
.Ldone:
    mv a0, a3
    ret
.size bias_bytes, .-bias_bytes
