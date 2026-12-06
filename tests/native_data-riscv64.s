.text
.globl asmx_data_rv
.type asmx_data_rv,@function
asmx_data_rv:
    lla a1, .Lvalue
    ld a1, 0(a1)
    add a0, a0, a1
    ret
.size asmx_data_rv, .-asmx_data_rv
.globl asmx_data_rv_external
.type asmx_data_rv_external,@function
asmx_data_rv_external:
.Lpcrel_hi0:
    auipc a0, %got_pcrel_hi(asmx_external_counter)
.Lpcrel_hi1:
    auipc a1, %pcrel_hi(.Lvalue)
    ld a0, %pcrel_lo(.Lpcrel_hi0)(a0)
    ld a1, %pcrel_lo(.Lpcrel_hi1)(a1)
    ld a0, 0(a0)
    xor a0, a0, a1
    ret
.size asmx_data_rv_external, .-asmx_data_rv_external
.globl asmx_data_rv_absolute
.type asmx_data_rv_absolute,@function
asmx_data_rv_absolute:
    lui a0, %hi(.Lvalue)
    ld a0, %lo(.Lvalue)(a0)
    ret
.size asmx_data_rv_absolute, .-asmx_data_rv_absolute

.section .rodata
.p2align 3
.Lvalue:
    .dword 0x8000000012345678
.section .note.GNU-stack,"",@progbits
