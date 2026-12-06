.text
.globl asmx_native_neon_delta
.type asmx_native_neon_delta,%function
asmx_native_neon_delta:
    sub v0.4s, v0.4s, v1.4s
    ret
.size asmx_native_neon_delta, .-asmx_native_neon_delta

.globl asmx_native_neon_call
.type asmx_native_neon_call,%function
asmx_native_neon_call:
    sub sp, sp, #16
    str x30, [sp, #8]
    bl asmx_native_neon_delta
    ldr x30, [sp, #8]
    add sp, sp, #16
    add v0.4s, v0.4s, v0.4s
    ret
.size asmx_native_neon_call, .-asmx_native_neon_call
