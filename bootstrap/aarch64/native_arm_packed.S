    .file	"<stdin>"
    .text
    .globl	neon_find                       // -- Begin function neon_find
    .p2align	2
    .type	neon_find,@function
neon_find:                              // @neon_find
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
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
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	neon_find, .Lfunc_end0-neon_find
    .cfi_endproc
                                        // -- End function
    .globl	neon_character                  // -- Begin function neon_character
    .p2align	2
    .type	neon_character,@function
neon_character:                         // @neon_character
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
.Lfunc_end1:
    .size	neon_character, .Lfunc_end1-neon_character
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	neon_arranged_register,@function
neon_arranged_register:                 // @neon_arranged_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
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
    adrp	x20, :got:neon_layouts
    mov	x22, x0
    mov	x19, x1
    ldr	x20, [x20, :got_lo12:neon_layouts]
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
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	neon_arranged_register, .Lfunc_end2-neon_arranged_register
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	neon_memory,@function
neon_memory:                            // @neon_memory
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x27, [sp, #-80]!           // 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w30, -80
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
    adrp	x22, :got:neon_zero
    mov	x9, x26
    ldr	x22, [x22, :got_lo12:neon_zero]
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
    adrp	x2, :got:neon_store
    mov	x8, x0
    mov	x6, x20
    ldr	x2, [x2, :got_lo12:neon_store]
    b	.LBB3_22
.LBB3_17:
    mov	x0, xzr
.LBB3_18:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x27, [sp], #80             // 16-byte Folded Reload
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
    adrp	x8, :got:neon_scalar_load_wide
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    adrp	x9, :got:neon_scalar_load_word
    uzp1	v3.4s, v5.4s, v3.4s
    adrp	x10, :got:neon_scalar_store_wide
    adrp	x11, :got:neon_scalar_store_word
    ldr	x8, [x8, :got_lo12:neon_scalar_load_wide]
    ldr	x9, [x9, :got_lo12:neon_scalar_load_word]
    ldr	x10, [x10, :got_lo12:neon_scalar_store_wide]
    uzp1	v0.8h, v6.8h, v0.8h
    ldr	x11, [x11, :got_lo12:neon_scalar_store_word]
    cmp	w25, #115
    uzp1	v2.8h, v7.8h, v4.8h
    csel	x8, x9, x8, eq
    mov	x0, x21
    uzp1	v1.8h, v1.8h, v3.8h
    csel	x9, x11, x10, eq
    cmp	x24, #0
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
    adrp	x2, :got:neon_load
    mov	x6, x22
    mov	x22, x0
    ldr	x2, [x2, :got_lo12:neon_load]
    mov	x21, x20
.LBB3_22:                               // %bb.exchange
    adrp	x3, :got:neon_qword
    mov	x0, x8
    mov	x1, x19
    ldr	x3, [x3, :got_lo12:neon_qword]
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
.Lfunc_end3:
    .size	neon_memory, .Lfunc_end3-neon_memory
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_arm_packed           // -- Begin function asmx_lower_arm_packed
    .p2align	2
    .type	asmx_lower_arm_packed,@function
asmx_lower_arm_packed:                  // @asmx_lower_arm_packed
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-96]!                // 8-byte Folded Spill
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
    .cfi_offset w30, -96
    cmp	x3, #4
    b.hs	.LBB4_3
.LBB4_1:
    mov	x0, xzr
.LBB4_2:                                // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB4_3:                                // %next.320
    mov	x19, x1
    ldr	x23, [x2]
    adrp	x1, :got:neon_ldr
    ldr	x1, [x1, :got_lo12:neon_ldr]
    mov	x21, x0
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
    adrp	x1, :got:neon_str
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:neon_str]
    bl	asmx_streq
    cbz	x0, .LBB4_8
// %bb.6:                               // %bb.store
    mov	x0, x21
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    mov	w4, #1                          // =0x1
.LBB4_7:                                // %bb.load
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    b	neon_memory
.LBB4_8:                                // %next.6.i.preheader
    adrp	x24, :got:neon_codes
    ldr	x24, [x24, :got_lo12:neon_codes]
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
    adrp	x1, :got:neon_clear_both
    mov	x0, x8
    mov	x3, x20
    ldr	x1, [x1, :got_lo12:neon_clear_both]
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
    adrp	x9, :got:neon_portable
    tst	x25, #0x1
    mov	w10, #12                        // =0xc
    ldr	x9, [x9, :got_lo12:neon_portable]
    mov	w11, #4                         // =0x4
    mov	x28, x0
    csel	x27, x11, x10, eq
    tst	x25, #0x8
    mov	x1, x2
    add	x21, x9, x23, lsl #3
    csel	x23, x0, x22, eq
    csel	x24, x22, x0, eq
    mov	x0, x8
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
.Lfunc_end4:
    .size	asmx_lower_arm_packed, .Lfunc_end4-asmx_lower_arm_packed
    .cfi_endproc
                                        // -- End function
    .type	neon_codes,@object              // @neon_codes
    .section	.rodata,"a",@progbits
    .globl	neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"
    .size	neon_codes, 171

    .type	neon_portable,@object           // @neon_portable
    .globl	neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"
    .size	neon_portable, 88

    .type	neon_layouts,@object            // @neon_layouts
    .globl	neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"
    .size	neon_layouts, 161

    .type	neon_ldr,@object                // @neon_ldr
    .globl	neon_ldr
neon_ldr:
    .asciz	"ldr"
    .size	neon_ldr, 4

    .type	neon_str,@object                // @neon_str
    .globl	neon_str
neon_str:
    .asciz	"str"
    .size	neon_str, 4

    .type	neon_load,@object               // @neon_load
    .globl	neon_load
neon_load:
    .asciz	"vload"
    .size	neon_load, 6

    .type	neon_store,@object              // @neon_store
    .globl	neon_store
neon_store:
    .asciz	"vstore"
    .size	neon_store, 7

    .type	neon_qword,@object              // @neon_qword
    .globl	neon_qword
neon_qword:
    .asciz	"i64x2"
    .size	neon_qword, 6

    .type	neon_zero,@object               // @neon_zero
    .globl	neon_zero
neon_zero:
    .asciz	"0"
    .size	neon_zero, 2

    .type	neon_scalar_load_word,@object   // @neon_scalar_load_word
    .globl	neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"
    .size	neon_scalar_load_word, 23

    .type	neon_scalar_load_wide,@object   // @neon_scalar_load_wide
    .globl	neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"
    .size	neon_scalar_load_wide, 23

    .type	neon_scalar_store_word,@object  // @neon_scalar_store_word
    .globl	neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"
    .size	neon_scalar_store_word, 24

    .type	neon_scalar_store_wide,@object  // @neon_scalar_store_wide
    .globl	neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"
    .size	neon_scalar_store_wide, 24

    .type	neon_clear_both,@object         // @neon_clear_both
    .globl	neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"
    .size	neon_clear_both, 40

    .section	".note.GNU-stack","",@progbits
