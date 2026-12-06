    .file	"<stdin>"
    .text
    .globl	asmx_arm_vector_low             // -- Begin function asmx_arm_vector_low
    .p2align	2
    .type	asmx_arm_vector_low,@function
asmx_arm_vector_low:                    // @asmx_arm_vector_low
    .cfi_startproc
// %bb.0:                               // %entry
    adrp	x9, :got:arm_float_clear_upper
    adrp	x10, :got:arm_float_unpack_low
    adrp	x11, :got:arm_float_pack_low
    ldr	x9, [x9, :got_lo12:arm_float_clear_upper]
    ldr	x10, [x10, :got_lo12:arm_float_unpack_low]
    cmp	x3, #1
    ldr	x11, [x11, :got_lo12:arm_float_pack_low]
    mov	x8, x2
    mov	x2, x1
    csel	x9, x10, x9, eq
    cmp	x3, #0
    mov	x3, x8
    csel	x1, x11, x9, eq
    b	asmx_render
.Lfunc_end0:
    .size	asmx_arm_vector_low, .Lfunc_end0-asmx_arm_vector_low
    .cfi_endproc
                                        // -- End function
    .globl	asmx_arm_fp_name                // -- Begin function asmx_arm_fp_name
    .p2align	2
    .type	asmx_arm_fp_name,@function
asmx_arm_fp_name:                       // @asmx_arm_fp_name
// %bb.0:                               // %entry
    adrp	x8, :got:arm_float_registers
    cmp	x0, #31
    ldr	x8, [x8, :got_lo12:arm_float_registers]
    add	x8, x8, x0, lsl #2
    csel	x0, xzr, x8, hi
    ret
.Lfunc_end1:
    .size	asmx_arm_fp_name, .Lfunc_end1-asmx_arm_fp_name
                                        // -- End function
    .globl	arm_float_precision             // -- Begin function arm_float_precision
    .p2align	2
    .type	arm_float_precision,@function
arm_float_precision:                    // @arm_float_precision
// %bb.0:                               // %entry
    ldrb	w9, [x0]
    mov	w8, #5                          // =0x5
    cmp	w9, #100
    csel	x8, x8, xzr, eq
    cmp	w9, #115
    mov	w9, #4                          // =0x4
    csel	x0, x9, x8, eq
    ret
.Lfunc_end2:
    .size	arm_float_precision, .Lfunc_end2-arm_float_precision
                                        // -- End function
    .globl	asmx_arm_float_register         // -- Begin function asmx_arm_float_register
    .p2align	2
    .type	asmx_arm_float_register,@function
asmx_arm_float_register:                // @asmx_arm_float_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    ldrb	w9, [x0], #1
    mov	w8, #5                          // =0x5
    cmp	w9, #100
    csel	x8, x8, xzr, eq
    cmp	w9, #115
    mov	w9, #4                          // =0x4
    csel	x8, x9, x8, eq
    cmp	x8, #0
    ccmp	x8, x1, #0, ne
    b.eq	.LBB3_2
// %bb.1:
    mov	x0, xzr
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB3_2:                                // %next.70
    mov	x1, x2
    mov	x19, x2
    bl	asmx_literal
    cbz	x0, .LBB3_4
// %bb.3:                               // %next.79
    adrp	x9, :got:arm_float_registers
    ldr	x8, [x19]
    ldr	x9, [x9, :got_lo12:arm_float_registers]
    cmp	x8, #31
    add	x9, x9, x8, lsl #2
    csel	x0, xzr, x9, hi
.LBB3_4:                                // %common.ret
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_arm_float_register, .Lfunc_end3-asmx_arm_float_register
    .cfi_endproc
                                        // -- End function
    .globl	arm_float_gp                    // -- Begin function arm_float_gp
    .p2align	2
    .type	arm_float_gp,@function
arm_float_gp:                           // @arm_float_gp
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #4
    mov	w8, #119                        // =0x77
    cinc	x1, x8, ne
    b	asmx_arm_register
.Lfunc_end4:
    .size	arm_float_gp, .Lfunc_end4-arm_float_gp
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_arm_float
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
    .globl	asmx_lower_arm_float
    .p2align	2
    .type	asmx_lower_arm_float,@function
asmx_lower_arm_float:                   // @asmx_lower_arm_float
    .cfi_startproc
// %bb.0:                               // %entry
    sub	x8, x3, #4
    cmp	x8, #4
    cset	w8, hi
    orr	w8, w8, w3
    tbnz	w8, #0, .LBB5_10
