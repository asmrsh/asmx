    .file	"<stdin>"
    .text
    .globl	asmx_hex_word                   // -- Begin function asmx_hex_word
    .p2align	2
    .type	asmx_hex_word,@function
asmx_hex_word:                          // @asmx_hex_word
// %bb.0:                               // %entry
    ldrb	w9, [x0]
    sub	x8, x9, #48
    cmp	x8, #10
    b.lo	.LBB0_4
// %bb.1:                               // %next.9
    orr	x8, x9, #0x20
    sub	x9, x8, #103
    cmn	x9, #6
    b.hs	.LBB0_3
// %bb.2:
    mov	w0, #65536                      // =0x10000
    ret
.LBB0_3:                                // %next.17
    sub	x8, x8, #87
.LBB0_4:                                // %bb.combine
    ldrb	w10, [x0, #1]
    sub	x9, x10, #48
    cmp	x9, #10
    b.lo	.LBB0_8
// %bb.5:                               // %next.9.1
    orr	x9, x10, #0x20
    sub	x10, x9, #103
    cmn	x10, #6
    b.hs	.LBB0_7
// %bb.6:
    mov	w0, #65536                      // =0x10000
    ret
.LBB0_7:                                // %next.17.1
    sub	x9, x9, #87
.LBB0_8:                                // %bb.combine.1
    ldrb	w11, [x0, #2]
    sub	x10, x11, #48
    cmp	x10, #10
    b.lo	.LBB0_12
// %bb.9:                               // %next.9.2
    orr	x10, x11, #0x20
    sub	x11, x10, #103
    cmn	x11, #6
    b.hs	.LBB0_11
// %bb.10:
    mov	w0, #65536                      // =0x10000
    ret
.LBB0_11:                               // %next.17.2
    sub	x10, x10, #87
.LBB0_12:                               // %bb.combine.2
    ldrb	w12, [x0, #3]
    sub	x11, x12, #48
    cmp	x11, #10
    b.lo	.LBB0_16
// %bb.13:                              // %next.9.3
    orr	x11, x12, #0x20
    sub	x12, x11, #103
    cmn	x12, #6
    b.hs	.LBB0_15
// %bb.14:
    mov	w0, #65536                      // =0x10000
    ret
.LBB0_15:                               // %next.17.3
    sub	x11, x11, #87
.LBB0_16:                               // %bb.combine.3
    lsl	x8, x8, #8
    orr	x8, x8, x9, lsl #4
    orr	x8, x10, x8
    orr	x0, x11, x8, lsl #4
    ret
.Lfunc_end0:
    .size	asmx_hex_word, .Lfunc_end0-asmx_hex_word
                                        // -- End function
    .globl	asmx_decode_string              // -- Begin function asmx_decode_string
    .p2align	2
    .type	asmx_decode_string,@function
asmx_decode_string:                     // @asmx_decode_string
// %bb.0:                               // %entry
    str	x29, [sp, #-96]!                // 8-byte Folded Spill
    ldrb	w8, [x0]
    stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
    cmp	w8, #34
    stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
    b.ne	.LBB1_2
// %bb.1:                               // %bb.scan.preheader
    ldrb	w25, [x0, #1]
    cmp	w25, #32
    b.hs	.LBB1_4
.LBB1_2:                                // %bb.invalid
    mov	x8, #-1                         // =0xffffffffffffffff
.LBB1_3:                                // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    mov	x0, x8
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x29, [sp], #96                  // 8-byte Folded Reload
    ret
.LBB1_4:                                // %next.51.lr.ph
    mov	x13, #8193                      // =0x2001
    mov	x23, xzr
    mov	x8, xzr
    add	x9, x0, #7
    add	x10, x0, #8
    add	x11, x0, #1
    add	x12, x1, #1
    mov	w26, #1                         // =0x1
    movk	x13, #1024, lsl #48
    mov	x14, #-55296                    // =0xffffffffffff2800
    mov	x15, #-56320                    // =0xffffffffffff2400
    mov	w16, #18                        // =0x12
    mov	w17, #12                        // =0xc
    mov	w18, #240                       // =0xf0
    mov	w2, #224                        // =0xe0
    mov	w3, #6                          // =0x6
    mov	w4, #192                        // =0xc0
    mov	w5, #128                        // =0x80
    mov	w6, #7                          // =0x7
    mov	w7, #15                         // =0xf
    mov	w19, #65536                     // =0x10000
    mov	w20, #2048                      // =0x800
    mov	w21, #2                         // =0x2
    mov	w22, #31                        // =0x1f
.LBB1_5:                                // %next.51
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_34 Depth 2
                                        //     Child Loop BB1_67 Depth 2
    and	w24, w25, #0xff
    cmp	w24, #92
    b.eq	.LBB1_9
// %bb.6:                               // %next.51
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w24, #34
    b.eq	.LBB1_69
// %bb.7:                               // %next.59
                                        //   in Loop: Header=BB1_5 Depth=1
    tbnz	w25, #7, .LBB1_32
// %bb.8:                               //   in Loop: Header=BB1_5 Depth=1
    mov	x24, x26
    b	.LBB1_47
.LBB1_9:                                // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    add	x24, x23, #2
    add	x26, x24, x0
    ldrb	w25, [x26]
    cmp	w25, #101
    b.le	.LBB1_28
// %bb.10:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #113
    b.le	.LBB1_41
// %bb.11:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #114
    b.eq	.LBB1_45
// %bb.12:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #116
    b.eq	.LBB1_44
// %bb.13:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #117
    b.ne	.LBB1_2
// %bb.14:                              // %bb.escape_u
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w25, [x26, #1]
    sub	x24, x25, #48
    cmp	x24, #10
    b.lo	.LBB1_17
// %bb.15:                              // %next.9.i
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x24, x25, #0x20
    sub	x25, x24, #103
    cmn	x25, #6
    b.lo	.LBB1_2
// %bb.16:                              // %next.17.i
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x24, x24, #87
.LBB1_17:                               // %bb.combine.i
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w27, [x26, #2]
    sub	x25, x27, #48
    cmp	x25, #10
    b.lo	.LBB1_20
// %bb.18:                              // %next.9.1.i
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x25, x27, #0x20
    sub	x27, x25, #103
    cmn	x27, #6
    b.lo	.LBB1_2
// %bb.19:                              // %next.17.1.i
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x25, x25, #87
.LBB1_20:                               // %bb.combine.1.i
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w28, [x26, #3]
    sub	x27, x28, #48
    cmp	x27, #10
    b.lo	.LBB1_23
// %bb.21:                              // %next.9.2.i
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x27, x28, #0x20
    sub	x28, x27, #103
    cmn	x28, #6
    b.lo	.LBB1_2
// %bb.22:                              // %next.17.2.i
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x27, x27, #87
.LBB1_23:                               // %bb.combine.2.i
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w28, [x26, #4]
    sub	x26, x28, #48
    cmp	x26, #10
    b.lo	.LBB1_26
// %bb.24:                              // %next.9.3.i
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x26, x28, #0x20
    sub	x28, x26, #103
    cmn	x28, #6
    b.lo	.LBB1_2
// %bb.25:                              // %next.17.3.i
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x26, x26, #87
.LBB1_26:                               // %asmx_hex_word.exit
                                        //   in Loop: Header=BB1_5 Depth=1
    lsl	x25, x25, #4
    orr	x24, x25, x24, lsl #8
    orr	x24, x24, x27
    orr	x25, x26, x24, lsl #4
    add	x24, x25, x14
    cmp	x24, #2047
    b.ls	.LBB1_49
// %bb.27:                              //   in Loop: Header=BB1_5 Depth=1
    add	x24, x23, #6
    b	.LBB1_39
.LBB1_28:                               // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	w23, w25, #34
    cmp	w23, #58
    b.hi	.LBB1_30
// %bb.29:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    lsr	x23, x13, x23
    tbnz	w23, #0, .LBB1_47
.LBB1_30:                               // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #98
    b.ne	.LBB1_2
// %bb.31:                              // %bb.escape_b
                                        //   in Loop: Header=BB1_5 Depth=1
    mov	w25, #8                         // =0x8
    b	.LBB1_47
.LBB1_32:                               // %bb.utf8
                                        //   in Loop: Header=BB1_5 Depth=1
    add	w23, w25, #11
    and	w23, w23, #0xff
    cmp	w23, #205
    b.lo	.LBB1_2
// %bb.33:                              // %next.183
                                        //   in Loop: Header=BB1_5 Depth=1
    and	w23, w25, #0xff
    and	x24, x25, #0xff
    cmp	w23, #240
    csel	x25, x7, x6, lo
    csel	x27, x20, x19, lo
    cinc	x28, x21, hs
    cmp	w23, #224
    csel	x25, x22, x25, lo
    csel	x23, x5, x27, lo
    csinc	x27, x28, xzr, hs
    and	x25, x25, x24
    add	x24, x27, x26
    add	x26, x11, x26
.LBB1_34:                               // %bb.utf8_more
                                        //   Parent Loop BB1_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w28, [x26], #1
    sub	x29, x28, #128
    cmp	x29, #63
    b.hi	.LBB1_2
// %bb.35:                              // %next.208
                                        //   in Loop: Header=BB1_34 Depth=2
    mov	x28, x25
    orr	x25, x29, x25, lsl #6
    subs	x27, x27, #1
    b.ne	.LBB1_34
// %bb.36:                              // %next.217
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	x25, x23
    b.lo	.LBB1_2
// %bb.37:                              // %next.217
                                        //   in Loop: Header=BB1_5 Depth=1
    lsr	x23, x25, #16
    cmp	x23, #16
    b.hi	.LBB1_2
// %bb.38:                              // %next.217
                                        //   in Loop: Header=BB1_5 Depth=1
    and	x23, x28, #0x7fe0
    cmp	x23, #864
    b.eq	.LBB1_2
.LBB1_39:                               // %bb.encode
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	x25, #128
    b.hs	.LBB1_66
// %bb.40:                              // %bb.encode_one
                                        //   in Loop: Header=BB1_5 Depth=1
                                        // kill: def $w25 killed $w25 killed $x25 def $x25
    b	.LBB1_47
.LBB1_41:                               // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #102
    b.eq	.LBB1_46
// %bb.42:                              // %bb.escaped
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	w25, #110
    b.ne	.LBB1_2
// %bb.43:                              // %bb.escape_n
                                        //   in Loop: Header=BB1_5 Depth=1
    mov	w25, #10                        // =0xa
    b	.LBB1_47
.LBB1_44:                               // %bb.escape_t
                                        //   in Loop: Header=BB1_5 Depth=1
    mov	w25, #9                         // =0x9
    b	.LBB1_47
.LBB1_45:                               // %bb.escape_r
                                        //   in Loop: Header=BB1_5 Depth=1
    mov	w25, #13                        // =0xd
    b	.LBB1_47
.LBB1_46:                               // %bb.escape_f
                                        //   in Loop: Header=BB1_5 Depth=1
    mov	w25, #12                        // =0xc
.LBB1_47:                               // %bb.emit_byte
                                        //   in Loop: Header=BB1_5 Depth=1
    strb	w25, [x8, x1]
    add	x8, x8, #1
.LBB1_48:                               // %bb.scan.backedge
                                        //   in Loop: Header=BB1_5 Depth=1
    add	x26, x24, #1
    mov	x23, x24
    ldrb	w25, [x26, x0]
    cmp	w25, #32
    b.hs	.LBB1_5
    b	.LBB1_2
.LBB1_49:                               // %next.130
                                        //   in Loop: Header=BB1_5 Depth=1
    lsr	x25, x25, #10
    cmp	x25, #54
    b.hi	.LBB1_2
// %bb.50:                              // %next.134
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w25, [x9, x23]
    cmp	w25, #92
    b.ne	.LBB1_2
// %bb.51:                              // %next.143
                                        //   in Loop: Header=BB1_5 Depth=1
    add	x26, x10, x23
    ldrb	w25, [x26]
    cmp	w25, #117
    b.ne	.LBB1_2
// %bb.52:                              // %next.152
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w27, [x26, #1]
    sub	x25, x27, #48
    cmp	x25, #10
    b.lo	.LBB1_55
// %bb.53:                              // %next.9.i100
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x25, x27, #0x20
    sub	x27, x25, #103
    cmn	x27, #6
    b.lo	.LBB1_2
// %bb.54:                              // %next.17.i103
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x25, x25, #87
.LBB1_55:                               // %bb.combine.i105
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w28, [x26, #2]
    sub	x27, x28, #48
    cmp	x27, #10
    b.lo	.LBB1_58
// %bb.56:                              // %next.9.1.i113
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x27, x28, #0x20
    sub	x28, x27, #103
    cmn	x28, #6
    b.lo	.LBB1_2
// %bb.57:                              // %next.17.1.i116
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x27, x27, #87
.LBB1_58:                               // %bb.combine.1.i118
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w29, [x26, #3]
    sub	x28, x29, #48
    cmp	x28, #10
    b.lo	.LBB1_61
// %bb.59:                              // %next.9.2.i126
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x28, x29, #0x20
    sub	x29, x28, #103
    cmn	x29, #6
    b.lo	.LBB1_2
// %bb.60:                              // %next.17.2.i129
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x28, x28, #87
.LBB1_61:                               // %bb.combine.2.i131
                                        //   in Loop: Header=BB1_5 Depth=1
    ldrb	w29, [x26, #4]
    sub	x26, x29, #48
    cmp	x26, #10
    b.lo	.LBB1_64
// %bb.62:                              // %next.9.3.i141
                                        //   in Loop: Header=BB1_5 Depth=1
    orr	x26, x29, #0x20
    sub	x29, x26, #103
    cmn	x29, #6
    b.lo	.LBB1_2
// %bb.63:                              // %next.17.3.i144
                                        //   in Loop: Header=BB1_5 Depth=1
    sub	x26, x26, #87
.LBB1_64:                               // %asmx_hex_word.exit151
                                        //   in Loop: Header=BB1_5 Depth=1
    lsl	x27, x27, #4
    orr	x25, x27, x25, lsl #8
    orr	x25, x25, x28
    orr	x25, x26, x25, lsl #4
    add	x25, x25, x15
    cmp	x25, #1023
    b.hi	.LBB1_2
// %bb.65:                              // %bb.encode.thread
                                        //   in Loop: Header=BB1_5 Depth=1
    add	x25, x25, x24, lsl #10
    add	x24, x23, #12
    add	x25, x25, #16, lsl #12          // =65536
.LBB1_66:                               // %next.236
                                        //   in Loop: Header=BB1_5 Depth=1
    cmp	x25, #16, lsl #12               // =65536
    csel	x23, x17, x16, lo
    csel	w26, w2, w18, lo
    cmp	x25, #2048
    csel	x23, x3, x23, lo
    csel	w26, w4, w26, lo
    lsr	x27, x25, x23
    orr	w26, w27, w26
    strb	w26, [x8, x1]
    sub	x26, x23, #6
    mvn	x23, x8
    add	x8, x12, x8
.LBB1_67:                               // %bb.emit_rest
                                        //   Parent Loop BB1_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    and	x27, x26, #0x3e
    mov	w28, #128                       // =0x80
    sub	x26, x26, #6
    lsr	x27, x25, x27
    cmn	x26, #6
    sub	x23, x23, #1
    bfxil	w28, w27, #0, #6
    strb	w28, [x8], #1
    b.ne	.LBB1_67
// %bb.68:                              // %bb.scan.backedge.loopexit
                                        //   in Loop: Header=BB1_5 Depth=1
    neg	x8, x23
    b	.LBB1_48
.LBB1_69:                               // %bb.finish
    add	x9, x0, x23
    ldrb	w9, [x9, #2]
    cbnz	w9, .LBB1_2
    b	.LBB1_3
.Lfunc_end1:
    .size	asmx_decode_string, .Lfunc_end1-asmx_decode_string
                                        // -- End function
    .globl	asmx_is_data_name               // -- Begin function asmx_is_data_name
    .p2align	2
    .type	asmx_is_data_name,@function
asmx_is_data_name:                      // @asmx_is_data_name
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldrb	w20, [x0]
    mov	x19, x0
    mov	x0, x20
    bl	asmx_character_classes
    cmp	x20, #46
    and	x8, x0, #0x2
    cinc	x8, x8, eq
    cbz	x8, .LBB2_4
// %bb.1:                               // %bb.scan.preheader
    add	x21, x19, #1
    mov	w19, #1                         // =0x1
.LBB2_2:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w20, [x21], #1
    cbz	w20, .LBB2_5
// %bb.3:                               // %next.305
                                        //   in Loop: Header=BB2_2 Depth=1
    mov	x0, x20
    bl	asmx_character_classes
    cmp	w20, #46
    and	x8, x0, #0x3
    cset	w9, eq
    orr	x8, x8, x9
    cbnz	x8, .LBB2_2
.LBB2_4:
    mov	x19, xzr
.LBB2_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_is_data_name, .Lfunc_end2-asmx_is_data_name
    .cfi_endproc
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
