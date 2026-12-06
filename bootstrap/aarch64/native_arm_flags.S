    .file	"<stdin>"
    .text
    .globl	flag_operand_width              // -- Begin function flag_operand_width
    .p2align	2
    .type	flag_operand_width,@function
flag_operand_width:                     // @flag_operand_width
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    sub	w9, w8, #119
    cmp	w9, #2
    csel	w0, w8, wzr, lo
    ret
.Lfunc_end0:
    .size	flag_operand_width, .Lfunc_end0-flag_operand_width
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function flag_arithmetic_ir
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
    .globl	flag_arithmetic_ir
    .p2align	2
    .type	flag_arithmetic_ir,@function
flag_arithmetic_ir:                     // @flag_arithmetic_ir
    .cfi_startproc
// %bb.0:                               // %entry
    lsl	x8, x5, #1
    add	x8, x8, #4
    cmp	x3, x8
    b.ne	.LBB1_8
// %bb.1:                               // %next.29
    sub	sp, sp, #144
    stp	x30, x27, [sp, #64]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 144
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
    mov	x8, x2
    ldr	x20, [x8, #8]!
    ldrb	w9, [x20]
    sub	w10, w9, #119
    cmp	w10, #2
    csel	w22, w9, wzr, lo
    cbz	w22, .LBB1_9
// %bb.2:                               // %next.40
    mov	x9, x2
    ldr	x10, [x9, #16]!
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB1_9
// %bb.3:                               // %next.48
    lsl	x23, x5, #4
    ldr	x9, [x9, x23]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB1_9
// %bb.4:                               // %next.59
    mov	x21, x0
    ldr	x0, [x8, x23]
    mov	x27, x2
    mov	x2, x1
    mov	x1, x22
    mov	w3, #2                          // =0x2
    mov	x26, x4
    mov	x25, x5
    mov	x19, x2
    bl	asmx_risc_operand
    cbz	x0, .LBB1_10
// %bb.5:                               // %next.72
    add	x8, x27, x23
    mov	x24, x0
    mov	x1, x22
    ldr	x0, [x8, #24]
    mov	x2, x19
    mov	w3, #2                          // =0x2
    bl	asmx_risc_operand
    cbz	x0, .LBB1_10
// %bb.6:                               // %next.87
    mov	x23, x0
    cbz	x25, .LBB1_11
// %bb.7:                               // %next.89
    mov	x0, x20
    mov	x1, x22
    mov	x2, x19
    bl	asmx_arm_register
    mov	x20, x0
    cbnz	x0, .LBB1_12
    b	.LBB1_10
.LBB1_8:
    mov	x0, xzr
    ret
.LBB1_9:
    mov	x0, xzr
.LBB1_10:
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    ldp	x30, x27, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.LBB1_11:
    mov	x20, xzr
.LBB1_12:                               // %bb.inputs
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x24
    ldr	q5, [x8, :lo12:.LCPI1_0]
    ldr	q6, [x9, :lo12:.LCPI1_1]
    adrp	x8, .LCPI1_2
    dup	v1.2d, x23
    adrp	x9, .LCPI1_3
    ldr	q7, [x8, :lo12:.LCPI1_2]
    ldr	q16, [x9, :lo12:.LCPI1_3]
    str	q5, [sp, #48]                   // 16-byte Spill
    ushl	v2.2d, v0.2d, v5.2d
    str	q6, [sp, #32]                   // 16-byte Spill
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    str	q7, [sp, #16]                   // 16-byte Spill
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    str	q16, [sp]                       // 16-byte Spill
    adrp	x8, :got:flag_inputs64
    uzp1	v0.4s, v0.4s, v4.4s
    adrp	x9, :got:flag_inputs32
    ldr	x8, [x8, :got_lo12:flag_inputs64]
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v3.4s, v6.4s, v5.4s
    ldr	x9, [x9, :got_lo12:flag_inputs32]
    cmp	w22, #119
    adrp	x23, :got:flag_add
    adrp	x24, :got:flag_sub
    csel	x1, x9, x8, eq
    adrp	x9, :got:flag_width64
    adrp	x11, :got:flag_width32
    uzp1	v0.8h, v2.8h, v0.8h
    mov	x3, xzr
    mov	w8, #63                         // =0x3f
    uzp1	v1.8h, v3.8h, v1.8h
    mov	w10, #31                        // =0x1f
    mov	x0, x21
    mov	x2, x19
    csel	w27, w10, w8, eq
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    ldr	x23, [x23, :got_lo12:flag_add]
    ldr	x24, [x24, :got_lo12:flag_sub]
    ldr	x9, [x9, :got_lo12:flag_width64]
    ldr	x11, [x11, :got_lo12:flag_width32]
    csel	x21, x11, x9, eq
    bl	asmx_render
    adrp	x8, :got:flag_and
    cmp	x26, #1
    adrp	x1, :got:flag_calculate
    ldr	x8, [x8, :got_lo12:flag_and]
    csel	x9, x23, x24, eq
    cmp	x26, #2
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    mov	x2, x19
    csel	x8, x8, x9, eq
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    dup	v0.2d, x8
    mov	x3, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    mov	v1.b[0], w27
    str	d0, [x19]
    str	d1, [x19, #24]
    ldr	x1, [x1, :got_lo12:flag_calculate]
    bl	asmx_render
    cmp	x26, #2
    b.ne	.LBB1_14
// %bb.13:                              // %bb.logical_flags
    adrp	x1, :got:flag_no_overflow
    ldr	x1, [x1, :got_lo12:flag_no_overflow]
    b	.LBB1_15
.LBB1_14:                               // %next.161
    adrp	x1, :got:flag_arithmetic
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:flag_arithmetic]
    bl	asmx_render
    adrp	x8, :got:flag_subtraction
    adrp	x9, :got:flag_addition
    cmp	x26, #1
    ldr	x8, [x8, :got_lo12:flag_subtraction]
    ldr	x9, [x9, :got_lo12:flag_addition]
    mov	x2, x19
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:flag_overflow
    ldr	x1, [x1, :got_lo12:flag_overflow]
.LBB1_15:                               // %bb.write_register
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    cbz	x25, .LBB1_18
// %bb.16:                              // %next.204
    ldrb	w8, [x20]
    cmp	w8, #48
    b.eq	.LBB1_18
// %bb.17:                              // %next.210
    adrp	x1, :got:flag_assign
    mov	x2, x19
    mov	x3, x20
    ldr	x1, [x1, :got_lo12:flag_assign]
    bl	asmx_render
.LBB1_18:
    mov	w0, #1                          // =0x1
    b	.LBB1_10
.Lfunc_end1:
    .size	flag_arithmetic_ir, .Lfunc_end1-flag_arithmetic_ir
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function flag_fp_ir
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
    .globl	flag_fp_ir
    .p2align	2
    .type	flag_fp_ir,@function
flag_fp_ir:                             // @flag_fp_ir
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #4
    b.ne	.LBB2_5
// %bb.1:                               // %next.230
    str	x30, [sp, #-64]!                // 8-byte Folded Spill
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
    .cfi_offset w30, -64
    mov	x20, x0
    ldr	x0, [x2, #8]
    mov	w8, #4                          // =0x4
    mov	x19, x1
    mov	x22, x2
    ldrb	w23, [x0]
    mov	x2, x19
    cmp	w23, #115
    cinc	x21, x8, ne
    mov	x1, x21
    bl	asmx_arm_float_register
    cbz	x0, .LBB2_9
// %bb.2:                               // %next.247
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_6
// %bb.3:                               // %next.255
    ldr	x22, [x22, #24]
    adrp	x1, :got:flag_zero_float
    mov	x24, x0
    ldr	x1, [x1, :got_lo12:flag_zero_float]
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB2_7
// %bb.4:
    adrp	x0, :got:flag_zero_bits
    ldr	x0, [x0, :got_lo12:flag_zero_bits]
    b	.LBB2_8
.LBB2_5:
    mov	x0, xzr
    ret
.LBB2_6:
    mov	x0, xzr
    b	.LBB2_9
.LBB2_7:                                // %next.265
    mov	x0, x22
    mov	x1, x21
    mov	x2, x19
    bl	asmx_arm_float_register
    cbz	x0, .LBB2_9
.LBB2_8:                                // %bb.emit
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    dup	v0.2d, x24
    ldr	q1, [x8, :lo12:.LCPI2_0]
    ldr	q2, [x9, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    dup	v3.2d, x0
    adrp	x9, .LCPI2_3
    ldr	q4, [x8, :lo12:.LCPI2_2]
    ldr	q5, [x9, :lo12:.LCPI2_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x8, :got:flag_float64
    adrp	x9, :got:flag_float32
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    ldr	x8, [x8, :got_lo12:flag_float64]
    ldr	x9, [x9, :got_lo12:flag_float32]
    adrp	x1, :got:flag_fp_compare
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    cmp	w23, #115
    uzp1	v3.4s, v3.4s, v4.4s
    csel	x3, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    ldr	x1, [x1, :got_lo12:flag_fp_compare]
    bl	asmx_render
    mov	w0, #1                          // =0x1
.LBB2_9:
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	flag_fp_ir, .Lfunc_end2-flag_fp_ir
    .cfi_endproc
                                        // -- End function
    .globl	flag_condition                  // -- Begin function flag_condition
    .p2align	2
    .type	flag_condition,@function
flag_condition:                         // @flag_condition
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
    adrp	x22, :got:arm_conditions
    mov	x21, x2
    mov	x19, x1
    ldr	x22, [x22, :got_lo12:arm_conditions]
    mov	x20, x0
.LBB3_1:                                // %next.307
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_4
// %bb.2:                               // %next.314
                                        //   in Loop: Header=BB3_1 Depth=1
    ldrb	w8, [x22, #4]!
    cbnz	w8, .LBB3_1
// %bb.3:
    mov	x0, xzr
    b	.LBB3_21
.LBB3_4:                                // %bb.found
    ldrb	w8, [x22, #3]
    mov	x0, xzr
    sub	x21, x8, #1
    lsr	x8, x21, #1
    cmp	x8, #2
    b.le	.LBB3_9
// %bb.5:                               // %bb.found
    cmp	x8, #4
    b.gt	.LBB3_13
// %bb.6:                               // %bb.found
    cmp	x8, #3
    b.eq	.LBB3_17
// %bb.7:                               // %bb.found
    cmp	x8, #4
    b.ne	.LBB3_21
// %bb.8:                               // %bb.hi
    adrp	x1, :got:flag_condition_hi
    ldr	x1, [x1, :got_lo12:flag_condition_hi]
    b	.LBB3_20
.LBB3_9:                                // %bb.found
    cbz	x8, .LBB3_16
// %bb.10:                              // %bb.found
    cmp	x8, #1
    b.eq	.LBB3_19
// %bb.11:                              // %bb.found
    cmp	x8, #2
    b.ne	.LBB3_21
// %bb.12:                              // %bb.n
    adrp	x1, :got:flag_condition_n
    ldr	x1, [x1, :got_lo12:flag_condition_n]
    b	.LBB3_20
.LBB3_13:                               // %bb.found
    cmp	x8, #5
    b.eq	.LBB3_18
// %bb.14:                              // %bb.found
    cmp	x8, #6
    b.ne	.LBB3_21
// %bb.15:                              // %bb.gt
    adrp	x1, :got:flag_condition_gt
    ldr	x1, [x1, :got_lo12:flag_condition_gt]
    b	.LBB3_20
.LBB3_16:
    adrp	x1, :got:flag_condition_z
    ldr	x1, [x1, :got_lo12:flag_condition_z]
    b	.LBB3_20
.LBB3_17:                               // %bb.v
    adrp	x1, :got:flag_condition_v
    ldr	x1, [x1, :got_lo12:flag_condition_v]
    b	.LBB3_20
.LBB3_18:                               // %bb.ge
    adrp	x1, :got:flag_condition_ge
    ldr	x1, [x1, :got_lo12:flag_condition_ge]
    b	.LBB3_20
.LBB3_19:                               // %bb.c
    adrp	x1, :got:flag_condition_c
    ldr	x1, [x1, :got_lo12:flag_condition_c]
.LBB3_20:                               // %bb.emit
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    tbnz	w21, #0, .LBB3_22
.LBB3_21:                               // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB3_22:                               // %next.342
    adrp	x1, :got:flag_condition_invert
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:flag_condition_invert]
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    b	asmx_render
.Lfunc_end3:
    .size	flag_condition, .Lfunc_end3-flag_condition
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_arm_flags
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
    .globl	asmx_lower_arm_flags
    .p2align	2
    .type	asmx_lower_arm_flags,@function
asmx_lower_arm_flags:                   // @asmx_lower_arm_flags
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
    mov	x19, x1
    ldr	x23, [x2]
    adrp	x1, :got:flag_cmp
    ldr	x1, [x1, :got_lo12:flag_cmp]
    mov	x20, x0
    mov	x22, x3
    mov	x0, x23
    mov	x21, x2
    bl	asmx_streq
    cbz	x0, .LBB4_2
// %bb.1:
    mov	x5, xzr
    mov	x4, xzr
    b	.LBB4_11
.LBB4_2:                                // %next.368
    adrp	x1, :got:flag_subs
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_subs]
    bl	asmx_streq
    cbz	x0, .LBB4_5
// %bb.3:
    mov	x4, xzr
.LBB4_4:                                // %bb.arithmetic
    mov	w5, #1                          // =0x1
    b	.LBB4_11
.LBB4_5:                                // %next.376
    adrp	x1, :got:flag_cmn
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_cmn]
    bl	asmx_streq
    cbz	x0, .LBB4_7
// %bb.6:
    mov	x5, xzr
    mov	w4, #1                          // =0x1
    b	.LBB4_11
.LBB4_7:                                // %next.384
    adrp	x1, :got:flag_adds
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_adds]
    bl	asmx_streq
    cbz	x0, .LBB4_9
// %bb.8:
    mov	w5, #1                          // =0x1
    mov	w4, #1                          // =0x1
    b	.LBB4_11
.LBB4_9:                                // %next.392
    adrp	x1, :got:flag_tst
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_tst]
    bl	asmx_streq
    cbz	x0, .LBB4_12
// %bb.10:
    mov	x5, xzr
    mov	w4, #2                          // =0x2
.LBB4_11:                               // %bb.arithmetic
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    mov	x3, x22
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    b	flag_arithmetic_ir
.LBB4_12:                               // %next.400
    adrp	x1, :got:flag_ands
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_ands]
    bl	asmx_streq
    cbz	x0, .LBB4_14
// %bb.13:
    mov	w4, #2                          // =0x2
    b	.LBB4_4
.LBB4_14:                               // %next.408
    adrp	x1, :got:flag_fcmp
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_fcmp]
    bl	asmx_streq
    cbnz	x0, .LBB4_16
// %bb.15:                              // %next.416
    adrp	x1, :got:flag_fcmpe
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_fcmpe]
    bl	asmx_streq
    cbz	x0, .LBB4_17
.LBB4_16:                               // %bb.fp_compare
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    mov	x3, x22
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    b	flag_fp_ir
.LBB4_17:                               // %next.424
    movi	d0, #0x0000000000ffff
    ldr	h1, [x23]
    mov	w9, #11874                      // =0x2e62
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB4_23
// %bb.18:                              // %bb.branch_on_condition
    cmp	x22, #2
    b.ne	.LBB4_44
// %bb.19:                              // %next.484
    ldr	x0, [x21, #8]
    bl	asmx_native_label
    cbz	x0, .LBB4_45
// %bb.20:                              // %next.491
    mov	x21, x0
    add	x2, x23, #2
    mov	x0, x20
    mov	x1, x19
    bl	flag_condition
    cbz	x0, .LBB4_45
// %bb.21:                              // %next.502
    adrp	x1, :got:flag_ir_jump
    mov	x2, x19
    mov	x3, x21
    ldr	x1, [x1, :got_lo12:flag_ir_jump]
.LBB4_22:                               // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB4_45
.LBB4_23:                               // %next.430
    adrp	x1, :got:flag_cset
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_cset]
    bl	asmx_streq
    cbnz	x0, .LBB4_25
// %bb.24:                              // %next.438
    adrp	x1, :got:flag_csetm
    mov	x24, x0
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_csetm]
    bl	asmx_streq
    mov	x8, x0
    mov	x0, x24
    cbz	x8, .LBB4_33
.LBB4_25:                               // %bb.set
    cmp	x22, #4
    b.ne	.LBB4_44
// %bb.26:                              // %next.517
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_44
// %bb.27:                              // %next.525
    mov	x24, x0
    ldr	x0, [x21, #8]
    ldrb	w22, [x0]
    sub	w8, w22, #121
    cmn	w8, #2
    b.lo	.LBB4_44
// %bb.28:                              // %next.532
    mov	x1, x22
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB4_45
// %bb.29:                              // %next.541
    ldr	x2, [x21, #24]
    mov	x23, x0
    mov	x0, x20
    mov	x1, x19
    bl	flag_condition
    cbz	x0, .LBB4_45
// %bb.30:                              // %next.552
    cbz	x24, .LBB4_46
// %bb.31:                              // %bb.set_bit
    adrp	x1, :got:flag_ir_set
    ldr	x1, [x1, :got_lo12:flag_ir_set]
.LBB4_32:                               // %common.ret
    mov	x2, x19
    mov	x3, x23
    b	.LBB4_22
.LBB4_33:                               // %next.446
    adrp	x1, :got:flag_csel
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:flag_csel]
    bl	asmx_streq
    cmp	x22, #8
    ccmp	x0, #0, #4, eq
    b.eq	.LBB4_44
// %bb.34:                              // %next.591
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_44
// %bb.35:                              // %next.607
    ldr	x8, [x21, #32]
    mov	x0, xzr
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_45
// %bb.36:                              // %next.607
    ldr	x8, [x21, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_45
// %bb.37:                              // %next.615
    ldr	x0, [x21, #8]
    ldrb	w8, [x0]
    sub	w9, w8, #119
    cmp	w9, #2
    csel	w22, w8, wzr, lo
    cbz	w22, .LBB4_44
// %bb.38:                              // %next.622
    mov	x1, x22
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB4_45
// %bb.39:                              // %next.631
    mov	x23, x0
    ldr	x0, [x21, #24]
    mov	x1, x22
    mov	x2, x19
    mov	w3, #2                          // =0x2
    bl	asmx_risc_operand
    cbz	x0, .LBB4_45
// %bb.40:                              // %next.643
    mov	x24, x0
    ldr	x0, [x21, #40]
    mov	x1, x22
    mov	x2, x19
    mov	w3, #2                          // =0x2
    bl	asmx_risc_operand
    cbz	x0, .LBB4_45
// %bb.41:                              // %next.655
    ldr	x2, [x21, #56]
    mov	x25, x0
    mov	x0, x20
    mov	x1, x19
    bl	flag_condition
    cbz	x0, .LBB4_45
// %bb.42:                              // %next.666
    adrp	x8, .LCPI4_0
    dup	v1.2d, x23
    dup	v4.2d, x24
    ldr	q0, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_1
    dup	v6.2d, x25
    ldr	q2, [x8, :lo12:.LCPI4_1]
    adrp	x8, .LCPI4_2
    adrp	x1, :got:flag_ir_select
    ldr	q3, [x8, :lo12:.LCPI4_2]
    adrp	x8, .LCPI4_3
    ushl	v7.2d, v1.2d, v0.2d
    ldr	q5, [x8, :lo12:.LCPI4_3]
    ushl	v16.2d, v1.2d, v2.2d
    ushl	v18.2d, v4.2d, v0.2d
    ushl	v17.2d, v1.2d, v3.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v0.2d, v6.2d, v0.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    mov	x2, x19
    uzp1	v1.4s, v1.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    mov	x3, xzr
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.4s, v2.4s, v0.4s
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x19, #8]
    str	d0, [x19, #24]
    ldr	x1, [x1, :got_lo12:flag_ir_select]
    bl	asmx_render
    cmp	w22, #119
    b.ne	.LBB4_47
// %bb.43:                              // %next.688
    adrp	x1, :got:flag_ir_narrow
    ldr	x1, [x1, :got_lo12:flag_ir_narrow]
    b	.LBB4_32
.LBB4_44:
    mov	x0, xzr
.LBB4_45:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x25, [sp], #64             // 16-byte Folded Reload
    ret
.LBB4_46:                               // %next.554
    adrp	x8, .LCPI4_0
    dup	v0.2d, x23
    adrp	x9, .LCPI4_1
    adrp	x10, .LCPI4_2
    ldr	q1, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_3
    ldr	q2, [x9, :lo12:.LCPI4_1]
    ldr	q3, [x10, :lo12:.LCPI4_2]
    ldr	q4, [x8, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x8, :got:flag_width64
    adrp	x9, :got:flag_width32
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x8, [x8, :got_lo12:flag_width64]
    ldr	x9, [x9, :got_lo12:flag_width32]
    adrp	x1, :got:flag_ir_set_mask
    cmp	w22, #119
    mov	x2, x19
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x3, x9, x8, eq
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    ldr	x1, [x1, :got_lo12:flag_ir_set_mask]
    b	.LBB4_22
.LBB4_47:
    mov	w0, #1                          // =0x1
    b	.LBB4_45
.Lfunc_end4:
    .size	asmx_lower_arm_flags, .Lfunc_end4-asmx_lower_arm_flags
    .cfi_endproc
                                        // -- End function
    .type	arm_conditions,@object          // @arm_conditions
    .section	.rodata,"a",@progbits
    .globl	arm_conditions
arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"
    .size	arm_conditions, 65

    .type	flag_cmp,@object                // @flag_cmp
    .globl	flag_cmp
flag_cmp:
    .asciz	"cmp"
    .size	flag_cmp, 4

    .type	flag_cmn,@object                // @flag_cmn
    .globl	flag_cmn
flag_cmn:
    .asciz	"cmn"
    .size	flag_cmn, 4

    .type	flag_tst,@object                // @flag_tst
    .globl	flag_tst
flag_tst:
    .asciz	"tst"
    .size	flag_tst, 4

    .type	flag_subs,@object               // @flag_subs
    .globl	flag_subs
flag_subs:
    .asciz	"subs"
    .size	flag_subs, 5

    .type	flag_adds,@object               // @flag_adds
    .globl	flag_adds
flag_adds:
    .asciz	"adds"
    .size	flag_adds, 5

    .type	flag_ands,@object               // @flag_ands
    .globl	flag_ands
flag_ands:
    .asciz	"ands"
    .size	flag_ands, 5

    .type	flag_cset,@object               // @flag_cset
    .globl	flag_cset
flag_cset:
    .asciz	"cset"
    .size	flag_cset, 5

    .type	flag_csetm,@object              // @flag_csetm
    .globl	flag_csetm
flag_csetm:
    .asciz	"csetm"
    .size	flag_csetm, 6

    .type	flag_csel,@object               // @flag_csel
    .globl	flag_csel
flag_csel:
    .asciz	"csel"
    .size	flag_csel, 5

    .type	flag_fcmp,@object               // @flag_fcmp
    .globl	flag_fcmp
flag_fcmp:
    .asciz	"fcmp"
    .size	flag_fcmp, 5

    .type	flag_fcmpe,@object              // @flag_fcmpe
    .globl	flag_fcmpe
flag_fcmpe:
    .asciz	"fcmpe"
    .size	flag_fcmpe, 6

    .type	flag_zero_float,@object         // @flag_zero_float
    .globl	flag_zero_float
flag_zero_float:
    .asciz	"#0.0"
    .size	flag_zero_float, 5

    .type	flag_zero_bits,@object          // @flag_zero_bits
    .globl	flag_zero_bits
flag_zero_bits:
    .asciz	"0"
    .size	flag_zero_bits, 2

    .type	flag_float32,@object            // @flag_float32
    .globl	flag_float32
flag_float32:
    .asciz	".f32"
    .size	flag_float32, 5

    .type	flag_float64,@object            // @flag_float64
    .globl	flag_float64
flag_float64:
    .asciz	".f64"
    .size	flag_float64, 5

    .type	flag_inputs64,@object           // @flag_inputs64
    .globl	flag_inputs64
flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"
    .size	flag_inputs64, 51

    .type	flag_inputs32,@object           // @flag_inputs32
    .globl	flag_inputs32
flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"
    .size	flag_inputs32, 55

    .type	flag_sub,@object                // @flag_sub
    .globl	flag_sub
flag_sub:
    .asciz	"sub"
    .size	flag_sub, 4

    .type	flag_add,@object                // @flag_add
    .globl	flag_add
flag_add:
    .asciz	"add"
    .size	flag_add, 4

    .type	flag_and,@object                // @flag_and
    .globl	flag_and
flag_and:
    .asciz	"and"
    .size	flag_and, 4

    .type	flag_width32,@object            // @flag_width32
    .globl	flag_width32
flag_width32:
    .asciz	"32"
    .size	flag_width32, 3

    .type	flag_width64,@object            // @flag_width64
    .globl	flag_width64
flag_width64:
    .zero	1
    .size	flag_width64, 1

    .type	flag_calculate,@object          // @flag_calculate
    .globl	flag_calculate
flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"
    .size	flag_calculate, 134

    .type	flag_arithmetic,@object         // @flag_arithmetic
    .globl	flag_arithmetic
flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"
    .size	flag_arithmetic, 101

    .type	flag_addition,@object           // @flag_addition
    .globl	flag_addition
flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"
    .size	flag_addition, 91

    .type	flag_subtraction,@object        // @flag_subtraction
    .globl	flag_subtraction
flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"
    .size	flag_subtraction, 50

    .type	flag_overflow,@object           // @flag_overflow
    .globl	flag_overflow
flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"
    .size	flag_overflow, 128

    .type	flag_no_overflow,@object        // @flag_no_overflow
    .globl	flag_no_overflow
flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"
    .size	flag_no_overflow, 49

    .type	flag_assign,@object             // @flag_assign
    .globl	flag_assign
flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"
    .size	flag_assign, 28

    .type	flag_fp_compare,@object         // @flag_fp_compare
    .globl	flag_fp_compare
flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"
    .size	flag_fp_compare, 311

    .type	flag_condition_z,@object        // @flag_condition_z
    .globl	flag_condition_z
flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"
    .size	flag_condition_z, 39

    .type	flag_condition_c,@object        // @flag_condition_c
    .globl	flag_condition_c
flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"
    .size	flag_condition_c, 39

    .type	flag_condition_n,@object        // @flag_condition_n
    .globl	flag_condition_n
flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"
    .size	flag_condition_n, 39

    .type	flag_condition_v,@object        // @flag_condition_v
    .globl	flag_condition_v
flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"
    .size	flag_condition_v, 39

    .type	flag_condition_hi,@object       // @flag_condition_hi
    .globl	flag_condition_hi
flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"
    .size	flag_condition_hi, 99

    .type	flag_condition_ge,@object       // @flag_condition_ge
    .globl	flag_condition_ge
flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"
    .size	flag_condition_ge, 52

    .type	flag_condition_gt,@object       // @flag_condition_gt
    .globl	flag_condition_gt
flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"
    .size	flag_condition_gt, 153

    .type	flag_condition_invert,@object   // @flag_condition_invert
    .globl	flag_condition_invert
flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"
    .size	flag_condition_invert, 45

    .type	flag_ir_jump,@object            // @flag_ir_jump
    .globl	flag_ir_jump
flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"
    .size	flag_ir_jump, 36

    .type	flag_ir_set,@object             // @flag_ir_set
    .globl	flag_ir_set
flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"
    .size	flag_ir_set, 29

    .type	flag_ir_set_mask,@object        // @flag_ir_set_mask
    .globl	flag_ir_set_mask
flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"
    .size	flag_ir_set_mask, 34

    .type	flag_ir_select,@object          // @flag_ir_select
    .globl	flag_ir_select
flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"
    .size	flag_ir_select, 40

    .type	flag_ir_narrow,@object          // @flag_ir_narrow
    .globl	flag_ir_narrow
flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	flag_ir_narrow, 18

    .section	".note.GNU-stack","",@progbits
