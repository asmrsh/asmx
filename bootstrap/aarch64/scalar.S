    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function scalar_instruction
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
    .globl	scalar_instruction
    .p2align	2
    .type	scalar_instruction,@function
scalar_instruction:                     // @scalar_instruction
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
    adrp	x20, :got:scalar_operations
    adrp	x22, :got:scalar_narrow
    adrp	x23, :got:scalar_narrow_signed
    ldr	x20, [x20, :got_lo12:scalar_operations]
    ldr	x22, [x22, :got_lo12:scalar_narrow]
    ldr	x23, [x23, :got_lo12:scalar_narrow_signed]
    mov	x19, x1
    mov	x21, x0
    mov	x25, xzr
    b	.LBB0_2
.LBB0_1:                                // %bb.next
                                        //   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x20, #8]!
    add	x25, x25, #1
    cbz	w8, .LBB0_12
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_8
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    cmp	x25, #8
    b.hi	.LBB0_1
// %bb.4:                               // %next.17
                                        //   in Loop: Header=BB0_2 Depth=1
    mov	x0, x20
    bl	strlen
    mov	x24, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x24
    bl	strncmp
    cbnz	w0, .LBB0_1
// %bb.5:                               // %next.29
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB0_20
// %bb.6:                               // %next.40
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x23
    bl	asmx_streq
    cbz	x0, .LBB0_1
// %bb.7:                               // %bb.narrow_signed
    cmp	x25, #5
    mov	w8, #768                        // =0x300
    b	.LBB0_9
.LBB0_8:                                // %bb.plain
    cmp	x25, #5
    cset	w8, hi
    cmp	x25, #8
.LBB0_9:                                // %bb.found
    cinc	x22, x8, hi
