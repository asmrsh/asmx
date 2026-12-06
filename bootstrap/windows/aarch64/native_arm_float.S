    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_arm_vector_low;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_arm_vector_low             // -- Begin function asmx_arm_vector_low
    .p2align	2
asmx_arm_vector_low:                    // @asmx_arm_vector_low
// %bb.0:                               // %entry
    adrp	x9, arm_float_clear_upper
    add	x9, x9, :lo12:arm_float_clear_upper
    cmp	x3, #1
    adrp	x10, arm_float_unpack_low
    add	x10, x10, :lo12:arm_float_unpack_low
    mov	x8, x2
    csel	x9, x10, x9, eq
    adrp	x10, arm_float_pack_low
    add	x10, x10, :lo12:arm_float_pack_low
    cmp	x3, #0
    mov	x2, x1
    mov	x3, x8
    csel	x1, x10, x9, eq
    b	asmx_render
                                        // -- End function
    .def	asmx_arm_fp_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_fp_name                // -- Begin function asmx_arm_fp_name
    .p2align	2
asmx_arm_fp_name:                       // @asmx_arm_fp_name
// %bb.0:                               // %entry
    adrp	x8, arm_float_registers
    add	x8, x8, :lo12:arm_float_registers
    cmp	x0, #31
    add	x8, x8, x0, lsl #2
    csel	x0, xzr, x8, hi
    ret
                                        // -- End function
    .def	arm_float_precision;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_float_precision             // -- Begin function arm_float_precision
    .p2align	2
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
                                        // -- End function
    .def	asmx_arm_float_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_float_register         // -- Begin function asmx_arm_float_register
    .p2align	2
asmx_arm_float_register:                // @asmx_arm_float_register
.seh_proc asmx_arm_float_register
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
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
    b	.LBB3_4
.LBB3_2:                                // %next.70
    mov	x1, x2
    mov	x19, x2
    bl	asmx_literal
    cbz	x0, .LBB3_4
// %bb.3:                               // %next.79
    ldr	x8, [x19]
    adrp	x9, arm_float_registers
    add	x9, x9, :lo12:arm_float_registers
    add	x9, x9, x8, lsl #2
    cmp	x8, #31
    csel	x0, xzr, x9, hi
.LBB3_4:                                // %common.ret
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
    .def	arm_float_gp;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_float_gp                    // -- Begin function arm_float_gp
    .p2align	2
arm_float_gp:                           // @arm_float_gp
// %bb.0:                               // %entry
    cmp	x1, #4
    mov	w8, #119                        // =0x77
    cinc	x1, x8, ne
    b	asmx_arm_register
                                        // -- End function
    .def	asmx_lower_arm_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_lower_arm_float:                   // @asmx_lower_arm_float
