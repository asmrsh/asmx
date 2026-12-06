    .attribute	4, 16
    .attribute	5, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0"
    .file	"<stdin>"
    .text
    .globl	asmx_lower_x86_division         # -- Begin function asmx_lower_x86_division
    .p2align	1
    .type	asmx_lower_x86_division,@function
asmx_lower_x86_division:                # @asmx_lower_x86_division
    .cfi_startproc
# %bb.0:                                # %entry
    addi	sp, sp, -64
    .cfi_def_cfa_offset 64
    sd	ra, 56(sp)                      # 8-byte Folded Spill
    sd	s0, 48(sp)                      # 8-byte Folded Spill
    sd	s1, 40(sp)                      # 8-byte Folded Spill
    sd	s2, 32(sp)                      # 8-byte Folded Spill
    sd	s3, 24(sp)                      # 8-byte Folded Spill
    sd	s4, 16(sp)                      # 8-byte Folded Spill
    sd	s5, 8(sp)                       # 8-byte Folded Spill
    sd	s6, 0(sp)                       # 8-byte Folded Spill
    .cfi_offset ra, -8
    .cfi_offset s0, -16
    .cfi_offset s1, -24
    .cfi_offset s2, -32
    .cfi_offset s3, -40
    .cfi_offset s4, -48
    .cfi_offset s5, -56
    .cfi_offset s6, -64
    mv	s1, a4
    mv	s3, a3
    mv	s4, a2
    mv	s0, a1
    mv	s2, a0
    lbu	a0, 1(a2)
    lbu	a1, 0(a2)
    lbu	a2, 2(a2)
    lbu	a3, 3(s4)
    slli	a0, a0, 8
    lbu	a4, 5(s4)
    lbu	a5, 6(s4)
    lbu	a6, 7(s4)
    lbu	a7, 4(s4)
    or	a0, a0, a1
    slli	a2, a2, 16
    slli	a3, a3, 24
    or	a2, a2, a3
    slli	a4, a4, 8
    slli	a5, a5, 16
    slli	a6, a6, 24
    or	a1, a4, a7
    or	a3, a6, a5
    or	a0, a0, a2
    or	a1, a1, a3
    slli	a1, a1, 32
    li	a2, 1
    or	a0, a0, a1
    bne	s3, a2, .LBB0_6
# %bb.1:                                # %bb.extend
.Lpcrel_hi14:
    auipc	a1, %got_pcrel_hi(x86_division_extend)
    ld	a1, %pcrel_lo(.Lpcrel_hi14)(a1)
    li	a2, 9
    call	asmx_x86_find
    beqz	a0, .LBB0_31
# %bb.2:                                # %next.164
    lbu	a0, 8(a0)
    beqz	a0, .LBB0_14
# %bb.3:                                # %next.164
    li	a1, 2
    beq	a0, a1, .LBB0_13
# %bb.4:                                # %next.164
    li	a1, 1
    bne	a0, a1, .LBB0_17
# %bb.5:                                # %bb.extend_wide
.Lpcrel_hi16:
    auipc	a0, %got_pcrel_hi(x86_division_sign_wide)
    ld	a1, %pcrel_lo(.Lpcrel_hi16)(a0)
    j	.LBB0_30
.LBB0_6:                                # %next.10
.Lpcrel_hi0:
    auipc	a1, %got_pcrel_hi(x86_division_ops)
    ld	a1, %pcrel_lo(.Lpcrel_hi0)(a1)
    li	a2, 9
    call	asmx_x86_find
    beqz	a0, .LBB0_31
# %bb.7:                                # %next.19
    lbu	s5, 8(a0)
    li	a0, 2
    andi	s6, s5, 2
    addi	a1, s4, 8
    bne	s3, a0, .LBB0_10
# %bb.8:                                # %next.29
    lbu	a0, 1(a1)
    lbu	a2, 0(a1)
    lbu	a3, 5(a1)
    lbu	a4, 6(a1)
    lbu	a5, 7(a1)
    lbu	a6, 4(a1)
    lbu	a7, 2(a1)
    lbu	a1, 3(a1)
    slli	a0, a0, 8
    or	a0, a0, a2
    slli	a3, a3, 8
    slli	a4, a4, 16
    slli	a5, a5, 24
    or	a2, a3, a6
    or	a4, a4, a5
    slli	a7, a7, 16
    slli	a1, a1, 24
    or	a1, a1, a7
    or	a2, a2, a4
    or	a0, a0, a1
    slli	a2, a2, 32
    or	a0, a0, a2
    beqz	s6, .LBB0_15
# %bb.9:                                # %next.29
    li	a1, 56
    call	asmx_x86_register
    bnez	a0, .LBB0_16
    j	.LBB0_31
