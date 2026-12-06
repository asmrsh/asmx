.text
.globl asmx_atomic_x86_byte
.type asmx_atomic_x86_byte,@function
asmx_atomic_x86_byte:
    movq %rsi, %rax
    lock xaddb %al, (%rdi)
    ret
.size asmx_atomic_x86_byte, .-asmx_atomic_x86_byte

.globl asmx_atomic_x86_branch
.type asmx_atomic_x86_branch,@function
asmx_atomic_x86_branch:
    movq %rsi, %rax
    lock cmpxchgq %rdx, (%rdi)
    je .Lmatch
    movl $1, %eax
    ret
.Lmatch:
    movl $0, %eax
    ret
.size asmx_atomic_x86_branch, .-asmx_atomic_x86_branch
