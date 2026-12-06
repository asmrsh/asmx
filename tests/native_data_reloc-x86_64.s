.text
.globl asmx_reloc_probe
.type asmx_reloc_probe,@function
asmx_reloc_probe:
    movq asmx_reloc_middle(%rip), %rax
    ret
.size asmx_reloc_probe, .-asmx_reloc_probe

.data
.p2align 3
.globl asmx_reloc_vector
.type asmx_reloc_vector,@object
asmx_reloc_vector:
    .quad 3, 5, 7
.size asmx_reloc_vector, .-asmx_reloc_vector

.section .rodata
.p2align 3
.Lreloc_values:
    .quad 11, 13, 17

.section .data.rel.ro,"aw",@progbits
.p2align 3
.byte 0x45
.p2align 3
.globl asmx_reloc_middle
asmx_reloc_middle:
    .quad asmx_reloc_vector+8
.globl asmx_reloc_external
asmx_reloc_external:
    .quad asmx_external_counter
.globl asmx_reloc_function
asmx_reloc_function:
    .quad asmx_reloc_probe
.globl asmx_reloc_constant
asmx_reloc_constant:
    .quad .Lreloc_values+16
.globl asmx_reloc_tail
asmx_reloc_tail:
    .byte 0xa5
.section .note.GNU-stack,"",@progbits