.LBB0_10:                               # %bb.memory
    addi	a2, s3, -1
    mv	a0, s2
    mv	a3, s0
    call	asmx_x86_address
    beqz	a0, .LBB0_31
# %bb.11:                               # %next.65
    beqz	s6, .LBB0_18
# %bb.12:                               # %next.65
.Lpcrel_hi3:
    auipc	a1, %got_pcrel_hi(x86_division_width_wide)
    ld	a3, %pcrel_lo(.Lpcrel_hi3)(a1)
    j	.LBB0_19
.LBB0_13:                               # %bb.extend_accumulator
.Lpcrel_hi17:
    auipc	a0, %got_pcrel_hi(x86_division_sign_accumulator)
    ld	a1, %pcrel_lo(.Lpcrel_hi17)(a0)
    j	.LBB0_30
.LBB0_14:
.Lpcrel_hi15:
    auipc	a0, %got_pcrel_hi(x86_division_sign_word)
    ld	a1, %pcrel_lo(.Lpcrel_hi15)(a0)
    j	.LBB0_30
.LBB0_15:
    li	a1, 52
    call	asmx_x86_register
    beqz	a0, .LBB0_31
.LBB0_16:                               # %next.40
    mv	a3, a0
.Lpcrel_hi1:
    auipc	a0, %got_pcrel_hi(x86_division_operand)
    ld	a1, %pcrel_lo(.Lpcrel_hi1)(a0)
    mv	a0, s2
    j	.LBB0_20
.LBB0_17:
    li	a0, 0
    j	.LBB0_31
.LBB0_18:
.Lpcrel_hi2:
    auipc	a1, %got_pcrel_hi(x86_division_width_word)
    ld	a3, %pcrel_lo(.Lpcrel_hi2)(a1)
.LBB0_19:                               # %next.65
.Lpcrel_hi4:
    auipc	a1, %got_pcrel_hi(x86_division_memory)
    ld	a1, %pcrel_lo(.Lpcrel_hi4)(a1)
.LBB0_20:                               # %bb.divide
    mv	a2, s0
    call	asmx_render
    andi	s3, s5, 1
    sb	zero, 40(s1)
    bnez	s6, .LBB0_23
# %bb.21:                               # %next.85
.Lpcrel_hi5:
    auipc	a1, %got_pcrel_hi(x86_division_word_input)
    ld	a1, %pcrel_lo(.Lpcrel_hi5)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    beqz	s3, .LBB0_27
# %bb.22:                               # %next.85
.Lpcrel_hi7:
    auipc	a1, %got_pcrel_hi(x86_division_word_signed)
    ld	a1, %pcrel_lo(.Lpcrel_hi7)(a1)
    j	.LBB0_28
.LBB0_23:                               # %bb.wide_input
.Lpcrel_hi9:
    auipc	a1, %got_pcrel_hi(x86_division_wide_input)
    ld	a1, %pcrel_lo(.Lpcrel_hi9)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    beqz	s3, .LBB0_25
# %bb.24:                               # %next.120
.Lpcrel_hi10:
    auipc	a1, %got_pcrel_hi(x86_division_wide_absolute)
    ld	a1, %pcrel_lo(.Lpcrel_hi10)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.LBB0_25:                               # %bb.wide_loop
    lbu	a1, 148(s1)
    lbu	a2, 149(s1)
    lbu	a3, 150(s1)
    lbu	a4, 151(s1)
    lbu	a5, 144(s1)
    lbu	a6, 145(s1)
    lbu	a7, 146(s1)
    lbu	t0, 147(s1)
    sb	a1, 4(s0)
    sb	a2, 5(s0)
    sb	a3, 6(s0)
    sb	a4, 7(s0)
    sb	a5, 0(s0)
    sb	a6, 1(s0)
    sb	a7, 2(s0)
    sb	t0, 3(s0)
.Lpcrel_hi11:
    auipc	a1, %got_pcrel_hi(x86_division_wide_loop)
    ld	a1, %pcrel_lo(.Lpcrel_hi11)(a1)
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi12:
    auipc	a1, %got_pcrel_hi(x86_division_wide_write)
    ld	a1, %pcrel_lo(.Lpcrel_hi12)(a1)
    mv	s2, a0
    beqz	s3, .LBB0_30
# %bb.26:                               # %next.145
.Lpcrel_hi13:
    auipc	a0, %got_pcrel_hi(x86_division_wide_signed)
    ld	a2, %pcrel_lo(.Lpcrel_hi13)(a0)
    mv	a0, s2
    mv	s1, a1
    mv	a1, a2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    mv	a1, s1
    j	.LBB0_29
.LBB0_27:
.Lpcrel_hi6:
    auipc	a1, %got_pcrel_hi(x86_division_word_unsigned)
    ld	a1, %pcrel_lo(.Lpcrel_hi6)(a1)
