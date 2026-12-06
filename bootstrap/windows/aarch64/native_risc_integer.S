    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	integer_lookup;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	integer_lookup                  // -- Begin function integer_lookup
    .p2align	2
integer_lookup:                         // @integer_lookup
.seh_proc integer_lookup
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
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
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	integer_comma;
    .scl	2;
    .type	32;
    .endef
    .globl	integer_comma                   // -- Begin function integer_comma
    .p2align	2
integer_comma:                          // @integer_comma
// %bb.0:                               // %entry
    ldr	x8, [x1, x0]
    ldrb	w8, [x8]
    cmp	w8, #44
    cset	w0, eq
    ret
                                        // -- End function
    .def	arm_integer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
arm_integer:                            // @arm_integer
.seh_proc arm_integer
// %bb.0:                               // %entry
    sub	sp, sp, #160
    .seh_stackalloc	160
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x28, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x27, 128
    str	x30, [sp, #144]                 // 8-byte Spill
    .seh_save_reg	x30, 144
    .seh_endprologue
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
    .seh_startepilogue
    ldr	x30, [sp, #144]                 // 8-byte Reload
    .seh_save_reg	x30, 144
    ldp	x27, x28, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #160
    .seh_stackalloc	160
    .seh_endepilogue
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
    adrp	x22, risc_integer_zero
    add	x22, x22, :lo12:risc_integer_zero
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
    mov	x0, x23
    cset	w8, eq
    cmp	w25, #6
    mov	x2, x20
    csel	w9, w25, w9, hi
    mov	x3, xzr
    orr	w8, w9, w8
    adrp	x9, risc_integer_signed_words
    add	x9, x9, :lo12:risc_integer_signed_words
    tst	w8, #0x1
    adrp	x8, risc_integer_low_words
    add	x8, x8, :lo12:risc_integer_low_words
    csel	x1, x8, x9, eq
    bl	asmx_render
    adrp	x9, risc_integer_left
    add	x9, x9, :lo12:risc_integer_left
    adrp	x10, risc_integer_right
    add	x10, x10, :lo12:risc_integer_right
    ldp	q19, q18, [sp]                  // 32-byte Folded Reload
    dup	v0.2d, x9
    dup	v1.2d, x10
    fmov	d4, x9
    ldp	q17, q16, [sp, #32]             // 32-byte Folded Reload
    mov	x8, x20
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
    adrp	x1, risc_integer_product
    add	x1, x1, :lo12:risc_integer_product
    mov	x2, x8
    mov	x3, xzr
    mov	x23, x8
    bl	asmx_render
    dup	v0.2d, x22
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x1, risc_integer_post_product
    add	x1, x1, :lo12:risc_integer_post_product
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
    b	.LBB2_27
.LBB2_24:                               // %next.200
    b.ne	.LBB2_26
// %bb.25:                              // %bb.high
    adrp	x1, risc_integer_alu
    add	x1, x1, :lo12:risc_integer_alu
    b	.LBB2_29
.LBB2_26:                               // %next.202
    adrp	x1, risc_integer_divisor
    add	x1, x1, :lo12:risc_integer_divisor
    mov	x2, x20
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, risc_integer_alu
    add	x1, x1, :lo12:risc_integer_alu
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    adrp	x1, risc_integer_arm_div
    add	x1, x1, :lo12:risc_integer_arm_div
    mov	x2, x20
.LBB2_27:                               // %bb.narrow
    mov	x3, x21
    bl	asmx_render
    cmp	w19, #119
    b.ne	.LBB2_11
// %bb.28:                              // %next.265
    adrp	x1, risc_integer_word
    add	x1, x1, :lo12:risc_integer_word
.LBB2_29:                               // %common.ret
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
    b	.LBB2_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_integer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
rv_integer:                             // @rv_integer
.seh_proc rv_integer
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    cmp	x3, #6
    b.ne	.LBB3_10
// %bb.1:                               // %next.290
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_10
// %bb.2:                               // %next.296
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_10
// %bb.3:                               // %next.302
    mov	x21, x0
    ldr	x0, [x2, #8]
    mov	x24, x4
    mov	x23, x5
    mov	x19, x1
    mov	x25, x2
    bl	asmx_rv_register
    cbz	x0, .LBB3_11
// %bb.4:                               // %next.309
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB3_7
// %bb.5:                               // %bb.ignore
    strb	wzr, [x21]
.LBB3_6:                                // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB3_11
.LBB3_7:                                // %next.315
    mov	x20, x0
    ldr	x0, [x25, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB3_11
// %bb.8:                               // %next.322
    mov	x22, x0
    ldr	x0, [x25, #40]
    bl	asmx_rv_register
    cbz	x0, .LBB3_11
// %bb.9:                               // %next.329
    ldrb	w25, [x24, #16]
    sub	w8, w25, #3
    cmp	w8, #2
    cset	w10, lo
    tst	x23, x10
    b.eq	.LBB3_12
.LBB3_10:
    mov	x0, xzr
.LBB3_11:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
.LBB3_12:                               // %next.340
    mov	x9, x24
    mov	x8, x23
    orr	x24, x23, x10
    add	x26, x9, #8
    adrp	x28, .LCPI3_0
    adrp	x27, .LCPI3_1
    adrp	x11, .LCPI3_2
    adrp	x10, .LCPI3_3
    cbz	x24, .LBB3_14
// %bb.13:                              // %next.347
    dup	v0.2d, x22
    dup	v3.2d, x0
    ldr	q1, [x28, :lo12:.LCPI3_0]
    ldr	q2, [x27, :lo12:.LCPI3_1]
    ldr	q4, [x11, :lo12:.LCPI3_2]
    ldr	q5, [x10, :lo12:.LCPI3_3]
    adrp	x8, risc_integer_low_words
    add	x8, x8, :lo12:risc_integer_low_words
    adrp	x9, risc_integer_signed_words
    add	x9, x9, :lo12:risc_integer_signed_words
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    tst	w25, #0x1
    adrp	x10, risc_integer_mixed_words
    add	x10, x10, :lo12:risc_integer_mixed_words
    uzp1	v0.4s, v0.4s, v16.4s
    csel	x8, x9, x8, eq
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.4s, v2.4s, v1.4s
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
    mov	x11, x21
    adrp	x10, .LCPI3_3
    mov	x8, x23
    mov	x9, x19
    mov	x21, x0
    adrp	x22, risc_integer_left
    add	x22, x22, :lo12:risc_integer_left
    adrp	x0, risc_integer_right
    add	x0, x0, :lo12:risc_integer_right
    b	.LBB3_15
.LBB3_14:
    mov	x9, x19
.LBB3_15:                               // %bb.arithmetic
    dup	v0.2d, x26
    dup	v4.2d, x22
    ldr	q1, [x28, :lo12:.LCPI3_0]
    dup	v6.2d, x0
    ldr	q2, [x27, :lo12:.LCPI3_1]
    ldr	q3, [x11, :lo12:.LCPI3_2]
    ldr	q5, [x10, :lo12:.LCPI3_3]
    tst	x8, #0x1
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
    stp	d0, d2, [x9]
    str	d1, [x9, #16]
    b.hs	.LBB3_18
// %bb.16:                              // %next.394
    adrp	x1, risc_integer_alu
    add	x1, x1, :lo12:risc_integer_alu
    mov	x0, x21
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
    cbz	x24, .LBB3_6
// %bb.17:                              // %next.406
    adrp	x8, risc_integer_word
    add	x8, x8, :lo12:risc_integer_word
    cmp	x23, #0
    adrp	x9, risc_integer_sign_word
    add	x9, x9, :lo12:risc_integer_sign_word
    csel	x1, x9, x8, eq
    b	.LBB3_19
.LBB3_18:                               // %bb.product32
    adrp	x1, risc_integer_product
    add	x1, x1, :lo12:risc_integer_product
    mov	x0, x21
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, risc_integer_rv_high32
    add	x1, x1, :lo12:risc_integer_rv_high32
.LBB3_19:                               // %common.ret
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
    b	.LBB3_6
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_risc_integer;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_risc_integer         // -- Begin function asmx_lower_risc_integer
    .p2align	2
asmx_lower_risc_integer:                // @asmx_lower_risc_integer
.seh_proc asmx_lower_risc_integer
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
    adrp	x8, risc_integer_rv
    add	x8, x8, :lo12:risc_integer_rv
    cmp	x4, #2
    adrp	x9, risc_integer_arm
    add	x9, x9, :lo12:risc_integer_arm
    ldr	x25, [x2]
    csel	x23, x9, x8, eq
    mov	x22, x4
    mov	x19, x3
    ldrb	w8, [x23]
    mov	x20, x2
    mov	x21, x1
    mov	x24, x0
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
    b	arm_integer
.LBB4_6:                                // %bb.extra
    cmp	x22, #2
    b.ne	.LBB4_8
// %bb.7:                               // %common.ret
    mov	x0, xzr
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
.LBB4_8:                                // %next.501
    cmp	x22, #11
    mov	x0, x24
    mov	x1, x21
    cset	w5, eq
    mov	x2, x20
    mov	x3, x19
    mov	x4, x25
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
    b	risc_rv_extra
.LBB4_9:                                // %next.469
    cmp	x22, #11
    mov	x0, x24
    mov	x1, x21
    cset	w5, eq
    mov	x2, x20
    mov	x3, x19
    mov	x4, x23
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
    b	rv_integer
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	risc_rv_extra;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
risc_rv_extra:                          // @risc_rv_extra
.seh_proc risc_rv_extra
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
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
    mov	x26, x3
    mov	x24, x5
    mov	x20, x1
    mov	x23, x2
    bl	asmx_rv_register
    cbz	x0, .LBB5_19
// %bb.3:                               // %next.547
    ldrb	w27, [x0]
    mov	x19, x0
    adrp	x22, risc_rv_comparisons
    add	x22, x22, :lo12:risc_rv_comparisons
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
    ldrb	w26, [x22, #16]
    and	x21, x26, #0x4
    cmp	x28, x21, lsr #2
    b.ne	.LBB5_18
// %bb.8:                               // %next.576
    ldr	x0, [x23, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB5_19
// %bb.9:                               // %next.583
    mov	x28, x0
    cbnz	x21, .LBB5_20
// %bb.10:                              // %next.586
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_18
// %bb.11:                              // %next.592
    ldr	x0, [x23, #40]
    tbnz	w26, #1, .LBB5_26
// %bb.12:                              // %next.596
    bl	asmx_rv_register
    mov	x23, x0
    mov	x0, x25
    mov	x8, x24
    cbnz	x23, .LBB5_22
    b	.LBB5_18
.LBB5_13:                               // %bb.upper_immediate
    cmp	x26, #4
    b.ne	.LBB5_18
// %bb.14:                              // %next.676
    adrp	x1, risc_rv_lui_name
    add	x1, x1, :lo12:risc_rv_lui_name
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB5_19
// %bb.15:                              // %next.684
    ldr	x0, [x23, #24]
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB5_19
// %bb.16:                              // %next.693
    cmp	w27, #48
    mov	x0, x25
    b.eq	.LBB5_23
// %bb.17:                              // %next.695
    ldr	x8, [x20]
    movi	v0.2d, #0000000000000000
    cmp	x24, #0
    mov	x2, x20
    lsl	w9, w8, #4
    lsl	x10, x8, #12
    lsr	x11, x8, #4
    lsr	x8, x8, #12
    mov	v0.b[1], w9
    adrp	x9, .LCPI5_3
    dup	v1.2d, x10
    ldr	q2, [x9, :lo12:.LCPI5_3]
    adrp	x9, risc_rv_lui_sign
    add	x9, x9, :lo12:risc_rv_lui_sign
    ushl	v2.2d, v1.2d, v2.2d
    mov	v0.b[2], w11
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
    adrp	x8, risc_rv_lui_word
    add	x8, x8, :lo12:risc_rv_lui_word
    csel	x1, x9, x8, eq
    str	d0, [x20]
    b	.LBB5_30
.LBB5_18:
    mov	x0, xzr
.LBB5_19:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
.LBB5_20:
    adrp	x23, risc_rv_zero
    add	x23, x23, :lo12:risc_rv_zero
.LBB5_21:                               // %bb.compare
    mov	x0, x25
    mov	x8, x24
.LBB5_22:                               // %bb.compare
    cmp	w27, #48
    b.ne	.LBB5_24
.LBB5_23:                               // %bb.noop
    strb	wzr, [x0]
    b	.LBB5_31
.LBB5_24:                               // %next.630
    add	x27, x22, #8
    adrp	x21, .LCPI5_0
    adrp	x25, .LCPI5_1
    adrp	x24, .LCPI5_2
    adrp	x22, .LCPI5_3
    cbz	x8, .LBB5_28
// %bb.25:                              // %next.632
    dup	v0.2d, x28
    dup	v3.2d, x23
    ldr	q1, [x21, :lo12:.LCPI5_0]
    ldr	q2, [x25, :lo12:.LCPI5_1]
    ldr	q4, [x24, :lo12:.LCPI5_2]
    ldr	q5, [x22, :lo12:.LCPI5_3]
    adrp	x8, risc_integer_signed_words
    add	x8, x8, :lo12:risc_integer_signed_words
    tst	x26, #0x1
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    adrp	x9, risc_integer_low_words
    add	x9, x9, :lo12:risc_integer_low_words
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x2, x20
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x1, x9, x8, eq
    uzp1	v3.4s, v3.4s, v4.4s
    mov	x3, xzr
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20, #8]
    bl	asmx_render
    mov	x2, x20
    adrp	x23, risc_integer_right
    add	x23, x23, :lo12:risc_integer_right
    adrp	x28, risc_integer_left
    add	x28, x28, :lo12:risc_integer_left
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
    mov	x2, x20
    adrp	x1, risc_rv_immediate
    add	x1, x1, :lo12:risc_rv_immediate
    fmov	d0, x8
    sbfx	x9, x8, #0, #12
    adrp	x8, .LCPI5_1
    mov	x3, xzr
    ldr	q1, [x8, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_2
    dup	v2.2d, x9
    mov	v0.d[1], x9
    adrp	x9, .LCPI5_3
    ldr	q4, [x8, :lo12:.LCPI5_2]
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
    bl	asmx_render
    b	.LBB5_21
.LBB5_28:
    mov	x2, x20
.LBB5_29:                               // %bb.emit
    dup	v0.2d, x27
    dup	v4.2d, x28
    ldr	q1, [x21, :lo12:.LCPI5_0]
    dup	v6.2d, x23
    ldr	q2, [x25, :lo12:.LCPI5_1]
    ldr	q3, [x24, :lo12:.LCPI5_2]
    ldr	q5, [x22, :lo12:.LCPI5_3]
    adrp	x1, risc_rv_comparison
    add	x1, x1, :lo12:risc_rv_comparison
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
.LBB5_30:                               // %common.ret
    mov	x3, x19
    bl	asmx_render
.LBB5_31:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB5_19
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	risc_integer_arm                // @risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"

    .globl	risc_integer_rv                 // @risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"

    .globl	risc_integer_zero               // @risc_integer_zero
risc_integer_zero:
    .asciz	"0"

    .globl	risc_integer_left               // @risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"

    .globl	risc_integer_right              // @risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"

    .globl	risc_integer_low_words          // @risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	risc_integer_signed_words       // @risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"

    .globl	risc_integer_mixed_words        // @risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	risc_integer_alu                // @risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"

    .globl	risc_integer_word               // @risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"

    .globl	risc_integer_sign_word          // @risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	risc_integer_divisor            // @risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"

    .globl	risc_integer_arm_div            // @risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"

    .globl	risc_integer_product            // @risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"

    .globl	risc_integer_post_product       // @risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"

    .globl	risc_integer_rv_high32          // @risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"

    .globl	risc_rv_comparisons             // @risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"

    .globl	risc_rv_zero                    // @risc_rv_zero
risc_rv_zero:
    .asciz	"0"

    .globl	risc_rv_immediate               // @risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"

    .globl	risc_rv_comparison              // @risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"

    .globl	risc_rv_lui_name                // @risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"

    .globl	risc_rv_lui_word                // @risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"

    .globl	risc_rv_lui_sign                // @risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"

