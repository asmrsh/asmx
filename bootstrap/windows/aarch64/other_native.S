    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_other_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_other_register             // -- Begin function asmx_other_register
    .p2align	2
asmx_other_register:                    // @asmx_other_register
.seh_proc asmx_other_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    ldrb	w8, [x0]
    mov	x20, x3
    cmp	x1, #11
    mov	x19, x2
    b.ls	.LBB0_7
// %bb.1:                               // %bb.mips_register
    cmp	w8, #36
    b.ne	.LBB0_21
// %bb.2:                               // %next.163
    adrp	x1, loong_zero_register
    add	x1, x1, :lo12:loong_zero_register
    mov	x21, x0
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
    adrp	x1, loong_zero_register
    add	x1, x1, :lo12:loong_zero_register
    mov	x21, x0
    bl	asmx_streq
    cbz	x0, .LBB0_23
.LBB0_11:                               // %bb.constant_zero
    cbnz	x20, .LBB0_21
// %bb.12:
    adrp	x0, other_zero
    add	x0, x0, :lo12:other_zero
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
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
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
    adrp	x9, common_registers
    add	x9, x9, :lo12:common_registers
    add	x0, x9, x8, lsl #2
    b	.LBB0_22
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_other;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_lower_other:                       // @asmx_lower_other
.seh_proc asmx_lower_other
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
    mov	x21, x0
    adrp	x1, mips_jr
    add	x1, x1, :lo12:mips_jr
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB1_46
// %bb.4:                               // %next.505
    ldr	x20, [x23, #8]
    adrp	x1, mips_return_alias
    add	x1, x1, :lo12:mips_return_alias
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_25
// %bb.5:                               // %next.515
    adrp	x1, mips_return_reg
    add	x1, x1, :lo12:mips_return_reg
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_25
    b	.LBB1_46
.LBB1_6:                                // %bb.return_single
    cmp	x4, #8
    ccmp	x4, #11, #2, ne
    b.hi	.LBB1_45
// %bb.7:                               // %next.452
    mov	x21, x0
    cmp	x4, #9
    b.ne	.LBB1_26
// %bb.8:                               // %bb.loong_return_single
    adrp	x1, other_loong_ret
    add	x1, x1, :lo12:other_loong_ret
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB1_21
    b	.LBB1_46
.LBB1_9:                                // %next.236
    and	x8, x3, #0xfffffffffffffffd
    cmp	x8, #4
    b.ne	.LBB1_45
// %bb.10:                              // %next.245
    cmp	x4, #11
    adrp	x8, ppc_codes
    add	x8, x8, :lo12:ppc_codes
    cset	w9, hi
    cmp	x4, #8
    adrp	x10, s390_codes
    add	x10, x10, :lo12:s390_codes
    mov	x25, x0
    mov	x0, x22
    csel	x8, x10, x8, eq
    cmp	x4, #9
    adrp	x10, loong_codes
    add	x10, x10, :lo12:loong_codes
    csinc	w27, w9, wzr, ne
    adrp	x9, mips_codes
    add	x9, x9, :lo12:mips_codes
    csel	x8, x10, x8, eq
    cmp	x4, #11
    csel	x1, x9, x8, hi
    mov	w2, #24                         // =0x18
    mov	x28, x3
    mov	x24, x4
    bl	asmx_x86_find
    cbz	x0, .LBB1_46
// %bb.11:                              // %next.263
    mov	x20, x0
    ldrb	w26, [x0, #20]
    ldr	x0, [x23, #8]
    mov	x1, x24
    mov	x2, x19
    mov	w3, #1                          // =0x1
    bl	asmx_other_register
    cbz	x0, .LBB1_46
// %bb.12:                              // %next.279
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB1_45
// %bb.13:                              // %next.287
    ldr	x21, [x23, #24]
    cmp	w26, #105
    str	x0, [sp, #88]                   // 8-byte Spill
    b.ne	.LBB1_30
// %bb.14:                              // %bb.move_constant
    mov	x0, x21
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_46
// %bb.15:                              // %next.353
    tbz	w27, #0, .LBB1_34
// %bb.16:
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x0, x25
    b	.LBB1_35
.LBB1_17:                               // %next.474
    cmp	x4, #9
    b.ne	.LBB1_22
// %bb.18:                              // %bb.loong_return_register
    mov	x21, x0
    adrp	x1, other_loong_jr
    add	x1, x1, :lo12:other_loong_jr
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB1_46
// %bb.19:                              // %next.532
    ldr	x20, [x23, #8]
    adrp	x1, other_loong_ra
    add	x1, x1, :lo12:other_loong_ra
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_21
// %bb.20:                              // %next.542
    adrp	x1, other_loong_r1
    add	x1, x1, :lo12:other_loong_r1
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB1_46
.LBB1_21:
    adrp	x1, other_loong_return
    add	x1, x1, :lo12:other_loong_return
    b	.LBB1_28
.LBB1_22:                               // %next.476
    cmp	x4, #8
    b.ne	.LBB1_45
// %bb.23:                              // %next.478
    mov	x21, x0
    adrp	x1, other_s390_br
    add	x1, x1, :lo12:other_s390_br
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB1_46
// %bb.24:                              // %next.486
    ldr	x0, [x23, #8]
    adrp	x1, other_s390_ret_reg
    add	x1, x1, :lo12:other_s390_ret_reg
    bl	asmx_streq
    cbz	x0, .LBB1_46
.LBB1_25:
    adrp	x1, other_s390_return
    add	x1, x1, :lo12:other_s390_return
    b	.LBB1_28
.LBB1_26:                               // %next.454
    adrp	x1, other_ppc_ret
    add	x1, x1, :lo12:other_ppc_ret
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB1_46
// %bb.27:
    adrp	x1, other_ppc_return
    add	x1, x1, :lo12:other_ppc_return
.LBB1_28:                               // %common.ret.sink.split
    mov	w20, #2                         // =0x2
    mov	x0, x21
.LBB1_29:                               // %common.ret.sink.split
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x20
    b	.LBB1_46
.LBB1_30:                               // %next.293
    mov	x0, x21
    mov	x1, x24
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_other_register
    cbz	x0, .LBB1_46
// %bb.31:                              // %next.303
    mov	x21, x0
    cmp	w26, #102
    b.eq	.LBB1_37
// %bb.32:                              // %next.303
    ldr	x8, [sp, #88]                   // 8-byte Reload
    cmp	w26, #109
    b.ne	.LBB1_40
// %bb.33:
    mov	x0, x25
    b	.LBB1_35
.LBB1_34:                               // %bb.check_constant
    ldr	x8, [x19]
    mov	x0, x25
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 // =4096
    ldr	x8, [sp, #88]                   // 8-byte Reload
    b.lo	.LBB1_45
.LBB1_35:                               // %bb.emit_move
    cmp	x28, #4
    b.ne	.LBB1_45
// %bb.36:
    adrp	x1, other_move
    add	x1, x1, :lo12:other_move
    b	.LBB1_39
.LBB1_37:                               // %bb.inplace_binary
    ldr	x8, [sp, #88]                   // 8-byte Reload
    cmp	x28, #4
    mov	x0, x25
    mov	x9, x8
    b.ne	.LBB1_45
.LBB1_38:                               // %bb.emit_binary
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
    adrp	x1, other_binary
    add	x1, x1, :lo12:other_binary
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x21, x9
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #24]
.LBB1_39:                               // %bb.emit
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
.LBB1_40:                               // %next.311
    cmp	x28, #6
    b.ne	.LBB1_45
// %bb.41:                              // %next.315
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB1_45
// %bb.42:                              // %next.323
    ldr	x23, [x23, #40]
    cmp	w26, #107
    b.ne	.LBB1_47
// %bb.43:                              // %bb.binary_constant
    mov	x0, x23
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB1_46
// %bb.44:                              // %next.387
    ldr	x8, [x19]
    sub	x8, x8, #2048
    cmn	x8, #1, lsl #12                 // =4096
    b.hs	.LBB1_49
.LBB1_45:
    mov	x0, xzr
.LBB1_46:                               // %common.ret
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
.LBB1_47:                               // %next.329
    mov	x0, x23
    mov	x1, x24
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_other_register
    cbz	x0, .LBB1_46
// %bb.48:                              // %next.339
    cmp	w26, #114
    csel	x9, x0, x21, eq
    csel	x21, x21, x0, eq
    b	.LBB1_56
.LBB1_49:                               // %next.398
    tbnz	w27, #0, .LBB1_54
// %bb.50:                              // %next.403
    ldrb	w8, [x21, #1]
    cmp	w8, #48
    b.ne	.LBB1_54
// %bb.51:                              // %next.409
    adrp	x1, ppc_addi
    add	x1, x1, :lo12:ppc_addi
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB1_53
// %bb.52:                              // %next.417
    adrp	x1, ppc_subi
    add	x1, x1, :lo12:ppc_subi
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB1_54
.LBB1_53:                               // %bb.zero_base
    adrp	x9, other_zero
    add	x9, x9, :lo12:other_zero
    b	.LBB1_55
.LBB1_54:
    mov	x9, x21
.LBB1_55:                               // %bb.emit_binary
    mov	x21, x23
.LBB1_56:                               // %bb.emit_binary
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x0, x25
    b	.LBB1_38
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	ppc_codes                       // @ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	loong_codes                     // @loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	s390_codes                      // @s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	mips_codes                      // @mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	common_registers                // @common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"

    .globl	other_move                      // @other_move
other_move:
    .asciz	"    #a #b, #c\n"

    .globl	other_binary                    // @other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	other_ppc_ret                   // @other_ppc_ret
other_ppc_ret:
    .asciz	"blr"

    .globl	other_ppc_return                // @other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"

    .globl	other_s390_br                   // @other_s390_br
other_s390_br:
    .asciz	"br"

    .globl	other_s390_ret_reg              // @other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"

    .globl	other_s390_return               // @other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"

    .globl	other_loong_ret                 // @other_loong_ret
other_loong_ret:
    .asciz	"ret"

    .globl	other_loong_jr                  // @other_loong_jr
other_loong_jr:
    .asciz	"jr"

    .globl	other_loong_ra                  // @other_loong_ra
other_loong_ra:
    .asciz	"$ra"

    .globl	other_loong_r1                  // @other_loong_r1
other_loong_r1:
    .asciz	"$r1"

    .globl	other_loong_return              // @other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"

    .globl	other_zero                      // @other_zero
other_zero:
    .asciz	"0"

    .globl	ppc_addi                        // @ppc_addi
ppc_addi:
    .asciz	"addi"

    .globl	ppc_subi                        // @ppc_subi
ppc_subi:
    .asciz	"subi"

    .globl	loong_zero_register             // @loong_zero_register
loong_zero_register:
    .asciz	"$zero"

    .globl	mips_jr                         // @mips_jr
mips_jr:
    .asciz	"jr"

    .globl	mips_return_alias               // @mips_return_alias
mips_return_alias:
    .asciz	"$ra"

    .globl	mips_return_reg                 // @mips_return_reg
mips_return_reg:
    .asciz	"$31"

