    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_division
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_x86_division
    .p2align	2
    .type	asmx_lower_x86_division,@function
asmx_lower_x86_division:                // @asmx_lower_x86_division
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x25, [sp, #-64]!           // 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w30, -64
    ldr	x8, [x2]
    mov	x19, x1
    subs	x23, x3, #1
    mov	x21, x0
    b.ne	.LBB0_6
// %bb.1:                               // %bb.extend
    adrp	x1, :got:x86_division_extend
    mov	x0, x8
    mov	w2, #9                          // =0x9
    ldr	x1, [x1, :got_lo12:x86_division_extend]
    bl	asmx_x86_find
    cbz	x0, .LBB0_24
// %bb.2:                               // %next.164
    ldrb	w8, [x0, #8]
    cbz	w8, .LBB0_19
// %bb.3:                               // %next.164
    cmp	w8, #2
    b.eq	.LBB0_18
// %bb.4:                               // %next.164
    cmp	w8, #1
    b.ne	.LBB0_20
// %bb.5:                               // %bb.extend_wide
    adrp	x1, :got:x86_division_sign_wide
    ldr	x1, [x1, :got_lo12:x86_division_sign_wide]
    b	.LBB0_23
.LBB0_6:                                // %next.10
    adrp	x1, :got:x86_division_ops
    mov	x22, x2
    mov	x0, x8
    ldr	x1, [x1, :got_lo12:x86_division_ops]
    mov	w2, #9                          // =0x9
    mov	x20, x4
    mov	x24, x3
    bl	asmx_x86_find
    cbz	x0, .LBB0_24
// %bb.7:                               // %next.19
    ldrb	w25, [x0, #8]
    cmp	x24, #2
    b.ne	.LBB0_10
// %bb.8:                               // %next.29
    ldur	x0, [x22, #8]
    tst	x25, #0x2
    mov	w8, #56                         // =0x38
    mov	w9, #52                         // =0x34
    csel	x1, x9, x8, eq
    bl	asmx_x86_register
    cbz	x0, .LBB0_24
// %bb.9:                               // %next.40
    adrp	x1, :got:x86_division_operand
    mov	x3, x0
    mov	x0, x21
    ldr	x1, [x1, :got_lo12:x86_division_operand]
    b	.LBB0_12
.LBB0_10:                               // %bb.memory
    add	x1, x22, #8
    mov	x0, x21
    mov	x2, x23
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB0_24
// %bb.11:                              // %next.65
    adrp	x8, :got:x86_division_width_wide
    adrp	x9, :got:x86_division_width_word
    adrp	x1, :got:x86_division_memory
    ldr	x8, [x8, :got_lo12:x86_division_width_wide]
    ldr	x9, [x9, :got_lo12:x86_division_width_word]
    tst	x25, #0x2
    ldr	x1, [x1, :got_lo12:x86_division_memory]
    csel	x3, x9, x8, eq
.LBB0_12:                               // %bb.divide
    mov	x2, x19
    bl	asmx_render
    strb	wzr, [x20, #40]
    tbnz	w25, #1, .LBB0_14
// %bb.13:                              // %next.85
    adrp	x1, :got:x86_division_word_input
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:x86_division_word_input]
    bl	asmx_render
    adrp	x8, :got:x86_division_word_signed
    adrp	x9, :got:x86_division_word_unsigned
    tst	x25, #0x1
    ldr	x8, [x8, :got_lo12:x86_division_word_signed]
    ldr	x9, [x9, :got_lo12:x86_division_word_unsigned]
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:x86_division_word_write
    ldr	x1, [x1, :got_lo12:x86_division_word_write]
    b	.LBB0_22
.LBB0_14:                               // %bb.wide_input
    adrp	x1, :got:x86_division_wide_input
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:x86_division_wide_input]
    bl	asmx_render
    tbz	w25, #0, .LBB0_16
// %bb.15:                              // %next.120
    adrp	x1, :got:x86_division_wide_absolute
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:x86_division_wide_absolute]
    bl	asmx_render
.LBB0_16:                               // %bb.wide_loop
    add	x8, x20, #144
    adrp	x9, .LCPI0_0
    adrp	x10, .LCPI0_1
    ld1r	{ v0.2d }, [x8]
    adrp	x8, .LCPI0_2
    ldr	q1, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_3
    ldr	q2, [x10, :lo12:.LCPI0_1]
    ldr	q3, [x8, :lo12:.LCPI0_2]
    ldr	q4, [x9, :lo12:.LCPI0_3]
    adrp	x1, :got:x86_division_wide_loop
    mov	x2, x19
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    ldr	x1, [x1, :got_lo12:x86_division_wide_loop]
    bl	asmx_render
    mov	x21, x0
    tbnz	w25, #0, .LBB0_21
// %bb.17:
    adrp	x1, :got:x86_division_wide_write
    ldr	x1, [x1, :got_lo12:x86_division_wide_write]
    b	.LBB0_23
.LBB0_18:                               // %bb.extend_accumulator
    adrp	x1, :got:x86_division_sign_accumulator
    ldr	x1, [x1, :got_lo12:x86_division_sign_accumulator]
    b	.LBB0_23
.LBB0_19:
    adrp	x1, :got:x86_division_sign_word
    ldr	x1, [x1, :got_lo12:x86_division_sign_word]
    b	.LBB0_23
.LBB0_20:
    mov	x0, xzr
    b	.LBB0_24
.LBB0_21:                               // %next.145
    adrp	x1, :got:x86_division_wide_signed
    mov	x0, x21
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:x86_division_wide_signed]
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, :got:x86_division_wide_write
    ldr	x1, [x1, :got_lo12:x86_division_wide_write]
.LBB0_22:                               // %bb.result
    mov	x21, x0
.LBB0_23:                               // %bb.result
    mov	x0, x21
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	w0, #1                          // =0x1
.LBB0_24:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_lower_x86_division, .Lfunc_end0-asmx_lower_x86_division
    .cfi_endproc
                                        // -- End function
    .type	x86_division_ops,@object        // @x86_division_ops
    .section	.rodata,"a",@progbits
    .globl	x86_division_ops
x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"
    .size	x86_division_ops, 37

    .type	x86_division_extend,@object     // @x86_division_extend
    .globl	x86_division_extend
x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"
    .size	x86_division_extend, 55

    .type	x86_division_sign_word,@object  // @x86_division_sign_word
    .globl	x86_division_sign_word
x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"
    .size	x86_division_sign_word, 25

    .type	x86_division_sign_wide,@object  // @x86_division_sign_wide
    .globl	x86_division_sign_wide
x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"
    .size	x86_division_sign_wide, 23

    .type	x86_division_sign_accumulator,@object // @x86_division_sign_accumulator
    .globl	x86_division_sign_accumulator
x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"
    .size	x86_division_sign_accumulator, 21

    .type	x86_division_operand,@object    // @x86_division_operand
    .globl	x86_division_operand
x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"
    .size	x86_division_operand, 26

    .type	x86_division_memory,@object     // @x86_division_memory
    .globl	x86_division_memory
x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"
    .size	x86_division_memory, 33

    .type	x86_division_width_word,@object // @x86_division_width_word
    .globl	x86_division_width_word
x86_division_width_word:
    .asciz	"32"
    .size	x86_division_width_word, 3

    .type	x86_division_width_wide,@object // @x86_division_width_wide
    .globl	x86_division_width_wide
x86_division_width_wide:
    .asciz	"64"
    .size	x86_division_width_wide, 3

    .type	x86_division_word_input,@object // @x86_division_word_input
    .globl	x86_division_word_input
x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"
    .size	x86_division_word_input, 111

    .type	x86_division_word_unsigned,@object // @x86_division_word_unsigned
    .globl	x86_division_word_unsigned
x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_unsigned, 300

    .type	x86_division_word_signed,@object // @x86_division_word_signed
    .globl	x86_division_word_signed
x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"
    .size	x86_division_word_signed, 413

    .type	x86_division_word_write,@object // @x86_division_word_write
    .globl	x86_division_word_write
x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"
    .size	x86_division_word_write, 57

    .type	x86_division_wide_input,@object // @x86_division_wide_input
    .globl	x86_division_wide_input
x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"
    .size	x86_division_wide_input, 54

    .type	x86_division_wide_absolute,@object // @x86_division_wide_absolute
    .globl	x86_division_wide_absolute
x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"
    .size	x86_division_wide_absolute, 689

    .type	x86_division_wide_loop,@object  // @x86_division_wide_loop
    .globl	x86_division_wide_loop
x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"
    .size	x86_division_wide_loop, 794

    .type	x86_division_wide_signed,@object // @x86_division_wide_signed
    .globl	x86_division_wide_signed
x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"
    .size	x86_division_wide_signed, 466

    .type	x86_division_wide_write,@object // @x86_division_wide_write
    .globl	x86_division_wide_write
x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"
    .size	x86_division_wide_write, 53

    .section	".note.GNU-stack","",@progbits
