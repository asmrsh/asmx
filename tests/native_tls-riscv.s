.text
.globl asmx_tls_read
.type asmx_tls_read,@function
asmx_tls_read:
    lui a0, %tprel_hi(tls_words)
    add a0, a0, tp, %tprel_add(tls_words)
    lw a0, %tprel_lo(tls_words)(a0)
    ret
.size asmx_tls_read, .-asmx_tls_read

.globl asmx_tls_read_next
.type asmx_tls_read_next,@function
asmx_tls_read_next:
    lui a0, %tprel_hi(tls_words)
    add a1, a0, tp, %tprel_add(tls_words)
    addi a1, a1, %tprel_lo(tls_words)
    lw a0, 4(a1)
    ret
.size asmx_tls_read_next, .-asmx_tls_read_next

.globl asmx_tls_write
.type asmx_tls_write,@function
asmx_tls_write:
    lui a2, %tprel_hi(tls_words)
    add a2, a2, x4, %tprel_add(tls_words)
    sw a0, %tprel_lo(tls_words)(a2)
    lui a2, %tprel_hi(tls_blank)
    add a2, a2, tp, %tprel_add(tls_blank)
    sw a1, %tprel_lo(tls_blank)(a2)
    ret
.size asmx_tls_write, .-asmx_tls_write

.globl asmx_tls_read_blank
.type asmx_tls_read_blank,@function
asmx_tls_read_blank:
    lui a0, %tprel_hi(tls_blank)
    add a0, a0, tp, %tprel_add(tls_blank)
    lw a0, %tprel_lo(tls_blank)(a0)
    ret
.size asmx_tls_read_blank, .-asmx_tls_read_blank

.globl asmx_tls_read_external
.type asmx_tls_read_external,@function
asmx_tls_read_external:
    lui a0, %tprel_hi(tls_external)
    add a0, a0, tp, %tprel_add(tls_external)
    lw a0, %tprel_lo(tls_external)(a0)
    ret
.size asmx_tls_read_external, .-asmx_tls_read_external

.globl asmx_tls_pointer
.type asmx_tls_pointer,@function
asmx_tls_pointer:
    lui a2, %tprel_hi(tls_words)
    add a2, a2, tp, %tprel_add(tls_words)
    addi a0, a2, %tprel_lo(tls_words)
    addi a0, a0, 4
    ret
.size asmx_tls_pointer, .-asmx_tls_pointer

.section .tdata,"awT",@progbits
.p2align 4
.globl tls_words
.type tls_words,@tls_object
tls_words:
    .word 17, 29
.size tls_words, .-tls_words

.section .tbss,"awT",@nobits
.p2align 2
.type tls_blank,@tls_object
tls_blank:
    .zero 4
.size tls_blank, .-tls_blank
.section .note.GNU-stack,"",@progbits