.LBB0_28:                               # %next.85
    mv	a2, s0
    li	a3, 0
    call	asmx_render
.Lpcrel_hi8:
    auipc	a1, %got_pcrel_hi(x86_division_word_write)
    ld	a1, %pcrel_lo(.Lpcrel_hi8)(a1)
.LBB0_29:                               # %bb.result
    mv	s2, a0
.LBB0_30:                               # %bb.result
    mv	a0, s2
    mv	a2, s0
    li	a3, 0
    call	asmx_render
    li	a0, 1
.LBB0_31:                               # %common.ret
    ld	ra, 56(sp)                      # 8-byte Folded Reload
    ld	s0, 48(sp)                      # 8-byte Folded Reload
    ld	s1, 40(sp)                      # 8-byte Folded Reload
    ld	s2, 32(sp)                      # 8-byte Folded Reload
    ld	s3, 24(sp)                      # 8-byte Folded Reload
    ld	s4, 16(sp)                      # 8-byte Folded Reload
    ld	s5, 8(sp)                       # 8-byte Folded Reload
    ld	s6, 0(sp)                       # 8-byte Folded Reload
    .cfi_restore ra
    .cfi_restore s0
    .cfi_restore s1
    .cfi_restore s2
    .cfi_restore s3
    .cfi_restore s4
    .cfi_restore s5
    .cfi_restore s6
    addi	sp, sp, 64
    .cfi_def_cfa_offset 0
    ret
.Lfunc_end0:
    .size	asmx_lower_x86_division, .Lfunc_end0-asmx_lower_x86_division
    .cfi_endproc
                                        # -- End function
    .type	x86_division_ops,@object        # @x86_division_ops
    .section	.rodata,"a",@progbits
    .globl	x86_division_ops
x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"
    .size	x86_division_ops, 37

    .type	x86_division_extend,@object     # @x86_division_extend
    .globl	x86_division_extend
x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"
    .size	x86_division_extend, 55

    .type	x86_division_sign_word,@object  # @x86_division_sign_word
    .globl	x86_division_sign_word
x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"
    .size	x86_division_sign_word, 25

    .type	x86_division_sign_wide,@object  # @x86_division_sign_wide
    .globl	x86_division_sign_wide
x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"
    .size	x86_division_sign_wide, 23

    .type	x86_division_sign_accumulator,@object # @x86_division_sign_accumulator
    .globl	x86_division_sign_accumulator
x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"
    .size	x86_division_sign_accumulator, 21

    .type	x86_division_operand,@object    # @x86_division_operand
    .globl	x86_division_operand
x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"
    .size	x86_division_operand, 26

    .type	x86_division_memory,@object     # @x86_division_memory
    .globl	x86_division_memory
x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"
    .size	x86_division_memory, 33

    .type	x86_division_width_word,@object # @x86_division_width_word
    .globl	x86_division_width_word
x86_division_width_word:
    .asciz	"32"
    .size	x86_division_width_word, 3

    .type	x86_division_width_wide,@object # @x86_division_width_wide
    .globl	x86_division_width_wide
x86_division_width_wide:
    .asciz	"64"
    .size	x86_division_width_wide, 3

    .type	x86_division_word_input,@object # @x86_division_word_input
    .globl	x86_division_word_input
x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"
    .size	x86_division_word_input, 111

    .type	x86_division_word_unsigned,@object # @x86_division_word_unsigned
    .globl	x86_division_word_unsigned
x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_unsigned, 300

    .type	x86_division_word_signed,@object # @x86_division_word_signed
    .globl	x86_division_word_signed
x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_signed, 413

    .type	x86_division_word_write,@object # @x86_division_word_write
    .globl	x86_division_word_write
x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"
    .size	x86_division_word_write, 57

    .type	x86_division_wide_input,@object # @x86_division_wide_input
    .globl	x86_division_wide_input
x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"
    .size	x86_division_wide_input, 54

    .type	x86_division_wide_absolute,@object # @x86_division_wide_absolute
    .globl	x86_division_wide_absolute
x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"
    .size	x86_division_wide_absolute, 689

    .type	x86_division_wide_loop,@object  # @x86_division_wide_loop
    .globl	x86_division_wide_loop
x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"
    .size	x86_division_wide_loop, 794

    .type	x86_division_wide_signed,@object # @x86_division_wide_signed
    .globl	x86_division_wide_signed
x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"
    .size	x86_division_wide_signed, 466

    .type	x86_division_wide_write,@object # @x86_division_wide_write
    .globl	x86_division_wide_write
x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"
    .size	x86_division_wide_write, 53

    .section	".note.GNU-stack","",@progbits
