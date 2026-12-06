.text
.globl asmx_tls_read
.type asmx_tls_read,@function
asmx_tls_read:
    movl %fs:tls_words@TPOFF, %eax
    ret
.size asmx_tls_read, .-asmx_tls_read

.globl asmx_tls_read_next
.type asmx_tls_read_next,@function
asmx_tls_read_next:
    movl %fs:tls_words@TPOFF+4, %eax
    ret
.size asmx_tls_read_next, .-asmx_tls_read_next

.globl asmx_tls_write
.type asmx_tls_write,@function
asmx_tls_write:
    movl %edi, %fs:tls_words@tpoff
    movl %esi, %fs:tls_blank@tpoff
    ret
.size asmx_tls_write, .-asmx_tls_write

.globl asmx_tls_read_blank
.type asmx_tls_read_blank,@function
asmx_tls_read_blank:
    movl %fs:tls_blank@TPOFF, %eax
    ret
.size asmx_tls_read_blank, .-asmx_tls_read_blank

.globl asmx_tls_read_external
.type asmx_tls_read_external,@function
asmx_tls_read_external:
    movl %fs:tls_external@TPOFF, %eax
    ret
.size asmx_tls_read_external, .-asmx_tls_read_external

.globl asmx_tls_pointer
.type asmx_tls_pointer,@function
asmx_tls_pointer:
    movq %fs:0, %rcx
    leaq tls_words@TPOFF+4(%rcx), %rax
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
