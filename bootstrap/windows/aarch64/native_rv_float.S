    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_rv_fp_name;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_rv_fp_name                 // -- Begin function asmx_rv_fp_name
    .p2align	2
asmx_rv_fp_name:                        // @asmx_rv_fp_name
// %bb.0:                               // %entry
    adrp	x8, rv_fp_names
    add	x8, x8, :lo12:rv_fp_names
    cmp	x0, #31
    sub	x8, x8, x0
    add	x8, x8, x0, lsl #3
    csel	x0, xzr, x8, hi
    ret
                                        // -- End function
    .def	asmx_rv_fp_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_fp_register             // -- Begin function asmx_rv_fp_register
    .p2align	2
asmx_rv_fp_register:                    // @asmx_rv_fp_register
.seh_proc asmx_rv_fp_register
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #102
    b.ne	.LBB1_12
// %bb.1:                               // %next.21
    mov	x8, x0
    mov	x19, x1
    ldrb	w9, [x8, #1]!
    cmp	w9, #116
    b.eq	.LBB1_10
// %bb.2:                               // %next.21
    cmp	w9, #115
    b.eq	.LBB1_7
// %bb.3:                               // %next.21
    cmp	w9, #97
    b.ne	.LBB1_13
// %bb.4:                               // %bb.argument
    add	x0, x0, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_17
// %bb.5:                               // %next.35
    ldr	x8, [x19]
    cmp	x8, #7
    b.hi	.LBB1_12
// %bb.6:                               // %next.41
    add	x8, x8, #10
    b	.LBB1_16
.LBB1_7:                                // %bb.saved
    add	x0, x0, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_17
// %bb.8:                               // %next.52
    ldr	x8, [x19]
    cmp	x8, #11
    b.hi	.LBB1_12
// %bb.9:                               // %next.58
    cmp	x8, #2
    mov	w9, #16                         // =0x10
    mov	w10, #8                         // =0x8
    csel	x9, x10, x9, lo
    add	x8, x9, x8
    b	.LBB1_16
.LBB1_10:                               // %bb.temporary
    add	x0, x0, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_17
// %bb.11:                              // %next.74
    ldr	x8, [x19]
    cmp	x8, #11
    b.ls	.LBB1_15
.LBB1_12:
    mov	x0, xzr
    b	.LBB1_17
.LBB1_13:                               // %bb.raw
    mov	x0, x8
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_17
// %bb.14:                              // %next.94
    ldr	x8, [x19]
    b	.LBB1_16
.LBB1_15:                               // %next.80
    cmp	x8, #8
    mov	w9, #20                         // =0x14
    csel	x9, xzr, x9, lo
    add	x8, x9, x8
.LBB1_16:                               // %bb.name
    adrp	x9, rv_fp_names
    add	x9, x9, :lo12:rv_fp_names
    cmp	x8, #31
    sub	x9, x9, x8
    add	x9, x9, x8, lsl #3
    csel	x0, xzr, x9, hi
.LBB1_17:                               // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_rv_box_float;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_box_float               // -- Begin function asmx_rv_box_float
    .p2align	2
asmx_rv_box_float:                      // @asmx_rv_box_float
// %bb.0:                               // %entry
    mov	x3, x2
    mov	x2, x1
    adrp	x1, rv_fp_box
    add	x1, x1, :lo12:rv_fp_box
    b	asmx_render
                                        // -- End function
    .def	asmx_rv_return_float;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_rv_return_float            // -- Begin function asmx_rv_return_float
    .p2align	2
asmx_rv_return_float:                   // @asmx_rv_return_float
.seh_proc asmx_rv_return_float
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	x19, x1
    mov	x3, x2
    adrp	x1, rv_fp_unbox0
    add	x1, x1, :lo12:rv_fp_unbox0
    mov	x2, x19
    bl	asmx_render
    adrp	x1, rv_fp_return
    add	x1, x1, :lo12:rv_fp_return
    mov	x2, x19
    mov	x3, xzr
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_fp_rounding;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_fp_rounding                  // -- Begin function rv_fp_rounding
    .p2align	2
rv_fp_rounding:                         // @rv_fp_rounding
.seh_proc rv_fp_rounding
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    adrp	x1, rv_fp_rne
    add	x1, x1, :lo12:rv_fp_rne
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB4_2
// %bb.1:                               // %common.ret
    mov	w0, #1                          // =0x1
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB4_2:                                // %next.150
    adrp	x1, rv_fp_dyn
    add	x1, x1, :lo12:rv_fp_dyn
    mov	x0, x19
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_streq
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_fp_canonicalize;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function rv_fp_canonicalize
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
    .globl	rv_fp_canonicalize
    .p2align	2
rv_fp_canonicalize:                     // @rv_fp_canonicalize
// %bb.0:                               // %entry
    adrp	x9, .LCPI5_0
    adrp	x10, .LCPI5_1
    dup	v0.2d, x2
    ldr	q1, [x9, :lo12:.LCPI5_0]
    ldr	q2, [x10, :lo12:.LCPI5_1]
    adrp	x9, .LCPI5_2
    adrp	x10, .LCPI5_3
    cmp	x3, #0
    ldr	q3, [x9, :lo12:.LCPI5_2]
    ldr	q6, [x10, :lo12:.LCPI5_3]
    adrp	x9, rv_fp_nan32
    add	x9, x9, :lo12:rv_fp_nan32
    adrp	x10, rv_fp_nan64
    add	x10, x10, :lo12:rv_fp_nan64
    ushl	v4.2d, v0.2d, v1.2d
    csel	x9, x10, x9, eq
    ushl	v5.2d, v0.2d, v2.2d
    ushl	v7.2d, v0.2d, v3.2d
    dup	v16.2d, x9
    ushl	v0.2d, v0.2d, v6.2d
    mov	x8, x1
    adrp	x9, rv_fp_f32
    add	x9, x9, :lo12:rv_fp_f32
    adrp	x10, rv_fp_f64
    add	x10, x10, :lo12:rv_fp_f64
    uzp1	v4.4s, v5.4s, v4.4s
    mov	x2, x8
    ushl	v1.2d, v16.2d, v1.2d
    ushl	v2.2d, v16.2d, v2.2d
    ushl	v3.2d, v16.2d, v3.2d
    ushl	v5.2d, v16.2d, v6.2d
    uzp1	v0.4s, v0.4s, v7.4s
    csel	x3, x10, x9, eq
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v4.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x1, #8]
    adrp	x1, rv_fp_canonical
    add	x1, x1, :lo12:rv_fp_canonical
    str	d1, [x8, #16]
    b	asmx_render
                                        // -- End function
    .def	rv_fp_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function rv_fp_memory
.LCPI6_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI6_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI6_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	rv_fp_memory
    .p2align	2
rv_fp_memory:                           // @rv_fp_memory
.seh_proc rv_fp_memory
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
    cmp	x3, #7
    b.ne	.LBB6_9
// %bb.1:                               // %next.203
    mov	x21, x0
    ldr	x0, [x2, #8]
    mov	x23, x2
    mov	x19, x1
    mov	x25, x4
    mov	x24, x5
    bl	asmx_rv_fp_register
    cbz	x0, .LBB6_10
// %bb.2:                               // %next.212
    ldr	x22, [x23, #24]
    mov	x20, x0
    mov	x1, x19
    mov	x0, x22
    bl	asmx_literal
    cbz	x0, .LBB6_10
// %bb.3:                               // %next.221
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB6_9
// %bb.4:                               // %next.229
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB6_9
// %bb.5:                               // %next.237
    ldr	x0, [x23, #40]
    bl	asmx_rv_register
    cbz	x0, .LBB6_10
// %bb.6:                               // %next.244
    adrp	x8, .LCPI6_0
    adrp	x9, .LCPI6_1
    dup	v0.2d, x20
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_2
    ldr	q2, [x9, :lo12:.LCPI6_1]
    adrp	x9, .LCPI6_3
    dup	v3.2d, x0
    ldr	q4, [x8, :lo12:.LCPI6_2]
    ldr	q5, [x9, :lo12:.LCPI6_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x8, rv_fp_load32
    add	x8, x8, :lo12:rv_fp_load32
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    adrp	x9, rv_fp_load64
    add	x9, x9, :lo12:rv_fp_load64
    cmp	x25, #0
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    adrp	x10, rv_fp_store32
    add	x10, x10, :lo12:rv_fp_store32
    uzp1	v3.4s, v3.4s, v4.4s
    csel	x8, x9, x8, eq
    adrp	x9, rv_fp_store64
    add	x9, x9, :lo12:rv_fp_store64
    mov	x0, x21
    csel	x9, x9, x10, eq
    cmp	x24, #0
    mov	x2, x19
    uzp1	v0.8h, v5.8h, v0.8h
    csel	x1, x9, x8, eq
    mov	x3, x22
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    tst	x24, x25
    b.eq	.LBB6_8
// %bb.7:                               // %next.280
    adrp	x1, rv_fp_box
    add	x1, x1, :lo12:rv_fp_box
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
.LBB6_8:                                // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB6_10
.LBB6_9:
    mov	x0, xzr
.LBB6_10:                               // %common.ret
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	rv_fp_integer_type;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_fp_integer_type              // -- Begin function rv_fp_integer_type
    .p2align	2
rv_fp_integer_type:                     // @rv_fp_integer_type
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    cmp	w8, #108
    b.eq	.LBB7_2
// %bb.1:                               // %entry
    cmp	w8, #119
    b.ne	.LBB7_3
.LBB7_2:                                // %next.301
    ldrb	w9, [x0, #1]
    mov	w10, #3                         // =0x3
    cmp	w9, #117
    mov	w9, #4                          // =0x4
    cset	w11, eq
    csel	x9, x10, x9, ne
    cmp	w8, #119
    csinc	x0, x9, x11, ne
    ret
.LBB7_3:
    mov	x0, xzr
    ret
                                        // -- End function
    .def	rv_fp_integer_convert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function rv_fp_integer_convert
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	rv_fp_integer_convert
    .p2align	2
rv_fp_integer_convert:                  // @rv_fp_integer_convert
.seh_proc rv_fp_integer_convert
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    str	x30, [sp, #64]                  // 8-byte Spill
    .seh_save_reg	x30, 64
    .seh_endprologue
    ldrb	w21, [x4, #5]
    mov	x8, xzr
    cmp	w21, #114
    b.gt	.LBB8_3
// %bb.1:                               // %entry
    cmp	w21, #100
    b.eq	.LBB8_7
// %bb.2:                               // %entry
    cmp	w21, #108
    b.eq	.LBB8_5
    b	.LBB8_32
.LBB8_3:                                // %entry
    cmp	w21, #115
    b.eq	.LBB8_7
// %bb.4:                               // %entry
    cmp	w21, #119
    b.ne	.LBB8_32
.LBB8_5:                                // %rv_fp_integer_type.exit
    ldrb	w8, [x4, #6]
    mov	w9, #3                          // =0x3
    cmp	w8, #117
    mov	w8, #4                          // =0x4
    cset	w10, eq
    csel	x8, x9, x8, ne
    cmp	w21, #119
    csinc	x24, x8, x10, ne
    and	x8, x24, #0x1
    eor	x9, x8, #0x7
    ldrb	w9, [x9, x4]
    cmp	w9, #46
    b.ne	.LBB8_31
// %bb.6:                               // %next.349
    sub	x8, x4, x8
    ldrb	w25, [x8, #8]
    cmp	w25, #115
    b.ne	.LBB8_10
    b	.LBB8_11
.LBB8_7:                                // %bb.decode_integer_source
    ldrb	w8, [x4, #7]
    cmp	w8, #119
    b.eq	.LBB8_9
// %bb.8:                               // %bb.decode_integer_source
    cmp	w8, #108
    b.ne	.LBB8_31
.LBB8_9:                                // %rv_fp_integer_type.exit112
    ldrb	w9, [x4, #8]
    mov	w10, #3                         // =0x3
    mov	w25, w21
    cmp	w9, #117
    mov	w9, #4                          // =0x4
    cset	w11, eq
    csel	x9, x10, x9, ne
    cmp	w8, #119
    csinc	x24, x9, x11, ne
    cmp	w25, #115
    b.eq	.LBB8_11
.LBB8_10:                               // %bb.precision_kind
    cmp	w25, #100
    b.ne	.LBB8_31
.LBB8_11:                               // %next.371
    adrp	x8, rv_fp_f64
    add	x8, x8, :lo12:rv_fp_f64
    adrp	x9, rv_fp_f32
    add	x9, x9, :lo12:rv_fp_f32
    cmp	w25, #115
    csel	x19, x9, x8, eq
    cmp	x3, #6
    b.ne	.LBB8_17
// %bb.12:                              // %bb.rounding
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB8_31
// %bb.13:                              // %next.399
    ldr	x20, [x2, #40]
    mov	x22, x0
    mov	x23, x1
    mov	x26, x2
    cmp	w21, #100
    b.eq	.LBB8_15
// %bb.14:                              // %next.399
    cmp	w21, #115
    b.ne	.LBB8_20
.LBB8_15:                               // %bb.nearest
    adrp	x1, rv_fp_rne
    add	x1, x1, :lo12:rv_fp_rne
    mov	x0, x20
    bl	asmx_streq
    mov	x1, x23
    mov	x2, x26
    cbnz	x0, .LBB8_21
// %bb.16:                              // %rv_fp_rounding.exit
    adrp	x1, rv_fp_dyn
    add	x1, x1, :lo12:rv_fp_dyn
    mov	x0, x20
    bl	asmx_streq
    mov	x2, x26
    mov	x1, x23
    cbnz	x0, .LBB8_21
    b	.LBB8_31
.LBB8_17:                               // %next.385
    cmp	w21, #115
    b.eq	.LBB8_19
// %bb.18:                              // %next.385
    cmp	w21, #100
    b.ne	.LBB8_31
.LBB8_19:                               // %next.387
    mov	x22, x0
    cmp	x3, #4
    b.ne	.LBB8_31
    b	.LBB8_21
.LBB8_20:                               // %next.403
    adrp	x1, rv_fp_rtz
    add	x1, x1, :lo12:rv_fp_rtz
    mov	x0, x20
    bl	asmx_streq
    mov	x1, x23
    mov	x2, x26
    cbz	x0, .LBB8_31
.LBB8_21:                               // %bb.operands
    ldr	x0, [x2, #8]
    ldr	x23, [x2, #24]
    cmp	w21, #100
    b.eq	.LBB8_23
// %bb.22:                              // %bb.operands
    cmp	w21, #115
    b.ne	.LBB8_27
.LBB8_23:                               // %bb.from_integer
    mov	x20, x1
    bl	asmx_rv_fp_register
    cbz	x0, .LBB8_31
// %bb.24:                              // %next.543
    mov	x21, x0
    mov	x0, x23
    bl	asmx_rv_register
    cbz	x0, .LBB8_31
// %bb.25:                              // %next.548
    mov	x3, x0
    cmp	x24, #2
    b.ls	.LBB8_33
// %bb.26:
    mov	x0, x22
    b	.LBB8_34
.LBB8_27:                               // %next.422
    mov	x20, x1
    bl	asmx_rv_register
    cbz	x0, .LBB8_31
// %bb.28:                              // %next.427
    mov	x21, x0
    mov	x0, x23
    mov	x1, x20
    bl	asmx_rv_fp_register
    cbz	x0, .LBB8_31
// %bb.29:                              // %next.434
    ldrb	w8, [x21]
    cmp	w8, #48
    b.ne	.LBB8_38
// %bb.30:                              // %bb.nop_result
    strb	wzr, [x22]
    b	.LBB8_37
.LBB8_31:
    mov	x8, xzr
.LBB8_32:                               // %common.ret
    mov	x0, x8
    .seh_startepilogue
    ldr	x30, [sp, #64]                  // 8-byte Reload
    .seh_save_reg	x30, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #80             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 80
    .seh_endepilogue
    ret
.LBB8_33:                               // %next.550
    adrp	x8, rv_fp_sign_integer
    add	x8, x8, :lo12:rv_fp_sign_integer
    tst	x24, #0x1
    adrp	x9, rv_fp_zero_integer
    add	x9, x9, :lo12:rv_fp_zero_integer
    mov	x0, x22
    csel	x1, x9, x8, eq
    mov	x2, x20
    bl	asmx_render
    adrp	x3, rv_fp_integer
    add	x3, x3, :lo12:rv_fp_integer
.LBB8_34:                               // %bb.to_float
    adrp	x8, rv_fp_signed
    add	x8, x8, :lo12:rv_fp_signed
    tst	x24, #0x1
    adrp	x9, rv_fp_unsigned
    add	x9, x9, :lo12:rv_fp_unsigned
    adrp	x10, .LCPI8_1
    csel	x8, x9, x8, eq
    adrp	x9, .LCPI8_0
    dup	v4.2d, x21
    dup	v0.2d, x8
    adrp	x8, .LCPI8_2
    dup	v6.2d, x3
    ldr	q3, [x8, :lo12:.LCPI8_2]
    adrp	x8, .LCPI8_3
    ldr	q1, [x9, :lo12:.LCPI8_0]
    ldr	q2, [x10, :lo12:.LCPI8_1]
    ldr	q5, [x8, :lo12:.LCPI8_3]
    mov	x2, x20
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v5.2d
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
    adrp	x1, rv_fp_arithmetic0
    add	x1, x1, :lo12:rv_fp_arithmetic0
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x3, x19
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x20]
    str	d1, [x20, #16]
    bl	asmx_render
    cmp	w25, #115
    b.ne	.LBB8_37
// %bb.35:                              // %next.593
    adrp	x1, rv_fp_box
    add	x1, x1, :lo12:rv_fp_box
.LBB8_36:                               // %common.ret
    mov	x2, x20
    mov	x3, x21
    bl	asmx_render
.LBB8_37:                               // %common.ret
    mov	w8, #1                          // =0x1
    b	.LBB8_32
.LBB8_38:                               // %next.440
    mov	x3, x0
    cmp	w25, #115
    mov	x0, x22
    b.ne	.LBB8_40
// %bb.39:                              // %next.442
    adrp	x1, rv_fp_unbox0
    add	x1, x1, :lo12:rv_fp_unbox0
    mov	x2, x20
    bl	asmx_render
    adrp	x3, rv_fp_value0
    add	x3, x3, :lo12:rv_fp_value0
.LBB8_40:                               // %bb.to_integer
    adrp	x8, rv_fp_sat_signed32
    add	x8, x8, :lo12:rv_fp_sat_signed32
    adrp	x9, rv_fp_sat_unsigned32
    add	x9, x9, :lo12:rv_fp_sat_unsigned32
    adrp	x10, rv_fp_sat_signed64
    add	x10, x10, :lo12:rv_fp_sat_signed64
    adrp	x11, rv_fp_sat_unsigned64
    add	x11, x11, :lo12:rv_fp_sat_unsigned64
    tst	x24, #0x1
    adrp	x12, rv_fp_signed_max32
    add	x12, x12, :lo12:rv_fp_signed_max32
    adrp	x13, rv_fp_unsigned_max32
    add	x13, x13, :lo12:rv_fp_unsigned_max32
    csel	x14, x9, x8, eq
    adrp	x9, rv_fp_signed_max64
    add	x9, x9, :lo12:rv_fp_signed_max64
    csel	x10, x11, x10, eq
    adrp	x11, rv_fp_unsigned_max64
    add	x11, x11, :lo12:rv_fp_unsigned_max64
    csel	x8, x13, x12, eq
    dup	v4.2d, x21
    csel	x9, x11, x9, eq
    cmp	x24, #2
    adrp	x11, .LCPI8_1
    csel	x10, x10, x14, hi
    dup	v6.2d, x3
    ldr	q2, [x11, :lo12:.LCPI8_1]
    dup	v0.2d, x10
    adrp	x10, .LCPI8_0
    adrp	x1, rv_fp_check_nan
    add	x1, x1, :lo12:rv_fp_check_nan
    ldr	q1, [x10, :lo12:.LCPI8_0]
    adrp	x10, .LCPI8_2
    ldr	q3, [x10, :lo12:.LCPI8_2]
    adrp	x10, .LCPI8_3
    ushl	v19.2d, v4.2d, v2.2d
    ldr	q5, [x10, :lo12:.LCPI8_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    mov	x2, x20
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    mov	x3, x19
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x23, x9, x8, hi
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x20]
    str	d1, [x20, #16]
    bl	asmx_render
    adrp	x1, rv_fp_arithmetic0
    add	x1, x1, :lo12:rv_fp_arithmetic0
    mov	x2, x20
    mov	x3, x19
    bl	asmx_render
    adrp	x1, rv_fp_saturate_nan
    add	x1, x1, :lo12:rv_fp_saturate_nan
    mov	x2, x20
    mov	x3, x23
    bl	asmx_render
    cmp	x24, #2
    b.hi	.LBB8_37
// %bb.41:                              // %next.526
    adrp	x1, rv_fp_sign_result
    add	x1, x1, :lo12:rv_fp_sign_result
    b	.LBB8_36
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_rv_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_rv_float
.LCPI9_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI9_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI9_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI9_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_rv_float
    .p2align	2
asmx_lower_rv_float:                    // @asmx_lower_rv_float
.seh_proc asmx_lower_rv_float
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
    b.lo	.LBB9_82
// %bb.1:                               // %next.613
    ldr	x26, [x2]
    ldrb	w8, [x26]
    cmp	w8, #102
    b.ne	.LBB9_82
// %bb.2:                               // %next.621
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_82
// %bb.3:                               // %next.629
    mov	x28, x2
    mov	x21, x0
    mov	x19, x1
    ldr	x22, [x28, #8]!
    ldr	x24, [x28, #16]
    adrp	x1, rv_fp_to_d
    add	x1, x1, :lo12:rv_fp_to_d
    mov	x0, x26
    mov	x25, x3
    mov	x23, x2
    bl	asmx_streq
    cbz	x0, .LBB9_5
// %bb.4:
    mov	x20, xzr
    cmp	x25, #4
    b.ne	.LBB9_82
    b	.LBB9_7
.LBB9_5:                                // %next.642
    adrp	x1, rv_fp_to_s
    add	x1, x1, :lo12:rv_fp_to_s
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_11
// %bb.6:
    mov	w20, #1                         // =0x1
    cmp	x25, #4
    b.ne	.LBB9_82
.LBB9_7:                                // %next.1070
    mov	x1, x19
    mov	x0, x22
    bl	asmx_rv_fp_register
    mov	x22, x0
    mov	x0, x24
    bl	asmx_rv_register
    mov	x3, x0
    mov	w27, #1                         // =0x1
    mov	x0, xzr
    cbz	x22, .LBB9_83
.LBB9_8:                                // %bb.bit_move
    cbz	x3, .LBB9_83
// %bb.9:                               // %next.1094
    ldrb	w9, [x22]
    mov	x8, x21
    cmp	w9, #48
    b.ne	.LBB9_15
.LBB9_10:                               // %bb.nop_result
    strb	wzr, [x8]
    b	.LBB9_18
.LBB9_11:                               // %next.650
    adrp	x1, rv_fp_from_d
    add	x1, x1, :lo12:rv_fp_from_d
    mov	x0, x26
    bl	asmx_streq
    cmp	x0, #0
    cset	w27, ne
    cbnz	x0, .LBB9_13
// %bb.12:                              // %next.658
    adrp	x1, rv_fp_from_s
    add	x1, x1, :lo12:rv_fp_from_s
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_19
.LBB9_13:                               // %bb.bits_to_integer
    cmp	x25, #4
    b.ne	.LBB9_82
// %bb.14:                              // %next.1082
    mov	x0, x22
    bl	asmx_rv_register
    mov	x22, x0
    mov	x0, x24
    mov	x1, x19
    bl	asmx_rv_fp_register
    mov	x3, x0
    mov	x20, xzr
    mov	x0, xzr
    cbnz	x22, .LBB9_8
    b	.LBB9_83
.LBB9_15:                               // %next.1100
    adrp	x9, .LCPI9_0
    dup	v0.2d, x22
    adrp	x10, .LCPI9_1
    adrp	x11, .LCPI9_2
    ldr	q1, [x9, :lo12:.LCPI9_0]
    adrp	x9, .LCPI9_3
    ldr	q2, [x10, :lo12:.LCPI9_1]
    ldr	q3, [x11, :lo12:.LCPI9_2]
    ldr	q4, [x9, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x9, rv_fp_mov32
    add	x9, x9, :lo12:rv_fp_mov32
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    adrp	x10, rv_fp_mov
    add	x10, x10, :lo12:rv_fp_mov
    cmp	w27, #0
    csel	x1, x10, x9, ne
    mov	x2, x19
    mov	x0, x8
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    bl	asmx_render
.LBB9_16:                               // %bb.box
    cbz	x20, .LBB9_18
// %bb.17:                              // %next.993
    adrp	x1, rv_fp_box
    add	x1, x1, :lo12:rv_fp_box
    mov	x2, x19
    mov	x3, x22
    bl	asmx_render
.LBB9_18:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB9_83
.LBB9_19:                               // %next.666
    adrp	x1, rv_fp_ext
    add	x1, x1, :lo12:rv_fp_ext
    mov	x0, x26
    bl	asmx_streq
    mov	x27, x0
    cbz	x0, .LBB9_21
// %bb.20:
    mov	x20, xzr
    b	.LBB9_23
.LBB9_21:                               // %next.674
    adrp	x1, rv_fp_trunc
    add	x1, x1, :lo12:rv_fp_trunc
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_31
// %bb.22:
    mov	w20, #1                         // =0x1
.LBB9_23:                               // %bb.extend
    cmp	x25, #4
    mov	x1, x19
    b.eq	.LBB9_27
// %bb.24:                              // %bb.extend
    cmp	x25, #6
    b.ne	.LBB9_82
// %bb.25:                              // %next.1126
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_82
// %bb.26:                              // %next.1134
    ldr	x0, [x23, #40]
    bl	rv_fp_rounding
    mov	x1, x19
    cbz	x0, .LBB9_83
.LBB9_27:                               // %bb.cast
    mov	x0, x22
    bl	asmx_rv_fp_register
    cbz	x0, .LBB9_83
// %bb.28:                              // %next.1148
    mov	x22, x0
    mov	x0, x24
    mov	x1, x19
    bl	asmx_rv_fp_register
    cbz	x0, .LBB9_83
// %bb.29:                              // %next.1155
    mov	x3, x0
    cbz	x27, .LBB9_34
// %bb.30:                              // %next.1157
    adrp	x1, rv_fp_unbox0
    add	x1, x1, :lo12:rv_fp_unbox0
    mov	x0, x21
    mov	x2, x19
    bl	asmx_render
    adrp	x3, rv_fp_value0
    add	x3, x3, :lo12:rv_fp_value0
    adrp	x1, rv_fp_extend
    add	x1, x1, :lo12:rv_fp_extend
    b	.LBB9_35
.LBB9_31:                               // %next.682
    adrp	x1, rv_fp_convert
    add	x1, x1, :lo12:rv_fp_convert
    mov	x0, x26
    mov	w2, #5                          // =0x5
    bl	strncmp
    cbz	w0, .LBB9_37
// %bb.32:                              // %next.691
    adrp	x1, rv_fp_flw
    add	x1, x1, :lo12:rv_fp_flw
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_38
// %bb.33:                              // %bb.load_single
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	w4, #1                          // =0x1
    b	.LBB9_40
.LBB9_34:
    adrp	x1, rv_fp_narrow
    add	x1, x1, :lo12:rv_fp_narrow
    mov	x0, x21
.LBB9_35:                               // %bb.cast_conversion
    adrp	x8, .LCPI9_0
    dup	v0.2d, x22
    adrp	x9, .LCPI9_1
    adrp	x10, .LCPI9_2
    ldr	q1, [x8, :lo12:.LCPI9_0]
    adrp	x8, .LCPI9_3
    ldr	q2, [x9, :lo12:.LCPI9_1]
    ldr	q3, [x10, :lo12:.LCPI9_2]
    ldr	q4, [x8, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x2, x19
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    bl	asmx_render
.LBB9_36:                               // %next.982
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    bl	rv_fp_canonicalize
    b	.LBB9_16
.LBB9_37:                               // %bb.conversion
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, x26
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
    b	rv_fp_integer_convert
.LBB9_38:                               // %next.699
    adrp	x1, rv_fp_fld
    add	x1, x1, :lo12:rv_fp_fld
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_42
// %bb.39:                              // %bb.load_double
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, xzr
.LBB9_40:                               // %bb.load_single
    mov	w5, #1                          // =0x1
.LBB9_41:                               // %bb.load_single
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
    b	rv_fp_memory
.LBB9_42:                               // %next.707
    adrp	x1, rv_fp_fsw
    add	x1, x1, :lo12:rv_fp_fsw
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_44
// %bb.43:                              // %bb.store_single
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	w4, #1                          // =0x1
    mov	x5, xzr
    b	.LBB9_41
.LBB9_44:                               // %next.715
    adrp	x1, rv_fp_fsd
    add	x1, x1, :lo12:rv_fp_fsd
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB9_46
// %bb.45:                              // %bb.store_double
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, xzr
    mov	x5, xzr
    b	.LBB9_41
.LBB9_46:                               // %next.728.preheader
    adrp	x20, rv_fp_operations
    add	x20, x20, :lo12:rv_fp_operations
    add	x8, x20, #18
    str	x8, [sp, #88]                   // 8-byte Spill
    b	.LBB9_48
.LBB9_47:                               // %bb.advance
                                        //   in Loop: Header=BB9_48 Depth=1
    ldr	x9, [sp, #88]                   // 8-byte Reload
    mov	x0, xzr
    mov	x20, x9
    ldrb	w8, [x9], #18
    str	x9, [sp, #88]                   // 8-byte Spill
    cbz	w8, .LBB9_83
.LBB9_48:                               // %next.728
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    bl	strlen
    mov	x27, x0
    mov	x0, x26
    mov	x1, x20
    mov	x2, x27
    bl	strncmp
    cbnz	w0, .LBB9_47
// %bb.49:                              // %next.740
                                        //   in Loop: Header=BB9_48 Depth=1
    add	x0, x26, x27
    adrp	x1, rv_fp_s
    add	x1, x1, :lo12:rv_fp_s
    bl	asmx_streq
    mov	x20, x0
    cbnz	x0, .LBB9_51
// %bb.50:                              // %next.751
                                        //   in Loop: Header=BB9_48 Depth=1
    add	x0, x26, x27
    adrp	x1, rv_fp_d
    add	x1, x1, :lo12:rv_fp_d
    bl	asmx_streq
    cbz	x0, .LBB9_47
.LBB9_51:                               // %bb.prepare
    ldr	x10, [sp, #88]                  // 8-byte Reload
    ldurb	w27, [x10, #-2]
    ldurb	w26, [x10, #-1]
    ubfiz	x9, x27, #1, #32
    add	x8, x9, #2
    cmp	x25, x8
    b.ne	.LBB9_54
.LBB9_52:                               // %bb.destination
    mov	x0, x22
    tbnz	w26, #3, .LBB9_58
// %bb.53:                              // %next.812
    mov	x1, x19
    bl	asmx_rv_fp_register
    b	.LBB9_59
.LBB9_54:                               // %next.776
    add	x9, x9, #4
    mov	x0, xzr
    cmp	x25, x9
    b.ne	.LBB9_83
// %bb.55:                              // %next.776
    tbz	w26, #1, .LBB9_83
// %bb.56:                              // %next.787
    lsl	x8, x8, #3
    ldr	x9, [x8, x23]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB9_82
// %bb.57:                              // %next.798
    ldr	x0, [x28, x8]
    bl	rv_fp_rounding
    cbnz	x0, .LBB9_52
    b	.LBB9_83
.LBB9_58:                               // %bb.integer_result
    bl	asmx_rv_register
.LBB9_59:                               // %bb.first_operand
    mov	x22, x0
    cbz	x0, .LBB9_82
// %bb.60:                              // %next.822
    ldrb	w8, [x22]
    cmp	w8, #48
    mov	x8, x21
    b.eq	.LBB9_10
// %bb.61:                              // %next.828
    mov	x0, x24
    mov	x1, x19
    bl	asmx_rv_fp_register
    cbz	x0, .LBB9_83
// %bb.62:                              // %next.835
    mov	x24, x0
    cmp	w27, #1
    b.ne	.LBB9_65
// %bb.63:                              // %bb.normalize.thread
    cbz	x20, .LBB9_69
// %bb.64:                              // %next.879.thread
    adrp	x1, rv_fp_unbox0
    add	x1, x1, :lo12:rv_fp_unbox0
    mov	x0, x21
    mov	x2, x19
    mov	x3, x24
    bl	asmx_render
    mov	x21, x0
    mov	x23, xzr
    mov	x25, xzr
    adrp	x24, rv_fp_value0
    add	x24, x24, :lo12:rv_fp_value0
    b	.LBB9_70
.LBB9_65:                               // %next.839
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_82
// %bb.66:                              // %next.847
    ldr	x0, [x23, #40]
    mov	x1, x19
    bl	asmx_rv_fp_register
    cbz	x0, .LBB9_83
// %bb.67:                              // %next.856
    mov	x25, x0
    cmp	w27, #2
    b.ne	.LBB9_77
// %bb.68:
    mov	x23, xzr
    b	.LBB9_79
.LBB9_69:
    mov	x23, xzr
    mov	x25, xzr
.LBB9_70:                               // %bb.arithmetic
    ldr	x8, [sp, #88]                   // 8-byte Reload
    adrp	x9, .LCPI9_0
    dup	v4.2d, x22
    ldr	q1, [x9, :lo12:.LCPI9_0]
    adrp	x9, .LCPI9_2
    dup	v6.2d, x24
    sub	x8, x8, #10
    ldr	q3, [x9, :lo12:.LCPI9_2]
    dup	v20.2d, x25
    dup	v0.2d, x8
    adrp	x8, .LCPI9_1
    ushl	v18.2d, v4.2d, v1.2d
    ldr	q2, [x8, :lo12:.LCPI9_1]
    adrp	x8, .LCPI9_3
    ushl	v21.2d, v4.2d, v3.2d
    ldr	q5, [x8, :lo12:.LCPI9_3]
    ushl	v22.2d, v6.2d, v1.2d
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v20.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    ushl	v16.2d, v6.2d, v2.2d
    ushl	v2.2d, v20.2d, v2.2d
    uzp1	v0.4s, v0.4s, v17.4s
    ushl	v17.2d, v6.2d, v3.2d
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v3.2d, v20.2d, v3.2d
    ushl	v5.2d, v20.2d, v5.2d
    uzp1	v4.4s, v4.4s, v21.4s
    uzp1	v18.4s, v19.4s, v18.4s
    uzp1	v16.4s, v16.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v2.8h, v18.8h, v4.8h
    uzp1	v4.8h, v16.8h, v6.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    stp	d3, d1, [x19, #16]
    tbnz	w26, #2, .LBB9_73
// %bb.71:                              // %next.938
    adrp	x8, rv_fp_f32
    add	x8, x8, :lo12:rv_fp_f32
    adrp	x9, rv_fp_f64
    add	x9, x9, :lo12:rv_fp_f64
    cmp	x20, #0
    mov	x0, x21
    csel	x3, x9, x8, eq
    adrp	x8, rv_fp_arithmetic2
    add	x8, x8, :lo12:rv_fp_arithmetic2
    adrp	x9, rv_fp_arithmetic1
    add	x9, x9, :lo12:rv_fp_arithmetic1
    cmp	x23, #0
    csel	x8, x9, x8, eq
    cmp	x25, #0
    adrp	x9, rv_fp_arithmetic0
    add	x9, x9, :lo12:rv_fp_arithmetic0
    mov	x2, x19
    csel	x1, x9, x8, eq
    bl	asmx_render
    cbz	x23, .LBB9_75
// %bb.72:                              // %next.956
    adrp	x1, rv_fp_arithmetic3
    add	x1, x1, :lo12:rv_fp_arithmetic3
    mov	x2, x19
    mov	x3, x23
    b	.LBB9_74
.LBB9_73:                               // %bb.same_precision_move
    adrp	x1, rv_fp_mov
    add	x1, x1, :lo12:rv_fp_mov
    mov	x0, x21
    mov	x2, x19
    mov	x3, x24
.LBB9_74:                               // %bb.finalize
    bl	asmx_render
.LBB9_75:                               // %bb.finalize
    tbnz	w26, #3, .LBB9_18
// %bb.76:                              // %next.978
    tbz	w26, #0, .LBB9_16
    b	.LBB9_36
.LBB9_77:                               // %next.860
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB9_82
// %bb.78:                              // %next.868
    ldr	x0, [x23, #56]
    mov	x1, x19
    bl	asmx_rv_fp_register
    mov	x23, x0
    cbz	x0, .LBB9_83
.LBB9_79:                               // %bb.normalize
    cbz	x20, .LBB9_70
// %bb.80:                              // %next.879
    adrp	x1, rv_fp_unbox0
    add	x1, x1, :lo12:rv_fp_unbox0
    mov	x0, x21
    mov	x2, x19
    mov	x3, x24
    bl	asmx_render
    adrp	x1, rv_fp_unbox1
    add	x1, x1, :lo12:rv_fp_unbox1
    mov	x2, x19
    mov	x3, x25
    bl	asmx_render
    mov	x21, x0
    cbz	x23, .LBB9_84
// %bb.81:                              // %next.905
    adrp	x1, rv_fp_unbox2
    add	x1, x1, :lo12:rv_fp_unbox2
    mov	x0, x21
    mov	x2, x19
    mov	x3, x23
    bl	asmx_render
    mov	x21, x0
    adrp	x24, rv_fp_value0
    add	x24, x24, :lo12:rv_fp_value0
    adrp	x25, rv_fp_value1
    add	x25, x25, :lo12:rv_fp_value1
    adrp	x23, rv_fp_value2
    add	x23, x23, :lo12:rv_fp_value2
    b	.LBB9_70
.LBB9_82:
    mov	x0, xzr
.LBB9_83:                               // %common.ret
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
.LBB9_84:
    adrp	x24, rv_fp_value0
    add	x24, x24, :lo12:rv_fp_value0
    adrp	x25, rv_fp_value1
    add	x25, x25, :lo12:rv_fp_value1
    b	.LBB9_70
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	rv_fp_operations                // @rv_fp_operations
rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"

    .globl	rv_fp_names                     // @rv_fp_names
rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"

    .globl	rv_fp_rne                       // @rv_fp_rne
rv_fp_rne:
    .asciz	"rne"

    .globl	rv_fp_dyn                       // @rv_fp_dyn
rv_fp_dyn:
    .asciz	"dyn"

    .globl	rv_fp_f32                       // @rv_fp_f32
rv_fp_f32:
    .asciz	".f32"

    .globl	rv_fp_f64                       // @rv_fp_f64
rv_fp_f64:
    .asciz	".f64"

    .globl	rv_fp_s                         // @rv_fp_s
rv_fp_s:
    .asciz	".s"

    .globl	rv_fp_d                         // @rv_fp_d
rv_fp_d:
    .asciz	".d"

    .globl	rv_fp_box                       // @rv_fp_box
rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"

    .globl	rv_fp_unbox0                    // @rv_fp_unbox0
rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_unbox1                    // @rv_fp_unbox1
rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_unbox2                    // @rv_fp_unbox2
rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	rv_fp_value0                    // @rv_fp_value0
rv_fp_value0:
    .asciz	"__asmx_rv_fp0"

    .globl	rv_fp_value1                    // @rv_fp_value1
rv_fp_value1:
    .asciz	"__asmx_rv_fp1"

    .globl	rv_fp_value2                    // @rv_fp_value2
rv_fp_value2:
    .asciz	"__asmx_rv_fp2"

    .globl	rv_fp_arithmetic0               // @rv_fp_arithmetic0
rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"

    .globl	rv_fp_arithmetic1               // @rv_fp_arithmetic1
rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	rv_fp_arithmetic2               // @rv_fp_arithmetic2
rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	rv_fp_arithmetic3               // @rv_fp_arithmetic3
rv_fp_arithmetic3:
    .asciz	"#s\n"

    .globl	rv_fp_canonical                 // @rv_fp_canonical
rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"

    .globl	rv_fp_nan32                     // @rv_fp_nan32
rv_fp_nan32:
    .asciz	"0x7fc00000"

    .globl	rv_fp_nan64                     // @rv_fp_nan64
rv_fp_nan64:
    .asciz	"0x7ff8000000000000"

    .globl	rv_fp_mov                       // @rv_fp_mov
rv_fp_mov:
    .asciz	"    mov #b, #s\n"

    .globl	rv_fp_mov32                     // @rv_fp_mov32
rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"

    .globl	rv_fp_to_d                      // @rv_fp_to_d
rv_fp_to_d:
    .asciz	"fmv.d.x"

    .globl	rv_fp_to_s                      // @rv_fp_to_s
rv_fp_to_s:
    .asciz	"fmv.w.x"

    .globl	rv_fp_from_d                    // @rv_fp_from_d
rv_fp_from_d:
    .asciz	"fmv.x.d"

    .globl	rv_fp_from_s                    // @rv_fp_from_s
rv_fp_from_s:
    .asciz	"fmv.x.w"

    .globl	rv_fp_ext                       // @rv_fp_ext
rv_fp_ext:
    .asciz	"fcvt.d.s"

    .globl	rv_fp_trunc                     // @rv_fp_trunc
rv_fp_trunc:
    .asciz	"fcvt.s.d"

    .globl	rv_fp_extend                    // @rv_fp_extend
rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"

    .globl	rv_fp_narrow                    // @rv_fp_narrow
rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"

    .globl	rv_fp_return                    // @rv_fp_return
rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"

    .globl	rv_fp_flw                       // @rv_fp_flw
rv_fp_flw:
    .asciz	"flw"

    .globl	rv_fp_fld                       // @rv_fp_fld
rv_fp_fld:
    .asciz	"fld"

    .globl	rv_fp_fsw                       // @rv_fp_fsw
rv_fp_fsw:
    .asciz	"fsw"

    .globl	rv_fp_fsd                       // @rv_fp_fsd
rv_fp_fsd:
    .asciz	"fsd"

    .globl	rv_fp_load32                    // @rv_fp_load32
rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"

    .globl	rv_fp_load64                    // @rv_fp_load64
rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"

    .globl	rv_fp_store32                   // @rv_fp_store32
rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"

    .globl	rv_fp_store64                   // @rv_fp_store64
rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"

    .globl	rv_fp_convert                   // @rv_fp_convert
rv_fp_convert:
    .asciz	"fcvt."

    .globl	rv_fp_rtz                       // @rv_fp_rtz
rv_fp_rtz:
    .asciz	"rtz"

    .globl	rv_fp_signed                    // @rv_fp_signed
rv_fp_signed:
    .asciz	"sitofp"

    .globl	rv_fp_unsigned                  // @rv_fp_unsigned
rv_fp_unsigned:
    .asciz	"uitofp"

    .globl	rv_fp_sat_signed32              // @rv_fp_sat_signed32
rv_fp_sat_signed32:
    .asciz	"fptosi32"

    .globl	rv_fp_sat_unsigned32            // @rv_fp_sat_unsigned32
rv_fp_sat_unsigned32:
    .asciz	"fptoui32"

    .globl	rv_fp_sat_signed64              // @rv_fp_sat_signed64
rv_fp_sat_signed64:
    .asciz	"fptosi"

    .globl	rv_fp_sat_unsigned64            // @rv_fp_sat_unsigned64
rv_fp_sat_unsigned64:
    .asciz	"fptoui"

    .globl	rv_fp_signed_max32              // @rv_fp_signed_max32
rv_fp_signed_max32:
    .asciz	"0x7fffffff"

    .globl	rv_fp_unsigned_max32            // @rv_fp_unsigned_max32
rv_fp_unsigned_max32:
    .asciz	"0xffffffff"

    .globl	rv_fp_signed_max64              // @rv_fp_signed_max64
rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"

    .globl	rv_fp_unsigned_max64            // @rv_fp_unsigned_max64
rv_fp_unsigned_max64:
    .asciz	"-1"

    .globl	rv_fp_zero_integer              // @rv_fp_zero_integer
rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"

    .globl	rv_fp_sign_integer              // @rv_fp_sign_integer
rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"

    .globl	rv_fp_integer                   // @rv_fp_integer
rv_fp_integer:
    .asciz	"__asmx_rv_int"

    .globl	rv_fp_check_nan                 // @rv_fp_check_nan
rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"

    .globl	rv_fp_saturate_nan              // @rv_fp_saturate_nan
rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"

    .globl	rv_fp_sign_result               // @rv_fp_sign_result
rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"

