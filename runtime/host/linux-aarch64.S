.text
.globl _start
.type _start,%function
_start:
    mov x29, xzr
    mov x30, xzr
    ldr w0, [sp]
    add x1, sp, #8
    add x2, x1, w0, uxtw #3
    add x2, x2, #8
    bl asmx_posix_start
    mov x8, #94
    svc #0
    brk #0
.size _start,.-_start

.globl asmx_linux_call
.type asmx_linux_call,%function
asmx_linux_call:
    adrp x8, .Lsyscalls
    add x8, x8, :lo12:.Lsyscalls
    ldr w8, [x8, x0, lsl #2]
    mov x0, x1
    mov x1, x2
    mov x2, x3
    mov x3, x4
    mov x4, x5
    mov x5, x6
    svc #0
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

.section .note.GNU-stack,"",%progbits
