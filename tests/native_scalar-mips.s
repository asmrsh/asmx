.text
.set noreorder
.globl asmx_mips_scalar
.type asmx_mips_scalar,@function
asmx_mips_scalar:
    slt $t0, $a0, $a1
    beqz $t0, .Lgreater
    nop
    addiu $v0, $a2, -32768
    jr $ra
    nop
.Lgreater:
    nor $v0, $a0, $a1
    sllv $v0, $v0, $a2
    jr $31
    nop
.size asmx_mips_scalar, .-asmx_mips_scalar

.globl asmx_mips_delay
.type asmx_mips_delay,@function
asmx_mips_delay:
    beq $a0, $a1, .Lequal
    addu $a0, $a0, $a2
    jr $ra
    move $v0, $a0
.Lequal:
    jr $ra
    addiu $v0, $a0, 4
.size asmx_mips_delay, .-asmx_mips_delay

.globl asmx_mips_memory
.type asmx_mips_memory,@function
asmx_mips_memory:
    sw $a1, 4($a0)
    lhu $t0, 6($a0)
    sh $t0, 0($a0)
    jr $ra
    lh $v0, 0($a0)
.size asmx_mips_memory, .-asmx_mips_memory

.globl asmx_mips_add
.type asmx_mips_add,@function
asmx_mips_add:
    jr $ra
    add $v0, $a0, $a1
.size asmx_mips_add, .-asmx_mips_add

.globl asmx_mips_sub
.type asmx_mips_sub,@function
asmx_mips_sub:
    jr $ra
    sub $v0, $a0, $a1
.size asmx_mips_sub, .-asmx_mips_sub

.globl asmx_mips_check
.type asmx_mips_check,@function
asmx_mips_check:
    teq $a0, $a1
    jr $ra
    move $v0, $a1
.size asmx_mips_check, .-asmx_mips_check
