.text
.globl asmx_native_neon_add
.type asmx_native_neon_add,%function
asmx_native_neon_add:
    ldr q0, [x1]
    ldr q1, [x2]
    add v0.16b, v0.16b, v1.16b
    str q0, [x0]
    ret
.size asmx_native_neon_add, .-asmx_native_neon_add

.globl asmx_native_neon_scalar
.type asmx_native_neon_scalar,%function
asmx_native_neon_scalar:
    ldr q0, [x1]
    ldr s1, [x1, #16]
    fadd s0, s0, s1
    str q0, [x0]
    ret
.size asmx_native_neon_scalar, .-asmx_native_neon_scalar
