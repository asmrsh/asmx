.text
.set noreorder
.globl asmx_reloc32
.type asmx_reloc32,@function
asmx_reloc32:
    jr $ra
    move $v0, $zero
.size asmx_reloc32, .-asmx_reloc32

.data
.p2align 2
.globl asmx_reloc_data
.type asmx_reloc_data,@object
asmx_reloc_data:
    .byte 19, 23, 29, 31, 37, 41, 43, 47
.size asmx_reloc_data, .-asmx_reloc_data

.globl asmx_reloc_pointer
.type asmx_reloc_pointer,@object
asmx_reloc_pointer:
    .word asmx_reloc_data+4
.size asmx_reloc_pointer, .-asmx_reloc_pointer
