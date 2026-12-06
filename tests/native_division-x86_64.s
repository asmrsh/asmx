.text
.globl asmx_native_div_word
.type asmx_native_div_word,@function
asmx_native_div_word:
    movl %edi, %eax
    cltd
    idivl %esi
    ret
.size asmx_native_div_word, .-asmx_native_div_word

.globl asmx_native_div_unsigned
.type asmx_native_div_unsigned,@function
asmx_native_div_unsigned:
    movq %rdi, %rax
    movq %rdx, %r8
    movq %rsi, %rdx
    divq %r8
    movq %rdx, (%rcx)
    ret
.size asmx_native_div_unsigned, .-asmx_native_div_unsigned

.globl asmx_native_div_signed
.type asmx_native_div_signed,@function
asmx_native_div_signed:
    movq %rdi, %rax
    movq %rdx, %r8
    movq %rsi, %rdx
    idivq %r8
    movq %rdx, (%rcx)
    ret
.size asmx_native_div_signed, .-asmx_native_div_signed
