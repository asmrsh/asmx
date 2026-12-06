.text
.globl asmx_call_mutate
.type asmx_call_mutate, @function
asmx_call_mutate:
    subq $8, %rsp
    call asmx_mutate@PLT
    addq $8, %rsp
    ret
.size asmx_call_mutate, .-asmx_call_mutate

.globl asmx_native_cmov_word
.type asmx_native_cmov_word,@function
asmx_native_cmov_word:
    movq %rdx, %rax
    cmpl %esi, %edi
    cmovll %edi, %eax
    ret
.size asmx_native_cmov_word, .-asmx_native_cmov_word

.globl asmx_native_cmov_parity
.type asmx_native_cmov_parity,@function
asmx_native_cmov_parity:
    movq %rdi, %rax
    ucomisd %xmm1, %xmm0
    cmovpq %rsi, %rax
    ret
.size asmx_native_cmov_parity, .-asmx_native_cmov_parity

.globl asmx_native_set_below
.type asmx_native_set_below,@function
asmx_native_set_below:
    cmpq %rsi, %rdi
    setb %al
    movzbl %al, %eax
    ret
.size asmx_native_set_below, .-asmx_native_set_below
