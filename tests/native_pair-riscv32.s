.text
.globl asmx_rv32_pair_add
.type asmx_rv32_pair_add,@function
asmx_rv32_pair_add:
    mv a4, a0
    add a0, a0, a2
    sltu a4, a0, a4
    add a1, a1, a3
    add a1, a1, a4
    ret
.size asmx_rv32_pair_add, .-asmx_rv32_pair_add

.globl asmx_rv32_pair_middle
.type asmx_rv32_pair_middle,@function
asmx_rv32_pair_middle:
    mv a0, a1
    mv a1, a2
    ret
.size asmx_rv32_pair_middle, .-asmx_rv32_pair_middle

.globl asmx_rv32_memory_change
.type asmx_rv32_memory_change,@function
asmx_rv32_memory_change:
    addi a0, a0, 4
    sw a1, 4(a0)
    lw a0, 4(a0)
    ret
.size asmx_rv32_memory_change, .-asmx_rv32_memory_change
