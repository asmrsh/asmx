    .file	"<stdin>"
    .text
    .globl	asmx_other_register             // -- Begin function asmx_other_register
    .p2align	2
    .type	asmx_other_register,@function
asmx_other_register:                    // @asmx_other_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    mov	x20, x3
    cmp	x1, #11
    mov	x19, x2
    b.ls	.LBB0_7
// %bb.1:                               // %bb.mips_register
    cmp	w8, #36
    b.ne	.LBB0_21
// %bb.2:                               // %next.163
    adrp	x1, :got:loong_zero_register
    mov	x21, x0
    ldr	x1, [x1, :got_lo12:loong_zero_register]
    bl	asmx_streq
    cbnz	x0, .LBB0_11
// %bb.3:                               // %next.171
    add	x0, x21, #1
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_21
// %bb.4:                               // %next.180
    ldr	x8, [x19]
    cbz	x8, .LBB0_11
// %bb.5:                               // %next.180
    cmp	x8, #1
    b.eq	.LBB0_21
// %bb.6:                               // %next.188
    and	x9, x8, #0xfffffffffffffffe
    cmp	x9, #24
    ccmp	x8, #16, #0, ne
    b.hs	.LBB0_21
    b	.LBB0_33
.LBB0_7:                                // %next.9
    cmp	x1, #8
    b.eq	.LBB0_13
// %bb.8:                               // %next.9
    cmp	x1, #9
    b.ne	.LBB0_18
// %bb.9:                               // %bb.loong_register
    cmp	w8, #36
    b.ne	.LBB0_21
// %bb.10:                              // %next.84
    adrp	x1, :got:loong_zero_register
    mov	x21, x0
    ldr	x1, [x1, :got_lo12:loong_zero_register]
    bl	asmx_streq
    cbz	x0, .LBB0_23
.LBB0_11:                               // %bb.constant_zero
    cbnz	x20, .LBB0_21
// %bb.12:
    adrp	x0, :got:other_zero
    ldr	x0, [x0, :got_lo12:other_zero]
    b	.LBB0_22
.LBB0_13:                               // %bb.s390_register
    cmp	w8, #37
    b.ne	.LBB0_21
// %bb.14:                              // %next.52
    ldrb	w8, [x0, #1]
    cmp	w8, #114
    b.ne	.LBB0_21
// %bb.15:                              // %next.58
    add	x0, x0, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_21
// %bb.16:                              // %next.67
    ldr	x8, [x19]
    cmp	x8, #6
    b.hi	.LBB0_21
// %bb.17:                              // %next.73
    tst	x20, #0x1
    ccmp	x8, #6, #0, ne
    b.eq	.LBB0_21
    b	.LBB0_33
.LBB0_18:                               // %next.17
    cmp	w8, #37
    mov	x1, x19
    cinc	x8, x0, eq
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #114
    csel	x0, x8, x9, ne
    bl	asmx_literal
    cbz	x0, .LBB0_21
// %bb.19:                              // %next.36
    ldr	x8, [x19]
    cbz	x8, .LBB0_33
// %bb.20:                              // %next.40
    sub	x9, x8, #13
    cmn	x9, #10
    b.hs	.LBB0_33
.LBB0_21:                               // %bb.invalid
    mov	x0, xzr
.LBB0_22:                               // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.LBB0_23:                               // %next.92
    ldrb	w9, [x21, #1]
    mov	x8, x21
    cmp	w9, #97
    b.eq	.LBB0_30
// %bb.24:                              // %next.92
    cmp	w9, #116
    b.eq	.LBB0_29
// %bb.25:                              // %next.92
    cmp	w9, #114
    b.ne	.LBB0_21
// %bb.26:                              // %next.108
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_21
// %bb.27:                              // %next.115
    ldr	x8, [x19]
    cbz	x8, .LBB0_11
// %bb.28:                              // %next.121
    sub	x9, x8, #21
    cmn	x9, #17
    b.lo	.LBB0_21
    b	.LBB0_33
.LBB0_29:                               // %bb.loong_temporary
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    b	.LBB0_21
.LBB0_30:                               // %bb.loong_argument
    add	x0, x8, #2
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_21
// %bb.31:                              // %next.136
    ldr	x8, [x19]
    cmp	x8, #7
    b.hi	.LBB0_21
// %bb.32:                              // %next.142
    add	x8, x8, #4
.LBB0_33:                               // %bb.found
    adrp	x9, :got:common_registers
    ldr	x9, [x9, :got_lo12:common_registers]
    add	x0, x9, x8, lsl #2
    b	.LBB0_22
.Lfunc_end0:
    .size	asmx_other_register, .Lfunc_end0-asmx_other_register
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_other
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
    .globl	asmx_lower_other
    .p2align	2
    .type	asmx_lower_other,@function
asmx_lower_other:                       // @asmx_lower_other
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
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
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    ldr	x22, [x2]
    mov	x19, x1
    cmp	x3, #1
    b.eq	.LBB1_6
// %bb.1:                               // %entry
    mov	x23, x2
    cmp	x3, #2
    b.ne	.LBB1_9
// %bb.2:                               // %bb.return_register
    cmp	x4, #11
    b.ls	.LBB1_17
// %bb.3:                               // %bb.mips_return
    adrp	x1, :got:mips_jr
    mov	x21, x0
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:mips_jr]
    bl	asmx_streq
    cbz	x0, .LBB1_45
// %bb.4:                               // %next.505
    ldr	x20, [x23, #8]
    adrp	x1, :got:mips_return_alias
    ldr	x1, [x1, :got_lo12:mips_return_alias]
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_25
// %bb.5:                               // %next.515
    adrp	x1, :got:mips_return_reg
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:mips_return_reg]
    bl	asmx_streq
    cbnz	x0, .LBB1_25
    b	.LBB1_45
.LBB1_6:                                // %bb.return_single
    cmp	x4, #8
    ccmp	x4, #11, #2, ne
    b.hi	.LBB1_44
// %bb.7:                               // %next.452
    mov	x21, x0
    cmp	x4, #9
    b.ne	.LBB1_26
// %bb.8:                               // %bb.loong_return_single
    adrp	x1, :got:other_loong_ret
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:other_loong_ret]
    bl	asmx_streq
    cbnz	x0, .LBB1_21
    b	.LBB1_45