.seh_proc asmx_lower_arm_float
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x19, 48
    stp	x21, x22, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x21, 64
    stp	x23, x24, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x23, 80
    stp	x25, x26, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x25, 96
    stp	x27, x28, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x27, 112
    str	x30, [sp, #128]                 // 8-byte Spill
    .seh_save_reg	x30, 128
    .seh_endprologue
    sub	x8, x3, #4
    cmp	x8, #4
    cset	w8, hi
    orr	w8, w8, w3
    tbnz	w8, #0, .LBB5_65
// %bb.1:                               // %next.117
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_65
// %bb.2:                               // %next.129
    ldp	x26, x25, [x2]
    mov	w8, #5                          // =0x5
    ldr	x27, [x2, #24]
    mov	w10, #4                         // =0x4
    str	x2, [sp, #32]                   // 8-byte Spill
    ldrb	w20, [x25]
    ldrb	w21, [x27]
    cmp	w20, #100
    csel	x9, x8, xzr, eq
    cmp	w21, #100
    csel	x8, x8, xzr, eq
    cmp	w21, #115
    cset	w11, eq
    csel	x23, x10, x8, eq
    cmp	w20, #115
    cset	w22, eq
    csel	x8, x10, x9, eq
    str	w11, [sp, #44]                  // 4-byte Spill
    str	x8, [sp, #136]                  // 8-byte Spill
    b.eq	.LBB5_4
// %bb.3:                               // %next.129
    cmp	w20, #100
    mov	x19, xzr
    b.ne	.LBB5_6
.LBB5_4:                                // %next.70.i
    mov	x24, x0
    add	x0, x25, #1
    mov	x28, x3
    mov	x19, x1
    bl	asmx_literal
    cbz	x0, .LBB5_66
// %bb.5:                               // %next.79.i
    ldr	x8, [x19]
    adrp	x9, arm_float_registers
    add	x9, x9, :lo12:arm_float_registers
    mov	x1, x19
    mov	x0, x24
    mov	x3, x28
    add	x19, x9, x8, lsl #2
    cmp	x19, #0
    ccmp	x8, #31, #2, ne
    b.hi	.LBB5_65
.LBB5_6:                                // %bb.describe_input
    cbz	x23, .LBB5_10
// %bb.7:                               // %next.151
    ldrb	w8, [x27]
    cmp	w21, #115
    mov	w10, #5                         // =0x5
    cset	w9, eq
    cmp	w8, #100
    csel	x10, x10, xzr, eq
    cmp	x10, x23
    cset	w10, eq
    cmp	w8, #115
    csel	w8, w9, w10, eq
    cbz	w8, .LBB5_65
// %bb.8:                               // %next.70.i175
    mov	x24, x0
    add	x0, x27, #1
    str	x19, [sp, #24]                  // 8-byte Spill
    mov	x28, x3
    mov	x19, x1
    bl	asmx_literal
    cbz	x0, .LBB5_66
// %bb.9:                               // %next.79.i179
    ldr	x8, [x19]
    adrp	x9, arm_float_registers
    add	x9, x9, :lo12:arm_float_registers
    mov	x1, x19
    ldr	x19, [sp, #24]                  // 8-byte Reload
    mov	x0, x24
    add	x9, x9, x8, lsl #2
    mov	x3, x28
    cmp	x9, #0
    mov	x24, x9
    ccmp	x8, #31, #2, ne
    b.hi	.LBB5_65
    b	.LBB5_11
.LBB5_10:
    mov	x24, xzr
.LBB5_11:                               // %bb.classify
    adrp	x8, arm_float_f64
    add	x8, x8, :lo12:arm_float_f64
    adrp	x9, arm_float_f32
    add	x9, x9, :lo12:arm_float_f32
    cmp	w20, #115
    csel	x28, x9, x8, eq
    cmp	x3, #4
    b.ne	.LBB5_47
// %bb.12:                              // %next.172
    stp	x3, x0, [sp, #8]                // 16-byte Folded Spill
    mov	x0, x26
    str	x1, [sp, #24]                   // 8-byte Spill
    adrp	x1, arm_float_fmov
    add	x1, x1, :lo12:arm_float_fmov
    bl	asmx_streq
    cbz	x0, .LBB5_16
// %bb.13:                              // %bb.move
    cbz	x19, .LBB5_21
// %bb.14:                              // %bb.move_into_float
    cbz	x24, .LBB5_24
// %bb.15:                              // %bb.move_same
    ldr	x8, [sp, #136]                  // 8-byte Reload
    cmp	x23, x8
    b.ne	.LBB5_65
    b	.LBB5_26
.LBB5_16:                               // %next.180
    adrp	x1, arm_float_fcvt
    add	x1, x1, :lo12:arm_float_fcvt
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB5_33
// %bb.17:                              // %bb.convert
    mov	x0, xzr
    cbz	x19, .LBB5_66
// %bb.18:                              // %bb.convert
    cbz	x24, .LBB5_66
// %bb.19:                              // %bb.convert
    ldr	x8, [sp, #136]                  // 8-byte Reload
    cmp	x23, x8
    b.eq	.LBB5_66
// %bb.20:                              // %next.400
    adrp	x8, arm_float_extend
    add	x8, x8, :lo12:arm_float_extend
    cmp	w20, #115
    adrp	x9, arm_float_truncate
    add	x9, x9, :lo12:arm_float_truncate
    csel	x1, x9, x8, eq
    b	.LBB5_27
.LBB5_21:                               // %next.355
    cbz	x24, .LBB5_65
// %bb.22:                              // %next.357
    cmp	w21, #115
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    cinc	x1, x8, ne
    mov	x0, x25
    bl	asmx_arm_register
    cbz	x0, .LBB5_66
// %bb.23:
    ldr	w22, [sp, #44]                  // 4-byte Reload
    mov	x19, x0
    b	.LBB5_26
.LBB5_24:                               // %next.369
    cmp	w20, #115
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    cinc	x1, x8, ne
    mov	x0, x27
    bl	asmx_arm_register
    cbz	x0, .LBB5_66
// %bb.25:
    mov	x24, x0
.LBB5_26:                               // %bb.move_bits
    adrp	x8, arm_float_move
    add	x8, x8, :lo12:arm_float_move
    cmp	w22, #0
    adrp	x9, arm_float_move_word
    add	x9, x9, :lo12:arm_float_move_word
    csel	x1, x9, x8, ne
.LBB5_27:                               // %bb.single_operation
    ldp	x0, x2, [sp, #16]               // 16-byte Folded Reload
.LBB5_28:                               // %bb.single_operation
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    dup	v1.2d, x19
    ldr	q0, [x8, :lo12:.LCPI5_0]
    ldr	q2, [x9, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_2
    dup	v3.2d, x24
    adrp	x9, .LCPI5_3
    ldr	q4, [x8, :lo12:.LCPI5_2]
    ldr	q5, [x9, :lo12:.LCPI5_3]
    ushl	v6.2d, v1.2d, v0.2d
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v16.2d, v1.2d, v4.2d
    mov	x3, x28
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
.LBB5_29:                               // %bb.success
    bl	asmx_render
.LBB5_30:                               // %bb.success
    ldrb	w8, [x19]
    cmp	w8, #118
    b.ne	.LBB5_32
// %bb.31:                              // %next.344
    ldr	x2, [sp, #24]                   // 8-byte Reload
    adrp	x1, arm_float_clear_upper
    add	x1, x1, :lo12:arm_float_clear_upper
    mov	x3, x19
    bl	asmx_render
.LBB5_32:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB5_66
.LBB5_33:                               // %next.188
    adrp	x1, arm_float_scvtf
    add	x1, x1, :lo12:arm_float_scvtf
    mov	x0, x26
    bl	asmx_streq
    mov	x22, x0
    cbnz	x0, .LBB5_35
// %bb.34:                              // %next.196
    adrp	x1, arm_float_ucvtf
    add	x1, x1, :lo12:arm_float_ucvtf
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB5_40
.LBB5_35:                               // %bb.from_int
    mov	x0, xzr
    cbnz	x23, .LBB5_66
// %bb.36:                              // %bb.from_int
    cbz	x19, .LBB5_66
// %bb.37:                              // %bb.gp_input
    mov	x20, x19
    ldrb	w19, [x27]
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x27
    cmp	w19, #119
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB5_66
// %bb.38:                              // %next.425
    mov	x24, x0
    cmp	w19, #119
    b.ne	.LBB5_67
// %bb.39:                              // %next.427
    adrp	x8, .LCPI5_0
    dup	v0.2d, x24
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    cmp	x22, #0
    mov	x19, x22
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldp	x0, x22, [sp, #16]              // 16-byte Folded Reload
    adrp	x8, arm_float_sign_word
    add	x8, x8, :lo12:arm_float_sign_word
    adrp	x9, arm_float_zero_word
    add	x9, x9, :lo12:arm_float_zero_word
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x1, x9, x8, eq
    mov	x2, x22
    mov	x3, xzr
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #16]
    bl	asmx_render
    mov	x2, x22
    mov	x22, x19
    adrp	x24, arm_float_integer
    add	x24, x24, :lo12:arm_float_integer
    b	.LBB5_68
.LBB5_40:                               // %next.204
    adrp	x1, arm_float_fcvtzs
    add	x1, x1, :lo12:arm_float_fcvtzs
    mov	x0, x26
    bl	asmx_streq
    mov	x27, x0
    cbnz	x0, .LBB5_42
// %bb.41:                              // %next.212
    adrp	x1, arm_float_fcvtzu
    add	x1, x1, :lo12:arm_float_fcvtzu
    mov	x0, x26
    bl	asmx_streq
    mov	x8, x0
    ldp	x3, x0, [sp, #8]                // 16-byte Folded Reload
    ldr	x1, [sp, #24]                   // 8-byte Reload
    cbz	x8, .LBB5_47
.LBB5_42:                               // %bb.to_int
    cbz	x24, .LBB5_65
// %bb.43:                              // %switch.early.test
    cmp	w20, #100
    mov	x0, xzr
    b.eq	.LBB5_66
// %bb.44:                              // %switch.early.test
    cmp	w20, #115
    b.eq	.LBB5_66
// %bb.45:                              // %next.455
    ldrb	w19, [x25]
    mov	w8, #119                        // =0x77
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x25
    cmp	w19, #119
    cinc	x1, x8, ne
    bl	asmx_arm_register
    cbz	x0, .LBB5_66
// %bb.46:                              // %next.470
    cmp	w21, #115
    adrp	x10, arm_float_f64
    add	x10, x10, :lo12:arm_float_f64
    adrp	x11, arm_float_f32
    add	x11, x11, :lo12:arm_float_f32
    mov	x12, x0
    adrp	x8, arm_float_to_signed
    add	x8, x8, :lo12:arm_float_to_signed
    adrp	x9, arm_float_to_signed32
    add	x9, x9, :lo12:arm_float_to_signed32
    csel	x28, x11, x10, eq
    adrp	x10, arm_float_to_unsigned
    add	x10, x10, :lo12:arm_float_to_unsigned
    cmp	w19, #119
    adrp	x11, arm_float_to_unsigned32
    add	x11, x11, :lo12:arm_float_to_unsigned32
    ldp	x0, x2, [sp, #16]               // 16-byte Folded Reload
    csel	x8, x9, x8, eq
    csel	x9, x11, x10, eq
    cmp	x27, #0
    csel	x1, x9, x8, eq
    mov	x19, x12
    b	.LBB5_28
.LBB5_47:                               // %bb.common
    mov	x20, x0
    mov	x0, xzr
    cbz	x19, .LBB5_66
// %bb.48:                              // %bb.common
    cbz	x24, .LBB5_66
// %bb.49:                              // %bb.common
    ldr	x27, [sp, #136]                 // 8-byte Reload
    str	x1, [sp, #24]                   // 8-byte Spill
    cmp	x27, x23
    b.ne	.LBB5_66
// %bb.50:                              // %next.234.preheader
    mov	x22, x19
    mov	x19, x3
    adrp	x25, arm_float_operations
    add	x25, x25, :lo12:arm_float_operations
.LBB5_51:                               // %next.234
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x26
    mov	x1, x25
    bl	asmx_streq
    cbnz	x0, .LBB5_53
// %bb.52:                              // %next.241
                                        //   in Loop: Header=BB5_51 Depth=1
    ldrb	w8, [x25, #17]!
    cbnz	w8, .LBB5_51
    b	.LBB5_66
.LBB5_53:                               // %bb.operands
    ldrb	w21, [x25, #16]
    ubfiz	x8, x21, #1, #32
    add	x8, x8, #2
    cmp	x19, x8
    b.ne	.LBB5_65
// %bb.54:                              // %next.254
    cmp	w21, #1
    b.ne	.LBB5_59
// %bb.55:
    mov	x23, x24
    mov	x24, xzr
    mov	x0, xzr
    mov	w21, wzr
    adrp	x1, arm_float_unary
    add	x1, x1, :lo12:arm_float_unary
.LBB5_56:                               // %bb.render
    mov	x19, x22
.LBB5_57:                               // %bb.render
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
    dup	v6.2d, x23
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
    mov	x0, x20
    uzp1	v4.4s, v4.4s, v21.4s
    uzp1	v18.4s, v19.4s, v18.4s
    mov	x3, x28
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
    cbz	w21, .LBB5_30
// %bb.58:                              // %next.328
    ldr	x2, [sp, #24]                   // 8-byte Reload
    adrp	x1, arm_float_fused_tail
    add	x1, x1, :lo12:arm_float_fused_tail
    mov	x3, x24
    b	.LBB5_29
.LBB5_59:                               // %next.260
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldr	x9, [x8, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_65
// %bb.60:                              // %next.268
    ldr	x0, [x8, #40]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x1, x27
    mov	x19, x22
    bl	asmx_arm_float_register
    cbz	x0, .LBB5_66
// %bb.61:                              // %next.279
    cmp	w21, #3
    b.ne	.LBB5_69
// %bb.62:                              // %bb.fused_operand
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldr	x9, [x8, #48]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB5_65
// %bb.63:                              // %next.292
    mov	x19, x0
    ldr	x0, [x8, #56]
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x1, x27
    mov	x23, x24
    bl	asmx_arm_float_register
    cbz	x0, .LBB5_66
// %bb.64:
    mov	x24, x0
    adrp	x1, arm_float_fused_head
    add	x1, x1, :lo12:arm_float_fused_head
    mov	w21, #1                         // =0x1
    mov	x0, x19
    b	.LBB5_56
.LBB5_65:
    mov	x0, xzr
.LBB5_66:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #128]                 // 8-byte Reload
    .seh_save_reg	x30, 128
    ldp	x27, x28, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x27, 112
    ldp	x25, x26, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    ret
.LBB5_67:
    ldp	x0, x2, [sp, #16]               // 16-byte Folded Reload
.LBB5_68:                               // %bb.from_int_cast
    adrp	x8, arm_float_int_signed
    add	x8, x8, :lo12:arm_float_int_signed
    cmp	x22, #0
    adrp	x9, arm_float_int_unsigned
    add	x9, x9, :lo12:arm_float_int_unsigned
    mov	x19, x20
    csel	x1, x9, x8, eq
    b	.LBB5_28
.LBB5_69:
    mov	x23, x24
    mov	x24, xzr
    mov	w21, wzr
    adrp	x1, arm_float_binary
    add	x1, x1, :lo12:arm_float_binary
    b	.LBB5_57
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	arm_float_registers             // @arm_float_registers
arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"

    .globl	arm_float_operations            // @arm_float_operations
arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"

    .globl	arm_float_f32                   // @arm_float_f32
arm_float_f32:
    .asciz	".f32"

    .globl	arm_float_f64                   // @arm_float_f64
arm_float_f64:
    .asciz	".f64"

    .globl	arm_float_fmov                  // @arm_float_fmov
arm_float_fmov:
    .asciz	"fmov"

    .globl	arm_float_fcvt                  // @arm_float_fcvt
arm_float_fcvt:
    .asciz	"fcvt"

    .globl	arm_float_scvtf                 // @arm_float_scvtf
arm_float_scvtf:
    .asciz	"scvtf"

    .globl	arm_float_ucvtf                 // @arm_float_ucvtf
arm_float_ucvtf:
    .asciz	"ucvtf"

    .globl	arm_float_fcvtzs                // @arm_float_fcvtzs
arm_float_fcvtzs:
    .asciz	"fcvtzs"

    .globl	arm_float_fcvtzu                // @arm_float_fcvtzu
arm_float_fcvtzu:
    .asciz	"fcvtzu"

    .globl	arm_float_extend                // @arm_float_extend
arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"

    .globl	arm_float_truncate              // @arm_float_truncate
arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"

    .globl	arm_float_move                  // @arm_float_move
arm_float_move:
    .asciz	"    mov #b, #c\n"

    .globl	arm_float_move_word             // @arm_float_move_word
arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	arm_float_sign_word             // @arm_float_sign_word
arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"

    .globl	arm_float_zero_word             // @arm_float_zero_word
arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"

    .globl	arm_float_integer               // @arm_float_integer
arm_float_integer:
    .asciz	"__asmx_fp_integer"

    .globl	arm_float_int_signed            // @arm_float_int_signed
arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	arm_float_int_unsigned          // @arm_float_int_unsigned
arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"

    .globl	arm_float_to_signed             // @arm_float_to_signed
arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"

    .globl	arm_float_to_unsigned           // @arm_float_to_unsigned
arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"

    .globl	arm_float_to_signed32           // @arm_float_to_signed32
arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"

    .globl	arm_float_to_unsigned32         // @arm_float_to_unsigned32
arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"

    .globl	arm_float_unary                 // @arm_float_unary
arm_float_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	arm_float_binary                // @arm_float_binary
arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	arm_float_fused_head            // @arm_float_fused_head
arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	arm_float_fused_tail            // @arm_float_fused_tail
arm_float_fused_tail:
    .asciz	"#s\n"

    .globl	arm_float_pack_low              // @arm_float_pack_low
arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"

    .globl	arm_float_unpack_low            // @arm_float_unpack_low
arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"

    .globl	arm_float_clear_upper           // @arm_float_clear_upper
arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

