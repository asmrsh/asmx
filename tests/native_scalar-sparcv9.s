.text
.globl asmx_sparc_leaf
.type asmx_sparc_leaf,@function
asmx_sparc_leaf:
    add %o0, %o1, %o0
    retl
    xor %o0, %o1, %o0
.size asmx_sparc_leaf, .-asmx_sparc_leaf

.globl asmx_sparc_window
.type asmx_sparc_window,@function
asmx_sparc_window:
    save %sp, -176, %sp
    mulx %i0, %i1, %l2
    ret
    restore %l2, %i2, %o0
.size asmx_sparc_window, .-asmx_sparc_window

.globl asmx_sparc_branch
.type asmx_sparc_branch,@function
asmx_sparc_branch:
    cmp %o0, %o1
    bgu,pn %xcc, .Lgreater
    add %o0, 5, %o0
    retl
    xor %o0, %o1, %o0
.Lgreater:
    retl
    sub %o0, %o1, %o0
.size asmx_sparc_branch, .-asmx_sparc_branch

.globl asmx_sparc_memory
.type asmx_sparc_memory,@function
asmx_sparc_memory:
    ldx [%o0+%o1],%o2
    stx %o2,[%o0+8]
    ldsh [%o0 + 8],%o3
    stw %o3,[%o0 + 16]
    retl
     ldsw [%o0+16],%o0
.size asmx_sparc_memory, .-asmx_sparc_memory

.globl asmx_sparc_invoke
.type asmx_sparc_invoke,@function
asmx_sparc_invoke:
    save %sp,-176,%sp
    mov %i0,%o0
    call asmx_sparc_external
     add %i1,5,%o1
    ret
     restore %o0,%i1,%o0
.size asmx_sparc_invoke, .-asmx_sparc_invoke

.globl asmx_sparc_single
.type asmx_sparc_single,@function
asmx_sparc_single:
    fnegs %f1,%f0
    retl
     fadds %f0,%f3,%f0
.size asmx_sparc_single, .-asmx_sparc_single

.globl asmx_sparc_double
.type asmx_sparc_double,@function
asmx_sparc_double:
    ldd [%o2],%f4
    st %o1,[%o2+8]
    fmuld %f0,%f4,%f0
    retl
     std %f0,[%o2+16]
.size asmx_sparc_double, .-asmx_sparc_double

.globl asmx_sparc_compare
.type asmx_sparc_compare,@function
asmx_sparc_compare:
    fcmpd %fcc1,%f0,%f2
    fbu,pn %fcc1,.Lunordered
     mov 0,%o0
    fbg,pt %fcc1,.Lfp_greater
     mov 1,%o0
    retl
     mov 3,%o0
.Lfp_greater:
    retl
     nop
.Lunordered:
    retl
     mov 2,%o0
.size asmx_sparc_compare, .-asmx_sparc_compare

.globl asmx_sparc_convert
.type asmx_sparc_convert,@function
asmx_sparc_convert:
    fdtoi %f0,%f2
    retl
     fitos %f2,%f0
.size asmx_sparc_convert, .-asmx_sparc_convert

.globl asmx_sparc_fp_invoke
.type asmx_sparc_fp_invoke,@function
asmx_sparc_fp_invoke:
    save %sp,-176,%sp
    call asmx_sparc_external_fp
     fnegs %f3,%f3
    ret
     restore
.size asmx_sparc_fp_invoke, .-asmx_sparc_fp_invoke
