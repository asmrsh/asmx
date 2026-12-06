.text
.set noreorder
.globl asmx_reloc64
.type asmx_reloc64,@function
asmx_reloc64:
    move $2, $0
    jr $31
    nop
.size asmx_reloc64, .-asmx_reloc64

.data
.p2align 3
.globl asmx_reloc_data
.type asmx_reloc_data,@object
asmx_reloc_data:
    .byte 19, 23, 29, 31, 37, 41, 43, 47
.size asmx_reloc_data, .-asmx_reloc_data

.globl asmx_reloc_pointer
.type asmx_reloc_pointer,@object
asmx_reloc_pointer:
    .dword asmx_reloc_data+4
.size asmx_reloc_pointer, .-asmx_reloc_pointer
