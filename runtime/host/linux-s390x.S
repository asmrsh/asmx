.text
.globl _start
.type _start,@function
_start:
    lg %r2, 0(%r15)
    la %r3, 8(%r15)
    sllg %r4, %r2, 3
    la %r4, 8(%r3,%r4)
    aghi %r15, -160
    xc 0(8,%r15), 0(%r15)
    brasl %r14, asmx_posix_start
    lghi %r1, 248
    svc 0
    .short 0
.size _start,.-_start

.globl asmx_linux_call
.type asmx_linux_call,@function
asmx_linux_call:
    stmg %r6, %r7, 48(%r15)
    larl %r7, .Lsyscalls
    sllg %r1, %r2, 2
    llgf %r1, 0(%r1,%r7)
    lgr %r2, %r3
    lgr %r3, %r4
    lgr %r4, %r5
    lgr %r5, %r6
    lg %r6, 160(%r15)
    lg %r7, 168(%r15)
    cghi %r1, 90
    je .Lmmap
    svc 0
    lmg %r6, %r7, 48(%r15)
    br %r14
.Lmmap:
    # Linux on s390 passes mmap's six arguments in a memory block.
    aghi %r15, -48
    stmg %r2, %r7, 0(%r15)
    lgr %r2, %r15
    svc 0
    aghi %r15, 48
    lmg %r6, %r7, 48(%r15)
    br %r14
.size asmx_linux_call,.-asmx_linux_call

.section .rodata
.balign 4
.Lsyscalls:
    # read, write, close, lseek, mmap, munmap, openat, fork
    .long 3, 4, 6, 19, 90, 91, 288, 2
    # wait4, dup3, execve, exit_group, newfstatat, unlinkat, mkdirat
    .long 114, 326, 11, 248, 293, 294, 289
    # memfd_create, getrandom
    .long 350, 349

.section .note.GNU-stack,"",@progbits
