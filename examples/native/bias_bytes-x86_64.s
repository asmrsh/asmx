.text
.globl bias_bytes
.type bias_bytes,@function
bias_bytes:
    xorq %rax, %rax
    testq %rsi, %rsi
    je .Ldone
.Lloop:
    movzbl (%rdi), %r8d
    addq %r8, %rax
    addl %edx, %r8d
    movb %r8b, (%rdi)
    addq $1, %rdi
    subq $1, %rsi
    cmpq $0, %rsi
    jne .Lloop
.Ldone:
    ret
.size bias_bytes, .-bias_bytes
