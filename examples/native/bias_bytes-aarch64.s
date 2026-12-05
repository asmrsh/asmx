.text
.globl bias_bytes
.type bias_bytes,%function
bias_bytes:
    mov x3, #0
    cbz x1, .Ldone
.Lloop:
    ldrb w4, [x0]
    add x3, x3, x4
    add w4, w4, w2
    strb w4, [x0]
    add x0, x0, #1
    sub x1, x1, #1
    cbnz x1, .Lloop
.Ldone:
    mov x0, x3
    ret
.size bias_bytes, .-bias_bytes
