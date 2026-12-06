    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	neon_find;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	neon_find                       // -- Begin function neon_find
    .p2align	2
neon_find:                              // @neon_find
.seh_proc neon_find
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    ldrb	w8, [x1]
    cbz	w8, .LBB0_4
// %bb.1:                               // %next.6.preheader
    mov	x20, x2
    mov	x19, x1
    mov	x21, x0
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x19
    bl	asmx_streq
    cbnz	x0, .LBB0_5
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x20
    ldrb	w8, [x19]
    cbnz	w8, .LBB0_2
.LBB0_4:
    mov	x19, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	neon_character;
    .scl	2;
    .type	32;
    .endef
    .globl	neon_character                  // -- Begin function neon_character
    .p2align	2
neon_character:                         // @neon_character
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
                                        // -- End function
    .def	neon_arranged_register;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function neon_arranged_register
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
    .globl	neon_arranged_register
    .p2align	2
neon_arranged_register:                 // @neon_arranged_register
.seh_proc neon_arranged_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #118
    b.ne	.LBB2_11
// %bb.1:                               // %next.38
    ldrb	w8, [x0, #1]!
    mov	x21, x0
    cmp	w8, #46
    b.eq	.LBB2_5
// %bb.2:                               // %next.47.preheader
    mov	x21, x0
.LBB2_3:                                // %next.47
                                        // =>This Inner Loop Header: Depth=1
    sub	w8, w8, #58
    cmn	w8, #10
    b.lo	.LBB2_11
// %bb.4:                               // %next.53
                                        //   in Loop: Header=BB2_3 Depth=1
    ldrb	w8, [x21, #1]!
    cmp	w8, #46
    b.ne	.LBB2_3
.LBB2_5:                                // %bb.layout
    mov	x22, x0
    mov	x19, x1
    adrp	x20, neon_layouts
    add	x20, x20, :lo12:neon_layouts
.LBB2_6:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    add	x0, x21, #1
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB2_8
// %bb.7:                               // %next.13.i
                                        //   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #20]!
    cbnz	w8, .LBB2_6
    b	.LBB2_11
.LBB2_8:                                // %neon_find.exit
    cbz	x20, .LBB2_11
// %bb.9:                               // %next.66
    mov	x0, x22
    mov	x1, x19
    strb	wzr, [x21]
    bl	asmx_literal
    mov	w8, #46                         // =0x2e
    strb	w8, [x21]
    cbz	x0, .LBB2_12
// %bb.10:                              // %next.77
    adrp	x8, .LCPI2_0
    dup	v0.2d, x20
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    ldr	x0, [x19]
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #64]
    bl	asmx_arm_fp_name
    b	.LBB2_12
.LBB2_11:
    mov	x0, xzr
.LBB2_12:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	neon_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function neon_memory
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
    .globl	neon_memory
    .p2align	2
neon_memory:                            // @neon_memory
.seh_proc neon_memory
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 64
    .seh_endprologue
    mov	x23, x2
    mov	x19, x1
    cmp	x3, #8
    mov	x21, x0
    b.eq	.LBB3_2
// %bb.1:                               // %entry
    cmp	x3, #6
    b.ne	.LBB3_17
.LBB3_2:                                // %next.102
    ldr	x8, [x23, #8]
    mov	x0, xzr
    ldrb	w25, [x8]
    sub	w9, w25, #100
    cmp	w9, #15
    b.hi	.LBB3_18
// %bb.3:                               // %next.102
    mov	w10, #40961                     // =0xa001
    lsr	w9, w10, w9
    tbz	w9, #0, .LBB3_18
// %bb.4:                               // %next.120
    add	x0, x8, #1
    mov	x1, x19
    mov	x26, x3
    mov	x24, x4
    bl	asmx_literal
    cbz	x0, .LBB3_18
// %bb.5:                               // %next.129
    ldr	x0, [x19]
    bl	asmx_arm_fp_name
    cbz	x0, .LBB3_18
// %bb.6:                               // %next.136
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_17
// %bb.7:                               // %next.144
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	.LBB3_17
// %bb.8:                               // %next.152
    mov	x20, x0
    ldr	x0, [x23, #32]
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB3_18
// %bb.9:                               // %next.162
    cmp	x26, #6
    b.ne	.LBB3_11
// %bb.10:
    mov	x9, x26
    adrp	x22, neon_zero
    add	x22, x22, :lo12:neon_zero
    b	.LBB3_13
.LBB3_11:                               // %next.165
    ldr	x8, [x23, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_17
// %bb.12:                              // %next.173
    ldr	x8, [x23, #48]
    mov	x27, x0
    mov	x1, x19
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x22, x8, x9, ne
    mov	x0, x22
    bl	asmx_literal
    mov	x9, x26
    mov	x8, x0
    mov	x0, x27
    cbz	x8, .LBB3_17
.LBB3_13:                               // %bb.close
    add	x8, x23, x9, lsl #3
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB3_17
// %bb.14:                              // %next.200
    cmp	w25, #113
    b.ne	.LBB3_19
// %bb.15:                              // %bb.packed
    mov	x8, x21
    cbz	x24, .LBB3_21
// %bb.16:                              // %next.249
    mov	x21, x0
    mov	x0, x8
    mov	x1, x19
    mov	x2, x20
    mov	x3, xzr
    bl	asmx_arm_vector_low
    mov	x8, x0
    adrp	x2, neon_store
    add	x2, x2, :lo12:neon_store
    mov	x6, x20
    b	.LBB3_22
.LBB3_17:
    mov	x0, xzr
.LBB3_18:                               // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 64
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
.LBB3_19:                               // %next.202
    adrp	x8, .LCPI3_0
    dup	v0.2d, x20
    adrp	x9, .LCPI3_1
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_2
    dup	v4.2d, x0
    ldr	q3, [x8, :lo12:.LCPI3_2]
    adrp	x8, .LCPI3_3
    dup	v6.2d, x22
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q5, [x8, :lo12:.LCPI3_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    adrp	x8, neon_scalar_load_wide
    add	x8, x8, :lo12:neon_scalar_load_wide
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    adrp	x9, neon_scalar_load_word
    add	x9, x9, :lo12:neon_scalar_load_word
    adrp	x10, neon_scalar_store_wide
    add	x10, x10, :lo12:neon_scalar_store_wide
    cmp	w25, #115
    uzp1	v0.8h, v6.8h, v0.8h
    adrp	x11, neon_scalar_store_word
    add	x11, x11, :lo12:neon_scalar_store_word
    uzp1	v2.8h, v7.8h, v4.8h
    csel	x8, x9, x8, eq
    csel	x9, x11, x10, eq
    uzp1	v1.8h, v1.8h, v3.8h
    cmp	x24, #0
    mov	x0, x21
    csel	x1, x8, x9, eq
    mov	x2, x19
    mov	x3, xzr
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19, #8]
    str	d1, [x19, #24]
    bl	asmx_render
    cbnz	x24, .LBB3_26
// %bb.20:                              // %next.237
    mov	x1, x19
    mov	x2, x20
    mov	w3, #2                          // =0x2
    b	.LBB3_25
.LBB3_21:
    adrp	x2, neon_load
    add	x2, x2, :lo12:neon_load
    mov	x6, x22
    mov	x22, x0
    mov	x21, x20
.LBB3_22:                               // %bb.exchange
    adrp	x3, neon_qword
    add	x3, x3, :lo12:neon_qword
    mov	x0, x8
    mov	x1, x19
    mov	x4, x21
    mov	x5, x22
    mov	x7, xzr
    mov	x23, x8
    bl	asmx_expand_native_vector
    cmp	x0, #0
    mov	x8, x0
    cset	w0, ne
    cbnz	x24, .LBB3_18
// %bb.23:                              // %bb.exchange
    cbz	x8, .LBB3_18
// %bb.24:                              // %next.296
    mov	x0, x23
    bl	strlen
    add	x0, x23, x0
    mov	x1, x19
    mov	x2, x20
    mov	w3, #1                          // =0x1
.LBB3_25:
    bl	asmx_arm_vector_low
.LBB3_26:
    mov	w0, #1                          // =0x1
    b	.LBB3_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_arm_packed;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_packed           // -- Begin function asmx_lower_arm_packed
    .p2align	2
asmx_lower_arm_packed:                  // @asmx_lower_arm_packed
.seh_proc asmx_lower_arm_packed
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
    b.hs	.LBB4_3
.LBB4_1:
    mov	x0, xzr
.LBB4_2:                                // %common.ret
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
.LBB4_3:                                // %next.320
    ldr	x23, [x2]
    mov	x21, x0
    mov	x19, x1
    adrp	x1, neon_ldr
    add	x1, x1, :lo12:neon_ldr
    mov	x20, x3
    mov	x0, x23
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB4_5
// %bb.4:                               // %bb.load
    mov	x0, x21
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    mov	x4, xzr
    b	.LBB4_7
.LBB4_5:                                // %next.330
    adrp	x1, neon_str
    add	x1, x1, :lo12:neon_str
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB4_8
// %bb.6:                               // %bb.store
    mov	x0, x21
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    mov	w4, #1                          // =0x1
.LBB4_7:                                // %bb.load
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
    b	neon_memory
.LBB4_8:                                // %next.6.i.preheader
    adrp	x24, neon_codes
    add	x24, x24, :lo12:neon_codes
.LBB4_9:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB4_11
// %bb.10:                              // %next.13.i
                                        //   in Loop: Header=BB4_9 Depth=1
    ldrb	w8, [x24, #10]!
    cbnz	w8, .LBB4_9
    b	.LBB4_1
.LBB4_11:                               // %neon_find.exit
    cbz	x24, .LBB4_1
// %bb.12:                              // %next.347
    ldrb	w25, [x24, #9]
    mov	w9, #4                          // =0x4
    mov	w10, #6                         // =0x6
    ands	x27, x25, #0x6
    csel	x9, x10, x9, eq
    cmp	x20, x9
    b.ne	.LBB4_1
// %bb.13:                              // %next.369
    ldr	x9, [x22, #16]
    mov	x8, x22
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_1
// %bb.14:                              // %next.377
    ldr	x0, [x8, #8]
    ldrb	w23, [x24, #8]
    mov	x1, x19
    bl	neon_arranged_register
    cbz	x0, .LBB4_2
// %bb.15:                              // %next.386
    mov	x20, x0
    ldr	x0, [x22, #24]
    mov	x1, x19
    ldr	x26, [x19, #64]
    bl	neon_arranged_register
    cbz	x0, .LBB4_2
// %bb.16:                              // %next.397
    ldr	x8, [x19, #64]
    cmp	x8, x26
    b.ne	.LBB4_1
// %bb.17:                              // %next.404
    mov	x2, x19
    cbz	x27, .LBB4_22
// %bb.18:
    mov	x22, x0
.LBB4_19:                               // %bb.evaluate
    cmp	w23, #5
    mov	x8, x21
    b.ne	.LBB4_26
// %bb.20:                              // %bb.evaluate
    cmp	x0, x22
    b.ne	.LBB4_26
// %bb.21:                              // %bb.zero
    adrp	x1, neon_clear_both
    add	x1, x1, :lo12:neon_clear_both
    mov	x0, x8
    mov	x3, x20
    bl	asmx_render
    b	.LBB4_30
.LBB4_22:                               // %next.407
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_1
// %bb.23:                              // %next.415
    mov	x24, x0
    ldr	x0, [x22, #40]
    mov	x1, x2
    bl	neon_arranged_register
    cbz	x0, .LBB4_2
// %bb.24:                              // %next.424
    ldr	x8, [x19, #64]
    cmp	x8, x26
    b.ne	.LBB4_1
// %bb.25:
    mov	x22, x0
    mov	x2, x19
    mov	x0, x24
    b	.LBB4_19
.LBB4_26:                               // %next.441
    tst	x25, #0x1
    mov	w10, #12                        // =0xc
    mov	w11, #4                         // =0x4
    adrp	x9, neon_portable
    add	x9, x9, :lo12:neon_portable
    csel	x27, x11, x10, eq
    tst	x25, #0x8
    add	x21, x9, x23, lsl #3
    mov	x28, x0
    csel	x23, x0, x22, eq
    csel	x24, x22, x0, eq
    mov	x0, x8
    mov	x1, x2
    mov	x2, x23
    mov	x3, xzr
    bl	asmx_arm_vector_low
    cmp	x28, x22
    mov	x22, x0
    b.eq	.LBB4_28
// %bb.27:                              // %next.470
    mov	x0, x22
    mov	x1, x19
    mov	x2, x24
    mov	x3, xzr
    bl	asmx_arm_vector_low
    mov	x22, x0
.LBB4_28:                               // %bb.expand
    add	x3, x26, x27
    and	x7, x25, #0x2
    mov	x0, x22
    mov	x1, x19
    mov	x2, x21
    mov	x4, x20
    mov	x5, x23
    mov	x6, x24
    bl	asmx_expand_native_vector
    cbz	x0, .LBB4_2
// %bb.29:                              // %next.497
    mov	x0, x22
    bl	strlen
    add	x0, x22, x0
    mov	x1, x19
    mov	x2, x20
    mov	w3, #1                          // =0x1
    bl	asmx_arm_vector_low
.LBB4_30:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB4_2
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	neon_codes                      // @neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"

    .globl	neon_portable                   // @neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"

    .globl	neon_layouts                    // @neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"

    .globl	neon_ldr                        // @neon_ldr
neon_ldr:
    .asciz	"ldr"

    .globl	neon_str                        // @neon_str
neon_str:
    .asciz	"str"

    .globl	neon_load                       // @neon_load
neon_load:
    .asciz	"vload"

    .globl	neon_store                      // @neon_store
neon_store:
    .asciz	"vstore"

    .globl	neon_qword                      // @neon_qword
neon_qword:
    .asciz	"i64x2"

    .globl	neon_zero                       // @neon_zero
neon_zero:
    .asciz	"0"

    .globl	neon_scalar_load_word           // @neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"

    .globl	neon_scalar_load_wide           // @neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"

    .globl	neon_scalar_store_word          // @neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"

    .globl	neon_scalar_store_wide          // @neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"

    .globl	neon_clear_both                 // @neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"

