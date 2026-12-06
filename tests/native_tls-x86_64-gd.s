.text
.globl asmx_tls_read
.type asmx_tls_read,@function
asmx_tls_read:
    subq $8, %rsp
    data16
    leaq tls_words@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    movl (%rax), %eax
    addq $8, %rsp
    ret
.size asmx_tls_read, .-asmx_tls_read

.globl asmx_tls_read_next
.type asmx_tls_read_next,@function
asmx_tls_read_next:
    subq $8, %rsp
    data16
    leaq tls_words@TLSGD(%rip), %rdi
    data16
    rex64
    callq *__tls_get_addr@GOTPCREL(%rip)
    movl 4(%rax), %eax
    addq $8, %rsp
    ret
.size asmx_tls_read_next, .-asmx_tls_read_next

.globl asmx_tls_write
.type asmx_tls_write,@function
asmx_tls_write:
    subq $24, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    data16
    leaq tls_words@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    movq (%rsp), %rcx
    movl %ecx, (%rax)
    data16
    leaq tls_blank@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    movq 8(%rsp), %rcx
    movl %ecx, (%rax)
    addq $24, %rsp
    ret
.size asmx_tls_write, .-asmx_tls_write

.globl asmx_tls_read_blank
.type asmx_tls_read_blank,@function
asmx_tls_read_blank:
    subq $8, %rsp
    data16
    leaq tls_blank@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    movl (%rax), %eax
    addq $8, %rsp
    ret
.size asmx_tls_read_blank, .-asmx_tls_read_blank

.globl asmx_tls_read_external
.type asmx_tls_read_external,@function
asmx_tls_read_external:
    subq $8, %rsp
    data16
    leaq tls_external@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    movl (%rax), %eax
    addq $8, %rsp
    ret
.size asmx_tls_read_external, .-asmx_tls_read_external

.globl asmx_tls_pointer
.type asmx_tls_pointer,@function
asmx_tls_pointer:
    subq $8, %rsp
    data16
    leaq tls_words@TLSGD(%rip), %rdi
    data16
    data16
    rex64
    callq __tls_get_addr@PLT
    addq $4, %rax
    addq $8, %rsp
    ret
.size asmx_tls_pointer, .-asmx_tls_pointer

.section .tdata,"awT",@progbits
.p2align 4
.globl tls_words
.type tls_words,@tls_object
tls_words:
    .long 17, 29
.size tls_words, .-tls_words

.section .tbss,"awT",@nobits
.p2align 2
.type tls_blank,@tls_object
tls_blank:
    .zero 4
.size tls_blank, .-tls_blank
.section .note.GNU-stack,"",@progbits
