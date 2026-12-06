    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_lower_x86_division;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_lower_x86_division:                // @asmx_lower_x86_division
.seh_proc asmx_lower_x86_division
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 48
    .seh_endprologue
    ldr	x8, [x2]
    mov	x19, x1
    subs	x23, x3, #1
    mov	x21, x0
    b.ne	.LBB0_6
// %bb.1:                               // %bb.extend
    adrp	x1, x86_division_extend
    add	x1, x1, :lo12:x86_division_extend
    mov	x0, x8
    mov	w2, #9                          // =0x9
    bl	asmx_x86_find
    cbz	x0, .LBB0_22
// %bb.2:                               // %next.164
    ldrb	w8, [x0, #8]
    cbz	w8, .LBB0_20
// %bb.3:                               // %next.164
    cmp	w8, #2
    b.eq	.LBB0_19
// %bb.4:                               // %next.164
    cmp	w8, #1
    b.ne	.LBB0_23
// %bb.5:                               // %bb.extend_wide
    adrp	x1, x86_division_sign_wide
    add	x1, x1, :lo12:x86_division_sign_wide
    b	.LBB0_21
.LBB0_6:                                // %next.10
    mov	x22, x2
    adrp	x1, x86_division_ops
    add	x1, x1, :lo12:x86_division_ops
    mov	x0, x8
    mov	w2, #9                          // =0x9
    mov	x20, x4
    mov	x24, x3
    bl	asmx_x86_find
    cbz	x0, .LBB0_22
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
    cbz	x0, .LBB0_22
// %bb.9:                               // %next.40
    mov	x3, x0
    adrp	x1, x86_division_operand
    add	x1, x1, :lo12:x86_division_operand
    mov	x0, x21
    b	.LBB0_12
.LBB0_10:                               // %bb.memory
    add	x1, x22, #8
    mov	x0, x21
    mov	x2, x23
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB0_22
// %bb.11:                              // %next.65
    adrp	x8, x86_division_width_wide
    add	x8, x8, :lo12:x86_division_width_wide
    tst	x25, #0x2
    adrp	x9, x86_division_width_word
    add	x9, x9, :lo12:x86_division_width_word
    adrp	x1, x86_division_memory
    add	x1, x1, :lo12:x86_division_memory
    csel	x3, x9, x8, eq
.LBB0_12:                               // %bb.divide
    mov	x2, x19
    bl	asmx_render
    strb	wzr, [x20, #40]
    tbnz	w25, #1, .LBB0_14
// %bb.13:                              // %next.85
    adrp	x1, x86_division_word_input
    add	x1, x1, :lo12:x86_division_word_input
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, x86_division_word_signed
    add	x8, x8, :lo12:x86_division_word_signed
    tst	x25, #0x1
    adrp	x9, x86_division_word_unsigned
    add	x9, x9, :lo12:x86_division_word_unsigned
    mov	x2, x19
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    mov	x21, x0
    adrp	x1, x86_division_word_write
    add	x1, x1, :lo12:x86_division_word_write
    b	.LBB0_21
.LBB0_14:                               // %bb.wide_input
    adrp	x1, x86_division_wide_input
    add	x1, x1, :lo12:x86_division_wide_input
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    tbz	w25, #0, .LBB0_16
// %bb.15:                              // %next.120
    adrp	x1, x86_division_wide_absolute
    add	x1, x1, :lo12:x86_division_wide_absolute
    mov	x2, x19
    mov	x3, xzr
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
    adrp	x1, x86_division_wide_loop
    add	x1, x1, :lo12:x86_division_wide_loop
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x19
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    bl	asmx_render
    mov	x21, x0
    tbz	w25, #0, .LBB0_18
// %bb.17:                              // %next.145
    adrp	x1, x86_division_wide_signed
    add	x1, x1, :lo12:x86_division_wide_signed
    mov	x0, x21
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x21, x0
.LBB0_18:                               // %bb.result
    adrp	x1, x86_division_wide_write
    add	x1, x1, :lo12:x86_division_wide_write
    b	.LBB0_21
.LBB0_19:                               // %bb.extend_accumulator
    adrp	x1, x86_division_sign_accumulator
    add	x1, x1, :lo12:x86_division_sign_accumulator
    b	.LBB0_21
.LBB0_20:
    adrp	x1, x86_division_sign_word
    add	x1, x1, :lo12:x86_division_sign_word
.LBB0_21:                               // %bb.result
    mov	x0, x21
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	w0, #1                          // =0x1
.LBB0_22:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
.LBB0_23:
    mov	x0, xzr
    b	.LBB0_22
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	x86_division_ops                // @x86_division_ops
x86_division_ops:
    .asciz	"divl\000\000\000\000\000divq\000\000\000\000\002idivl\000\000\000\001idivq\000\000\000\003"

    .globl	x86_division_extend             // @x86_division_extend
x86_division_extend:
    .asciz	"cltd\000\000\000\000\000cdq\000\000\000\000\000\000cqto\000\000\000\000\001cqo\000\000\000\000\000\001cltq\000\000\000\000\002cdqe\000\000\000\000\002"

    .globl	x86_division_sign_word          // @x86_division_sign_word
x86_division_sign_word:
    .asciz	"    ashr32 rdx, rax, 31\n"

    .globl	x86_division_sign_wide          // @x86_division_sign_wide
x86_division_sign_wide:
    .asciz	"    ashr rdx, rax, 63\n"

    .globl	x86_division_sign_accumulator   // @x86_division_sign_accumulator
x86_division_sign_accumulator:
    .asciz	"    mov32s rax, rax\n"

    .globl	x86_division_operand            // @x86_division_operand
x86_division_operand:
    .asciz	"    mov __asmx_div_d, #s\n"

    .globl	x86_division_memory             // @x86_division_memory
x86_division_memory:
    .asciz	"    load#s __asmx_div_d, #c, #d\n"

    .globl	x86_division_width_word         // @x86_division_width_word
x86_division_width_word:
    .asciz	"32"

    .globl	x86_division_width_wide         // @x86_division_width_wide
x86_division_width_wide:
    .asciz	"64"

    .globl	x86_division_word_input         // @x86_division_word_input
x86_division_word_input:
    .asciz	"    mov32 __asmx_div_lo, rax\n    shl __asmx_div_hi, rdx, 32\n    or __asmx_div_n, __asmx_div_hi, __asmx_div_lo\n"

    .globl	x86_division_word_unsigned      // @x86_division_word_unsigned
x86_division_word_unsigned:
    .asciz	"    mov32 __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    udiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    ugt __asmx_div_error, __asmx_div_q, 0xffffffff\n    .asmx_trap_if __asmx_div_error\n    urem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	x86_division_word_signed        // @x86_division_word_signed
x86_division_word_signed:
    .asciz	"    mov32s __asmx_div_d, __asmx_div_d\n    eq __asmx_div_error, __asmx_div_d, 0\n    .asmx_trap_if __asmx_div_error\n    sdiv __asmx_div_q, __asmx_div_n, __asmx_div_d\n    slt __asmx_div_below, __asmx_div_q, -2147483648\n    sgt __asmx_div_above, __asmx_div_q, 2147483647\n    or __asmx_div_error, __asmx_div_below, __asmx_div_above\n    .asmx_trap_if __asmx_div_error\n    srem __asmx_div_r, __asmx_div_n, __asmx_div_d\n"

    .globl	x86_division_word_write         // @x86_division_word_write
x86_division_word_write:
    .asciz	"    mov32 rax, __asmx_div_q\n    mov32 rdx, __asmx_div_r\n"

    .globl	x86_division_wide_input         // @x86_division_wide_input
x86_division_wide_input:
    .asciz	"    mov __asmx_div_lo, rax\n    mov __asmx_div_r, rdx\n"

    .globl	x86_division_wide_absolute      // @x86_division_wide_absolute
x86_division_wide_absolute:
    .asciz	"    slt __asmx_div_negative_n, __asmx_div_r, 0\n    slt __asmx_div_negative_d, __asmx_div_d, 0\n    xor __asmx_div_negative_q, __asmx_div_negative_n, __asmx_div_negative_d\n    sub __asmx_div_reversed_d, 0, __asmx_div_d\n    select __asmx_div_d, __asmx_div_negative_d, __asmx_div_reversed_d, __asmx_div_d\n    sub __asmx_div_reversed_lo, 0, __asmx_div_lo\n    xor __asmx_div_reversed_hi, __asmx_div_r, -1\n    eq __asmx_div_borrow, __asmx_div_lo, 0\n    add __asmx_div_reversed_hi, __asmx_div_reversed_hi, __asmx_div_borrow\n    select __asmx_div_lo, __asmx_div_negative_n, __asmx_div_reversed_lo, __asmx_div_lo\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_reversed_hi, __asmx_div_r\n"

    .globl	x86_division_wide_loop          // @x86_division_wide_loop
x86_division_wide_loop:
    .asciz	"    uge __asmx_div_error, __asmx_div_r, __asmx_div_d\n    .asmx_trap_if __asmx_div_error\n    mov __asmx_div_q, 0\n    mov __asmx_div_i, 64\nasmx_div_loop_#0:\n    sub __asmx_div_i, __asmx_div_i, 1\n    lshr __asmx_div_bit, __asmx_div_lo, __asmx_div_i\n    and __asmx_div_bit, __asmx_div_bit, 1\n    lshr __asmx_div_top, __asmx_div_r, 63\n    shl __asmx_div_r, __asmx_div_r, 1\n    or __asmx_div_r, __asmx_div_r, __asmx_div_bit\n    uge __asmx_div_covered, __asmx_div_r, __asmx_div_d\n    or __asmx_div_take, __asmx_div_top, __asmx_div_covered\n    sub __asmx_div_candidate, __asmx_div_r, __asmx_div_d\n    select __asmx_div_r, __asmx_div_take, __asmx_div_candidate, __asmx_div_r\n    shl __asmx_div_q, __asmx_div_q, 1\n    or __asmx_div_q, __asmx_div_q, __asmx_div_take\n    br __asmx_div_i, asmx_div_loop_#0\n"

    .globl	x86_division_wide_signed        // @x86_division_wide_signed
x86_division_wide_signed:
    .asciz	"    select __asmx_div_limit, __asmx_div_negative_q, 0x8000000000000000, 0x7fffffffffffffff\n    ugt __asmx_div_error, __asmx_div_q, __asmx_div_limit\n    .asmx_trap_if __asmx_div_error\n    sub __asmx_div_negative_result, 0, __asmx_div_q\n    select __asmx_div_q, __asmx_div_negative_q, __asmx_div_negative_result, __asmx_div_q\n    sub __asmx_div_negative_result, 0, __asmx_div_r\n    select __asmx_div_r, __asmx_div_negative_n, __asmx_div_negative_result, __asmx_div_r\n"

    .globl	x86_division_wide_write         // @x86_division_wide_write
x86_division_wide_write:
    .asciz	"    mov rax, __asmx_div_q\n    mov rdx, __asmx_div_r\n"

