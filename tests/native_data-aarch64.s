.text
.globl asmx_data_a64
.type asmx_data_a64,%function
asmx_data_a64:
    adrp x1, .Lvalue
    add x1, x1, :lo12:.Lvalue
    ldr x1, [x1]
    add x0, x0, x1
    ret
.size asmx_data_a64, .-asmx_data_a64
.globl asmx_data_a64_fp
.type asmx_data_a64_fp,%function
asmx_data_a64_fp:
    adrp x9, .Lfloat
    ldr d0, [x9, :lo12:.Lfloat]
    ret
.size asmx_data_a64_fp, .-asmx_data_a64_fp
.globl asmx_data_a64_external
.type asmx_data_a64_external,%function
asmx_data_a64_external:
    adrp x9, :got:asmx_external_counter
    adrp x8, .Lvalue
    eor x1, xzr, #1
    ldr x9, [x9, :got_lo12:asmx_external_counter]
    ldr x8, [x8, :lo12:.Lvalue]
    ldr x0, [x9]
    eor x0, x0, x8
    eor x0, x0, x1
    ret
.size asmx_data_a64_external, .-asmx_data_a64_external

.section .rodata
.p2align 3
.Lvalue:
    .xword 0x8000000012345678
.Lfloat:
    .xword 0x400c000000000000
.section .note.GNU-stack,"",%progbits
