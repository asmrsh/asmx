    .file	"<stdin>"
    .text
    .globl	asmx_type                       // -- Begin function asmx_type
    .p2align	2
    .type	asmx_type,@function
asmx_type:                              // @asmx_type
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    adrp	x21, :got:signature_types
    mov	x20, x0
    mov	w19, #1                         // =0x1
    ldr	x21, [x21, :got_lo12:signature_types]
.LBB0_1:                                // %next.5
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB0_4
// %bb.2:                               // %next.12
                                        //   in Loop: Header=BB0_1 Depth=1
    ldrb	w8, [x21, #8]!
    add	x19, x19, #1
    cbnz	w8, .LBB0_1
// %bb.3:
    mov	x19, xzr
.LBB0_4:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_type, .Lfunc_end0-asmx_type
    .cfi_endproc
                                        // -- End function
    .globl	asmx_type_name                  // -- Begin function asmx_type_name
    .p2align	2
    .type	asmx_type_name,@function
asmx_type_name:                         // @asmx_type_name
// %bb.0:                               // %entry
    adrp	x8, :got:signature_types
    sub	x9, x0, #1
    ldr	x8, [x8, :got_lo12:signature_types]
    cmp	x9, #17
    add	x8, x8, x9, lsl #3
    csel	x0, xzr, x8, hi
    ret
.Lfunc_end1:
    .size	asmx_type_name, .Lfunc_end1-asmx_type_name
                                        // -- End function
    .globl	asmx_is_identifier              // -- Begin function asmx_is_identifier
    .p2align	2
    .type	asmx_is_identifier,@function
asmx_is_identifier:                     // @asmx_is_identifier
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov	x19, x0
    ldrb	w0, [x0]
    bl	asmx_character_classes
    tbz	w0, #1, .LBB2_4
// %bb.1:                               // %bb.scan.preheader
    add	x20, x19, #1
    mov	w19, #1                         // =0x1
.LBB2_2:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w0, [x20], #1
    cbz	x0, .LBB2_5
// %bb.3:                               // %next.51
                                        //   in Loop: Header=BB2_2 Depth=1
    bl	asmx_character_classes
    tst	x0, #0x3
    b.ne	.LBB2_2
.LBB2_4:
    mov	x19, xzr
.LBB2_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_is_identifier, .Lfunc_end2-asmx_is_identifier
    .cfi_endproc
                                        // -- End function
    .globl	native_signature_skip           // -- Begin function native_signature_skip
    .p2align	2
    .type	native_signature_skip,@function
native_signature_skip:                  // @native_signature_skip
// %bb.0:                               // %entry
    b	.LBB3_2
.LBB3_1:                                // %next.74
                                        //   in Loop: Header=BB3_2 Depth=1
    add	x0, x0, #1
.LBB3_2:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB3_1
// %bb.3:                               // %bb.next
                                        //   in Loop: Header=BB3_2 Depth=1
    cmp	w8, #32
    b.eq	.LBB3_1
// %bb.4:                               // %bb.done
    ret
.Lfunc_end3:
    .size	native_signature_skip, .Lfunc_end3-native_signature_skip
                                        // -- End function
    .globl	native_signature_word           // -- Begin function native_signature_word
    .p2align	2
    .type	native_signature_word,@function
native_signature_word:                  // @native_signature_word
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
    ldrb	w21, [x0]
    mov	x20, x0
    mov	x19, x1
    and	x0, x21, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_9
// %bb.1:                               // %next.90.preheader
    fmov	s0, w21
    mov	x21, x20
    str	b0, [x19]
    ldrb	w22, [x21, #1]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_10
// %bb.2:                               // %next.90.1
    fmov	s0, w22
    mov	x21, x20
    stur	b0, [x19, #1]
    ldrb	w22, [x21, #2]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_11
// %bb.3:                               // %next.90.2
    fmov	s0, w22
    mov	x21, x20
    stur	b0, [x19, #2]
    ldrb	w22, [x21, #3]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_12
// %bb.4:                               // %next.90.3
    fmov	s0, w22
    mov	x21, x20
    stur	b0, [x19, #3]
    ldrb	w22, [x21, #4]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_13
// %bb.5:                               // %next.90.4
    fmov	s0, w22
    mov	x21, x20
    stur	b0, [x19, #4]
    ldrb	w22, [x21, #5]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_14
// %bb.6:                               // %next.90.5
    fmov	s0, w22
    mov	x21, x20
    stur	b0, [x19, #5]
    ldrb	w22, [x21, #6]!
    and	x0, x22, #0xff
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_15
// %bb.7:                               // %next.90.6
    fmov	s0, w22
    stur	b0, [x19, #6]
    ldrb	w0, [x20, #7]!
    bl	asmx_character_classes
    tst	x0, #0x3
    b.eq	.LBB4_19
// %bb.8:
    mov	x20, xzr
    b	.LBB4_18
.LBB4_9:
    mov	x8, xzr
    b	.LBB4_17
.LBB4_10:
    mov	w8, #1                          // =0x1
    b	.LBB4_16
.LBB4_11:
    mov	w8, #2                          // =0x2
    b	.LBB4_16
.LBB4_12:
    mov	w8, #3                          // =0x3
    b	.LBB4_16
.LBB4_13:
    mov	w8, #4                          // =0x4
    b	.LBB4_16
.LBB4_14:
    mov	w8, #5                          // =0x5
    b	.LBB4_16
.LBB4_15:
    mov	w8, #6                          // =0x6
.LBB4_16:                               // %common.ret
    mov	x20, x21
.LBB4_17:                               // %common.ret
    strb	wzr, [x8, x19]
.LBB4_18:                               // %common.ret
    mov	x0, x20
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB4_19:
    mov	w8, #7                          // =0x7
    b	.LBB4_17
.Lfunc_end4:
    .size	native_signature_word, .Lfunc_end4-native_signature_word
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_parse_native_contract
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
    .globl	asmx_parse_native_contract
    .p2align	2
    .type	asmx_parse_native_contract,@function
asmx_parse_native_contract:             // @asmx_parse_native_contract
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #144
    str	x30, [sp, #64]                  // 8-byte Spill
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
    .cfi_offset w30, -80
    mov	x20, x2
    mov	x19, x1
    b	.LBB5_2
.LBB5_1:                                // %next.74.i
                                        //   in Loop: Header=BB5_2 Depth=1
    add	x0, x0, #1
.LBB5_2:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB5_1
// %bb.3:                               // %bb.next.i
                                        //   in Loop: Header=BB5_2 Depth=1
    cmp	w8, #32
    b.eq	.LBB5_1
// %bb.4:                               // %native_signature_skip.exit
    mov	x1, x20
    bl	native_signature_word
    cbz	x0, .LBB5_43
// %bb.5:                               // %next.5.i.preheader
    adrp	x22, :got:signature_types
    mov	x21, x0
    mov	w23, #1                         // =0x1
    ldr	x22, [x22, :got_lo12:signature_types]
.LBB5_6:                                // %next.5.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_8
// %bb.7:                               // %next.12.i
                                        //   in Loop: Header=BB5_6 Depth=1
    ldrb	w8, [x22, #8]!
    add	x23, x23, #1
    cbnz	w8, .LBB5_6
    b	.LBB5_43
.LBB5_8:                                // %asmx_type.exit
    cbz	x23, .LBB5_43
// %bb.9:                               // %next.127
    adrp	x8, .LCPI5_0
    dup	v0.2d, x23
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q4, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q5, [x9, :lo12:.LCPI5_1]
    ldr	q6, [x10, :lo12:.LCPI5_2]
    ldr	q7, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #16]
    b	.LBB5_11
.LBB5_10:                               // %next.74.i36
                                        //   in Loop: Header=BB5_11 Depth=1
    add	x21, x21, #1
.LBB5_11:                               // %bb.next.i32
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB5_10
// %bb.12:                              // %bb.next.i32
                                        //   in Loop: Header=BB5_11 Depth=1
    cmp	w8, #32
    b.eq	.LBB5_10
// %bb.13:                              // %bb.next.i32
    cmp	w8, #40
    b.ne	.LBB5_43
// %bb.14:                              // %bb.next.i39.preheader
    add	x0, x21, #1
    b	.LBB5_16
.LBB5_15:                               // %bb.next.i39.backedge
                                        //   in Loop: Header=BB5_16 Depth=1
    add	x0, x0, #1
.LBB5_16:                               // %bb.next.i39
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB5_15
// %bb.17:                              // %bb.next.i39
                                        //   in Loop: Header=BB5_16 Depth=1
    cmp	w8, #32
    b.eq	.LBB5_15
// %bb.18:                              // %bb.next.i39
    cmp	w8, #41
    b.ne	.LBB5_26
// %bb.19:                              // %bb.close.loopexit116
    mov	x23, xzr
    mov	x21, x0
.LBB5_20:                               // %bb.close
    add	x8, x21, #1
    b	.LBB5_22
.LBB5_21:                               // %bb.next.i73.backedge
                                        //   in Loop: Header=BB5_22 Depth=1
    add	x8, x8, #1
.LBB5_22:                               // %bb.next.i73
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x8]
    sub	w10, w9, #9
    cmp	w10, #5
    b.lo	.LBB5_21
// %bb.23:                              // %bb.next.i73
                                        //   in Loop: Header=BB5_22 Depth=1
    cmp	w9, #32
    b.eq	.LBB5_21
// %bb.24:                              // %bb.next.i73
    cbnz	w9, .LBB5_43
// %bb.25:                              // %next.205
    dup	v0.2d, x23
    mov	w8, #1                          // =0x1
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v0.2d, v0.2d, v7.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    b	.LBB5_44
.LBB5_26:                               // %bb.parameter.preheader
    stp	q7, q6, [sp]                    // 32-byte Folded Spill
    adrp	x24, :got:signature_types
    mov	x23, xzr
    stp	q5, q4, [sp, #32]               // 32-byte Folded Spill
    add	x25, x19, #24
    ldr	x24, [x24, :got_lo12:signature_types]
.LBB5_27:                               // %next.154
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_29 Depth 2
                                        //     Child Loop BB5_35 Depth 2
                                        //     Child Loop BB5_39 Depth 2
    mov	x1, x20
    bl	native_signature_word
    cbz	x0, .LBB5_43
// %bb.28:                              // %next.5.i46.preheader
                                        //   in Loop: Header=BB5_27 Depth=1
    mov	x21, x0
    mov	x22, x24
    mov	w26, #1                         // =0x1
.LBB5_29:                               // %next.5.i46
                                        //   Parent Loop BB5_27 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x20
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_31
// %bb.30:                              // %next.12.i52
                                        //   in Loop: Header=BB5_29 Depth=2
    ldrb	w8, [x22, #8]!
    add	x26, x26, #1
    cbnz	w8, .LBB5_29
    b	.LBB5_43
.LBB5_31:                               // %asmx_type.exit58
                                        //   in Loop: Header=BB5_27 Depth=1
    mov	x8, xzr
    cbz	x26, .LBB5_44
// %bb.32:                              // %asmx_type.exit58
                                        //   in Loop: Header=BB5_27 Depth=1
    cmp	x26, #6
    b.eq	.LBB5_44
// %bb.33:                              // %next.170
                                        //   in Loop: Header=BB5_27 Depth=1
    ldp	q5, q4, [sp, #32]               // 32-byte Folded Reload
    add	x0, x21, #1
    ldp	q7, q6, [sp]                    // 32-byte Folded Reload
    strb	w26, [x25, x23]
    b	.LBB5_35
.LBB5_34:                               // %next.74.i63
                                        //   in Loop: Header=BB5_35 Depth=2
    add	x21, x21, #1
    add	x0, x0, #1
.LBB5_35:                               // %bb.next.i59
                                        //   Parent Loop BB5_27 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w8, [x21]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB5_34
// %bb.36:                              // %bb.next.i59
                                        //   in Loop: Header=BB5_35 Depth=2
    cmp	w8, #32
    b.eq	.LBB5_34
// %bb.37:                              // %native_signature_skip.exit65
                                        //   in Loop: Header=BB5_27 Depth=1
    cmp	w8, #44
    add	x23, x23, #1
    b.eq	.LBB5_39
    b	.LBB5_42
.LBB5_38:                               // %bb.next.i66.backedge
                                        //   in Loop: Header=BB5_39 Depth=2
    add	x0, x0, #1
.LBB5_39:                               // %bb.next.i66
                                        //   Parent Loop BB5_27 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	.LBB5_38
// %bb.40:                              // %bb.next.i66
                                        //   in Loop: Header=BB5_39 Depth=2
    cmp	w8, #32
    b.eq	.LBB5_38
// %bb.41:                              // %bb.parameter.loopexit
                                        //   in Loop: Header=BB5_27 Depth=1
    cmp	x23, #8
    mov	x8, xzr
    b.ne	.LBB5_27
    b	.LBB5_44
.LBB5_42:                               // %native_signature_skip.exit65
    cmp	w8, #41
    b.eq	.LBB5_20
.LBB5_43:                               // %common.ret.loopexit117
    mov	x8, xzr
.LBB5_44:                               // %common.ret
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    mov	x0, x8
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldr	x30, [sp, #64]                  // 8-byte Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.Lfunc_end5:
    .size	asmx_parse_native_contract, .Lfunc_end5-asmx_parse_native_contract
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_word_contract       // -- Begin function asmx_native_word_contract
    .p2align	2
    .type	asmx_native_word_contract,@function
asmx_native_word_contract:              // @asmx_native_word_contract
// %bb.0:                               // %entry
    ldr	x8, [x0, #16]
    cbz	x8, .LBB6_39
// %bb.1:                               // %next.216
    cmp	x1, #11
    b.eq	.LBB6_17
// %bb.2:                               // %next.216
    cmp	x1, #16
    b.ne	.LBB6_24
// %bb.3:                               // %bb.sparc_result
    cmp	x8, #6
    b.hi	.LBB6_33
// %bb.4:                               // %next.347
    ldr	x8, [x0]
    cmp	x8, #6
    b.hi	.LBB6_33
// %bb.5:                               // %bb.sparc_parameter.preheader
    cbz	x8, .LBB6_39
// %bb.6:                               // %next.358
    ldrb	w9, [x0, #24]
    cmp	w9, #6
    b.hs	.LBB6_33
// %bb.7:                               // %bb.sparc_parameter
    cmp	x8, #1
    b.eq	.LBB6_39
// %bb.8:                               // %next.358.1
    ldrb	w9, [x0, #25]
    cmp	w9, #5
    b.hi	.LBB6_33
// %bb.9:                               // %bb.sparc_parameter.1
    cmp	x8, #2
    b.eq	.LBB6_39
// %bb.10:                              // %next.358.2
    ldrb	w9, [x0, #26]
    cmp	w9, #5
    b.hi	.LBB6_33
// %bb.11:                              // %bb.sparc_parameter.2
    cmp	x8, #3
    b.eq	.LBB6_39
// %bb.12:                              // %next.358.3
    ldrb	w9, [x0, #27]
    cmp	w9, #5
    b.hi	.LBB6_33
// %bb.13:                              // %bb.sparc_parameter.3
    cmp	x8, #4
    b.eq	.LBB6_39
// %bb.14:                              // %next.358.4
    ldrb	w9, [x0, #28]
    cmp	w9, #5
    b.hi	.LBB6_33
// %bb.15:                              // %bb.sparc_parameter.4
    cmp	x8, #5
    b.eq	.LBB6_39
// %bb.16:                              // %next.358.5
    ldrb	w8, [x0, #29]
    cmp	w8, #6
    cset	w0, lo
    ret
.LBB6_17:                               // %bb.rv32_result
    mov	x9, x0
    cmp	x8, #6
    mov	x0, xzr
    b.hi	.LBB6_38
// %bb.18:                              // %bb.rv32_result
    mov	w10, #70                        // =0x46
    lsr	x8, x10, x8
    tbz	w8, #0, .LBB6_38
// %bb.19:                              // %next.276
    ldr	x8, [x9]
    cbz	x8, .LBB6_39
// %bb.20:                              // %next.283.preheader
    mov	x10, x9
    mov	x9, xzr
    mov	w0, #1                          // =0x1
    add	x10, x10, #24
.LBB6_21:                               // %next.283
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, #3
    b.hi	.LBB6_33
// %bb.22:                              // %next.292
                                        //   in Loop: Header=BB6_21 Depth=1
    cmp	w11, #1
    cinc	x9, x9, eq
    add	x9, x9, #1
    cmp	x9, #8
    b.hi	.LBB6_33
// %bb.23:                              // %bb.rv32_parameter
                                        //   in Loop: Header=BB6_21 Depth=1
    subs	x8, x8, #1
    b.ne	.LBB6_21
    b	.LBB6_38
.LBB6_24:                               // %next.224
    and	x9, x1, #0xfffffffffffffffe
    cmp	x9, #14
    b.ne	.LBB6_31
// %bb.25:                              // %bb.o32_result
    and	x8, x8, #0xfffffffffffffffb
    cmp	x8, #2
    b.ne	.LBB6_33
// %bb.26:                              // %next.314
    ldr	x8, [x0]
    cmp	x8, #4
    b.hi	.LBB6_33
// %bb.27:                              // %bb.o32_parameter.preheader
    cbz	x8, .LBB6_39
// %bb.28:                              // %next.325
    ldrb	w9, [x0, #24]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	.LBB6_33
// %bb.29:                              // %bb.o32_parameter
    cmp	x8, #1
    b.ne	.LBB6_40
// %bb.30:
    mov	w0, #1                          // =0x1
    ret
.LBB6_31:                               // %next.230
    cmp	x1, #3
    b.hi	.LBB6_33
// %bb.32:                              // %next.234
    cmp	x1, #2
    mov	w9, #6                          // =0x6
    mov	w10, #12                        // =0xc
    csel	x9, x10, x9, eq
    cmp	x1, #1
    mov	w10, #18                        // =0x12
    csel	x9, x10, x9, eq
    cmp	x8, x9
    b.ls	.LBB6_34
.LBB6_33:
    mov	x0, xzr
    ret
.LBB6_34:                               // %next.248
    ldr	x8, [x0]
    cbz	x8, .LBB6_39
// %bb.35:                              // %next.255.preheader
    add	x10, x0, #24
    mov	w0, #1                          // =0x1
.LBB6_36:                               // %next.255
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.hi	.LBB6_33
// %bb.37:                              // %bb.parameter
                                        //   in Loop: Header=BB6_36 Depth=1
    subs	x8, x8, #1
    b.ne	.LBB6_36
.LBB6_38:                               // %common.ret
    ret
.LBB6_39:
    mov	w0, #1                          // =0x1
    ret
.LBB6_40:                               // %next.325.1
    ldrb	w9, [x0, #25]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	.LBB6_33
// %bb.41:                              // %bb.o32_parameter.1
    cmp	x8, #2
    b.ne	.LBB6_43
// %bb.42:
    mov	w0, #1                          // =0x1
    ret
.LBB6_43:                               // %next.325.2
    ldrb	w9, [x0, #26]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	.LBB6_33
// %bb.44:                              // %bb.o32_parameter.2
    cmp	x8, #3
    b.ne	.LBB6_46
// %bb.45:
    mov	w0, #1                          // =0x1
    ret
.LBB6_46:                               // %next.325.3
    ldrb	w8, [x0, #27]
    and	w8, w8, #0xfe
    cmp	w8, #2
    cset	w0, eq
    ret
.Lfunc_end6:
    .size	asmx_native_word_contract, .Lfunc_end6-asmx_native_word_contract
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_native_extern_line
.LCPI7_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI7_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_native_extern_line
    .p2align	2
    .type	asmx_native_extern_line,@function
asmx_native_extern_line:                // @asmx_native_extern_line
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #144
    str	x30, [sp, #64]                  // 8-byte Spill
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
    .cfi_offset w30, -80
    mov	x19, x1
    adrp	x1, :got:native_extern_open
    mov	x21, x2
    ldr	x1, [x1, :got_lo12:native_extern_open]
    add	x3, x2, #40
    mov	x2, x19
    bl	asmx_render
    adrp	x23, :got:signature_types
    ldr	x25, [x21]
    ldr	x24, [x21, #16]
    ldr	x23, [x23, :got_lo12:signature_types]
    cbz	x25, .LBB7_5
// %bb.1:                               // %bb.type.peel
    cbz	x24, .LBB7_3
// %bb.2:                               // %next.409.peel
    ldrb	w8, [x21, #24]
    lsl	x8, x8, #3
    sub	x8, x8, #8
    b	.LBB7_4
.LBB7_3:
    mov	x8, xzr
.LBB7_4:                                // %bb.render.peel
    movi	v0.2d, #0000000000000000
    adrp	x1, :got:native_extern_parameter
    add	x3, x8, x23
    mov	x2, x19
    str	d0, [x19]
    ldr	x1, [x1, :got_lo12:native_extern_parameter]
    bl	asmx_render
    cmp	x25, #1
    b.ne	.LBB7_6
.LBB7_5:                                // %bb.finish
    subs	x8, x24, #1
    adrp	x1, :got:native_extern_end
    mov	x2, x19
    csel	x8, xzr, x8, lo
    ldr	x1, [x1, :got_lo12:native_extern_end]
    ldr	x30, [sp, #64]                  // 8-byte Reload
    add	x3, x23, x8, lsl #3
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #144
    b	asmx_render
.LBB7_6:                                // %bb.type.preheader
    adrp	x8, .LCPI7_0
    adrp	x20, :got:native_extern_comma
    adrp	x9, .LCPI7_1
    ldr	q0, [x8, :lo12:.LCPI7_0]
    ldr	x20, [x20, :got_lo12:native_extern_comma]
    adrp	x10, .LCPI7_2
    adrp	x8, .LCPI7_3
    adrp	x22, :got:native_extern_parameter
    add	x21, x21, #25
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI7_1]
    mov	w26, #1                         // =0x1
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI7_2]
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI7_3]
    str	q0, [sp]                        // 16-byte Spill
    ldr	x22, [x22, :got_lo12:native_extern_parameter]
    b	.LBB7_9
.LBB7_7:                                // %next.409
                                        //   in Loop: Header=BB7_9 Depth=1
    ldrb	w8, [x21]
    lsl	x8, x8, #3
    sub	x8, x8, #8
.LBB7_8:                                // %bb.render
                                        //   in Loop: Header=BB7_9 Depth=1
    dup	v0.2d, x26
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    add	x3, x8, x23
    mov	x1, x22
    mov	x2, x19
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    bl	asmx_render
    add	x26, x26, #1
    add	x21, x21, #1
    cmp	x25, x26
    b.eq	.LBB7_5
.LBB7_9:                                // %bb.type
                                        // =>This Inner Loop Header: Depth=1
    mov	x1, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    cbnz	x24, .LBB7_7
// %bb.10:                              //   in Loop: Header=BB7_9 Depth=1
    mov	x8, xzr
    b	.LBB7_8
.Lfunc_end7:
    .size	asmx_native_extern_line, .Lfunc_end7-asmx_native_extern_line
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_signature
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_signature
    .p2align	2
    .type	asmx_signature,@function
asmx_signature:                         // @asmx_signature
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #4
    b.hs	.LBB8_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB8_2:                                // %next.467
    sub	sp, sp, #176
    stp	x29, x30, [sp, #80]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #96]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 176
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
    ldr	x20, [x0, #8]
    mov	x25, x0
    mov	x19, x1
    mov	x22, x2
    ldrb	w0, [x20]
    bl	asmx_character_classes
    tbz	w0, #1, .LBB8_40
// %bb.3:                               // %bb.scan.i.preheader
    lsl	x23, x19, #3
    add	x19, x20, #1
.LBB8_4:                                // %bb.scan.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w0, [x19], #1
    cbz	x0, .LBB8_6
// %bb.5:                               // %next.51.i
                                        //   in Loop: Header=BB8_4 Depth=1
    bl	asmx_character_classes
    tst	x0, #0x3
    b.ne	.LBB8_4
    b	.LBB8_40
.LBB8_6:                                // %next.476
    adrp	x8, .LCPI8_0
    dup	v0.2d, x20
    adrp	x9, .LCPI8_1
    adrp	x10, .LCPI8_2
    ldr	q5, [x8, :lo12:.LCPI8_0]
    adrp	x8, .LCPI8_3
    ldr	q6, [x9, :lo12:.LCPI8_1]
    ldr	q7, [x10, :lo12:.LCPI8_2]
    ldr	q16, [x8, :lo12:.LCPI8_3]
    ushl	v1.2d, v0.2d, v5.2d
    mov	x26, x25
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v3.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #16]
    ldr	x10, [x26, #16]!
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	.LBB8_40
// %bb.7:                               // %next.487
    ldr	x10, [x25, #24]
    mov	x9, x22
    mov	x8, x25
    ldrb	w10, [x10]
    cmp	w10, #41
    b.ne	.LBB8_12
// %bb.8:
    mov	x24, xzr
    mov	w20, #24                        // =0x18
.LBB8_9:                                // %bb.result_type
    add	x10, x20, #8
    cmp	x10, x23
    b.ne	.LBB8_34
// %bb.10:
    mov	w21, #1                         // =0x1
.LBB8_11:                               // %bb.valid
    dup	v0.2d, x24
    dup	v1.2d, x21
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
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
    stp	d0, d1, [x9]
    b	.LBB8_41
.LBB8_12:                               // %bb.parameter.preheader
    cmp	x23, #25
    b.lo	.LBB8_40
// %bb.13:                              // %next.501.lr.ph
    mov	x24, xzr
    add	x8, x9, #24
    add	x29, x9, #32
    mov	w27, #24                        // =0x18
    stp	q7, q6, [sp, #16]               // 32-byte Folded Spill
    stp	q5, q16, [sp, #48]              // 32-byte Folded Spill
    str	x8, [sp, #8]                    // 8-byte Spill
.LBB8_14:                               // %next.501
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB8_16 Depth 2
                                        //     Child Loop BB8_19 Depth 2
                                        //     Child Loop BB8_25 Depth 2
    ldr	x19, [x27, x25]
    ldrb	w0, [x19]
    bl	asmx_character_classes
    tbz	w0, #1, .LBB8_40
// %bb.15:                              // %bb.scan.i97.preheader
                                        //   in Loop: Header=BB8_14 Depth=1
    add	x20, x19, #1
.LBB8_16:                               // %bb.scan.i97
                                        //   Parent Loop BB8_14 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w0, [x20], #1
    cbz	x0, .LBB8_18
// %bb.17:                              // %next.51.i103
                                        //   in Loop: Header=BB8_16 Depth=2
    bl	asmx_character_classes
    mov	x8, x0
    mov	x0, xzr
    tst	x8, #0x3
    b.ne	.LBB8_16
    b	.LBB8_41
.LBB8_18:                               // %bb.duplicate.preheader
                                        //   in Loop: Header=BB8_14 Depth=1
    mov	x20, x24
    add	x21, x22, #24
    cbz	x24, .LBB8_21
.LBB8_19:                               // %next.514
                                        //   Parent Loop BB8_14 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x1, [x21], #16
    mov	x0, x19
    bl	asmx_streq
    cbnz	x0, .LBB8_40
// %bb.20:                              // %bb.duplicate
                                        //   in Loop: Header=BB8_19 Depth=2
    subs	x20, x20, #1
    b.ne	.LBB8_19
.LBB8_21:                               // %bb.parameter_type
                                        //   in Loop: Header=BB8_14 Depth=1
    add	x20, x27, #8
    ldr	q16, [sp, #64]                  // 16-byte Reload
    cmp	x20, x23
    b.hs	.LBB8_40
// %bb.22:                              // %next.537
                                        //   in Loop: Header=BB8_14 Depth=1
    ldr	x9, [x20, x25]
    mov	x8, x25
    ldrb	w9, [x9]
    cmp	w9, #58
    b.ne	.LBB8_27
// %bb.23:                              // %next.546
                                        //   in Loop: Header=BB8_14 Depth=1
    add	x9, x27, #16
    cmp	x9, x23
    b.hs	.LBB8_40
// %bb.24:                              // %next.553
                                        //   in Loop: Header=BB8_14 Depth=1
    adrp	x21, :got:signature_types
    ldr	x20, [x9, x8]
    mov	w28, #1                         // =0x1
    ldr	x21, [x21, :got_lo12:signature_types]
.LBB8_25:                               // %next.5.i
                                        //   Parent Loop BB8_14 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB8_28
// %bb.26:                              // %next.12.i
                                        //   in Loop: Header=BB8_25 Depth=2
    ldrb	w8, [x21, #8]!
    add	x28, x28, #1
    cbnz	w8, .LBB8_25
    b	.LBB8_41
.LBB8_27:                               //   in Loop: Header=BB8_14 Depth=1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    mov	w28, #1                         // =0x1
    ldr	q7, [sp, #16]                   // 16-byte Reload
    b	.LBB8_32
.LBB8_28:                               // %asmx_type.exit
                                        //   in Loop: Header=BB8_14 Depth=1
    mov	x0, xzr
    cbz	x28, .LBB8_41
// %bb.29:                              // %asmx_type.exit
                                        //   in Loop: Header=BB8_14 Depth=1
    cmp	x28, #6
    b.eq	.LBB8_41
// %bb.30:                              // %next.565
                                        //   in Loop: Header=BB8_14 Depth=1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    add	x20, x27, #24
    ldr	q7, [sp, #16]                   // 16-byte Reload
    cmp	x20, x23
    b.hs	.LBB8_40
// %bb.31:                              // %next.572
                                        //   in Loop: Header=BB8_14 Depth=1
    ldr	x9, [x20, x25]
    ldr	q16, [sp, #64]                  // 16-byte Reload
    mov	x8, x25
    ldrb	w9, [x9]
.LBB8_32:                               // %bb.append
                                        //   in Loop: Header=BB8_14 Depth=1
    dup	v0.2d, x19
    dup	v1.2d, x28
    lsl	x10, x24, #4
    ldr	x11, [sp, #8]                   // 8-byte Reload
    cmp	w9, #44
    add	x24, x24, #1
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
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
    str	d0, [x11, x10]
    str	d1, [x29, x10]
    b.ne	.LBB8_42
// %bb.33:                              // %next.601
                                        //   in Loop: Header=BB8_14 Depth=1
    add	x27, x20, #8
    mov	x0, xzr
    cmp	x27, x23
    b.lo	.LBB8_14
    b	.LBB8_41
.LBB8_34:                               // %next.610
    add	x9, x20, #24
    cmp	x9, x23
    b.ne	.LBB8_40
// %bb.35:                              // %next.617
    stp	q7, q6, [sp, #16]               // 32-byte Folded Spill
    adrp	x1, :got:signature_arrow
    ldr	x0, [x10, x8]
    stp	q5, q16, [sp, #48]              // 32-byte Folded Spill
    ldr	x1, [x1, :got_lo12:signature_arrow]
    bl	asmx_streq
    cbz	x0, .LBB8_41
// %bb.36:                              // %next.628
    ldr	x19, [x26, x20]
    adrp	x20, :got:signature_types
    mov	w21, #1                         // =0x1
    ldr	x20, [x20, :got_lo12:signature_types]
.LBB8_37:                               // %next.5.i111
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB8_39
// %bb.38:                              // %next.12.i117
                                        //   in Loop: Header=BB8_37 Depth=1
    ldrb	w8, [x20, #8]!
    add	x21, x21, #1
    cbnz	w8, .LBB8_37
    b	.LBB8_41
.LBB8_39:                               // %asmx_type.exit123
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    mov	x9, x22
    ldr	q7, [sp, #16]                   // 16-byte Reload
    ldr	q16, [sp, #64]                  // 16-byte Reload
    cbnz	x21, .LBB8_11
.LBB8_40:
    mov	x0, xzr
.LBB8_41:
    ldp	x20, x19, [sp, #160]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #80]             // 16-byte Folded Reload
    add	sp, sp, #176
    ret
.LBB8_42:                               // %bb.append
    cmp	w9, #41
    b.ne	.LBB8_40
// %bb.43:                              // %bb.result_type.loopexit
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    mov	x9, x22
    ldr	q7, [sp, #16]                   // 16-byte Reload
    b	.LBB8_9
.Lfunc_end8:
    .size	asmx_signature, .Lfunc_end8-asmx_signature
    .cfi_endproc
                                        // -- End function
    .type	signature_types,@object         // @signature_types
    .section	.rodata,"a",@progbits
    .globl	signature_types
signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"
    .size	signature_types, 152

    .type	signature_arrow,@object         // @signature_arrow
    .globl	signature_arrow
signature_arrow:
    .asciz	"->"
    .size	signature_arrow, 3

    .type	native_extern_open,@object      // @native_extern_open
    .globl	native_extern_open
native_extern_open:
    .asciz	".extern #s("
    .size	native_extern_open, 12

    .type	native_extern_comma,@object     // @native_extern_comma
    .globl	native_extern_comma
native_extern_comma:
    .asciz	", "
    .size	native_extern_comma, 3

    .type	native_extern_parameter,@object // @native_extern_parameter
    .globl	native_extern_parameter
native_extern_parameter:
    .asciz	"arg#0:#s"
    .size	native_extern_parameter, 9

    .type	native_extern_end,@object       // @native_extern_end
    .globl	native_extern_end
native_extern_end:
    .asciz	") -> #s\n"
    .size	native_extern_end, 9

    .section	".note.GNU-stack","",@progbits
