.text
.globl asmx_native_rv_mix
.type asmx_native_rv_mix, @function
asmx_native_rv_mix:
    fcvt.d.s fa0, fa0
    fcvt.d.w ft0, a0
    fmul.d fa0, fa0, fa1
    fadd.d fa0, fa0, ft0
    ret
.size asmx_native_rv_mix, .-asmx_native_rv_mix

.globl asmx_native_rv_unbox
.type asmx_native_rv_unbox, @function
asmx_native_rv_unbox:
    fmv.d.x fa0, a0
    fadd.s fa0, fa0, fa0
    fmv.x.d a0, fa0
    ret
.size asmx_native_rv_unbox, .-asmx_native_rv_unbox

.globl asmx_native_rv_convert
.type asmx_native_rv_convert, @function
asmx_native_rv_convert:
    fcvt.w.s a0, fa0, rtz
    ret
.size asmx_native_rv_convert, .-asmx_native_rv_convert

.globl asmx_native_rv_memory
.type asmx_native_rv_memory, @function
asmx_native_rv_memory:
    flw ft0, 0(a0)
    fadd.s fa0, ft0, fa0
    fsw fa0, 0(a0)
    ret
.size asmx_native_rv_memory, .-asmx_native_rv_memory

.globl asmx_native_rv_call
.type asmx_native_rv_call, @function
asmx_native_rv_call:
    addi sp, sp, -16
    sd ra, 8(sp)
    call asmx_float_transform
    ld ra, 8(sp)
    addi sp, sp, 16
    ret
.size asmx_native_rv_call, .-asmx_native_rv_call
