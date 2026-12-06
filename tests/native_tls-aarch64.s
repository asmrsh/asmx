.text
.globl asmx_tls_read
.type asmx_tls_read,%function
asmx_tls_read:
    mrs x8, TPIDR_EL0
    add x8, x8, :tprel_hi12:tls_words
    add x8, x8, :tprel_lo12_nc:tls_words
    ldr w0, [x8]
    ret
.size asmx_tls_read, .-asmx_tls_read

.globl asmx_tls_read_next
.type asmx_tls_read_next,%function
asmx_tls_read_next:
    mrs x8, tpidr_el0
    add x8, x8, :tprel_hi12:tls_words
    add x8, x8, :tprel_lo12_nc:tls_words
    ldr w0, [x8, #4]
    ret
.size asmx_tls_read_next, .-asmx_tls_read_next

.globl asmx_tls_write
.type asmx_tls_write,%function
asmx_tls_write:
    mrs x8, tpidr_el0
    add x8, x8, :tprel_hi12:tls_words
    add x8, x8, :tprel_lo12_nc:tls_words
    str w0, [x8]
    mrs x8, tpidr_el0
    add x9, x8, :tprel_hi12:tls_blank
    add x9, x9, :tprel_lo12_nc:tls_blank
    str w1, [x9]
    ret
.size asmx_tls_write, .-asmx_tls_write

.globl asmx_tls_read_blank
.type asmx_tls_read_blank,%function
asmx_tls_read_blank:
    mrs x8, tpidr_el0
    add x8, x8, :tprel_hi12:tls_blank
    add x8, x8, :tprel_lo12_nc:tls_blank
    ldr w0, [x8]
    ret
.size asmx_tls_read_blank, .-asmx_tls_read_blank

.globl asmx_tls_read_external
.type asmx_tls_read_external,%function
asmx_tls_read_external:
    mrs x8, tpidr_el0
    add x8, x8, :tprel_hi12:tls_external
    add x8, x8, :tprel_lo12_nc:tls_external
    ldr w0, [x8]
    ret
.size asmx_tls_read_external, .-asmx_tls_read_external

.globl asmx_tls_pointer
.type asmx_tls_pointer,%function
asmx_tls_pointer:
    mrs x8, tpidr_el0
    add x9, x8, :tprel_hi12:tls_words
    add x0, x9, :tprel_lo12_nc:tls_words
    add x0, x0, #4
    ret
.size asmx_tls_pointer, .-asmx_tls_pointer

.section .tdata,"awT",%progbits
.p2align 4
.globl tls_words
.type tls_words,%tls_object
tls_words:
    .word 17, 29
.size tls_words, .-tls_words

.section .tbss,"awT",%nobits
.p2align 2
.type tls_blank,%tls_object
tls_blank:
    .zero 4
.size tls_blank, .-tls_blank
.section .note.GNU-stack,"",%progbits
