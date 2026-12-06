    .file	"<stdin>"
    .text
    .globl	packed_operand                  // -- Begin function packed_operand
    .p2align	2
    .type	packed_operand,@function
packed_operand:                         // @packed_operand
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	.LBB0_4
// %bb.1:                               // %next.7
    ldrb	w8, [x0, #1]
    sub	x19, x8, #120
    cmp	x19, #1
    b.hi	.LBB0_4
// %bb.2:                               // %next.15
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0, #2]
    mov	w9, #28013                      // =0x6d6d
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB0_4
// %bb.3:                               // %next.21
    ldrb	w8, [x0, #4]!
    sub	w8, w8, #58
    cmn	w8, #10
    b.hs	.LBB0_6
.LBB0_4:
    mov	x0, xzr
.LBB0_5:                                // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.LBB0_6:                                // %next.31
    mov	x20, x1
    bl	asmx_literal
    cbz	x0, .LBB0_5
// %bb.7:                               // %next.38
    ldr	x0, [x20]
    strb	w19, [x20, #64]
    bl	asmx_x86_packed_name
    b	.LBB0_5
.Lfunc_end0:
    .size	packed_operand, .Lfunc_end0-packed_operand
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function packed_copy
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	packed_copy
    .p2align	2
    .type	packed_copy,@function
packed_copy:                            // @packed_copy
    .cfi_startproc
// %bb.0:                               // %entry
    stp	d9, d8, [sp, #-64]!             // 16-byte Folded Spill
    stp	x30, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    .cfi_offset b8, -56
    .cfi_offset b9, -64
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    ldr	q2, [x9, :lo12:.LCPI1_1]
    adrp	x8, .LCPI1_2
    adrp	x9, .LCPI1_3
    dup	v3.2d, x3
    ldr	q4, [x8, :lo12:.LCPI1_2]
    ldr	q5, [x9, :lo12:.LCPI1_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x9, :got:packed_copy_word
    adrp	x11, :got:packed_zero_word
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	w8, #4                          // =0x4
    cmp	x4, #0
    ldr	x9, [x9, :got_lo12:packed_copy_word]
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    mov	w10, #2                         // =0x2
    uzp1	v3.4s, v3.4s, v4.4s
    ldr	x11, [x11, :got_lo12:packed_zero_word]
    csel	x23, x10, x8, eq
    cmp	x3, #0
    mov	x19, x2
    mov	x20, x1
    mov	x22, xzr
    csel	x21, x11, x9, eq
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v8.8b, v0.8h
    xtn	v9.8b, v1.8h
.LBB1_1:                                // %next.61
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    str	d9, [x20, #16]
    mov	v0.b[0], w22
    stp	d0, d8, [x20]
    bl	asmx_render
    add	x22, x22, #1
    cmp	x23, x22
    b.ne	.LBB1_1
// %bb.2:                               // %bb.complete
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    mov	w0, #1                          // =0x1
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x30, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	d9, d8, [sp], #64               // 16-byte Folded Reload
    ret
.Lfunc_end1:
    .size	packed_copy, .Lfunc_end1-packed_copy
    .cfi_endproc
                                        // -- End function
    .globl	packed_access                   // -- Begin function packed_access
    .p2align	2
    .type	packed_access,@function
packed_access:                          // @packed_access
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
    mov	x19, x1
    mov	x1, x2
    mov	x2, x3
    mov	x3, x19
    mov	x21, x6
    mov	x22, x5
    mov	x20, x4
    bl	asmx_x86_address
    cbz	x0, .LBB2_2
// %bb.1:                               // %next.104
    adrp	x8, :got:packed_shapes
    adrp	x9, :got:packed_vstore
    adrp	x12, :got:packed_vload
    ldr	x8, [x8, :got_lo12:packed_shapes]
    ldr	x9, [x9, :got_lo12:packed_vstore]
    cmp	x21, #0
    ldp	x10, x11, [x19, #16]
    ldr	x12, [x12, :got_lo12:packed_vload]
    add	x8, x8, x22, lsl #3
    mov	x1, x19
    mov	x7, xzr
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    csel	x2, x12, x9, eq
    csel	x4, x20, x10, eq
    csel	x6, x11, x20, eq
    csel	x5, x10, x11, eq
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    add	x3, x8, #48
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    b	asmx_expand_native_vector
.LBB2_2:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	packed_access, .Lfunc_end2-packed_access
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_x86_packed           // -- Begin function asmx_lower_x86_packed
    .p2align	2
    .type	asmx_lower_x86_packed,@function
asmx_lower_x86_packed:                  // @asmx_lower_x86_packed
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #128
    stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 128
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
    mov	x19, x1
    ldr	x21, [x2]
    adrp	x1, :got:packed_vzero
    ldr	x1, [x1, :got_lo12:packed_vzero]
    mov	x20, x0
    mov	x22, x3
    mov	x0, x21
    mov	x24, x2
    bl	asmx_streq
    cbz	x0, .LBB3_4
// %bb.1:                               // %bb.zero_all_upper
    cmp	x22, #1
    b.ne	.LBB3_5
// %bb.2:                               // %next.635.preheader
    mov	x0, xzr
    bl	asmx_x86_packed_name
    adrp	x21, :got:packed_zero_upper
    mov	x3, x0
    mov	x0, x20
    ldr	x21, [x21, :got_lo12:packed_zero_upper]
    mov	x2, x19
    mov	x1, x21
    bl	asmx_render
    mov	x20, x0
    mov	w0, #1                          // =0x1
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #2                          // =0x2
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #3                          // =0x3
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #4                          // =0x4
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #5                          // =0x5
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #6                          // =0x6
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #7                          // =0x7
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #8                          // =0x8
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #9                          // =0x9
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #10                         // =0xa
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #11                         // =0xb
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #12                         // =0xc
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #13                         // =0xd
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #14                         // =0xe
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #15                         // =0xf
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
.LBB3_3:                                // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB3_6
.LBB3_4:                                // %next.167
    cmp	x22, #4
    b.hs	.LBB3_7
.LBB3_5:
    mov	x0, xzr
.LBB3_6:                                // %common.ret
    ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
    add	sp, sp, #128
    ret
.LBB3_7:                                // %next.171
    mov	x8, x21
    adrp	x1, :got:packed_operations
    mov	w2, #10                         // =0xa
    ldrb	w29, [x8], #1
    ldr	x1, [x1, :got_lo12:packed_operations]
    cmp	w29, #118
    csel	x0, x21, x8, ne
    bl	asmx_x86_find
    cbz	x0, .LBB3_6
// %bb.8:                               // %next.187
    ldrb	w21, [x0, #8]
    cbz	w21, .LBB3_20
// %bb.9:                               // %next.193
    cmp	w29, #118
    cset	w8, eq
    cmp	w21, #9
    cset	w9, ne
    cset	w23, eq
    ands	w28, w8, w9
    mov	x8, #-4                         // =0xfffffffffffffffc
    mov	x9, #-6                         // =0xfffffffffffffffa
    csel	x8, x9, x8, ne
    add	x25, x8, x22
    cmp	x25, #7
    b.hi	.LBB3_5
// %bb.10:                              // %next.209
    add	x26, x25, #1
    add	x27, x24, #8
    ldr	x8, [x27, x26, lsl #3]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.11:                              // %next.226
    lsl	x22, x22, #3
    ldrb	w9, [x0, #9]
    mov	x1, x19
    add	x8, x24, x22
    str	x9, [sp, #16]                   // 8-byte Spill
    ldur	x0, [x8, #-8]
    bl	packed_operand
    str	x0, [sp, #24]                   // 8-byte Spill
    cbz	x0, .LBB3_6
// %bb.12:                              // %next.240
    ldrb	w8, [x19, #64]
    cmp	w29, #118
    b.eq	.LBB3_14
// %bb.13:                              // %next.240
    tbnz	w8, #0, .LBB3_5
.LBB3_14:                               // %next.249
    str	x8, [sp, #8]                    // 8-byte Spill
    cbz	x25, .LBB3_38
// %bb.15:
    adrp	x4, :got:packed_memory_input
    ldr	x4, [x4, :got_lo12:packed_memory_input]
.LBB3_16:                               // %bb.second_operand
    ldr	x8, [sp, #24]                   // 8-byte Reload
    cmp	w21, #9
    csel	x0, x4, x8, eq
    tbz	w28, #0, .LBB3_40
// %bb.17:                              // %next.274
    add	x8, x24, x22
    ldur	x9, [x8, #-16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_5
// %bb.18:                              // %next.287
    ldur	x0, [x8, #-24]
    mov	x1, x19
    mov	x22, x4
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.19:                              // %next.299
    ldrb	w8, [x19, #64]
    ldr	x28, [sp, #8]                   // 8-byte Reload
    mov	x4, x22
    cmp	w8, w28
    b.ne	.LBB3_5
    b	.LBB3_41
.LBB3_20:                               // %bb.move
    cmp	x22, #4
    b.ne	.LBB3_26
// %bb.21:                              // %bb.move_register
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.22:                              // %next.544
    ldr	x0, [x24, #8]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.23:                              // %next.553
    mov	x23, x0
    ldr	x0, [x24, #24]
    ldrb	w28, [x19, #64]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.24:                              // %next.564
    ldrb	w8, [x19, #64]
    and	x9, x28, #0x1
    cmp	w29, #118
    csel	x9, xzr, x9, eq
    cmp	w8, w28
    csinc	x8, x9, xzr, eq
    cbnz	x8, .LBB3_5
// %bb.25:                              // %next.579
    mov	x22, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          // =0x2
    bl	asmx_x86_sync_low
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
    b	.LBB3_44
.LBB3_26:                               // %next.438
    sub	x8, x22, #12
    cmn	x8, #6
    b.lo	.LBB3_5
// %bb.27:                              // %next.444
    mov	x25, x24
    mov	x1, x19
    ldr	x0, [x25, #8]!
    bl	packed_operand
    mov	x23, x0
    cbz	x0, .LBB3_34
// %bb.28:                              // %bb.store
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.29:                              // %bb.memory.thread
    ldrb	w28, [x19, #64]
    cmp	w29, #118
    b.eq	.LBB3_31
// %bb.30:                              // %bb.memory.thread
    tbnz	w28, #0, .LBB3_5
.LBB3_31:                               // %next.509
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          // =0x2
    add	x25, x24, #24
    sub	x26, x22, #3
    bl	asmx_x86_sync_low
    mov	x1, x0
    mov	w0, #1                          // =0x1
    mov	x22, x23
.LBB3_32:                               // %bb.transferred
    mov	x6, x0
    mov	x0, x1
    mov	x1, x19
    mov	x2, x25
    mov	x3, x26
    mov	x4, x22
    mov	x5, x28
    bl	packed_access
    cmp	x0, #0
    mov	x8, x0
    cset	w0, ne
    cbnz	x23, .LBB3_6
// %bb.33:                              // %bb.transferred
    cbnz	x8, .LBB3_45
    b	.LBB3_6
.LBB3_34:                               // %next.453
    sub	x26, x22, #3
    lsl	x8, x26, #3
    ldr	x9, [x25, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_5
// %bb.35:                              // %next.468
    add	x8, x24, x8
    mov	x1, x19
    ldr	x0, [x8, #16]
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.36:                              // %bb.memory
    ldrb	w28, [x19, #64]
    mov	x22, x0
    cmp	w29, #118
    mov	x0, xzr
    mov	x1, x20
    b.eq	.LBB3_32
// %bb.37:                              // %bb.memory
    tbnz	w28, #0, .LBB3_6
    b	.LBB3_32
.LBB3_38:                               // %next.252
    ldr	x0, [x27]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.39:                              // %next.261
    ldrb	w8, [x19, #64]
    ldr	x9, [sp, #8]                    // 8-byte Reload
    mov	x4, x0
    cmp	w8, w9
    b.ne	.LBB3_5
    b	.LBB3_16
.LBB3_40:
    ldr	x28, [sp, #8]                   // 8-byte Reload
.LBB3_41:                               // %bb.arithmetic
    cmp	w21, #5
    b.ne	.LBB3_48
// %bb.42:                              // %bb.arithmetic
    cmp	x0, x4
    b.ne	.LBB3_48
// %bb.43:                              // %bb.zero_vector
    ldr	x22, [sp, #24]                  // 8-byte Reload
    mov	x0, x20
    mov	x1, x19
    mov	x3, xzr
    mov	x2, x22
.LBB3_44:                               // %bb.updated
    mov	x4, x28
    bl	packed_copy
.LBB3_45:                               // %bb.updated
    mov	x0, x20
    bl	strlen
    add	x0, x20, x0
    mov	x1, x19
    mov	x2, x22
    mov	w3, #3                          // =0x3
    bl	asmx_x86_sync_low
    mov	x2, x0
    cmp	w29, #118
    mov	w0, #1                          // =0x1
    b.ne	.LBB3_6
// %bb.46:                              // %bb.updated
    cbnz	x28, .LBB3_6
// %bb.47:                              // %next.616
    adrp	x1, :got:packed_zero_upper
    mov	x0, x2
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:packed_zero_upper]
    mov	x3, x22
    b	.LBB3_3
.LBB3_48:                               // %next.316
    cmp	w21, #6
    ccmp	w21, #15, #4, ne
    csel	x22, x4, x0, eq
    csel	x24, x0, x4, eq
    cbz	x25, .LBB3_52
// %bb.49:                              // %next.351
    mov	x0, x20
    mov	x1, x19
    mov	x2, x27
    mov	x3, x26
    mov	x5, x28
    mov	x6, xzr
    bl	packed_access
    cbz	x0, .LBB3_6
// %bb.50:                              // %next.369
    mov	x0, x20
    mov	x27, x22
    bl	strlen
    cmp	w21, #9
    add	x0, x20, x0
    b.ne	.LBB3_53
// %bb.51:
    ldp	x25, x22, [sp, #16]             // 16-byte Folded Reload
    b	.LBB3_57
.LBB3_52:                               // %bb.join_first
    mov	x25, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    mov	w3, #2                          // =0x2
    mov	x27, x22
    mov	x22, x4
    bl	asmx_x86_sync_low
    cmp	x25, x22
    ldp	x25, x22, [sp, #16]             // 16-byte Folded Reload
    b.ne	.LBB3_55
    b	.LBB3_57
.LBB3_53:                               // %next.377
    ldp	x25, x22, [sp, #16]             // 16-byte Folded Reload
    cmp	w21, #6
    b.eq	.LBB3_55
// %bb.54:                              // %next.377
    cmp	w21, #15
    b.ne	.LBB3_58
.LBB3_55:                               // %bb.join_second
    mov	x1, x19
    mov	x2, x24
.LBB3_56:                               // %bb.expanded
    mov	w3, #2                          // =0x2
    bl	asmx_x86_sync_low
.LBB3_57:                               // %bb.expanded
    adrp	x8, :got:packed_shapes
    mov	w9, #12                         // =0xc
    adrp	x10, :got:packed_portable
    ldr	x8, [x8, :got_lo12:packed_shapes]
    ldr	x10, [x10, :got_lo12:packed_portable]
    umaddl	x2, w21, w9, x10
    mov	x1, x19
    mov	x4, x22
    mov	x5, x27
    add	x8, x8, x25, lsl #4
    mov	x6, x24
    mov	x7, x23
    add	x3, x8, x28, lsl #3
    bl	asmx_expand_native_vector
    cbnz	x0, .LBB3_45
    b	.LBB3_6
.LBB3_58:                               // %next.379
    mov	x1, x19
    mov	x2, x27
    b	.LBB3_56
.Lfunc_end3:
    .size	asmx_lower_x86_packed, .Lfunc_end3-asmx_lower_x86_packed
    .cfi_endproc
                                        // -- End function
    .type	packed_operations,@object       // @packed_operations
    .section	.rodata,"a",@progbits
    .globl	packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"
    .size	packed_operations, 541

    .type	packed_portable,@object         // @packed_portable
    .globl	packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"
    .size	packed_portable, 192

    .type	packed_shapes,@object           // @packed_shapes
    .globl	packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"
    .size	packed_shapes, 96

    .type	packed_vzero,@object            // @packed_vzero
    .globl	packed_vzero
packed_vzero:
    .asciz	"vzeroupper"
    .size	packed_vzero, 11

    .type	packed_vload,@object            // @packed_vload
    .globl	packed_vload
packed_vload:
    .asciz	"vload"
    .size	packed_vload, 6

    .type	packed_vstore,@object           // @packed_vstore
    .globl	packed_vstore
packed_vstore:
    .asciz	"vstore"
    .size	packed_vstore, 7

    .type	packed_memory_input,@object     // @packed_memory_input
    .globl	packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"
    .size	packed_memory_input, 15

    .type	packed_copy_word,@object        // @packed_copy_word
    .globl	packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"
    .size	packed_copy_word, 40

    .type	packed_zero_word,@object        // @packed_zero_word
    .globl	packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"
    .size	packed_zero_word, 27

    .type	packed_zero_upper,@object       // @packed_zero_upper
    .globl	packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"
    .size	packed_zero_upper, 51

    .section	".note.GNU-stack","",@progbits