.LBB1_9:                                // %next.236
    and	x8, x3, #0xfffffffffffffffd
    cmp	x8, #4
    b.ne	.LBB1_44
// %bb.10:                              // %next.245
    adrp	x8, :got:ppc_codes
    adrp	x9, :got:s390_codes
    cmp	x4, #11
    ldr	x8, [x8, :got_lo12:ppc_codes]
    ldr	x9, [x9, :got_lo12:s390_codes]
    cset	w10, hi
    cmp	x4, #8
    adrp	x11, :got:mips_codes
    mov	x25, x0
    csel	x8, x9, x8, eq
    adrp	x9, :got:loong_codes
    cmp	x4, #9
    ldr	x9, [x9, :got_lo12:loong_codes]
    ldr	x11, [x11, :got_lo12:mips_codes]
    csinc	w27, w10, wzr, ne
    mov	x0, x22
    mov	w2, #24                         // =0x18
    mov	x28, x3
    csel	x8, x9, x8, eq
    cmp	x4, #11
    mov	x24, x4
    csel	x1, x11, x8, hi
    bl	asmx_x86_find
    cbz	x0, .LBB1_45
// %bb.11:                              // %next.263
    mov	x20, x0
    ldrb	w29, [x0, #20]
    ldr	x0, [x23, #8]
    mov	x1, x24
    mov	x2, x19
    mov	w3, #1                          // =0x1
    bl	asmx_other_register
    cbz	x0, .LBB1_45
// %bb.12:                              // %next.279
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB1_44
// %bb.13:                              // %next.287
    ldr	x21, [x23, #24]
    mov	x26, x0
    cmp	w29, #105
    b.ne	.LBB1_30
// %bb.14:                              // %bb.move_constant
    mov	x0, x21
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_45
// %bb.15:                              // %next.353
    tbnz	w27, #0, .LBB1_33
// %bb.16:                              // %bb.check_constant
    ldr	x8, [x19]
    mov	x0, x25
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 // =4096
    mov	x8, x26
    b.hs	.LBB1_34
    b	.LBB1_44
.LBB1_17:                               // %next.474
    cmp	x4, #9
    b.ne	.LBB1_22
// %bb.18:                              // %bb.loong_return_register
    adrp	x1, :got:other_loong_jr
    mov	x21, x0
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:other_loong_jr]
    bl	asmx_streq
    cbz	x0, .LBB1_45
// %bb.19:                              // %next.532
    ldr	x20, [x23, #8]
    adrp	x1, :got:other_loong_ra
    ldr	x1, [x1, :got_lo12:other_loong_ra]
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_21
// %bb.20:                              // %next.542
    adrp	x1, :got:other_loong_r1
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:other_loong_r1]
    bl	asmx_streq
    cbz	x0, .LBB1_45
.LBB1_21:
    adrp	x1, :got:other_loong_return
    ldr	x1, [x1, :got_lo12:other_loong_return]
    b	.LBB1_28
.LBB1_22:                               // %next.476
    cmp	x4, #8
    b.ne	.LBB1_44
// %bb.23:                              // %next.478
    adrp	x1, :got:other_s390_br
    mov	x21, x0
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:other_s390_br]
    bl	asmx_streq
    cbz	x0, .LBB1_45
// %bb.24:                              // %next.486
    adrp	x1, :got:other_s390_ret_reg
    ldr	x0, [x23, #8]
    ldr	x1, [x1, :got_lo12:other_s390_ret_reg]
    bl	asmx_streq
    cbz	x0, .LBB1_45
.LBB1_25:
    adrp	x1, :got:other_s390_return
    ldr	x1, [x1, :got_lo12:other_s390_return]
    b	.LBB1_28
.LBB1_26:                               // %next.454
    adrp	x1, :got:other_ppc_ret
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:other_ppc_ret]
    bl	asmx_streq
    cbz	x0, .LBB1_45
// %bb.27:
    adrp	x1, :got:other_ppc_return
    ldr	x1, [x1, :got_lo12:other_ppc_return]
.LBB1_28:                               // %common.ret.sink.split
    mov	w20, #2                         // =0x2
    mov	x0, x21
.LBB1_29:                               // %common.ret.sink.split
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x20
    b	.LBB1_45
.LBB1_30:                               // %next.293
    mov	x0, x21
    mov	x1, x24
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_other_register
    cbz	x0, .LBB1_45
// %bb.31:                              // %next.303
    mov	x21, x0
    cmp	w29, #102
    b.eq	.LBB1_36
// %bb.32:                              // %next.303
    cmp	w29, #109
    b.ne	.LBB1_39
.LBB1_33:
    mov	x0, x25
    mov	x8, x26
.LBB1_34:                               // %bb.emit_move
    cmp	x28, #4
    b.ne	.LBB1_44
// %bb.35:
    adrp	x1, :got:other_move
    ldr	x1, [x1, :got_lo12:other_move]
    b	.LBB1_38
.LBB1_36:                               // %bb.inplace_binary
    cmp	x28, #4
    mov	x8, x26
    mov	x9, x26
    mov	x0, x25
    b.ne	.LBB1_44
.LBB1_37:                               // %bb.emit_binary
    adrp	x10, .LCPI1_0
    dup	v0.2d, x21
    adrp	x11, .LCPI1_1
    adrp	x12, .LCPI1_2
    ldr	q1, [x10, :lo12:.LCPI1_0]
    adrp	x10, .LCPI1_3
    ldr	q2, [x11, :lo12:.LCPI1_1]
    ldr	q3, [x12, :lo12:.LCPI1_2]
    ldr	q4, [x10, :lo12:.LCPI1_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:other_binary
    mov	x21, x9
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x1, [x1, :got_lo12:other_binary]
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #24]
.LBB1_38:                               // %bb.emit
    add	x9, x20, #8
    adrp	x10, .LCPI1_0
    dup	v4.2d, x8
    dup	v0.2d, x9
    adrp	x9, .LCPI1_1
    dup	v5.2d, x21
    ldr	q2, [x9, :lo12:.LCPI1_1]
    adrp	x9, .LCPI1_2
    ldr	q1, [x10, :lo12:.LCPI1_0]
    ldr	q3, [x9, :lo12:.LCPI1_2]
    adrp	x9, .LCPI1_3
    mov	w20, #1                         // =0x1
    ldr	q6, [x9, :lo12:.LCPI1_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v0.2d, v0.2d, v6.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v6.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    ushl	v5.2d, v5.2d, v6.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
    b	.LBB1_29
.LBB1_39:                               // %next.311
    cmp	x28, #6
    b.ne	.LBB1_44
// %bb.40:                              // %next.315
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB1_44
// %bb.41:                              // %next.323
    ldr	x23, [x23, #40]
    cmp	w29, #107
    b.ne	.LBB1_46
// %bb.42:                              // %bb.binary_constant
    mov	x0, x23
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_45
// %bb.43:                              // %next.387
    ldr	x8, [x19]
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 // =4096
    b.hs	.LBB1_48
.LBB1_44:
    mov	x0, xzr
.LBB1_45:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.LBB1_46:                               // %next.329
    mov	x0, x23
    mov	x1, x24
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_other_register
    cbz	x0, .LBB1_45
// %bb.47:                              // %next.339
    cmp	w29, #114
    csel	x9, x0, x21, eq
    csel	x21, x21, x0, eq
    b	.LBB1_55
.LBB1_48:                               // %next.398
    tbnz	w27, #0, .LBB1_53
// %bb.49:                              // %next.403
    ldrb	w8, [x21, #1]
    cmp	w8, #48
    b.ne	.LBB1_53
// %bb.50:                              // %next.409
    adrp	x1, :got:ppc_addi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:ppc_addi]
    bl	asmx_streq
    cbnz	x0, .LBB1_52
// %bb.51:                              // %next.417
    adrp	x1, :got:ppc_subi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:ppc_subi]
    bl	asmx_streq
    cbz	x0, .LBB1_53
.LBB1_52:                               // %bb.zero_base
    adrp	x9, :got:other_zero
    ldr	x9, [x9, :got_lo12:other_zero]
    b	.LBB1_54
.LBB1_53:
    mov	x9, x21
.LBB1_54:                               // %bb.emit_binary
    mov	x21, x23
.LBB1_55:                               // %bb.emit_binary
    mov	x0, x25
    mov	x8, x26
    b	.LBB1_37
.Lfunc_end1:
    .size	asmx_lower_other, .Lfunc_end1-asmx_lower_other
    .cfi_endproc
                                        // -- End function
    .type	ppc_codes,@object               // @ppc_codes
    .section	.rodata,"a",@progbits
    .globl	ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	ppc_codes, 384

    .type	loong_codes,@object             // @loong_codes
    .globl	loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	loong_codes, 432

    .type	s390_codes,@object              // @s390_codes
    .globl	s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	s390_codes, 408

    .type	mips_codes,@object              // @mips_codes
    .globl	mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	mips_codes, 528

    .type	common_registers,@object        // @common_registers
    .globl	common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"
    .size	common_registers, 128

    .type	other_move,@object              // @other_move
    .globl	other_move
other_move:
    .asciz	"    #a #b, #c\n"
    .size	other_move, 15

    .type	other_binary,@object            // @other_binary
    .globl	other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	other_binary, 19

    .type	other_ppc_ret,@object           // @other_ppc_ret
    .globl	other_ppc_ret
other_ppc_ret:
    .asciz	"blr"
    .size	other_ppc_ret, 4

    .type	other_ppc_return,@object        // @other_ppc_return
    .globl	other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"
    .size	other_ppc_return, 12

    .type	other_s390_br,@object           // @other_s390_br
    .globl	other_s390_br
other_s390_br:
    .asciz	"br"
    .size	other_s390_br, 3

    .type	other_s390_ret_reg,@object      // @other_s390_ret_reg
    .globl	other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"
    .size	other_s390_ret_reg, 5

    .type	other_s390_return,@object       // @other_s390_return
    .globl	other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"
    .size	other_s390_return, 12

    .type	other_loong_ret,@object         // @other_loong_ret
    .globl	other_loong_ret
other_loong_ret:
    .asciz	"ret"
    .size	other_loong_ret, 4

    .type	other_loong_jr,@object          // @other_loong_jr
    .globl	other_loong_jr
other_loong_jr:
    .asciz	"jr"
    .size	other_loong_jr, 3

    .type	other_loong_ra,@object          // @other_loong_ra
    .globl	other_loong_ra
other_loong_ra:
    .asciz	"$ra"
    .size	other_loong_ra, 4

    .type	other_loong_r1,@object          // @other_loong_r1
    .globl	other_loong_r1
other_loong_r1:
    .asciz	"$r1"
    .size	other_loong_r1, 4

    .type	other_loong_return,@object      // @other_loong_return
    .globl	other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"
    .size	other_loong_return, 12

    .type	other_zero,@object              // @other_zero
    .globl	other_zero
other_zero:
    .asciz	"0"
    .size	other_zero, 2

    .type	ppc_addi,@object                // @ppc_addi
    .globl	ppc_addi
ppc_addi:
    .asciz	"addi"
    .size	ppc_addi, 5

    .type	ppc_subi,@object                // @ppc_subi
    .globl	ppc_subi
ppc_subi:
    .asciz	"subi"
    .size	ppc_subi, 5

    .type	loong_zero_register,@object     // @loong_zero_register
    .globl	loong_zero_register
loong_zero_register:
    .asciz	"$zero"
    .size	loong_zero_register, 6

    .type	mips_jr,@object                 // @mips_jr
    .globl	mips_jr
mips_jr:
    .asciz	"jr"
    .size	mips_jr, 3

    .type	mips_return_alias,@object       // @mips_return_alias
    .globl	mips_return_alias
mips_return_alias:
    .asciz	"$ra"
    .size	mips_return_alias, 4

    .type	mips_return_reg,@object         // @mips_return_reg
    .globl	mips_return_reg
mips_return_reg:
    .asciz	"$31"
    .size	mips_return_reg, 4

    .section	".note.GNU-stack","",@progbits
