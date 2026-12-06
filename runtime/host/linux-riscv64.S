.text
.globl _start
.type _start,@function
_start:
    .option push
    .option norelax
    lla gp, __global_pointer$
    .option pop
    lw a0, 0(sp)
    addi a1, sp, 8
    slli a2, a0, 3
    add a2, a1, a2
    addi a2, a2, 8
    call asmx_posix_start
    li a7, 94
    ecall
    unimp
.size _start,.-_start

.globl asmx_linux_call
.type asmx_linux_call,@function
asmx_linux_call:
    lla t0, .Lsyscalls
    slli t1, a0, 2
    add t0, t0, t1
    lw a7, 0(t0)
    mv a0, a1
    mv a1, a2
    mv a2, a3
    mv a3, a4
    mv a4, a5
    mv a5, a6
    ecall
    ret
.size asmx_linux_call,.-asmx_linux_call

.section .rodata
.balign 4
.Lsyscalls:
    /* read, write, close, lseek, mmap, munmap, openat, clone */
    .long 63, 64, 57, 62, 222, 215, 56, 220
    /* wait4, dup3, execve, exit_group, newfstatat, unlinkat, mkdirat */
    .long 260, 24, 221, 94, 79, 35, 34
    /* memfd_create, getrandom */
    .long 279, 278

.section .note.GNU-stack,"",@progbits
