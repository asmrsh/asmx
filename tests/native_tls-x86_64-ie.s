.text
.globl asmx_tls_read
.type asmx_tls_read,@function
asmx_tls_read:
    movq tls_words@GOTTPOFF(%rip), %rcx
    movl %fs:(%rcx), %eax
    ret
.size asmx_tls_read, .-asmx_tls_read

.globl asmx_tls_read_next
.type asmx_tls_read_next,@function
asmx_tls_read_next:
    movq tls_words@GOTTPOFF(%rip), %rax
    movl %fs:4(%rax), %eax
    ret
.size asmx_tls_read_next, .-asmx_tls_read_next

.globl asmx_tls_write
.type asmx_tls_write,@function
asmx_tls_write:
    movq tls_words@GOTTPOFF(%rip), %rdx
    movl %edi, %fs:(%rdx)
    movq tls_blank@GOTTPOFF(%rip), %rdx
    movl %esi, %fs:(%rdx)
    ret
.size asmx_tls_write, .-asmx_tls_write

.globl asmx_tls_read_blank
.type asmx_tls_read_blank,@function
asmx_tls_read_blank:
    movq tls_blank@GOTTPOFF(%rip), %rcx
    movl %fs:(%rcx), %eax
    ret
.size asmx_tls_read_blank, .-asmx_tls_read_blank

.globl asmx_tls_read_external
.type asmx_tls_read_external,@function
asmx_tls_read_external:
    movq tls_external@GOTTPOFF(%rip), %rcx
    movl %fs:(%rcx), %eax
    ret
.size asmx_tls_read_external, .-asmx_tls_read_external

.globl asmx_tls_pointer
.type asmx_tls_pointer,@function
asmx_tls_pointer:
    movq %fs:0, %rax
    addq tls_words@GOTTPOFF(%rip), %rax
    addq $4, %rax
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
