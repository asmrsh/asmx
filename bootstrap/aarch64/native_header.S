    .file	"<stdin>"
    .text
    .globl	asmx_native_fp_register         // -- Begin function asmx_native_fp_register
    .p2align	2
    .type	asmx_native_fp_register,@function
asmx_native_fp_register:                // @asmx_native_fp_register
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x0, #1
    b.eq	.LBB0_5
// %bb.1:                               // %entry
    cmp	x0, #3
    b.eq	.LBB0_4
// %bb.2:                               // %entry
    cmp	x0, #16
    b.ne	.LBB0_7
// %bb.3:                               // %bb.sparc_fp
    mov	x0, x1
    mov	x1, x2
    b	asmx_sparc_fp_argument
.LBB0_4:                                // %bb.riscv
    add	x0, x1, #10
    b	asmx_rv_fp_name
.LBB0_5:                                // %bb.sse
    mov	x0, x1
    cmp	x2, #6
    b.ls	.LBB0_8
// %bb.6:                               // %bb.packed
    b	asmx_x86_packed_name
.LBB0_7:                                // %next.14
    mov	x0, x1
    b	asmx_arm_fp_name
.LBB0_8:                                // %next.23
    mov	x1, x2
    b	asmx_x86_fp_name
.Lfunc_end0:
    .size	asmx_native_fp_register, .Lfunc_end0-asmx_native_fp_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_parameter           // -- Begin function asmx_native_parameter
    .p2align	2
    .type	asmx_native_parameter,@function
asmx_native_parameter:                  // @asmx_native_parameter
// %bb.0:                               // %entry
    cmp	x0, #16
    b.ne	.LBB1_3
// %bb.1:                               // %bb.sparc_out
    cmp	x1, #5
    b.hi	.LBB1_9
// %bb.2:                               // %next.105
    adrp	x8, :got:native_out_parameters
    ldr	x8, [x8, :got_lo12:native_out_parameters]
    add	x0, x8, x1, lsl #2
    ret
.LBB1_3:                                // %next.55
    and	x8, x0, #0xfffffffffffffffe
    cmp	x8, #14
    b.ne	.LBB1_6
// %bb.4:                               // %bb.mips_o32
    cmp	x1, #3
    b.hi	.LBB1_9
// %bb.5:                               // %next.93
    adrp	x8, :got:native_o32_parameters
    ldr	x8, [x8, :got_lo12:native_o32_parameters]
    add	x0, x8, x1, lsl #2
    ret
.LBB1_6:                                // %next.61
    sub	x8, x0, #1
    cmp	x1, #7
    ccmp	x8, #12, #2, ls
    b.hi	.LBB1_9
// %bb.7:                               // %next.72
    adrp	x9, :got:native_arguments
    ldr	x9, [x9, :got_lo12:native_arguments]
    add	x9, x9, x1, lsl #2
    add	x0, x9, x8, lsl #5
    ldrb	w8, [x0]
    cbz	w8, .LBB1_9
// %bb.8:                               // %common.ret
    ret
.LBB1_9:                                // %bb.missing
    mov	x0, xzr
    ret
.Lfunc_end1:
    .size	asmx_native_parameter, .Lfunc_end1-asmx_native_parameter
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_native_header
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
    .globl	asmx_native_header
    .p2align	2
    .type	asmx_native_header,@function
