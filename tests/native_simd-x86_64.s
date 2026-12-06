.text
.globl asmx_native_packed_add
.type asmx_native_packed_add,@function
asmx_native_packed_add:
    movdqu (%rsi), %xmm0
    paddb (%rdx), %xmm0
    movdqu %xmm0, (%rdi)
    ret
.size asmx_native_packed_add, .-asmx_native_packed_add

.globl asmx_native_packed_wide
.type asmx_native_packed_wide,@function
asmx_native_packed_wide:
    vmovdqu (%rsi), %ymm0
    vpaddd (%rsi), %ymm0, %ymm0
    pxor %xmm0, %xmm0
    vmovdqu %ymm0, (%rdi)
    vzeroupper
    ret
.size asmx_native_packed_wide, .-asmx_native_packed_wide

.globl asmx_native_packed_zero
.type asmx_native_packed_zero,@function
asmx_native_packed_zero:
    vmovdqu (%rsi), %ymm0
    vpxor %xmm0, %xmm0, %xmm0
    vmovdqu %ymm0, (%rdi)
    ret
.size asmx_native_packed_zero, .-asmx_native_packed_zero

.globl asmx_native_packed_mix
.type asmx_native_packed_mix,@function
asmx_native_packed_mix:
    movdqu (%rsi), %xmm0
    movss 16(%rsi), %xmm1
    addss %xmm1, %xmm0
    movdqu %xmm0, (%rdi)
    movss 16(%rsi), %xmm0
    movdqu %xmm0, 16(%rdi)
    ret
.size asmx_native_packed_mix, .-asmx_native_packed_mix

.globl asmx_native_packed_sat
.type asmx_native_packed_sat,@function
asmx_native_packed_sat:
    movdqu (%rsi), %xmm0
    movdqu (%rdx), %xmm1
    paddusb %xmm1, %xmm0
    movdqu %xmm0, (%rdi)
    ret
.size asmx_native_packed_sat, .-asmx_native_packed_sat
