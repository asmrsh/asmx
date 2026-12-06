    .file	"<stdin>"
    .text
    .globl	asmx_lower_x86_division         # -- Begin function asmx_lower_x86_division
    .p2align	1
    .type	asmx_lower_x86_division,@function
asmx_lower_x86_division:                # @asmx_lower_x86_division
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r9, %r15, 72(%r15)
    .cfi_offset %r9, -88
    .cfi_offset %r10, -80
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lrvg	%r0, 0(%r4)
    lgr	%r13, %r3
    lgr	%r12, %r2
    cgijlh	%r5, 1, .LBB0_6
# %bb.1:                                # %bb.extend
    lgrl	%r3, x86_division_extend@GOT
    lghi	%r4, 9
    lgr	%r2, %r0
    brasl	%r14, asmx_x86_find@PLT
    ltgr	%r1, %r2
    lghi	%r2, 0
    je	.LBB0_30
# %bb.2:                                # %next.164
    llc	%r0, 8(%r1)
    cije	%r0, 0, .LBB0_16
# %bb.3:                                # %next.164
    cije	%r0, 2, .LBB0_15
# %bb.4:                                # %next.164
    cijlh	%r0, 1, .LBB0_30
# %bb.5:                                # %bb.extend_wide
    lgrl	%r3, x86_division_sign_wide@GOT
    j	.LBB0_29
.LBB0_6:                                # %next.10
    lgr	%r10, %r4
    lgr	%r11, %r5
    lgrl	%r3, x86_division_ops@GOT
    lghi	%r4, 9
    lgr	%r2, %r0
    brasl	%r14, asmx_x86_find@PLT
    ltgr	%r1, %r2
    lghi	%r2, 0
    je	.LBB0_30
# %bb.7:                                # %next.19
    llgc	%r9, 8(%r1)
    la	%r3, 8(%r10)
    cgijlh	%r11, 2, .LBB0_12
# %bb.8:                                # %next.29
    lrvg	%r2, 0(%r3)
    tmll	%r9, 2
    lghi	%r3, 52
    je	.LBB0_10
# %bb.9:                                # %next.29
    lghi	%r3, 56
.LBB0_10:                               # %next.29
    brasl	%r14, asmx_x86_register@PLT
    ltgr	%r5, %r2
    lghi	%r2, 0
    je	.LBB0_30
# %bb.11:                               # %next.40
    lgrl	%r3, x86_division_operand@GOT
    lgr	%r2, %r12
    j	.LBB0_19
.LBB0_12:                               # %bb.memory
    aghi	%r11, -1
    lgr	%r2, %r12
    lgr	%r4, %r11
    lgr	%r5, %r13
    brasl	%r14, asmx_x86_address@PLT
    ltgr	%r0, %r2
    lghi	%r2, 0
    je	.LBB0_30
# %bb.13:                               # %next.65
    tmll	%r9, 2
    jne	.LBB0_17
# %bb.14:
    lgrl	%r5, x86_division_width_word@GOT
    j	.LBB0_18
.LBB0_15:                               # %bb.extend_accumulator
    lgrl	%r3, x86_division_sign_accumulator@GOT
    j	.LBB0_29
.LBB0_16:
    lgrl	%r3, x86_division_sign_word@GOT
    j	.LBB0_29
.LBB0_17:                               # %next.65
    lgrl	%r5, x86_division_width_wide@GOT
.LBB0_18:                               # %next.65
    lgrl	%r3, x86_division_memory@GOT
    lgr	%r2, %r0
.LBB0_19:                               # %bb.divide
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r9, 2
    mvi	40(%r6), 0
    jne	.LBB0_22
# %bb.20:                               # %next.85
    lgrl	%r3, x86_division_word_input@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r9, 1
    jne	.LBB0_26
# %bb.21:
    lgrl	%r3, x86_division_word_unsigned@GOT
    j	.LBB0_27
.LBB0_22:                               # %bb.wide_input
    lgrl	%r3, x86_division_wide_input@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    tmll	%r9, 1
    je	.LBB0_24
# %bb.23:                               # %next.120
    lgrl	%r3, x86_division_wide_absolute@GOT
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
.LBB0_24:                               # %bb.wide_loop
    lg	%r0, 144(%r6)
    lgrl	%r3, x86_division_wide_loop@GOT
    lghi	%r5, 0
    stg	%r0, 0(%r13)
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, x86_division_wide_write@GOT
    tmll	%r9, 1
    lgr	%r12, %r2
    je	.LBB0_29
# %bb.25:                               # %next.145
    lgrl	%r0, x86_division_wide_signed@GOT
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r12, %r3
    lgr	%r3, %r0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgr	%r3, %r12
    j	.LBB0_28
.LBB0_26:                               # %next.85
    lgrl	%r3, x86_division_word_signed@GOT
.LBB0_27:                               # %next.85
    lghi	%r5, 0
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lgrl	%r3, x86_division_word_write@GOT
.LBB0_28:                               # %bb.result
    lgr	%r12, %r2
.LBB0_29:                               # %bb.result
    lghi	%r5, 0
    lgr	%r2, %r12
    lgr	%r4, %r13
    brasl	%r14, asmx_render@PLT
    lghi	%r2, 1
.LBB0_30:                               # %common.ret
    lmg	%r9, %r15, 232(%r15)
    br	%r14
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