// %bb.1:                               // %next.117
    sub	sp, sp, #144
    stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #64]             // 16-byte Folded Spill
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
    .cfi_offset w28, -80
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_67
// %bb.2:                               // %next.129
    ldp	x26, x25, [x2]
    mov	w8, #5                          // =0x5
    ldr	x27, [x2, #24]
    mov	w10, #4                         // =0x4
    ldrb	w21, [x25]
    ldrb	w28, [x27]
    cmp	w21, #100
    csel	x9, x8, xzr, eq
    cmp	w28, #100
    csel	x8, x8, xzr, eq
    cmp	w28, #115
    cset	w23, eq
    csel	x20, x10, x8, eq
    cmp	w21, #115
    cset	w22, eq
    csel	x8, x10, x9, eq
    stp	x2, x8, [sp, #32]               // 16-byte Folded Spill
    b.eq	.LBB5_4
// %bb.3:                               // %next.129
    cmp	w21, #100
    mov	x24, xzr
    b.ne	.LBB5_6
.LBB5_4:                                // %next.70.i
    mov	x29, x0
    add	x0, x25, #1
    mov	x19, x3
    mov	x24, x1
    bl	asmx_literal
    cbz	x0, .LBB5_68
// %bb.5:                               // %next.79.i
    adrp	x9, :got:arm_float_registers
    ldr	x8, [x24]
    mov	x1, x24
    ldr	x9, [x9, :got_lo12:arm_float_registers]
    mov	x0, x29
    mov	x3, x19
    add	x24, x9, x8, lsl #2
    cmp	x24, #0
    ccmp	x8, #31, #2, ne
    b.hi	.LBB5_67
.LBB5_6:                                // %bb.describe_input
    cbz	x20, .LBB5_11
// %bb.7:                               // %next.151
    ldrb	w8, [x27]
    cmp	w28, #115
    mov	w10, #5                         // =0x5
    cset	w9, eq
    cmp	w8, #100
    csel	x10, x10, xzr, eq
    cmp	x10, x20
    cset	w10, eq
    cmp	w8, #115
    csel	w8, w9, w10, eq
    cbz	w8, .LBB5_67
// %bb.8:                               // %next.70.i175
    mov	x29, x0
    add	x0, x27, #1
    str	x24, [sp, #24]                  // 8-byte Spill
    mov	x19, x3
    mov	x24, x1
    bl	asmx_literal
    cbz	x0, .LBB5_68
// %bb.9:                               // %next.79.i179
    adrp	x9, :got:arm_float_registers
    ldr	x8, [x24]
    mov	x1, x24
    ldr	x9, [x9, :got_lo12:arm_float_registers]
    ldr	x24, [sp, #24]                  // 8-byte Reload
    mov	x0, x29
    mov	x3, x19
    add	x9, x9, x8, lsl #2
    cmp	x9, #0
    mov	x19, x9
    ccmp	x8, #31, #2, ne
    b.hi	.LBB5_67
    b	.LBB5_12
.LBB5_10:
    mov	x0, xzr
    ret
.LBB5_11:
    mov	x19, xzr
.LBB5_12:                               // %bb.classify
    adrp	x8, :got:arm_float_f64
    adrp	x9, :got:arm_float_f32
    cmp	w21, #115
    ldr	x8, [x8, :got_lo12:arm_float_f64]
    ldr	x9, [x9, :got_lo12:arm_float_f32]
    csel	x29, x9, x8, eq
    cmp	x3, #4
    b.ne	.LBB5_48
// %bb.13:                              // %next.172
    stp	x3, x0, [sp, #8]                // 16-byte Folded Spill
    mov	x0, x26
    str	x1, [sp, #24]                   // 8-byte Spill
    adrp	x1, :got:arm_float_fmov
    ldr	x1, [x1, :got_lo12:arm_float_fmov]
    bl	asmx_streq
    cbz	x0, .LBB5_17
// %bb.14:                              // %bb.move
    cbz	x24, .LBB5_23
// %bb.15:                              // %bb.move_into_float
    cbz	x19, .LBB5_26
// %bb.16:                              // %bb.move_same
    ldr	x8, [sp, #40]                   // 8-byte Reload
    cmp	x20, x8
    b.ne	.LBB5_67
    b	.LBB5_28
.LBB5_17:                               // %next.180
    adrp	x1, :got:arm_float_fcvt
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:arm_float_fcvt]
    bl	asmx_streq
    cbz	x0, .LBB5_34
// %bb.18:                              // %bb.convert
    mov	x0, xzr
    cbz	x24, .LBB5_68
// %bb.19:                              // %bb.convert
    cbz	x19, .LBB5_68
// %bb.20:                              // %bb.convert
    ldr	x8, [sp, #40]                   // 8-byte Reload
    cmp	x20, x8
    b.eq	.LBB5_68
// %bb.21:                              // %next.400
    adrp	x8, :got:arm_float_extend
    adrp	x9, :got:arm_float_truncate
    cmp	w21, #115
    ldr	x8, [x8, :got_lo12:arm_float_extend]
    ldr	x9, [x9, :got_lo12:arm_float_truncate]
.LBB5_22:                               // %bb.single_operation
    csel	x1, x9, x8, eq
    b	.LBB5_29
.LBB5_23:                               // %next.355
    cbz	x19, .LBB5_67
// %bb.24:                              // %next.357
    cmp	w28, #115
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    cinc	x1, x8, ne
    mov	x0, x25
    bl	asmx_arm_register
    cbz	x0, .LBB5_68
// %bb.25:
    mov	x24, x0
    mov	w22, w23
    b	.LBB5_28
.LBB5_26:                               // %next.369
    cmp	w21, #115
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    cinc	x1, x8, ne
    mov	x0, x27
    bl	asmx_arm_register
    cbz	x0, .LBB5_68
// %bb.27:
    mov	x19, x0
.LBB5_28:                               // %bb.move_bits
    adrp	x8, :got:arm_float_move
    adrp	x9, :got:arm_float_move_word
    cmp	w22, #0
    ldr	x8, [x8, :got_lo12:arm_float_move]
    ldr	x9, [x9, :got_lo12:arm_float_move_word]
    csel	x1, x9, x8, ne
.LBB5_29:                               // %bb.single_operation
    ldp	x0, x2, [sp, #16]               // 16-byte Folded Reload
.LBB5_30:                               // %bb.single_operation
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    dup	v1.2d, x24
    ldr	q0, [x8, :lo12:.LCPI5_0]
    ldr	q2, [x9, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_2
    dup	v3.2d, x19
    adrp	x9, .LCPI5_3
    ldr	q4, [x8, :lo12:.LCPI5_2]
    ldr	q5, [x9, :lo12:.LCPI5_3]
    ushl	v6.2d, v1.2d, v0.2d
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v16.2d, v1.2d, v4.2d
    mov	x3, x29
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v0.2d, v3.2d, v0.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v0.4s, v2.4s, v0.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.8h, v5.8h, v1.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x2, #8]
    bl	asmx_render
.LBB5_31:                               // %bb.success
    ldrb	w8, [x24]
    cmp	w8, #118
    b.ne	.LBB5_33
// %bb.32:                              // %next.344
    adrp	x1, :got:arm_float_clear_upper
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:arm_float_clear_upper]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    bl	asmx_render
.LBB5_33:
    mov	w0, #1                          // =0x1
    b	.LBB5_68
.LBB5_34:                               // %next.188
    adrp	x1, :got:arm_float_scvtf
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:arm_float_scvtf]
    bl	asmx_streq
    mov	x23, x0
    cbnz	x0, .LBB5_36
// %bb.35:                              // %next.196
    adrp	x1, :got:arm_float_ucvtf
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:arm_float_ucvtf]
    bl	asmx_streq
    cbz	x0, .LBB5_41
.LBB5_36:                               // %bb.from_int
    mov	x0, xzr
    cbnz	x20, .LBB5_68
// %bb.37:                              // %bb.from_int
    cbz	x24, .LBB5_68
// %bb.38:                              // %bb.gp_input
    ldrb	w19, [x27]
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x27
    cmp	w19, #119
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB5_68
// %bb.39:                              // %next.425
    mov	x8, x0
    cmp	w19, #119
    b.ne	.LBB5_69
// %bb.40:                              // %next.427
    dup	v0.2d, x8
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x8, :got:arm_float_sign_word
    adrp	x9, :got:arm_float_zero_word
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x8, [x8, :got_lo12:arm_float_sign_word]
    ldr	x9, [x9, :got_lo12:arm_float_zero_word]
    cmp	x23, #0
    ldp	x0, x22, [sp, #16]              // 16-byte Folded Reload
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x1, x9, x8, eq
    mov	x2, x22
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #16]
    bl	asmx_render
    adrp	x19, :got:arm_float_integer
    mov	x2, x22
    ldr	x19, [x19, :got_lo12:arm_float_integer]
    b	.LBB5_70
.LBB5_41:                               // %next.204
    adrp	x1, :got:arm_float_fcvtzs
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:arm_float_fcvtzs]
    bl	asmx_streq
    mov	x27, x0
    cbnz	x0, .LBB5_43
// %bb.42:                              // %next.212
    adrp	x1, :got:arm_float_fcvtzu
    mov	x0, x26
    ldr	x1, [x1, :got_lo12:arm_float_fcvtzu]
    bl	asmx_streq
    mov	x8, x0
    ldp	x3, x0, [sp, #8]                // 16-byte Folded Reload
    ldr	x1, [sp, #24]                   // 8-byte Reload
    cbz	x8, .LBB5_48
.LBB5_43:                               // %bb.to_int
    cbz	x19, .LBB5_67
// %bb.44:                              // %switch.early.test
    cmp	w21, #100
    mov	x0, xzr
    b.eq	.LBB5_68
// %bb.45:                              // %switch.early.test
    cmp	w21, #115
    b.eq	.LBB5_68
// %bb.46:                              // %next.455
    ldrb	w20, [x25]
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x25
    cmp	w20, #119
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB5_68
// %bb.47:                              // %next.470
    adrp	x8, :got:arm_float_to_signed
    adrp	x9, :got:arm_float_to_signed32
    adrp	x10, :got:arm_float_to_unsigned
    adrp	x11, :got:arm_float_to_unsigned32
    adrp	x12, :got:arm_float_f64
    adrp	x13, :got:arm_float_f32
    ldr	x8, [x8, :got_lo12:arm_float_to_signed]
    ldr	x9, [x9, :got_lo12:arm_float_to_signed32]
    ldr	x10, [x10, :got_lo12:arm_float_to_unsigned]
    ldr	x11, [x11, :got_lo12:arm_float_to_unsigned32]
    ldr	x12, [x12, :got_lo12:arm_float_f64]
    ldr	x13, [x13, :got_lo12:arm_float_f32]
    cmp	w28, #115
    mov	x24, x0
    csel	x29, x13, x12, eq
    cmp	w20, #119
    csel	x8, x9, x8, eq
    csel	x9, x11, x10, eq
    cmp	x27, #0
    b	.LBB5_22
.LBB5_48:                               // %bb.common
    mov	x23, x0
    mov	x0, xzr
    cbz	x24, .LBB5_68
// %bb.49:                              // %bb.common
    cbz	x19, .LBB5_68
// %bb.50:                              // %bb.common
    ldr	x27, [sp, #40]                  // 8-byte Reload
    str	x1, [sp, #24]                   // 8-byte Spill
    cmp	x27, x20
    b.ne	.LBB5_68
// %bb.51:                              // %next.234.preheader
    adrp	x25, :got:arm_float_operations
    mov	x21, x3
    ldr	x25, [x25, :got_lo12:arm_float_operations]
.LBB5_52:                               // %next.234
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x26
    mov	x1, x25
    bl	asmx_streq
    cbnz	x0, .LBB5_54
// %bb.53:                              // %next.241
                                        //   in Loop: Header=BB5_52 Depth=1
    ldrb	w8, [x25, #17]!
    cbnz	w8, .LBB5_52
    b	.LBB5_68
.LBB5_54:                               // %bb.operands
    ldrb	w20, [x25, #16]
    ubfiz	x8, x20, #1, #32
    add	x8, x8, #2
    cmp	x21, x8
    b.ne	.LBB5_67
// %bb.55:                              // %next.254
    cmp	w20, #1
    b.ne	.LBB5_61
// %bb.56:
    adrp	x1, :got:arm_float_unary
    mov	x22, x19
    mov	x19, x24
    ldr	x1, [x1, :got_lo12:arm_float_unary]
    mov	x24, xzr
    mov	x0, xzr
.LBB5_57:                               // %bb.render
    mov	w20, wzr
.LBB5_58:                               // %bb.render
    add	x8, x25, #8
    adrp	x9, .LCPI5_0
    dup	v4.2d, x19
    dup	v0.2d, x8
    adrp	x8, .LCPI5_1
    ldr	q1, [x9, :lo12:.LCPI5_0]
    adrp	x9, .LCPI5_2
    ldr	q2, [x8, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_3
    ldr	q3, [x9, :lo12:.LCPI5_2]
    ldr	q5, [x8, :lo12:.LCPI5_3]
    dup	v6.2d, x22
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    dup	v20.2d, x0
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v21.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v22.2d, v6.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    ushl	v16.2d, v6.2d, v2.2d
    uzp1	v0.4s, v0.4s, v17.4s
    ushl	v17.2d, v6.2d, v3.2d
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v1.2d, v20.2d, v1.2d
    ushl	v2.2d, v20.2d, v2.2d
    ldr	x2, [sp, #24]                   // 8-byte Reload
    ushl	v3.2d, v20.2d, v3.2d
    ushl	v5.2d, v20.2d, v5.2d
    mov	x0, x23
    uzp1	v4.4s, v4.4s, v21.4s
    uzp1	v18.4s, v19.4s, v18.4s
    mov	x3, x29
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v16.4s, v16.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v2.8h, v18.8h, v4.8h
    uzp1	v4.8h, v16.8h, v6.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x2]
    stp	d3, d1, [x2, #16]
    bl	asmx_render
    cbz	w20, .LBB5_60
// %bb.59:                              // %next.328
    adrp	x1, :got:arm_float_fused_tail
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:arm_float_fused_tail]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    bl	asmx_render
.LBB5_60:                               // %bb.success
    mov	x24, x19
    b	.LBB5_31
.LBB5_61:                               // %next.260
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldr	x9, [x8, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_67
// %bb.62:                              // %next.268
    ldr	x0, [x8, #40]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x1, x27
    bl	asmx_arm_float_register
    cbz	x0, .LBB5_68
// %bb.63:                              // %next.279
    cmp	w20, #3
    b.ne	.LBB5_71
// %bb.64:                              // %bb.fused_operand
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldr	x9, [x8, #48]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_67
// %bb.65:                              // %next.292
    mov	x21, x0
    ldr	x0, [x8, #56]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x1, x27
    mov	x22, x19
    mov	x19, x24
    bl	asmx_arm_float_register
    cbz	x0, .LBB5_68
// %bb.66:
    adrp	x1, :got:arm_float_fused_head
    mov	x24, x0
    mov	w20, #1                         // =0x1
    ldr	x1, [x1, :got_lo12:arm_float_fused_head]
    mov	x0, x21
    b	.LBB5_58
.LBB5_67:
    mov	x0, xzr
.LBB5_68:
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.LBB5_69:
    ldp	x0, x2, [sp, #16]               // 16-byte Folded Reload
    mov	x19, x8
.LBB5_70:                               // %bb.from_int_cast
    adrp	x8, :got:arm_float_int_signed
    adrp	x9, :got:arm_float_int_unsigned
    cmp	x23, #0
    ldr	x8, [x8, :got_lo12:arm_float_int_signed]
    ldr	x9, [x9, :got_lo12:arm_float_int_unsigned]
    csel	x1, x9, x8, eq
    b	.LBB5_30
.LBB5_71:
    adrp	x1, :got:arm_float_binary
    mov	x22, x19
    mov	x19, x24
    ldr	x1, [x1, :got_lo12:arm_float_binary]
    mov	x24, xzr
    b	.LBB5_57
.Lfunc_end5:
    .size	asmx_lower_arm_float, .Lfunc_end5-asmx_lower_arm_float
    .cfi_endproc
                                        // -- End function
    .type	arm_float_registers,@object     // @arm_float_registers
    .section	.rodata,"a",@progbits
    .globl	arm_float_registers
arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"
    .size	arm_float_registers, 128

    .type	arm_float_operations,@object    // @arm_float_operations
    .globl	arm_float_operations
arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"
    .size	arm_float_operations, 137

    .type	arm_float_f32,@object           // @arm_float_f32
    .globl	arm_float_f32
arm_float_f32:
    .asciz	".f32"
    .size	arm_float_f32, 5

    .type	arm_float_f64,@object           // @arm_float_f64
    .globl	arm_float_f64
arm_float_f64:
    .asciz	".f64"
    .size	arm_float_f64, 5

    .type	arm_float_fmov,@object          // @arm_float_fmov
    .globl	arm_float_fmov
arm_float_fmov:
    .asciz	"fmov"
    .size	arm_float_fmov, 5

    .type	arm_float_fcvt,@object          // @arm_float_fcvt
    .globl	arm_float_fcvt
arm_float_fcvt:
    .asciz	"fcvt"
    .size	arm_float_fcvt, 5

    .type	arm_float_scvtf,@object         // @arm_float_scvtf
    .globl	arm_float_scvtf
arm_float_scvtf:
    .asciz	"scvtf"
    .size	arm_float_scvtf, 6

    .type	arm_float_ucvtf,@object         // @arm_float_ucvtf
    .globl	arm_float_ucvtf
arm_float_ucvtf:
    .asciz	"ucvtf"
    .size	arm_float_ucvtf, 6

    .type	arm_float_fcvtzs,@object        // @arm_float_fcvtzs
    .globl	arm_float_fcvtzs
arm_float_fcvtzs:
    .asciz	"fcvtzs"
    .size	arm_float_fcvtzs, 7

    .type	arm_float_fcvtzu,@object        // @arm_float_fcvtzu
    .globl	arm_float_fcvtzu
arm_float_fcvtzu:
    .asciz	"fcvtzu"
    .size	arm_float_fcvtzu, 7

    .type	arm_float_extend,@object        // @arm_float_extend
    .globl	arm_float_extend
arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"
    .size	arm_float_extend, 22

    .type	arm_float_truncate,@object      // @arm_float_truncate
    .globl	arm_float_truncate
arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"
    .size	arm_float_truncate, 24

    .type	arm_float_move,@object          // @arm_float_move
    .globl	arm_float_move
arm_float_move:
    .asciz	"    mov #b, #c\n"
    .size	arm_float_move, 16

    .type	arm_float_move_word,@object     // @arm_float_move_word
    .globl	arm_float_move_word
arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	arm_float_move_word, 18

    .type	arm_float_sign_word,@object     // @arm_float_sign_word
    .globl	arm_float_sign_word
arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"
    .size	arm_float_sign_word, 34

    .type	arm_float_zero_word,@object     // @arm_float_zero_word
    .globl	arm_float_zero_word
arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"
    .size	arm_float_zero_word, 33

    .type	arm_float_integer,@object       // @arm_float_integer
    .globl	arm_float_integer
arm_float_integer:
    .asciz	"__asmx_fp_integer"
    .size	arm_float_integer, 18

    .type	arm_float_int_signed,@object    // @arm_float_int_signed
    .globl	arm_float_int_signed
arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"
    .size	arm_float_int_signed, 21

    .type	arm_float_int_unsigned,@object  // @arm_float_int_unsigned
    .globl	arm_float_int_unsigned
arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"
    .size	arm_float_int_unsigned, 21

    .type	arm_float_to_signed,@object     // @arm_float_to_signed
    .globl	arm_float_to_signed
arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"
    .size	arm_float_to_signed, 21

    .type	arm_float_to_unsigned,@object   // @arm_float_to_unsigned
    .globl	arm_float_to_unsigned
arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"
    .size	arm_float_to_unsigned, 21

    .type	arm_float_to_signed32,@object   // @arm_float_to_signed32
    .globl	arm_float_to_signed32
arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"
    .size	arm_float_to_signed32, 23

    .type	arm_float_to_unsigned32,@object // @arm_float_to_unsigned32
    .globl	arm_float_to_unsigned32
arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"
    .size	arm_float_to_unsigned32, 23

    .type	arm_float_unary,@object         // @arm_float_unary
    .globl	arm_float_unary
arm_float_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	arm_float_unary, 17

    .type	arm_float_binary,@object        // @arm_float_binary
    .globl	arm_float_binary
arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	arm_float_binary, 21

    .type	arm_float_fused_head,@object    // @arm_float_fused_head
    .globl	arm_float_fused_head
arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "
    .size	arm_float_fused_head, 22

    .type	arm_float_fused_tail,@object    // @arm_float_fused_tail
    .globl	arm_float_fused_tail
arm_float_fused_tail:
    .asciz	"#s\n"
    .size	arm_float_fused_tail, 4

    .type	arm_float_pack_low,@object      // @arm_float_pack_low
    .globl	arm_float_pack_low
arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"
    .size	arm_float_pack_low, 27

    .type	arm_float_unpack_low,@object    // @arm_float_unpack_low
    .globl	arm_float_unpack_low
arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"
    .size	arm_float_unpack_low, 27

    .type	arm_float_clear_upper,@object   // @arm_float_clear_upper
    .globl	arm_float_clear_upper
arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	arm_float_clear_upper, 26

    .section	".note.GNU-stack","",@progbits