.LBB0_10:                               // %bb.found
    adrp	x8, .LCPI0_0
    adrp	x9, .LCPI0_1
    dup	v0.2d, x20
    ldr	q1, [x8, :lo12:.LCPI0_0]
    ldr	q2, [x9, :lo12:.LCPI0_1]
    adrp	x8, .LCPI0_2
    dup	v3.2d, x22
    adrp	x9, .LCPI0_3
    ldr	q4, [x8, :lo12:.LCPI0_2]
    ldr	q5, [x9, :lo12:.LCPI0_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	w0, #1                          // =0x1
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
.LBB0_11:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB0_12:                               // %next.72.preheader
    adrp	x20, :got:scalar_wide_arithmetic
    mov	w22, #3                         // =0x3
    ldr	x20, [x20, :got_lo12:scalar_wide_arithmetic]
.LBB0_13:                               // %next.72
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_10
// %bb.14:                              // %next.79
                                        //   in Loop: Header=BB0_13 Depth=1
    ldrb	w8, [x20, #8]!
    add	x22, x22, #1
    cbnz	w8, .LBB0_13
// %bb.15:                              // %next.88.preheader
    adrp	x20, :got:scalar_memory_operations
    ldr	x20, [x20, :got_lo12:scalar_memory_operations]
.LBB0_16:                               // %next.88
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_19
// %bb.17:                              // %next.95
                                        //   in Loop: Header=BB0_16 Depth=1
    ldrb	w8, [x20, #9]!
    cbnz	w8, .LBB0_16
// %bb.18:
    mov	x0, xzr
    b	.LBB0_11
.LBB0_19:                               // %bb.memory_found
    ldrb	w22, [x20, #8]
    b	.LBB0_10
.LBB0_20:                               // %bb.narrow_unsigned
    cmp	x25, #5
    mov	w8, #256                        // =0x100
    b	.LBB0_9
.Lfunc_end0:
    .size	scalar_instruction, .Lfunc_end0-scalar_instruction
    .cfi_endproc
                                        // -- End function
    .globl	scalar_has_wide_words           // -- Begin function scalar_has_wide_words
    .p2align	2
    .type	scalar_has_wide_words,@function
scalar_has_wide_words:                  // @scalar_has_wide_words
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
    cbz	x0, .LBB1_5
// %bb.1:                               // %bb.next.preheader
    adrp	x21, :got:scalar_wide_targets
    mov	x20, x0
    mov	w19, #1                         // =0x1
    ldr	x21, [x21, :got_lo12:scalar_wide_targets]
    b	.LBB1_3
.LBB1_2:                                // %bb.advance
                                        //   in Loop: Header=BB1_3 Depth=1
    add	x21, x21, x22
    ldrb	w8, [x21, #1]!
    cbz	w8, .LBB1_5
.LBB1_3:                                // %next.115
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x22
    bl	strncmp
    cbnz	w0, .LBB1_2
// %bb.4:                               // %next.127
                                        //   in Loop: Header=BB1_3 Depth=1
    ldrb	w8, [x20, x22]
    cmp	w8, #45
    b.ne	.LBB1_2
    b	.LBB1_6
.LBB1_5:
    mov	x19, xzr
.LBB1_6:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	scalar_has_wide_words, .Lfunc_end1-scalar_has_wide_words
    .cfi_endproc
                                        // -- End function
    .globl	scalar_soft_divide              // -- Begin function scalar_soft_divide
    .p2align	2
    .type	scalar_soft_divide,@function
scalar_soft_divide:                     // @scalar_soft_divide
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    adrp	x8, :got:ir_div_unsigned_inputs
    adrp	x9, :got:ir_div_signed_inputs
    mov	x19, x1
    ldr	x8, [x8, :got_lo12:ir_div_unsigned_inputs]
    ldr	x9, [x9, :got_lo12:ir_div_signed_inputs]
    tst	x2, #0x1
    mov	x20, x2
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:ir_div_software
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:ir_div_software]
    bl	asmx_render
    adrp	x1, :got:ir_div_soft_magnitude
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:ir_div_soft_magnitude]
    bl	asmx_render
    adrp	x8, :got:ir_div_soft_quotient
    adrp	x9, :got:ir_div_soft_remainder
    cmp	x20, #4
    ldr	x8, [x8, :got_lo12:ir_div_soft_quotient]
    ldr	x9, [x9, :got_lo12:ir_div_soft_remainder]
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, hi
    bl	asmx_render
    tbnz	w20, #0, .LBB2_2
// %bb.1:                               // %bb.apply_sign
    adrp	x8, :got:ir_div_soft_quot_sign
    adrp	x9, :got:ir_div_soft_rem_sign
    cmp	x20, #4
    ldr	x8, [x8, :got_lo12:ir_div_soft_quot_sign]
    ldr	x9, [x9, :got_lo12:ir_div_soft_rem_sign]
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, hi
    bl	asmx_render
    adrp	x1, :got:ir_div_soft_sign_result
    ldr	x1, [x1, :got_lo12:ir_div_soft_sign_result]
    b	.LBB2_3
.LBB2_2:                                // %next.196
    adrp	x1, :got:ir_div_soft_result
    ldr	x1, [x1, :got_lo12:ir_div_soft_result]
.LBB2_3:                                // %next.196
    mov	x2, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    mov	x3, xzr
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	asmx_render
.Lfunc_end2:
    .size	scalar_soft_divide, .Lfunc_end2-scalar_soft_divide
    .cfi_endproc
                                        // -- End function
    .globl	scalar_soft_mulhi               // -- Begin function scalar_soft_mulhi
    .p2align	2
    .type	scalar_soft_mulhi,@function
scalar_soft_mulhi:                      // @scalar_soft_mulhi
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x20, x1
    adrp	x1, :got:ir_mulhi_software
    mov	x19, x2
    ldr	x1, [x1, :got_lo12:ir_mulhi_software]
    mov	x2, x20
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, :got:ir_mulhi_lsign
    adrp	x9, :got:ir_mulhi_lzero
    cmp	x19, #7
    ldr	x8, [x8, :got_lo12:ir_mulhi_lsign]
    ldr	x9, [x9, :got_lo12:ir_mulhi_lzero]
    mov	x2, x20
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x8, :got:ir_mulhi_rzero
    adrp	x9, :got:ir_mulhi_rsign
    cmp	x19, #8
    ldr	x8, [x8, :got_lo12:ir_mulhi_rzero]
    ldr	x9, [x9, :got_lo12:ir_mulhi_rsign]
    mov	x2, x20
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:ir_mulhi_result
    mov	x2, x20
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:ir_mulhi_result]
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	asmx_render
.Lfunc_end3:
    .size	scalar_soft_mulhi, .Lfunc_end3-scalar_soft_mulhi
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_scalar
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_emit_scalar
    .p2align	2
    .type	asmx_emit_scalar,@function
asmx_emit_scalar:                       // @asmx_emit_scalar
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #4
    b.hs	.LBB4_2
// %bb.1:
    mov	w0, #1                          // =0x1
    ret
.LBB4_2:                                // %next.297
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
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_40
// %bb.3:                               // %next.305
    ldr	x19, [x2, #8]
    cmp	x1, #4
    b.eq	.LBB4_22
// %bb.4:                               // %next.305
    cmp	x1, #8
    add	x27, x3, #32
    b.eq	.LBB4_13
// %bb.5:                               // %next.305
    cmp	x1, #6
    b.ne	.LBB4_40
// %bb.6:                               // %bb.binary
    ldr	x8, [x0, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_40
// %bb.7:                               // %next.323
    mov	x26, x0
    ldr	x0, [x0]
    add	x1, x3, #96
    mov	x24, x5
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    bl	scalar_instruction
    cbz	x0, .LBB4_40
// %bb.8:                               // %next.332
    ldp	x28, x23, [x20, #96]
    mov	w8, #8                          // =0x8
    mov	w9, #24                         // =0x18
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    tst	x23, #0x40
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x26]
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.9:                               // %next.354
    tst	x23, #0x40
    mov	w8, #24                         // =0x18
    mov	w9, #40                         // =0x28
    csel	x8, x9, x8, eq
    add	x1, x20, #32
    mov	x2, x22
    ldr	x0, [x8, x26]
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.10:                              // %next.368
    ldr	x25, [x22, #16]
    adrp	x8, .LCPI4_0
    adrp	x10, .LCPI4_1
    ldr	q0, [x8, :lo12:.LCPI4_0]
    ldr	q1, [x10, :lo12:.LCPI4_1]
    adrp	x10, .LCPI4_2
    add	x8, x25, #1
    dup	v2.2d, x25
    ldr	q4, [x10, :lo12:.LCPI4_2]
    dup	v3.2d, x8
    adrp	x8, .LCPI4_3
    dup	v6.2d, x20
    ldr	q5, [x8, :lo12:.LCPI4_3]
    dup	v21.2d, x27
    dup	v22.2d, x28
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v18.2d, v3.2d, v0.2d
    ushl	v19.2d, v3.2d, v1.2d
    ushl	v20.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ushl	v23.2d, v6.2d, v0.2d
    ushl	v24.2d, v6.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    mov	w9, #80                         // =0x50
    uzp1	v2.4s, v2.4s, v17.4s
    ushl	v17.2d, v6.2d, v4.2d
    uzp1	v16.4s, v19.4s, v18.4s
    uzp1	v3.4s, v3.4s, v20.4s
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v18.2d, v21.2d, v0.2d
    ushl	v19.2d, v21.2d, v1.2d
    ushl	v20.2d, v21.2d, v4.2d
    mov	x8, x20
    ushl	v21.2d, v21.2d, v5.2d
    ushl	v0.2d, v22.2d, v0.2d
    tst	x23, x9
    ushl	v1.2d, v22.2d, v1.2d
    ushl	v4.2d, v22.2d, v4.2d
    ushl	v5.2d, v22.2d, v5.2d
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v17.4s, v24.4s, v23.4s
    uzp1	v18.4s, v19.4s, v18.4s
    uzp1	v20.4s, v21.4s, v20.4s
    uzp1	v3.8h, v16.8h, v3.8h
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v7.8h, v2.8h
    uzp1	v2.8h, v17.8h, v6.8h
    uzp1	v5.8h, v18.8h, v20.8h
    xtn	v3.8b, v3.8h
    uzp1	v0.8h, v0.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v4.8b, v5.8h
    str	d3, [x22, #16]
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x20, #96]
    stp	d4, d0, [x20, #112]
    b.eq	.LBB4_35
// %bb.11:                              // %bb.address
    adrp	x1, :got:ir_scalar_address
    add	x0, x8, #128
    add	x2, x8, #96
    ldr	x1, [x1, :got_lo12:ir_scalar_address]
    mov	x3, xzr
    bl	asmx_render
    tbnz	w23, #6, .LBB4_39
// %bb.12:                              // %next.602
    add	x1, x20, #96
    and	x2, x23, #0xf
    and	x3, x23, #0x20
    mov	x4, x25
    bl	asmx_render_load
    b	.LBB4_31
.LBB4_13:                               // %bb.selection
    adrp	x1, :got:scalar_select
    mov	x26, x0
    ldr	x0, [x0]
    ldr	x1, [x1, :got_lo12:scalar_select]
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    bl	asmx_streq
    cbz	x0, .LBB4_40
// %bb.14:                              // %next.756
    ldr	x9, [x26, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_40
// %bb.15:                              // %next.764
    ldr	x9, [x26, #48]
    mov	x8, x26
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_40
// %bb.16:                              // %next.772
    ldr	x0, [x8, #24]
    mov	x2, x22
    mov	x1, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.17:                              // %next.785
    ldr	x0, [x26, #40]
    add	x1, x20, #32
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.18:                              // %next.798
    ldr	x0, [x26, #56]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    add	x23, x20, #64
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.19:                              // %next.813
    ldr	x9, [x22, #16]
    adrp	x10, .LCPI4_0
    dup	v6.2d, x20
    ldr	q0, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_1
    dup	v21.2d, x27
    ldr	q1, [x10, :lo12:.LCPI4_1]
    add	x10, x9, #1
    dup	v2.2d, x9
    adrp	x9, .LCPI4_2
    dup	v3.2d, x10
    adrp	x10, .LCPI4_3
    ldr	q4, [x9, :lo12:.LCPI4_2]
    ldr	q5, [x10, :lo12:.LCPI4_3]
    dup	v22.2d, x23
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    ushl	v23.2d, v6.2d, v0.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v18.2d, v3.2d, v0.2d
    ushl	v19.2d, v3.2d, v1.2d
    ushl	v20.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ushl	v24.2d, v6.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    adrp	x1, :got:ir_scalar_select
    uzp1	v2.4s, v2.4s, v17.4s
    ushl	v17.2d, v6.2d, v4.2d
    ushl	v6.2d, v6.2d, v5.2d
    uzp1	v3.4s, v3.4s, v20.4s
    uzp1	v16.4s, v19.4s, v18.4s
    ushl	v18.2d, v21.2d, v0.2d
    ushl	v19.2d, v21.2d, v1.2d
    ushl	v20.2d, v21.2d, v4.2d
    add	x0, x20, #128
    ushl	v21.2d, v21.2d, v5.2d
    ushl	v0.2d, v22.2d, v0.2d
    ushl	v1.2d, v22.2d, v1.2d
    ushl	v4.2d, v22.2d, v4.2d
    ushl	v5.2d, v22.2d, v5.2d
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v17.4s, v24.4s, v23.4s
    uzp1	v18.4s, v19.4s, v18.4s
    uzp1	v3.8h, v16.8h, v3.8h
    uzp1	v20.4s, v21.4s, v20.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v7.8h, v2.8h
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v2.8h, v17.8h, v6.8h
    xtn	v3.8b, v3.8h
    uzp1	v5.8h, v18.8h, v20.8h
    xtn	v1.8b, v1.8h
    uzp1	v0.8h, v0.8h, v4.8h
    xtn	v2.8b, v2.8h
    str	d3, [x22, #16]
    xtn	v4.8b, v5.8h
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x20, #96]
    stp	d4, d0, [x20, #112]
    ldr	x1, [x1, :got_lo12:ir_scalar_select]
.LBB4_20:                               // %bb.assign
    add	x2, x20, #96
.LBB4_21:                               // %bb.assign
    mov	x3, xzr
    b	.LBB4_30
.LBB4_22:                               // %bb.move
    ldr	x24, [x0]
    adrp	x1, :got:scalar_move
    mov	x26, x0
    ldr	x1, [x1, :got_lo12:scalar_move]
    mov	x22, x2
    mov	x21, x4
    mov	x0, x24
    mov	x20, x3
    bl	asmx_streq
    cbz	x0, .LBB4_26
// %bb.23:                              // %bb.direct_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.24:                              // %next.722
    ldr	x23, [x26, #8]
    mov	x1, x22
    mov	x2, x21
    mov	x0, x23
    bl	asmx_write_register
    cbz	x0, .LBB4_40
// %bb.25:                              // %next.733
    adrp	x9, .LCPI4_0
    dup	v0.2d, x20
    adrp	x10, .LCPI4_1
    adrp	x11, .LCPI4_2
    ldr	q1, [x9, :lo12:.LCPI4_0]
    adrp	x9, .LCPI4_3
    ldr	q2, [x10, :lo12:.LCPI4_1]
    ldr	q3, [x11, :lo12:.LCPI4_2]
    ldr	q4, [x9, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:ir_scalar_move
    add	x0, x20, #128
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x20, #96
    mov	x3, x23
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #104]
    ldr	x1, [x1, :got_lo12:ir_scalar_move]
    b	.LBB4_33
.LBB4_26:                               // %next.651
    adrp	x1, :got:scalar_move32
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:scalar_move32]
    bl	asmx_streq
    mov	x23, x0
    cbnz	x0, .LBB4_28
// %bb.27:                              // %next.659
    adrp	x1, :got:scalar_move32s
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:scalar_move32s]
    bl	asmx_streq
    cbz	x0, .LBB4_40
.LBB4_28:                               // %bb.narrow_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_40
// %bb.29:                              // %next.680
    ldr	x9, [x22, #16]
    adrp	x10, .LCPI4_0
    dup	v1.2d, x20
    ldr	q3, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_3
    adrp	x1, :got:ir_narrow_move
    add	x11, x9, #1
    dup	v0.2d, x9
    adrp	x9, .LCPI4_1
    dup	v2.2d, x11
    adrp	x11, .LCPI4_2
    ldr	q4, [x9, :lo12:.LCPI4_1]
    ldr	q5, [x11, :lo12:.LCPI4_2]
    ldr	q6, [x10, :lo12:.LCPI4_3]
    ushl	v7.2d, v1.2d, v3.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v19.2d, v0.2d, v4.2d
    adrp	x9, :got:ir_zero_extend
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v18.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v20.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v1.2d, v1.2d, v6.2d
    uzp1	v3.4s, v17.4s, v3.4s
    uzp1	v6.4s, v19.4s, v16.4s
    adrp	x10, :got:ir_sign_extend
    uzp1	v2.4s, v2.4s, v18.4s
    uzp1	v0.4s, v0.4s, v20.4s
    ldr	x9, [x9, :got_lo12:ir_zero_extend]
    uzp1	v1.4s, v1.4s, v5.4s
    uzp1	v4.4s, v4.4s, v7.4s
    ldr	x10, [x10, :got_lo12:ir_sign_extend]
    cmp	x23, #0
    add	x0, x20, #128
    add	x2, x20, #96
    csel	x3, x10, x9, eq
    uzp1	v2.8h, v3.8h, v2.8h
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v1.8h, v4.8h, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d2, [x22, #16]
    stp	d0, d1, [x20, #96]
    ldr	x1, [x1, :got_lo12:ir_narrow_move]
.LBB4_30:                               // %bb.assign
    bl	asmx_render
.LBB4_31:                               // %bb.assign
    ldr	x24, [x26, #8]
    mov	x23, x0
    mov	x1, x22
    mov	x2, x21
    mov	x0, x24
    bl	asmx_write_register
    cbz	x0, .LBB4_40
// %bb.32:                              // %next.852
    adrp	x1, :got:ir_scalar_assign
    add	x2, x20, #96
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:ir_scalar_assign]
    mov	x3, x24
.LBB4_33:                               // %bb.write
    bl	asmx_render
.LBB4_34:                               // %bb.write
    add	x0, x20, #128
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB4_41
.LBB4_35:                               // %next.391
    tbnz	w23, #8, .LBB4_42
// %bb.36:                              // %next.395
    cmp	x23, #6
    b.ls	.LBB4_44
// %bb.37:                              // %bb.mulhi
    mov	x0, x24
    bl	scalar_has_wide_words
    cbz	x0, .LBB4_50
// %bb.38:                              // %next.505
    adrp	x24, :got:ir_sign_extend
    adrp	x25, :got:ir_zero_extend
    adrp	x1, :got:ir_mulhi_left
    ldr	x24, [x24, :got_lo12:ir_sign_extend]
    ldr	x25, [x25, :got_lo12:ir_zero_extend]
    cmp	x23, #7
    ldr	x1, [x1, :got_lo12:ir_mulhi_left]
    add	x0, x20, #128
    add	x2, x20, #96
    csel	x3, x25, x24, eq
    bl	asmx_render
    adrp	x1, :got:ir_mulhi_right
    cmp	x23, #8
    add	x2, x20, #96
    ldr	x1, [x1, :got_lo12:ir_mulhi_right]
    csel	x3, x24, x25, eq
    b	.LBB4_30
.LBB4_39:                               // %bb.write_memory
    mov	x24, x0
    ldr	x0, [x26, #40]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbz	w0, .LBB4_43
.LBB4_40:
    mov	w0, #1                          // =0x1
.LBB4_41:
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB4_42:                               // %bb.narrow_alu
    adrp	x1, :got:ir_narrow_inputs
    add	x0, x8, #128
    add	x2, x8, #96
    ldr	x1, [x1, :got_lo12:ir_narrow_inputs]
    mov	x3, xzr
    mov	x24, x8
    bl	asmx_render
    adrp	x8, :got:ir_narrow_shift
    adrp	x9, :got:ir_narrow_plain
    tst	x23, #0x1
    ldr	x8, [x8, :got_lo12:ir_narrow_shift]
    ldr	x9, [x9, :got_lo12:ir_narrow_plain]
    add	x2, x24, #96
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x8, :got:ir_sign_extend
    adrp	x9, :got:ir_zero_extend
    adrp	x1, :got:ir_narrow_extend
    ldr	x8, [x8, :got_lo12:ir_sign_extend]
    ldr	x9, [x9, :got_lo12:ir_zero_extend]
    tst	x23, #0x200
    ldr	x1, [x1, :got_lo12:ir_narrow_extend]
    add	x2, x24, #96
    csel	x3, x9, x8, eq
    b	.LBB4_30
.LBB4_43:                               // %next.630
    add	x1, x20, #96
    and	x2, x23, #0xf
    add	x4, x20, #64
    mov	x0, x24
    mov	x3, x25
    bl	asmx_render_store
    b	.LBB4_34
.LBB4_44:                               // %next.399
    cmp	x23, #2
    b.ls	.LBB4_47
// %bb.45:                              // %bb.divide
    adrp	x1, :got:ir_div_zero
    add	x0, x8, #128
    add	x2, x8, #96
    ldr	x1, [x1, :got_lo12:ir_div_zero]
    mov	x3, xzr
    bl	asmx_render
    mov	x25, x0
    mov	x0, x24
    bl	scalar_has_wide_words
    cbz	x0, .LBB4_51
// %bb.46:                              // %next.429
    adrp	x8, :got:ir_div_unsigned
    adrp	x9, :got:ir_div_signed
    tst	x23, #0x1
    ldr	x8, [x8, :got_lo12:ir_div_unsigned]
    ldr	x9, [x9, :got_lo12:ir_div_signed]
    add	x2, x20, #96
    mov	x0, x25
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:ir_div_operation
    add	x2, x20, #96
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:ir_div_operation]
    bl	asmx_render
    adrp	x8, :got:ir_div_word
    adrp	x9, :got:ir_div_negate
    adrp	x10, :got:ir_div_remainder
    ldr	x8, [x8, :got_lo12:ir_div_word]
    ldr	x9, [x9, :got_lo12:ir_div_negate]
    cmp	x23, #4
    ldr	x10, [x10, :got_lo12:ir_div_remainder]
    csel	x8, x9, x8, eq
    csel	x1, x10, x8, hi
    b	.LBB4_20
.LBB4_47:                               // %next.403
    cbz	x23, .LBB4_52
// %bb.48:                              // %next.403
    cmp	x23, #2
    b.ne	.LBB4_53
// %bb.49:                              // %bb.compare
    adrp	x1, :got:ir_compare
    ldr	x1, [x1, :got_lo12:ir_compare]
    b	.LBB4_54
.LBB4_50:                               // %bb.soft_mulhi
    add	x0, x20, #128
    add	x1, x20, #96
    mov	x2, x23
    bl	scalar_soft_mulhi
    b	.LBB4_31
.LBB4_51:                               // %bb.soft_divide
    add	x1, x20, #96
    mov	x0, x25
    mov	x2, x23
    bl	scalar_soft_divide
    adrp	x8, :got:ir_div_word
    adrp	x9, :got:ir_div_remainder
    cmp	x23, #4
    ldr	x8, [x8, :got_lo12:ir_div_word]
    ldr	x9, [x9, :got_lo12:ir_div_remainder]
    csel	x1, x9, x8, hi
    b	.LBB4_20
.LBB4_52:
    adrp	x1, :got:ir_scalar
    ldr	x1, [x1, :got_lo12:ir_scalar]
    b	.LBB4_54
.LBB4_53:                               // %bb.shift
    adrp	x1, :got:ir_shift
    mov	x8, x20
    ldr	x1, [x1, :got_lo12:ir_shift]
.LBB4_54:                               // %bb.render
    add	x0, x8, #128
    add	x2, x8, #96
    b	.LBB4_21
.Lfunc_end4:
    .size	asmx_emit_scalar, .Lfunc_end4-asmx_emit_scalar
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_address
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
    .globl	asmx_emit_address
    .p2align	2
    .type	asmx_emit_address,@function
asmx_emit_address:                      // @asmx_emit_address
    .cfi_startproc
// %bb.0:                               // %entry
    orr	x8, x1, #0x2
    cmp	x8, #6
    b.ne	.LBB5_11
// %bb.1:                               // %next.887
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
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_17
// %bb.2:                               // %next.895
    ldr	x22, [x0, #24]
    mov	x25, x1
    mov	x23, x0
    add	x1, x2, #104
    mov	x21, x5
    mov	x19, x2
    mov	x0, x22
    mov	x20, x4
    mov	x24, x3
    bl	asmx_symbols_find
    cbz	x0, .LBB5_12
// %bb.3:                               // %bb.known
    ldr	x8, [x0]
    movi	d0, #0x000000ffffffff
    mov	w9, #-2                         // =0xfffffffe
    ldur	s1, [x8, #-8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    cset	w9, eq
    cmp	x21, x9
    b.ne	.LBB5_17
// %bb.4:                               // %next.932
    cmp	x25, #6
    b.ne	.LBB5_14
// %bb.5:                               // %next.934
    mov	w9, #-2                         // =0xfffffffe
    cmp	x8, x9
    b.lo	.LBB5_17
// %bb.6:                               // %next.938
    ldr	x9, [x23, #32]
    mov	x1, x24
    mov	x8, x23
    ldrb	w25, [x9]
    cmp	w25, #45
    b.eq	.LBB5_8
// %bb.7:                               // %next.938
    cmp	w25, #43
    b.ne	.LBB5_17
.LBB5_8:                                // %next.951
    ldrb	w9, [x9, #1]
    cbnz	w9, .LBB5_17
// %bb.9:                               // %next.955
    ldr	x0, [x8, #40]
    bl	asmx_literal
    cbz	x0, .LBB5_17
// %bb.10:                              // %next.964
    ldr	x8, [x24]
    cmp	w25, #45
    mov	x2, x24
    cneg	x8, x8, eq
    b	.LBB5_15
.LBB5_11:
    mov	w0, #1                          // =0x1
    ret
.LBB5_12:                               // %next.906
    cmp	x21, #0
    ccmp	x25, #6, #4, eq
    b.eq	.LBB5_17
// %bb.13:                              // %next.910
    add	x1, x19, #112
    mov	x0, x22
    bl	asmx_find_contract
    cbz	x0, .LBB5_17
.LBB5_14:
    mov	x8, xzr
    mov	x2, x24
.LBB5_15:                               // %bb.emit
    ldr	x9, [x19, #16]
    adrp	x10, .LCPI5_0
    dup	v0.2d, x8
    ldr	q3, [x10, :lo12:.LCPI5_0]
    adrp	x10, .LCPI5_3
    cmp	x21, #0
    add	x8, x9, #1
    dup	v1.2d, x9
    adrp	x9, .LCPI5_1
    dup	v2.2d, x8
    adrp	x8, .LCPI5_2
    ldr	q4, [x9, :lo12:.LCPI5_1]
    ldr	q5, [x8, :lo12:.LCPI5_2]
    ldr	q6, [x10, :lo12:.LCPI5_3]
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v16.2d, v1.2d, v3.2d
    ushl	v19.2d, v1.2d, v4.2d
    adrp	x8, :got:ir_tls_address
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v18.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v20.2d, v1.2d, v5.2d
    ushl	v1.2d, v1.2d, v6.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v5.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v3.4s, v17.4s, v3.4s
    uzp1	v6.4s, v19.4s, v16.4s
    adrp	x9, :got:ir_symbol_address
    uzp1	v2.4s, v2.4s, v18.4s
    uzp1	v1.4s, v1.4s, v20.4s
    ldr	x8, [x8, :got_lo12:ir_tls_address]
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v4.4s, v4.4s, v7.4s
    ldr	x9, [x9, :got_lo12:ir_symbol_address]
    mov	x3, x22
    csel	x1, x9, x8, eq
    uzp1	v2.8h, v3.8h, v2.8h
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v0.8h, v4.8h, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d2, [x19, #16]
    stp	d1, d0, [x2, #96]!
    add	x0, x2, #32
    mov	x24, x2
    bl	asmx_render
    ldr	x21, [x23, #8]
    mov	x22, x0
    mov	x1, x19
    mov	x2, x20
    mov	x0, x21
    bl	asmx_write_register
    cbz	x0, .LBB5_17
// %bb.16:                              // %next.1015
    adrp	x1, :got:ir_scalar_assign
    mov	x0, x22
    mov	x2, x24
    ldr	x1, [x1, :got_lo12:ir_scalar_assign]
    mov	x3, x21
    bl	asmx_render
    ldr	x1, [x19, #8]
    add	x0, x24, #32
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB5_18
.LBB5_17:
    mov	w0, #1                          // =0x1
.LBB5_18:
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.Lfunc_end5:
    .size	asmx_emit_address, .Lfunc_end5-asmx_emit_address
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_scalar_return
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
    .globl	asmx_emit_scalar_return
    .p2align	2
    .type	asmx_emit_scalar_return,@function
asmx_emit_scalar_return:                // @asmx_emit_scalar_return
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x23, [sp, #-48]!           // 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    ldr	x19, [x3, #8]
    cmp	x2, #6
    b.ne	.LBB6_4
// %bb.1:                               // %bb.void_value
    cmp	x1, #1
    b.ne	.LBB6_6
// %bb.2:
    adrp	x0, :got:ir_return_void
    ldr	x0, [x0, :got_lo12:ir_return_void]
.LBB6_3:                                // %bb.write_return
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB6_7
.LBB6_4:                                // %next.1049
    cmp	x1, #2
    b.ne	.LBB6_6
// %bb.5:                               // %next.1053
    ldr	x0, [x0, #8]
    mov	x20, x2
    mov	x1, x4
    mov	x21, x3
    mov	x2, x3
    mov	x3, x5
    mov	x22, x4
    bl	asmx_read_operand
    cbz	w0, .LBB6_8
.LBB6_6:
    mov	w0, #1                          // =0x1
.LBB6_7:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
                                        // kill: def $w0 killed $w0 killed $x0
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB6_8:                                // %next.1066
    ldr	x4, [x21, #16]
    adrp	x9, .LCPI6_0
    adrp	x10, .LCPI6_1
    ldr	q1, [x9, :lo12:.LCPI6_0]
    adrp	x9, .LCPI6_3
    ldr	q2, [x10, :lo12:.LCPI6_1]
    add	x8, x4, #1
    ldr	q4, [x9, :lo12:.LCPI6_3]
    mov	x3, x22
    dup	v0.2d, x8
    adrp	x8, .LCPI6_2
    add	x0, x22, #128
    ldr	q3, [x8, :lo12:.LCPI6_2]
    add	x1, x22, #96
    mov	x2, x20
    mov	w5, #1                          // =0x1
    add	x23, x22, #128
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #16]
    bl	asmx_render_cast
    cbz	x0, .LBB6_6
// %bb.9:                               // %next.1091
    mov	x21, x0
    mov	x0, x20
    bl	asmx_llvm_type
    adrp	x1, :got:ir_return_value
    mov	x3, x0
    add	x2, x22, #96
    ldr	x1, [x1, :got_lo12:ir_return_value]
    mov	x0, x21
    bl	asmx_render
    mov	x0, x23
    b	.LBB6_3
.Lfunc_end6:
    .size	asmx_emit_scalar_return, .Lfunc_end6-asmx_emit_scalar_return
    .cfi_endproc
                                        // -- End function
    .type	scalar_operations,@object       // @scalar_operations
    .section	.rodata,"a",@progbits
    .globl	scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"
    .size	scalar_operations, 153

    .type	scalar_memory_operations,@object // @scalar_memory_operations
    .globl	scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"
    .size	scalar_memory_operations, 100

    .type	scalar_narrow,@object           // @scalar_narrow
    .globl	scalar_narrow
scalar_narrow:
    .asciz	"32"
    .size	scalar_narrow, 3

    .type	scalar_narrow_signed,@object    // @scalar_narrow_signed
    .globl	scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"
    .size	scalar_narrow_signed, 4

    .type	scalar_wide_arithmetic,@object  // @scalar_wide_arithmetic
    .globl	scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"
    .size	scalar_wide_arithmetic, 57

    .type	scalar_wide_targets,@object     // @scalar_wide_targets
    .globl	scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"
    .size	scalar_wide_targets, 97

    .type	ir_zero_extend,@object          // @ir_zero_extend
    .globl	ir_zero_extend
ir_zero_extend:
    .asciz	"zext"
    .size	ir_zero_extend, 5

    .type	ir_sign_extend,@object          // @ir_sign_extend
    .globl	ir_sign_extend
ir_sign_extend:
    .asciz	"sext"
    .size	ir_sign_extend, 5

    .type	ir_scalar,@object               // @ir_scalar
    .globl	ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"
    .size	ir_scalar, 25

    .type	ir_shift,@object                // @ir_shift
    .globl	ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"
    .size	ir_shift, 53

    .type	ir_compare,@object              // @ir_compare
    .globl	ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"
    .size	ir_compare, 61

    .type	ir_narrow_inputs,@object        // @ir_narrow_inputs
    .globl	ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"
    .size	ir_narrow_inputs, 68

    .type	ir_narrow_plain,@object         // @ir_narrow_plain
    .globl	ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"
    .size	ir_narrow_plain, 43

    .type	ir_narrow_shift,@object         // @ir_narrow_shift
    .globl	ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"
    .size	ir_narrow_shift, 81

    .type	ir_narrow_extend,@object        // @ir_narrow_extend
    .globl	ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"
    .size	ir_narrow_extend, 36

    .type	ir_scalar_address,@object       // @ir_scalar_address
    .globl	ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"
    .size	ir_scalar_address, 70

    .type	ir_scalar_assign,@object        // @ir_scalar_assign
    .globl	ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	ir_scalar_assign, 30

    .type	ir_div_zero,@object             // @ir_div_zero
    .globl	ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"
    .size	ir_div_zero, 35

    .type	ir_div_signed,@object           // @ir_div_signed
    .globl	ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"
    .size	ir_div_signed, 138

    .type	ir_div_unsigned,@object         // @ir_div_unsigned
    .globl	ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"
    .size	ir_div_unsigned, 54

    .type	ir_div_operation,@object        // @ir_div_operation
    .globl	ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"
    .size	ir_div_operation, 39

    .type	ir_div_negate,@object           // @ir_div_negate
    .globl	ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"
    .size	ir_div_negate, 172

    .type	ir_div_word,@object             // @ir_div_word
    .globl	ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"
    .size	ir_div_word, 57

    .type	ir_div_remainder,@object        // @ir_div_remainder
    .globl	ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"
    .size	ir_div_remainder, 57

    .type	ir_mulhi_left,@object           // @ir_mulhi_left
    .globl	ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"
    .size	ir_mulhi_left, 35

    .type	ir_mulhi_right,@object          // @ir_mulhi_right
    .globl	ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"
    .size	ir_mulhi_right, 165

    .type	ir_div_unsigned_inputs,@object  // @ir_div_unsigned_inputs
    .globl	ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"
    .size	ir_div_unsigned_inputs, 62

    .type	ir_div_signed_inputs,@object    // @ir_div_signed_inputs
    .globl	ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"
    .size	ir_div_signed_inputs, 224

    .type	ir_div_software,@object         // @ir_div_software
    .globl	ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"
    .size	ir_div_software, 968

    .type	ir_div_soft_quot_sign,@object   // @ir_div_soft_quot_sign
    .globl	ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"
    .size	ir_div_soft_quot_sign, 51

    .type	ir_div_soft_rem_sign,@object    // @ir_div_soft_rem_sign
    .globl	ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"
    .size	ir_div_soft_rem_sign, 43

    .type	ir_div_soft_quotient,@object    // @ir_div_soft_quotient
    .globl	ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"
    .size	ir_div_soft_quotient, 13

    .type	ir_div_soft_remainder,@object   // @ir_div_soft_remainder
    .globl	ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"
    .size	ir_div_soft_remainder, 12

    .type	ir_div_soft_sign_result,@object // @ir_div_soft_sign_result
    .globl	ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"
    .size	ir_div_soft_sign_result, 115

    .type	ir_div_soft_result,@object      // @ir_div_soft_result
    .globl	ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"
    .size	ir_div_soft_result, 45

    .type	ir_div_soft_magnitude,@object   // @ir_div_soft_magnitude
    .globl	ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "
    .size	ir_div_soft_magnitude, 33

    .type	ir_mulhi_software,@object       // @ir_mulhi_software
    .globl	ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"
    .size	ir_mulhi_software, 658

    .type	ir_mulhi_lsign,@object          // @ir_mulhi_lsign
    .globl	ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"
    .size	ir_mulhi_lsign, 82

    .type	ir_mulhi_lzero,@object          // @ir_mulhi_lzero
    .globl	ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_lzero, 35

    .type	ir_mulhi_rsign,@object          // @ir_mulhi_rsign
    .globl	ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"
    .size	ir_mulhi_rsign, 82

    .type	ir_mulhi_rzero,@object          // @ir_mulhi_rzero
    .globl	ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"
    .size	ir_mulhi_rzero, 35

    .type	ir_mulhi_result,@object         // @ir_mulhi_result
    .globl	ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"
    .size	ir_mulhi_result, 116

    .type	scalar_move,@object             // @scalar_move
    .globl	scalar_move
scalar_move:
    .asciz	"mov"
    .size	scalar_move, 4

    .type	scalar_move32,@object           // @scalar_move32
    .globl	scalar_move32
scalar_move32:
    .asciz	"mov32"
    .size	scalar_move32, 6

    .type	scalar_move32s,@object          // @scalar_move32s
    .globl	scalar_move32s
scalar_move32s:
    .asciz	"mov32s"
    .size	scalar_move32s, 7

    .type	scalar_select,@object           // @scalar_select
    .globl	scalar_select
scalar_select:
    .asciz	"select"
    .size	scalar_select, 7

    .type	ir_scalar_move,@object          // @ir_scalar_move
    .globl	ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"
    .size	ir_scalar_move, 27

    .type	ir_narrow_move,@object          // @ir_narrow_move
    .globl	ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"
    .size	ir_narrow_move, 67

    .type	ir_scalar_select,@object        // @ir_scalar_select
    .globl	ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"
    .size	ir_scalar_select, 77

    .type	ir_symbol_address,@object       // @ir_symbol_address
    .globl	ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_symbol_address, 69

    .type	ir_tls_address,@object          // @ir_tls_address
    .globl	ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"
    .size	ir_tls_address, 132

    .type	ir_return_value,@object         // @ir_return_value
    .globl	ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"
    .size	ir_return_value, 18

    .type	ir_return_void,@object          // @ir_return_void
    .globl	ir_return_void
ir_return_void:
    .asciz	"  ret void\n"
    .size	ir_return_void, 12

    .section	".note.GNU-stack","",@progbits
