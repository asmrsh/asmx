.text
.globl asmx_native_sse
.type asmx_native_sse, @function
asmx_native_sse:
    cvtss2sd %xmm0, %xmm0
    mulsd %xmm1, %xmm0
    addsd (%rdi), %xmm0
    ret
.size asmx_native_sse, .-asmx_native_sse

.globl asmx_native_sse_call
.type asmx_native_sse_call, @function
asmx_native_sse_call:
    subq $8, %rsp
    call asmx_float_transform@PLT
    addq $8, %rsp
    ret
.size asmx_native_sse_call, .-asmx_native_sse_call

.globl asmx_native_sse_to_long
.type asmx_native_sse_to_long,@function
asmx_native_sse_to_long:
    cvttsd2siq %xmm0, %rax
    ret
.size asmx_native_sse_to_long, .-asmx_native_sse_to_long

.globl asmx_native_sse_to_word
.type asmx_native_sse_to_word,@function
asmx_native_sse_to_word:
    cvttss2si (%rdi), %eax
    ret
.size asmx_native_sse_to_word, .-asmx_native_sse_to_word

.globl asmx_native_sse_from_word
.type asmx_native_sse_from_word,@function
asmx_native_sse_from_word:
    cvtsi2sdl (%rdi), %xmm0
    ret
.size asmx_native_sse_from_word, .-asmx_native_sse_from_word

.globl asmx_native_sse_compare
.type asmx_native_sse_compare,@function
asmx_native_sse_compare:
    ucomisd (%rdi), %xmm0
    jp .Lunordered
    js .Lwrong
    jo .Lwrong
    jb .Lbelow
    je .Lequal
    movl $3, %eax
    ret
.Lunordered:
    movl $0, %eax
    ret
.Lbelow:
    movl $1, %eax
    ret
.Lequal:
    movl $2, %eax
    ret
.Lwrong:
    movl $4, %eax
    ret
.size asmx_native_sse_compare, .-asmx_native_sse_compare

.globl asmx_native_sse_from_long
.type asmx_native_sse_from_long,@function
asmx_native_sse_from_long:
    cvtsi2ss %rdi, %xmm0
    ret
.size asmx_native_sse_from_long, .-asmx_native_sse_from_long
