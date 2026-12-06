.text
.globl asmx_native_vector_delta
.type asmx_native_vector_delta,@function
asmx_native_vector_delta:
    psubd %xmm1, %xmm0
    ret
.size asmx_native_vector_delta, .-asmx_native_vector_delta

.globl asmx_native_vector_sum
.type asmx_native_vector_sum,@function
asmx_native_vector_sum:
    vpaddd %ymm1, %ymm0, %ymm0
    ret
.size asmx_native_vector_sum, .-asmx_native_vector_sum

.globl asmx_native_vector_call
.type asmx_native_vector_call,@function
asmx_native_vector_call:
    subq $8, %rsp
    call asmx_native_vector_delta
    addq $8, %rsp
    paddd %xmm0, %xmm0
    ret
.size asmx_native_vector_call, .-asmx_native_vector_call

.globl asmx_native_vector_callback
.type asmx_native_vector_callback,@function
asmx_native_vector_callback:
    subq $8, %rsp
    callq *%rdi
    addq $8, %rsp
    ret
.size asmx_native_vector_callback, .-asmx_native_vector_callback

.globl asmx_native_vector_tail
.type asmx_native_vector_tail,@function
asmx_native_vector_tail:
    jmp asmx_native_vector_delta
.size asmx_native_vector_tail, .-asmx_native_vector_tail
