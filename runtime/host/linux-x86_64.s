.text
.globl _start
.type _start,@function
_start:
    xorl %ebp, %ebp
    movl (%rsp), %edi
    leaq 8(%rsp), %rsi
    leaq 8(%rsi,%rdi,8), %rdx
    call asmx_posix_start
    movl %eax, %edi
    movl $231, %eax
    syscall
    ud2
.size _start,.-_start

.globl asmx_linux_call
.type asmx_linux_call,@function
asmx_linux_call:
    leaq .Lsyscalls(%rip), %rax
    movl (%rax,%rdi,4), %eax
    movq %rsi, %rdi
    movq %rdx, %rsi
    movq %rcx, %rdx
    movq %r8, %r10
    movq %r9, %r8
    movq 8(%rsp), %r9
    syscall
    ret
.size asmx_linux_call,.-asmx_linux_call

.section .rodata
.balign 4
.Lsyscalls:
    # read, write, close, lseek, mmap, munmap, openat, clone
    .long 0, 1, 3, 8, 9, 11, 257, 56
    # wait4, dup3, execve, exit_group, newfstatat, unlinkat, mkdirat
    .long 61, 292, 59, 231, 262, 263, 258
    # memfd_create, getrandom
    .long 319, 318

.section .note.GNU-stack,"",@progbits
