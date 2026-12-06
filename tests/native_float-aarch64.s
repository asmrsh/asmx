.text
.globl asmx_native_float
.type asmx_native_float, %function
asmx_native_float:
    fcvt d0, s0
    scvtf d2, w0
    fmul d0, d0, d1
    fadd d0, d0, d2
    ret
.size asmx_native_float, .-asmx_native_float

.globl asmx_native_flags
.type asmx_native_flags, %function
asmx_native_flags:
    fcmp s0, s1
    cset w1, lo
    cmp w0, #0
    csel w0, w1, wzr, ne
    ret
.size asmx_native_flags, .-asmx_native_flags

.globl asmx_native_overflow
.type asmx_native_overflow, %function
asmx_native_overflow:
    adds w0, w0, #1
    b.vs .Loverflow
    ret
.Loverflow:
    csetm w0, vs
    ret
.size asmx_native_overflow, .-asmx_native_overflow

.globl asmx_native_a64_call
.type asmx_native_a64_call, %function
asmx_native_a64_call:
    sub sp, sp, #16
    str x30, [sp, #8]
    bl asmx_float_transform
    ldr x30, [sp, #8]
    add sp, sp, #16
    ret
.size asmx_native_a64_call, .-asmx_native_a64_call
