    .file	"<stdin>"
    .text
    .globl	integer_lookup                  // -- Begin function integer_lookup
    .p2align	2
    .type	integer_lookup,@function
integer_lookup:                         // @integer_lookup
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cbz	w8, .LBB0_4
// %bb.1:                               // %next.5.preheader
    mov	x19, x0
    mov	x20, x1
.LBB0_2:                                // %next.5
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_5
// %bb.3:                               // %next.12
                                        //   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x19, #17]!
    cbnz	w8, .LBB0_2
.LBB0_4:
    mov	x19, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	integer_lookup, .Lfunc_end0-integer_lookup
    .cfi_endproc
                                        // -- End function
    .globl	integer_comma                   // -- Begin function integer_comma
    .p2align	2
    .type	integer_comma,@function
integer_comma:                          // @integer_comma
// %bb.0:                               // %entry
    ldr	x8, [x1, x0]
    ldrb	w8, [x8]
    cmp	w8, #44
    cset	w0, eq
    ret
.Lfunc_end1:
    .size	integer_comma, .Lfunc_end1-integer_comma
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function arm_integer
.LCPI2_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI2_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI2_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI2_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	arm_integer
    .p2align	2
    .type	arm_integer,@function
arm_integer:                            // @arm_integer
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #160
    str	x30, [sp, #64]                  // 8-byte Spill
    stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 160
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -96
    ldrb	w25, [x4, #16]
    cmp	w25, #8
    cset	w8, lo
    cmp	w25, #5
    cset	w9, ne
    ands	w27, w9, w8
    mov	w8, #8                          // =0x8
    mov	w9, #6                          // =0x6
    csel	x8, x9, x8, ne
    cmp	x3, x8
    b.ne	.LBB2_6
// %bb.1:                               // %next.51
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_6
// %bb.2:                               // %next.57
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_6
// %bb.3:                               // %next.63
    ldr	x8, [x2, #8]
    ldrb	w19, [x8]
    sub	w9, w19, #121
    cmn	w9, #2
    b.lo	.LBB2_6
// %bb.4:                               // %next.76
    cmp	w25, #3
    ccmp	w25, #6, #2, ne
    b.lo	.LBB2_8
// %bb.5:                               // %next.76
    cmp	w19, #119
    b.ne	.LBB2_8
.LBB2_6:
    mov	x0, xzr
.LBB2_7:                                // %common.ret
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldr	x30, [sp, #64]                  // 8-byte Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB2_8:                                // %next.88
    mov	x28, x2
    mov	x23, x0
    mov	x0, x8
    mov	x2, x1
    mov	x1, x19
    mov	x26, x4
    mov	x20, x2
    bl	asmx_arm_register
    cbz	x0, .LBB2_7
// %bb.9:                               // %next.97
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB2_12
// %bb.10:                              // %bb.ignore
    strb	wzr, [x23]
.LBB2_11:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB2_7
.LBB2_12:                               // %next.103
    cmp	w25, #5
    mov	w8, #119                        // =0x77
    mov	x21, x0
    ldr	x0, [x28, #24]
    csel	x22, x8, x19, hi
    mov	x2, x20
    mov	x1, x22
    bl	asmx_arm_register
    cbz	x0, .LBB2_7
// %bb.13:                              // %next.117
    mov	x24, x0
    ldr	x0, [x28, #40]
    mov	x1, x22
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB2_7
// %bb.14:                              // %next.128
    tbz	w27, #0, .LBB2_16
// %bb.15:
    adrp	x22, :got:risc_integer_zero
    ldr	x22, [x22, :got_lo12:risc_integer_zero]
    b	.LBB2_18
.LBB2_16:                               // %next.131
    ldr	x8, [x28, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_6
// %bb.17:                              // %next.137
    ldr	x8, [x28, #56]
    mov	x27, x0
    mov	x1, x19
    mov	x2, x20
    mov	x0, x8
    bl	asmx_arm_register
    mov	x22, x0
    mov	x0, x27
    cbz	x22, .LBB2_6
.LBB2_18:                               // %bb.operands
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    dup	v0.2d, x24
    ldr	q16, [x8, :lo12:.LCPI2_0]
    ldr	q17, [x9, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    dup	v1.2d, x0
    adrp	x9, .LCPI2_3
    ldr	q18, [x8, :lo12:.LCPI2_2]
    ldr	q19, [x9, :lo12:.LCPI2_3]
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v3.2d, v0.2d, v17.2d
    ushl	v4.2d, v0.2d, v18.2d
    cmp	w25, #5
    add	x24, x26, #8
    ushl	v0.2d, v0.2d, v19.2d
    ushl	v5.2d, v1.2d, v16.2d
    ushl	v6.2d, v1.2d, v17.2d
    ushl	v7.2d, v1.2d, v18.2d
    ushl	v1.2d, v1.2d, v19.2d
    uzp1	v2.4s, v3.4s, v2.4s
    stp	q19, q18, [sp]                  // 32-byte Folded Spill
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    stp	q17, q16, [sp, #32]             // 32-byte Folded Spill
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20, #8]
    b.hi	.LBB2_21
// %bb.19:                              // %bb.operands
    cmp	w19, #119
    b.eq	.LBB2_21
// %bb.20:
    mov	x8, x20
    mov	x0, x23
    b	.LBB2_22
.LBB2_21:                               // %next.171
    cmp	w25, #2
    mov	w9, #6                          // =0x6
    adrp	x10, :got:risc_integer_signed_words
    cset	w8, eq
    cmp	w25, #6
    ldr	x10, [x10, :got_lo12:risc_integer_signed_words]
    csel	w9, w25, w9, hi
    mov	x0, x23
    mov	x2, x20
    orr	w8, w9, w8
    adrp	x9, :got:risc_integer_low_words
    mov	x3, xzr
    ldr	x9, [x9, :got_lo12:risc_integer_low_words]
    tst	w8, #0x1
    csel	x1, x9, x10, eq
    bl	asmx_render
    adrp	x9, :got:risc_integer_left
    ldp	q19, q18, [sp]                  // 32-byte Folded Reload
    ldp	q17, q16, [sp, #32]             // 32-byte Folded Reload
    adrp	x10, :got:risc_integer_right
    ldr	x9, [x9, :got_lo12:risc_integer_left]
    ldr	x10, [x10, :got_lo12:risc_integer_right]
    mov	x8, x20
    dup	v0.2d, x9
    dup	v1.2d, x10
    fmov	d4, x9
    ushl	v2.2d, v0.2d, v19.2d
    ushl	v3.2d, v1.2d, v19.2d
    ushl	v0.2d, v0.2d, v18.2d
    ushl	v1.2d, v1.2d, v18.2d
    xtn	v2.2s, v2.2d
    xtn	v3.2s, v3.2d
    xtn	v0.2s, v0.2d
    xtn	v1.2s, v1.2d
    mov	w11, v2.s[1]
    mov	w12, v3.s[1]
    mov	v2.b[1], w11
    mov	v3.b[1], w12
    mov	w11, v0.s[1]
    mov	w12, v1.s[1]
    mov	v2.b[2], v0.b[0]
    mov	v3.b[2], v1.b[0]
    mov	v2.b[3], w11
    mov	v3.b[3], w12
    zip1	v2.2s, v4.2s, v2.2s
    fmov	d4, x10
    zip1	v3.2s, v4.2s, v3.2s
    stp	d2, d3, [x20, #8]
.LBB2_22:                               // %bb.arithmetic
    dup	v0.2d, x24
    cmp	w25, #3
    ushl	v1.2d, v0.2d, v16.2d
    ushl	v2.2d, v0.2d, v17.2d
    ushl	v3.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8]
    b.ls	.LBB2_24
// %bb.23:                              // %bb.multiply
    adrp	x1, :got:risc_integer_product
    mov	x2, x8
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:risc_integer_product]
    mov	x23, x8
    bl	asmx_render
    dup	v0.2d, x22
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x1, :got:risc_integer_post_product
    mov	x2, x23
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x23, #8]
    ldr	x1, [x1, :got_lo12:risc_integer_post_product]
    b	.LBB2_27
.LBB2_24:                               // %next.200
    b.ne	.LBB2_26
// %bb.25:                              // %bb.high
    adrp	x1, :got:risc_integer_alu
    ldr	x1, [x1, :got_lo12:risc_integer_alu]
    b	.LBB2_29
.LBB2_26:                               // %next.202
    adrp	x1, :got:risc_integer_divisor
    mov	x2, x20
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:risc_integer_divisor]
    bl	asmx_render
    adrp	x1, :got:risc_integer_alu
    mov	x2, x20
    mov	x3, x21
    ldr	x1, [x1, :got_lo12:risc_integer_alu]
    bl	asmx_render
    adrp	x1, :got:risc_integer_arm_div
    mov	x2, x20
    ldr	x1, [x1, :got_lo12:risc_integer_arm_div]
.LBB2_27:                               // %bb.narrow
    mov	x3, x21
    bl	asmx_render
    cmp	w19, #119
    b.ne	.LBB2_11
// %bb.28:                              // %next.265
    adrp	x1, :got:risc_integer_word
    ldr	x1, [x1, :got_lo12:risc_integer_word]
.LBB2_29:                               // %common.ret
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    b	.LBB2_11
.Lfunc_end2:
    .size	arm_integer, .Lfunc_end2-arm_integer
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function rv_integer
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	rv_integer
    .p2align	2
    .type	rv_integer,@function
rv_integer:                             // @rv_integer
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #6
    b.ne	.LBB3_7
// %bb.1:                               // %next.290
    stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
    stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_11
// %bb.2:                               // %next.296
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_11
// %bb.3:                               // %next.302
    mov	x21, x0
    ldr	x0, [x2, #8]
    mov	x24, x4
    mov	x23, x5
    mov	x19, x1
    mov	x25, x2
    bl	asmx_rv_register
    cbz	x0, .LBB3_12
// %bb.4:                               // %next.309
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB3_8
// %bb.5:                               // %bb.ignore
    strb	wzr, [x21]
.LBB3_6:
    mov	w0, #1                          // =0x1
    b	.LBB3_12
.LBB3_7:
    mov	x0, xzr
    ret
.LBB3_8:                                // %next.315
    mov	x20, x0
    ldr	x0, [x25, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB3_12
// %bb.9:                               // %next.322
    mov	x22, x0
    ldr	x0, [x25, #40]
    bl	asmx_rv_register
    cbz	x0, .LBB3_12
// %bb.10:                              // %next.329
    ldrb	w25, [x24, #16]
    sub	w9, w25, #3
    cmp	w9, #2
    cset	w11, lo
    tst	x23, x11
    b.eq	.LBB3_13
.LBB3_11:
    mov	x0, xzr
.LBB3_12:
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.LBB3_13:                               // %next.340
    mov	x10, x24
    mov	x8, x0
    mov	x9, x23
    orr	x24, x23, x11
    add	x29, x10, #8
    adrp	x26, .LCPI3_0
    adrp	x28, .LCPI3_1
    adrp	x27, .LCPI3_2
    adrp	x11, .LCPI3_3
    cbz	x24, .LBB3_15
// %bb.14:                              // %next.347
    dup	v0.2d, x22
    dup	v3.2d, x8
    ldr	q1, [x26, :lo12:.LCPI3_0]
    ldr	q2, [x28, :lo12:.LCPI3_1]
    ldr	q4, [x27, :lo12:.LCPI3_2]
    ldr	q5, [x11, :lo12:.LCPI3_3]
    adrp	x8, :got:risc_integer_low_words
    adrp	x9, :got:risc_integer_signed_words
    adrp	x10, :got:risc_integer_mixed_words
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ldr	x8, [x8, :got_lo12:risc_integer_low_words]
    uzp1	v5.4s, v7.4s, v6.4s
    ldr	x9, [x9, :got_lo12:risc_integer_signed_words]
    tst	w25, #0x1
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    ldr	x10, [x10, :got_lo12:risc_integer_mixed_words]
    uzp1	v3.4s, v3.4s, v4.4s
    csel	x8, x9, x8, eq
    cmp	w25, #7
    csel	x1, x10, x8, eq
    mov	x0, x21
    mov	x2, x19
    mov	x3, xzr
    mov	x21, x11
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    adrp	x22, :got:risc_integer_left
    adrp	x8, :got:risc_integer_right
    mov	x11, x21
    ldr	x22, [x22, :got_lo12:risc_integer_left]
    ldr	x8, [x8, :got_lo12:risc_integer_right]
    mov	x9, x23
    mov	x10, x19
    b	.LBB3_16
.LBB3_15:
    mov	x10, x19
    mov	x0, x21
.LBB3_16:                               // %bb.arithmetic
    dup	v0.2d, x29
    dup	v4.2d, x22
    ldr	q1, [x26, :lo12:.LCPI3_0]
    dup	v6.2d, x8
    ldr	q2, [x28, :lo12:.LCPI3_1]
    ldr	q3, [x27, :lo12:.LCPI3_2]
    ldr	q5, [x11, :lo12:.LCPI3_3]
    tst	x9, #0x1
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ccmp	w25, #5, #0, ne
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x10]
    str	d1, [x10, #16]
    b.hs	.LBB3_19
// %bb.17:                              // %next.394
    adrp	x1, :got:risc_integer_alu
    mov	x2, x19
    mov	x3, x20
    ldr	x1, [x1, :got_lo12:risc_integer_alu]
    bl	asmx_render
    cbz	x24, .LBB3_6
// %bb.18:                              // %next.406
    adrp	x8, :got:risc_integer_word
    adrp	x9, :got:risc_integer_sign_word
    cmp	x23, #0
    ldr	x8, [x8, :got_lo12:risc_integer_word]
    ldr	x9, [x9, :got_lo12:risc_integer_sign_word]
    csel	x1, x9, x8, eq
    b	.LBB3_20
.LBB3_19:                               // %bb.product32
    adrp	x1, :got:risc_integer_product
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:risc_integer_product]
    bl	asmx_render
    adrp	x1, :got:risc_integer_rv_high32
    ldr	x1, [x1, :got_lo12:risc_integer_rv_high32]
.LBB3_20:
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
    b	.LBB3_6
.Lfunc_end3:
    .size	rv_integer, .Lfunc_end3-rv_integer
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_risc_integer         // -- Begin function asmx_lower_risc_integer
    .p2align	2
    .type	asmx_lower_risc_integer,@function
asmx_lower_risc_integer:                // @asmx_lower_risc_integer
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
    adrp	x8, :got:risc_integer_rv
    adrp	x9, :got:risc_integer_arm
    cmp	x4, #2
    ldr	x8, [x8, :got_lo12:risc_integer_rv]
    ldr	x9, [x9, :got_lo12:risc_integer_arm]
    ldr	x25, [x2]
    mov	x22, x4
    mov	x19, x3
    mov	x20, x2
    csel	x23, x9, x8, eq
    mov	x21, x1
    mov	x24, x0
    ldrb	w8, [x23]
    cbz	w8, .LBB4_6
.LBB4_1:                                // %next.5.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x25
    bl	asmx_streq
    cbnz	x0, .LBB4_3
// %bb.2:                               // %next.12.i
                                        //   in Loop: Header=BB4_1 Depth=1
    ldrb	w8, [x23, #17]!
    cbnz	w8, .LBB4_1
    b	.LBB4_6
.LBB4_3:                                // %integer_lookup.exit
    cbz	x23, .LBB4_6
// %bb.4:                               // %next.467
    cmp	x22, #2
    b.ne	.LBB4_9
// %bb.5:                               // %bb.lower_arm
    mov	x0, x24
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    mov	x4, x23
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    b	arm_integer
.LBB4_6:                                // %bb.extra
    cmp	x22, #2
    b.ne	.LBB4_8
// %bb.7:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    mov	x0, xzr
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB4_8:                                // %next.501
    cmp	x22, #11
    mov	x0, x24
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    cset	w5, eq
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    mov	x4, x25
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    b	risc_rv_extra
.LBB4_9:                                // %next.469
    cmp	x22, #11
    mov	x0, x24
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    mov	x4, x23
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    cset	w5, eq
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    b	rv_integer
.Lfunc_end4:
    .size	asmx_lower_risc_integer, .Lfunc_end4-asmx_lower_risc_integer
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function risc_rv_extra
.LCPI5_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI5_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI5_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI5_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	risc_rv_extra
    .p2align	2
    .type	risc_rv_extra,@function
risc_rv_extra:                          // @risc_rv_extra
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
    stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    cmp	x3, #4
    orr	x8, x3, #0x2
    cset	w28, eq
    cmp	x8, #6
    b.ne	.LBB5_18
// %bb.1:                               // %next.534
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_18
// %bb.2:                               // %next.540
    mov	x25, x0
    ldr	x0, [x2, #8]
    mov	x21, x4
    mov	x27, x3
    mov	x24, x5
    mov	x20, x1
    mov	x23, x2
    bl	asmx_rv_register
    cbz	x0, .LBB5_19
// %bb.3:                               // %next.547
    adrp	x22, :got:risc_rv_comparisons
    ldrb	w26, [x0]
    mov	x19, x0
    ldr	x22, [x22, :got_lo12:risc_rv_comparisons]
.LBB5_4:                                // %next.5.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB5_6
// %bb.5:                               // %next.12.i
                                        //   in Loop: Header=BB5_4 Depth=1
    ldrb	w8, [x22, #17]!
    cbnz	w8, .LBB5_4
    b	.LBB5_13
.LBB5_6:                                // %integer_lookup.exit
    cbz	x22, .LBB5_13
// %bb.7:                               // %next.559
    ldrb	w27, [x22, #16]
    and	x29, x27, #0x4
    cmp	x28, x29, lsr #2
    b.ne	.LBB5_18
// %bb.8:                               // %next.576
    ldr	x0, [x23, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB5_19
// %bb.9:                               // %next.583
    mov	x21, x0
    cbnz	x29, .LBB5_20
// %bb.10:                              // %next.586
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_18
// %bb.11:                              // %next.592
    ldr	x0, [x23, #40]
    tbnz	w27, #1, .LBB5_26
// %bb.12:                              // %next.596
    bl	asmx_rv_register
    mov	x23, x0
    mov	x0, x25
    mov	x8, x24
    cbnz	x23, .LBB5_22
    b	.LBB5_18
.LBB5_13:                               // %bb.upper_immediate
    cmp	x27, #4
    b.ne	.LBB5_18
// %bb.14:                              // %next.676
    adrp	x1, :got:risc_rv_lui_name
    mov	x0, x21
    ldr	x1, [x1, :got_lo12:risc_rv_lui_name]
    bl	asmx_streq
    cbz	x0, .LBB5_19
// %bb.15:                              // %next.684
    ldr	x0, [x23, #24]
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB5_19
// %bb.16:                              // %next.693
    cmp	w26, #48
    mov	x0, x25
    b.eq	.LBB5_23
// %bb.17:                              // %next.695
    ldr	x8, [x20]
    movi	v0.2d, #0000000000000000
    cmp	x24, #0
    mov	x2, x20
    lsl	w9, w8, #4
    lsl	x10, x8, #12
    mov	v0.b[1], w9
    lsr	x9, x8, #4
    dup	v1.2d, x10
    adrp	x10, .LCPI5_3
    lsr	x8, x8, #12
    ldr	q2, [x10, :lo12:.LCPI5_3]
    mov	v0.b[2], w9
    ushl	v2.2d, v1.2d, v2.2d
    adrp	x9, :got:risc_rv_lui_sign
    xtn	v2.2s, v2.2d
    mov	v0.b[3], w8
    adrp	x8, .LCPI5_2
    ldr	q3, [x8, :lo12:.LCPI5_2]
    mov	w8, v2.s[1]
    ushl	v1.2d, v1.2d, v3.2d
    mov	v0.b[4], v2.b[0]
    xtn	v1.2s, v1.2d
    mov	v0.b[5], w8
    mov	w8, v1.s[1]
    mov	v0.b[6], v1.b[0]
    mov	v0.b[7], w8
    adrp	x8, :got:risc_rv_lui_word
    ldr	x8, [x8, :got_lo12:risc_rv_lui_word]
    ldr	x9, [x9, :got_lo12:risc_rv_lui_sign]
    csel	x1, x9, x8, eq
    str	d0, [x20]
    b	.LBB5_30
.LBB5_18:
    mov	x0, xzr
.LBB5_19:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.LBB5_20:
    adrp	x23, :got:risc_rv_zero
    ldr	x23, [x23, :got_lo12:risc_rv_zero]
.LBB5_21:                               // %bb.compare
    mov	x0, x25
    mov	x8, x24
.LBB5_22:                               // %bb.compare
    cmp	w26, #48
    b.ne	.LBB5_24
.LBB5_23:                               // %bb.noop
    strb	wzr, [x0]
    b	.LBB5_31
.LBB5_24:                               // %next.630
    add	x26, x22, #8
    adrp	x28, .LCPI5_0
    adrp	x25, .LCPI5_1
    adrp	x24, .LCPI5_2
    adrp	x22, .LCPI5_3
    cbz	x8, .LBB5_28
// %bb.25:                              // %next.632
    dup	v0.2d, x21
    dup	v3.2d, x23
    ldr	q1, [x28, :lo12:.LCPI5_0]
    ldr	q2, [x25, :lo12:.LCPI5_1]
    ldr	q4, [x24, :lo12:.LCPI5_2]
    ldr	q5, [x22, :lo12:.LCPI5_3]
    adrp	x8, :got:risc_integer_signed_words
    adrp	x9, :got:risc_integer_low_words
    tst	x27, #0x1
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ldr	x8, [x8, :got_lo12:risc_integer_signed_words]
    uzp1	v5.4s, v7.4s, v6.4s
    ldr	x9, [x9, :got_lo12:risc_integer_low_words]
    mov	x2, x20
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x3, xzr
    uzp1	v3.4s, v3.4s, v4.4s
    csel	x1, x9, x8, eq
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20, #8]
    bl	asmx_render
    adrp	x23, :got:risc_integer_right
    adrp	x21, :got:risc_integer_left
    mov	x2, x20
    ldr	x23, [x23, :got_lo12:risc_integer_right]
    ldr	x21, [x21, :got_lo12:risc_integer_left]
    b	.LBB5_29
.LBB5_26:                               // %bb.constant
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB5_19
// %bb.27:                              // %next.608
    ldr	x8, [x20]
    adrp	x10, .LCPI5_0
    mov	x23, x20
    ldr	q3, [x10, :lo12:.LCPI5_0]
    adrp	x1, :got:risc_rv_immediate
    mov	x2, x20
    fmov	d0, x8
    sbfx	x9, x8, #0, #12
    adrp	x8, .LCPI5_1
    ldr	q1, [x8, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_2
    mov	x3, xzr
    dup	v2.2d, x9
    ldr	q4, [x8, :lo12:.LCPI5_2]
    mov	v0.d[1], x9
    adrp	x9, .LCPI5_3
    ldr	q5, [x9, :lo12:.LCPI5_3]
    ushl	v0.2d, v0.2d, v1.2d
    ushl	v1.2d, v2.2d, v3.2d
    ushl	v3.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    uzp1	v0.4s, v0.4s, v1.4s
    uzp1	v2.4s, v2.4s, v3.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v0.8b, v0.8h
    str	d0, [x23], #128
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:risc_rv_immediate]
    bl	asmx_render
    b	.LBB5_21
.LBB5_28:
    mov	x2, x20
.LBB5_29:                               // %bb.emit
    dup	v0.2d, x26
    dup	v4.2d, x21
    ldr	q1, [x28, :lo12:.LCPI5_0]
    dup	v6.2d, x23
    ldr	q2, [x25, :lo12:.LCPI5_1]
    ldr	q3, [x24, :lo12:.LCPI5_2]
    ldr	q5, [x22, :lo12:.LCPI5_3]
    adrp	x1, :got:risc_rv_comparison
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x2]
    str	d1, [x2, #16]
    ldr	x1, [x1, :got_lo12:risc_rv_comparison]
.LBB5_30:                               // %common.ret
    mov	x3, x19
    bl	asmx_render
.LBB5_31:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB5_19
.Lfunc_end5:
    .size	risc_rv_extra, .Lfunc_end5-risc_rv_extra
    .cfi_endproc
                                        // -- End function
    .type	risc_integer_arm,@object        // @risc_integer_arm
    .section	.rodata,"a",@progbits
    .globl	risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"
    .size	risc_integer_arm, 222

    .type	risc_integer_rv,@object         // @risc_integer_rv
    .globl	risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"
    .size	risc_integer_rv, 188

    .type	risc_integer_zero,@object       // @risc_integer_zero
    .globl	risc_integer_zero
risc_integer_zero:
    .asciz	"0"
    .size	risc_integer_zero, 2

    .type	risc_integer_left,@object       // @risc_integer_left
    .globl	risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"
    .size	risc_integer_left, 16

    .type	risc_integer_right,@object      // @risc_integer_right
    .globl	risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"
    .size	risc_integer_right, 17

    .type	risc_integer_low_words,@object  // @risc_integer_low_words
    .globl	risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_low_words, 62

    .type	risc_integer_signed_words,@object // @risc_integer_signed_words
    .globl	risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"
    .size	risc_integer_signed_words, 64

    .type	risc_integer_mixed_words,@object // @risc_integer_mixed_words
    .globl	risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_mixed_words, 63

    .type	risc_integer_alu,@object        // @risc_integer_alu
    .globl	risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_integer_alu, 19

    .type	risc_integer_word,@object       // @risc_integer_word
    .globl	risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"
    .size	risc_integer_word, 18

    .type	risc_integer_sign_word,@object  // @risc_integer_sign_word
    .globl	risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"
    .size	risc_integer_sign_word, 19

    .type	risc_integer_divisor,@object    // @risc_integer_divisor
    .globl	risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"
    .size	risc_integer_divisor, 31

    .type	risc_integer_arm_div,@object    // @risc_integer_arm_div
    .globl	risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"
    .size	risc_integer_arm_div, 39

    .type	risc_integer_product,@object    // @risc_integer_product
    .globl	risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"
    .size	risc_integer_product, 36

    .type	risc_integer_post_product,@object // @risc_integer_post_product
    .globl	risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"
    .size	risc_integer_post_product, 35

    .type	risc_integer_rv_high32,@object  // @risc_integer_rv_high32
    .globl	risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"
    .size	risc_integer_rv_high32, 37

    .type	risc_rv_comparisons,@object     // @risc_rv_comparisons
    .globl	risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"
    .size	risc_rv_comparisons, 137

    .type	risc_rv_zero,@object            // @risc_rv_zero
    .globl	risc_rv_zero
risc_rv_zero:
    .asciz	"0"
    .size	risc_rv_zero, 2

    .type	risc_rv_immediate,@object       // @risc_rv_immediate
    .globl	risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"
    .size	risc_rv_immediate, 3

    .type	risc_rv_comparison,@object      // @risc_rv_comparison
    .globl	risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_rv_comparison, 19

    .type	risc_rv_lui_name,@object        // @risc_rv_lui_name
    .globl	risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"
    .size	risc_rv_lui_name, 4

    .type	risc_rv_lui_word,@object        // @risc_rv_lui_word
    .globl	risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"
    .size	risc_rv_lui_word, 18

    .type	risc_rv_lui_sign,@object        // @risc_rv_lui_sign
    .globl	risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"
    .size	risc_rv_lui_sign, 19

    .section	".note.GNU-stack","",@progbits