asmx_native_header:                     // @asmx_native_header
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #208
    stp	x29, x30, [sp, #112]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #128]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #144]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #160]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #176]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #192]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 208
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
    mov	x19, x5
    mov	x21, x3
    mov	x22, x2
    mov	x3, x1
    str	x0, [sp]                        // 8-byte Spill
    cbz	x4, .LBB2_2
// %bb.1:                               // %next.128
    ldr	x23, [x4, #16]
    b	.LBB2_3
.LBB2_2:
    mov	x23, xzr
.LBB2_3:                                // %bb.header
    str	x4, [sp, #24]                   // 8-byte Spill
    adrp	x1, :got:native_open
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:native_open]
    mov	x0, x19
    bl	asmx_render
    mov	x8, #-6                         // =0xfffffffffffffffa
    and	x9, x22, x8
    str	x9, [sp, #8]                    // 8-byte Spill
    cbz	x21, .LBB2_36
// %bb.4:                               // %next.156.lr.ph
    adrp	x8, :got:native_arguments
    sub	x10, x22, #1
    adrp	x27, :got:native_rv32_pair_names
    ldr	x8, [x8, :got_lo12:native_arguments]
    ldr	x27, [x27, :got_lo12:native_rv32_pair_names]
    adrp	x11, .LCPI2_2
    cmp	x9, #10
    mov	x24, xzr
    mov	x28, xzr
    add	x8, x8, x10, lsl #5
    adrp	x10, .LCPI2_1
    cset	w9, eq
    mov	x25, xzr
    str	x8, [sp, #16]                   // 8-byte Spill
    adrp	x8, .LCPI2_0
    ldr	q0, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI2_1]
    str	q0, [sp, #80]                   // 16-byte Spill
    ldr	q0, [x11, :lo12:.LCPI2_2]
    str	q0, [sp, #64]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI2_3]
    orr	x8, x23, x9
    str	x8, [sp, #32]                   // 8-byte Spill
    ldr	x8, [sp, #24]                   // 8-byte Reload
    str	q0, [sp, #48]                   // 16-byte Spill
    add	x8, x8, #24
    str	x8, [sp, #40]                   // 8-byte Spill
    b	.LBB2_9
.LBB2_5:                                // %bb.riscv.i
                                        //   in Loop: Header=BB2_9 Depth=1
    add	x0, x25, #10
    bl	asmx_rv_fp_name
    mov	x26, x0
    cbz	x0, .LBB2_83
.LBB2_6:                                // %next.231
                                        //   in Loop: Header=BB2_9 Depth=1
    add	x25, x25, #1
.LBB2_7:                                // %bb.typed_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x0, x29
    bl	asmx_type_name
    dup	v0.2d, x26
    ldp	q2, q1, [sp, #80]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #48]               // 32-byte Folded Reload
    adrp	x1, :got:native_typed_parameter
    mov	x3, x0
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x20
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8200]
    ldr	x1, [x1, :got_lo12:native_typed_parameter]
.LBB2_8:                                // %bb.advance
                                        //   in Loop: Header=BB2_9 Depth=1
    bl	asmx_render
    add	x24, x24, #1
    add	x27, x27, #10
    cmp	x21, x24
    b.eq	.LBB2_36
.LBB2_9:                                // %next.156
                                        // =>This Inner Loop Header: Depth=1
    cbz	x24, .LBB2_11
// %bb.10:                              // %next.158
                                        //   in Loop: Header=BB2_9 Depth=1
    adrp	x1, :got:native_separator
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:native_separator]
    bl	asmx_render
.LBB2_11:                               // %bb.parameter_name
                                        //   in Loop: Header=BB2_9 Depth=1
    cbz	x23, .LBB2_17
// %bb.12:                              // %bb.explicit_type
                                        //   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #40]                   // 8-byte Reload
    ldrb	w29, [x8, x24]
    cmp	w29, #3
    b.ls	.LBB2_18
// %bb.13:                              // %bb.floating_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x20, x0
    cmp	x22, #1
    b.eq	.LBB2_32
// %bb.14:                              // %bb.floating_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #3
    b.eq	.LBB2_5
// %bb.15:                              // %bb.floating_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #16
    b.ne	.LBB2_34
// %bb.16:                              // %bb.sparc_fp.i
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x0, x24
    mov	x1, x29
    bl	asmx_sparc_fp_argument
    mov	x26, x0
    cbnz	x0, .LBB2_6
    b	.LBB2_83
.LBB2_17:                               //   in Loop: Header=BB2_9 Depth=1
    mov	w29, #2                         // =0x2
.LBB2_18:                               // %bb.integer_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #16
    b.ne	.LBB2_20
// %bb.19:                              // %bb.sparc_out.i
                                        //   in Loop: Header=BB2_9 Depth=1
    adrp	x9, :got:native_out_parameters
    cmp	x24, #5
    mov	x8, x24
    ldr	x9, [x9, :got_lo12:native_out_parameters]
    b.ls	.LBB2_22
    b	.LBB2_83
.LBB2_20:                               // %next.55.i
                                        //   in Loop: Header=BB2_9 Depth=1
    and	x8, x22, #0xfffffffffffffffe
    cmp	x8, #14
    b.ne	.LBB2_26
// %bb.21:                              // %bb.mips_o32.i
                                        //   in Loop: Header=BB2_9 Depth=1
    adrp	x9, :got:native_o32_parameters
    cmp	x28, #3
    mov	x8, x28
    ldr	x9, [x9, :got_lo12:native_o32_parameters]
    b.hi	.LBB2_83
.LBB2_22:                               // %asmx_native_parameter.exit
                                        //   in Loop: Header=BB2_9 Depth=1
    adds	x26, x9, x8, lsl #2
    b.eq	.LBB2_83
.LBB2_23:                               // %bb.ordinary_parameter
                                        //   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #32]                   // 8-byte Reload
    add	x28, x28, #1
    cbz	x8, .LBB2_25
// %bb.24:                              //   in Loop: Header=BB2_9 Depth=1
    mov	x20, x0
    b	.LBB2_7
.LBB2_25:                               // %next.208
                                        //   in Loop: Header=BB2_9 Depth=1
    adrp	x1, :got:native_parameter
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x26
    ldr	x1, [x1, :got_lo12:native_parameter]
    b	.LBB2_8
.LBB2_26:                               // %next.61.i
                                        //   in Loop: Header=BB2_9 Depth=1
    sub	x8, x22, #1
    cmp	x8, #12
    mov	w8, #1                          // =0x1
    b.hi	.LBB2_96
// %bb.27:                              // %next.61.i
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x28, #7
    b.hi	.LBB2_96
// %bb.28:                              // %next.72.i
                                        //   in Loop: Header=BB2_9 Depth=1
    ldr	x8, [sp, #16]                   // 8-byte Reload
    add	x26, x8, x28, lsl #2
    ldrb	w8, [x26]
    cbz	w8, .LBB2_83
// %bb.29:                              // %next.189
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x22, #11
    b.ne	.LBB2_23
// %bb.30:                              // %next.189
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x29, #1
    b.ne	.LBB2_23
// %bb.31:                              // %next.198
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x20, x0
    add	x28, x28, #2
    mov	x26, x27
    b	.LBB2_7
.LBB2_32:                               // %bb.sse.i
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x0, x25
    cmp	w29, #6
    b.ls	.LBB2_35
// %bb.33:                              // %bb.packed.i
                                        //   in Loop: Header=BB2_9 Depth=1
    bl	asmx_x86_packed_name
    mov	x26, x0
    cbnz	x0, .LBB2_6
    b	.LBB2_83
.LBB2_34:                               // %next.14.i
                                        //   in Loop: Header=BB2_9 Depth=1
    csel	x0, x24, x25, eq
    bl	asmx_arm_fp_name
    mov	x26, x0
    cbnz	x0, .LBB2_6
    b	.LBB2_83
.LBB2_35:                               // %next.23.i
                                        //   in Loop: Header=BB2_9 Depth=1
    mov	x1, x29
    bl	asmx_x86_fp_name
    mov	x26, x0
    cbnz	x0, .LBB2_6
    b	.LBB2_83
.LBB2_36:                               // %bb.return_type
    ldr	x8, [sp, #8]                    // 8-byte Reload
    cmp	x8, #10
    ccmp	x23, #0, #0, ne
    b.eq	.LBB2_43
// %bb.37:                              // %bb.prologue
    cmp	x23, #0
    mov	w8, #2                          // =0x2
    mov	x20, x0
    csel	x8, x23, x8, ne
    mov	x0, x8
    bl	asmx_type_name
    adrp	x1, :got:native_result
    mov	x3, x0
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x1, [x1, :got_lo12:native_result]
    mov	x0, x20
    bl	asmx_render
    ldr	x10, [sp, #24]                  // 8-byte Reload
    cmp	x22, #16
    b.ne	.LBB2_71
// %bb.38:                              // %bb.sparc_argument.preheader
    cbz	x21, .LBB2_95
// %bb.39:                              // %next.498.lr.ph
    mov	x20, xzr
    mov	x22, xzr
    add	x24, x10, #24
    b	.LBB2_41
.LBB2_40:                               // %bb.next_sparc
                                        //   in Loop: Header=BB2_41 Depth=1
    add	x22, x22, #1
    add	x20, x20, #2
    cmp	x21, x22
    b.eq	.LBB2_95
.LBB2_41:                               // %next.498
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x24, x22]
    cmp	w8, #5
    b.ne	.LBB2_40
// %bb.42:                              // %next.507
                                        //   in Loop: Header=BB2_41 Depth=1
    mov	x23, x0
    mov	x0, x22
    mov	w1, #5                          // =0x5
    bl	asmx_sparc_fp_argument
    mov	x4, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x2, x20
    mov	w3, #64                         // =0x40
    bl	asmx_sparc_float_write
    b	.LBB2_40
.LBB2_43:                               // %next.291.thread
    adrp	x1, :got:native_close
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:native_close]
    bl	asmx_render
    ldr	x10, [sp, #24]                  // 8-byte Reload
    cmp	x10, #0
    cset	w8, ne
.LBB2_44:                               // %next.305
    and	x23, x22, #0xfffffffffffffffe
    cmp	x22, #3
    csel	w8, wzr, w8, ne
    cmp	x23, #4
    csinc	w8, w8, wzr, ne
    cmp	x21, #0
    csel	w8, wzr, w8, eq
    cbz	w8, .LBB2_95
// %bb.45:                              // %next.326.lr.ph
    adrp	x8, :got:native_arguments
    adrp	x27, :got:native_narrow
    mov	x25, xzr
    ldr	x8, [x8, :got_lo12:native_arguments]
    ldr	x27, [x27, :got_lo12:native_narrow]
    mov	x26, xzr
    mov	x24, xzr
    add	x29, x10, #24
    add	x8, x8, x22, lsl #5
    sub	x28, x8, #32
    str	x28, [sp, #96]                  // 8-byte Spill
    b	.LBB2_48
.LBB2_46:                               //   in Loop: Header=BB2_48 Depth=1
    adrp	x27, :got:native_narrow
    ldr	x27, [x27, :got_lo12:native_narrow]
.LBB2_47:                               // %bb.next_parameter
                                        //   in Loop: Header=BB2_48 Depth=1
    add	x25, x25, #1
    add	x28, x28, #4
    cmp	x21, x25
    b.eq	.LBB2_95
.LBB2_48:                               // %next.326
                                        // =>This Inner Loop Header: Depth=1
    cmp	x23, #4
    b.ne	.LBB2_52
// %bb.49:                              // %next.61.i203
                                        //   in Loop: Header=BB2_48 Depth=1
    cmp	x25, #7
    b.hi	.LBB2_57
// %bb.50:                              // %next.72.i208
                                        //   in Loop: Header=BB2_48 Depth=1
    ldrb	w8, [x28]
    cbz	w8, .LBB2_57
// %bb.51:                              //   in Loop: Header=BB2_48 Depth=1
    mov	x3, x28
    b	.LBB2_58
.LBB2_52:                               // %next.328
                                        //   in Loop: Header=BB2_48 Depth=1
    ldrb	w20, [x29, x25]
    cmp	w20, #3
    b.ls	.LBB2_60
// %bb.53:                              // %bb.normalize_float
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x27, x0
    cmp	x22, #1
    b.eq	.LBB2_65
// %bb.54:                              // %bb.normalize_float
                                        //   in Loop: Header=BB2_48 Depth=1
    cmp	x22, #3
    b.eq	.LBB2_64
// %bb.55:                              // %bb.normalize_float
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x0, x24
    cmp	x22, #16
    b.ne	.LBB2_67
// %bb.56:                              // %bb.sparc_fp.i195
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x1, x20
    bl	asmx_sparc_fp_argument
    b	.LBB2_69
.LBB2_57:                               // %bb.missing.i215
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x3, xzr
.LBB2_58:                               // %bb.expand
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x1, x27
.LBB2_59:                               // %bb.expand
                                        //   in Loop: Header=BB2_48 Depth=1
    add	x2, x19, #2, lsl #12            // =8192
    bl	asmx_render
    b	.LBB2_47
.LBB2_60:                               // %next.61.i159
                                        //   in Loop: Header=BB2_48 Depth=1
    cmp	x26, #7
    b.hi	.LBB2_62
// %bb.61:                              // %next.72.i164
                                        //   in Loop: Header=BB2_48 Depth=1
    ldr	x8, [sp, #96]                   // 8-byte Reload
    add	x3, x8, x26, lsl #2
    ldrb	w8, [x3]
    cbnz	w8, .LBB2_63
.LBB2_62:                               // %bb.missing.i171
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x3, xzr
.LBB2_63:                               // %asmx_native_parameter.exit184
                                        //   in Loop: Header=BB2_48 Depth=1
    adrp	x1, :got:native_sign_extend
    cmp	w20, #2
    add	x26, x26, #1
    ldr	x1, [x1, :got_lo12:native_sign_extend]
    b.eq	.LBB2_59
    b	.LBB2_47
.LBB2_64:                               // %bb.riscv.i185
                                        //   in Loop: Header=BB2_48 Depth=1
    add	x0, x24, #10
    bl	asmx_rv_fp_name
    b	.LBB2_69
.LBB2_65:                               // %bb.sse.i189
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x0, x24
    cmp	w20, #6
    b.ls	.LBB2_68
// %bb.66:                              // %asmx_native_fp_register.exit199.thread
                                        //   in Loop: Header=BB2_48 Depth=1
    bl	asmx_x86_packed_name
    mov	x0, x27
    adrp	x27, :got:native_narrow
    add	x24, x24, #1
    ldr	x27, [x27, :got_lo12:native_narrow]
    b	.LBB2_47
.LBB2_67:                               // %next.14.i197
                                        //   in Loop: Header=BB2_48 Depth=1
    bl	asmx_arm_fp_name
    b	.LBB2_69
.LBB2_68:                               // %next.23.i191
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x1, x20
    bl	asmx_x86_fp_name
.LBB2_69:                               // %asmx_native_fp_register.exit199
                                        //   in Loop: Header=BB2_48 Depth=1
    mov	x2, x0
    cmp	w20, #4
    add	x24, x24, #1
    mov	x0, x27
    b.ne	.LBB2_46
// %bb.70:                              // %next.362
                                        //   in Loop: Header=BB2_48 Depth=1
    add	x1, x19, #2, lsl #12            // =8192
    bl	asmx_rv_box_float
    b	.LBB2_46
.LBB2_71:                               // %next.284
    cmp	x10, #0
    cset	w8, ne
    ccmp	x22, #11, #0, ne
    b.ne	.LBB2_84
// %bb.72:                              // %bb.rv32_argument.preheader
    cbz	x21, .LBB2_95
// %bb.73:                              // %next.446.lr.ph
    adrp	x8, .LCPI2_0
    adrp	x22, :got:native_rv32_pair_names
    adrp	x20, :got:native_arguments
    ldr	q0, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_1
    ldr	x22, [x22, :got_lo12:native_rv32_pair_names]
    ldr	x20, [x20, :got_lo12:native_arguments]
    adrp	x9, .LCPI2_2
    adrp	x24, :got:native_rv32_split
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_3
    mov	x25, xzr
    add	x23, x10, #24
    str	q0, [sp, #80]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI2_2]
    str	q0, [sp, #64]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI2_3]
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	x24, [x24, :got_lo12:native_rv32_split]
    b	.LBB2_76
.LBB2_74:                               // %next.469
                                        //   in Loop: Header=BB2_76 Depth=1
    add	x8, x8, #320
    dup	v0.2d, x9
    add	x2, x19, #2, lsl #12            // =8192
    dup	v1.2d, x8
    ldp	q6, q5, [sp, #80]               // 32-byte Folded Reload
    ldp	q16, q7, [sp, #48]              // 32-byte Folded Reload
    mov	x1, x24
    mov	x3, x22
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8200]
    str	d1, [x19, #8208]
    bl	asmx_render
    add	x8, x25, #2
.LBB2_75:                               // %bb.next_rv32
                                        //   in Loop: Header=BB2_76 Depth=1
    subs	x21, x21, #1
    add	x22, x22, #10
    add	x23, x23, #1
    mov	x25, x8
    b.eq	.LBB2_95
.LBB2_76:                               // %next.446
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x23]
    cmp	w8, #1
    add	x8, x25, #1
    b.ne	.LBB2_75
// %bb.77:                              // %next.61.i232
                                        //   in Loop: Header=BB2_76 Depth=1
    cmp	x25, #7
    b.hi	.LBB2_80
// %bb.78:                              // %next.72.i237
                                        //   in Loop: Header=BB2_76 Depth=1
    add	x9, x20, x25, lsl #2
    ldrb	w10, [x9, #320]
    cbz	w10, .LBB2_80
// %bb.79:                              //   in Loop: Header=BB2_76 Depth=1
    add	x9, x9, #320
    b	.LBB2_81
.LBB2_80:                               // %asmx_native_parameter.exit257.thread331
                                        //   in Loop: Header=BB2_76 Depth=1
    mov	x9, xzr
.LBB2_81:                               // %next.61.i261
                                        //   in Loop: Header=BB2_76 Depth=1
    cmp	x8, #7
    b.hi	.LBB2_83
// %bb.82:                              // %next.72.i266
                                        //   in Loop: Header=BB2_76 Depth=1
    add	x8, x20, x8, lsl #2
    ldrb	w10, [x8, #320]
    cbnz	w10, .LBB2_74
.LBB2_83:
    mov	w8, #1                          // =0x1
    b	.LBB2_96
.LBB2_84:                               // %next.291
    sub	x9, x22, #3
    cmn	x9, #2
    b.lo	.LBB2_44
// %bb.85:                              // %bb.alias_parameter.preheader
    cbz	x21, .LBB2_95
// %bb.86:                              // %next.391.lr.ph
    mov	x20, xzr
    add	x25, x10, #24
    mov	w26, #3                         // =0x3
    b	.LBB2_89
.LBB2_87:                               // %bb.next_float
                                        //   in Loop: Header=BB2_89 Depth=1
    add	x20, x20, #1
.LBB2_88:                               // %bb.next_alias
                                        //   in Loop: Header=BB2_89 Depth=1
    subs	x21, x21, #1
    add	x25, x25, #1
    b.eq	.LBB2_95
.LBB2_89:                               // %next.391
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x25]
    cmp	w8, #4
    b.lo	.LBB2_88
// %bb.90:                              // %next.400
                                        //   in Loop: Header=BB2_89 Depth=1
    cmp	x22, #2
    b.ne	.LBB2_93
// %bb.91:                              // %bb.arm_alias
                                        //   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #7
    b.lo	.LBB2_87
// %bb.92:                              // %next.426
                                        //   in Loop: Header=BB2_89 Depth=1
    mov	x23, x0
    mov	x0, x20
    bl	asmx_arm_fp_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x23
    mov	w3, #1                          // =0x1
    bl	asmx_arm_vector_low
    b	.LBB2_87
.LBB2_93:                               // %next.402
                                        //   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #4
    b.eq	.LBB2_87
// %bb.94:                              // %next.406
                                        //   in Loop: Header=BB2_89 Depth=1
    cmp	w8, #6
    mov	x24, x0
    mov	x0, x20
    csinc	x23, x26, xzr, hi
    bl	asmx_x86_packed_name
    mov	x2, x0
    add	x1, x19, #2, lsl #12            // =8192
    mov	x0, x24
    mov	x3, x23
    bl	asmx_x86_sync_low
    b	.LBB2_87
.LBB2_95:                               // %bb.emit
    ldr	x1, [sp]                        // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w8, eq
.LBB2_96:                               // %common.ret
    ldp	x20, x19, [sp, #192]            // 16-byte Folded Reload
    mov	w0, w8
    ldp	x22, x21, [sp, #176]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #160]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #144]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #128]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #112]            // 16-byte Folded Reload
    add	sp, sp, #208
    ret
.Lfunc_end2:
    .size	asmx_native_header, .Lfunc_end2-asmx_native_header
    .cfi_endproc
                                        // -- End function
    .globl	native_rv32_pair                // -- Begin function native_rv32_pair
    .p2align	2
    .type	native_rv32_pair,@function
native_rv32_pair:                       // @native_rv32_pair
// %bb.0:                               // %entry
    mov	w8, #10                         // =0xa
    adrp	x9, :got:native_rv32_pair_names
    ldr	x9, [x9, :got_lo12:native_rv32_pair_names]
    madd	x0, x0, x8, x9
    ret
.Lfunc_end3:
    .size	native_rv32_pair, .Lfunc_end3-native_rv32_pair
                                        // -- End function
    .type	native_arguments,@object        // @native_arguments
    .section	.rodata,"a",@progbits
    .globl	native_arguments
native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"
    .size	native_arguments, 416

    .type	native_open,@object             // @native_open
    .globl	native_open
native_open:
    .asciz	".func #s("
    .size	native_open, 10

    .type	native_o32_parameters,@object   // @native_o32_parameters
    .globl	native_o32_parameters
native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"
    .size	native_o32_parameters, 16

    .type	native_out_parameters,@object   // @native_out_parameters
    .globl	native_out_parameters
native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"
    .size	native_out_parameters, 24

    .type	native_rv32_pair_names,@object  // @native_rv32_pair_names
    .globl	native_rv32_pair_names
native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"
    .size	native_rv32_pair_names, 80

    .type	native_rv32_split,@object       // @native_rv32_split
    .globl	native_rv32_split
native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"
    .size	native_rv32_split, 38

    .type	native_separator,@object        // @native_separator
    .globl	native_separator
native_separator:
    .asciz	", "
    .size	native_separator, 3

    .type	native_parameter,@object        // @native_parameter
    .globl	native_parameter
native_parameter:
    .asciz	"#s"
    .size	native_parameter, 3

    .type	native_typed_parameter,@object  // @native_typed_parameter
    .globl	native_typed_parameter
native_typed_parameter:
    .asciz	"#b:#s"
    .size	native_typed_parameter, 6

    .type	native_result,@object           // @native_result
    .globl	native_result
native_result:
    .asciz	") -> #s\n"
    .size	native_result, 9

    .type	native_close,@object            // @native_close
    .globl	native_close
native_close:
    .asciz	")\n"
    .size	native_close, 3

    .type	native_narrow,@object           // @native_narrow
    .globl	native_narrow
native_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	native_narrow, 18

    .type	native_sign_extend,@object      // @native_sign_extend
    .globl	native_sign_extend
native_sign_extend:
    .asciz	"    mov32s #s, #s\n"
    .size	native_sign_extend, 19

    .section	".note.GNU-stack","",@progbits
