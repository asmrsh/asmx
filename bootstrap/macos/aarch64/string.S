    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_hex_word                  ; -- Begin function asmx_hex_word
    .p2align	2
_asmx_hex_word:                         ; @asmx_hex_word
; %bb.0:                                ; %entry
    ldrb	w9, [x0]
    sub	x8, x9, #48
    cmp	x8, #10
    b.lo	LBB0_4
; %bb.1:                                ; %next.9
    orr	x8, x9, #0x20
    sub	x9, x8, #103
    cmn	x9, #6
    b.hs	LBB0_3
; %bb.2:
    mov	w0, #65536                      ; =0x10000
    ret
LBB0_3:                                 ; %next.17
    sub	x8, x8, #87
LBB0_4:                                 ; %bb.combine
    ldrb	w10, [x0, #1]
    sub	x9, x10, #48
    cmp	x9, #10
    b.lo	LBB0_8
; %bb.5:                                ; %next.9.1
    orr	x9, x10, #0x20
    sub	x10, x9, #103
    cmn	x10, #6
    b.hs	LBB0_7
; %bb.6:
    mov	w0, #65536                      ; =0x10000
    ret
LBB0_7:                                 ; %next.17.1
    sub	x9, x9, #87
LBB0_8:                                 ; %bb.combine.1
    ldrb	w11, [x0, #2]
    sub	x10, x11, #48
    cmp	x10, #10
    b.lo	LBB0_12
; %bb.9:                                ; %next.9.2
    orr	x10, x11, #0x20
    sub	x11, x10, #103
    cmn	x11, #6
    b.hs	LBB0_11
; %bb.10:
    mov	w0, #65536                      ; =0x10000
    ret
LBB0_11:                                ; %next.17.2
    sub	x10, x10, #87
LBB0_12:                                ; %bb.combine.2
    ldrb	w12, [x0, #3]
    sub	x11, x12, #48
    cmp	x11, #10
    b.lo	LBB0_16
; %bb.13:                               ; %next.9.3
    orr	x11, x12, #0x20
    sub	x12, x11, #103
    cmn	x12, #6
    b.hs	LBB0_15
; %bb.14:
    mov	w0, #65536                      ; =0x10000
    ret
LBB0_15:                                ; %next.17.3
    sub	x11, x11, #87
LBB0_16:                                ; %bb.combine.3
    lsl	x8, x8, #8
    orr	x8, x8, x9, lsl #4
    orr	x8, x10, x8
    orr	x0, x11, x8, lsl #4
    ret
                                        ; -- End function
    .globl	_asmx_decode_string             ; -- Begin function asmx_decode_string
    .p2align	2
_asmx_decode_string:                    ; @asmx_decode_string
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    ldrb	w8, [x0]
    cmp	w8, #34
    b.ne	LBB1_2
; %bb.1:                                ; %bb.scan.preheader
    ldrb	w26, [x0, #1]
    cmp	w26, #32
    b.hs	LBB1_4
LBB1_2:                                 ; %bb.invalid
    mov	x8, #-1                         ; =0xffffffffffffffff
LBB1_3:                                 ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB1_4:                                 ; %next.51.lr.ph
    mov	x24, #0                         ; =0x0
    mov	x8, #0                          ; =0x0
    add	x9, x0, #7
    add	x11, x0, #1
    add	x12, x1, #1
    mov	w28, #1                         ; =0x1
    mov	x13, #8193                      ; =0x2001
    movk	x13, #1024, lsl #48
    mov	x14, #-55296                    ; =0xffffffffffff2800
    mov	x15, #-56320                    ; =0xffffffffffff2400
    mov	w16, #18                        ; =0x12
    mov	w17, #12                        ; =0xc
    mov	w2, #240                        ; =0xf0
    mov	w3, #224                        ; =0xe0
    mov	w4, #6                          ; =0x6
    mov	w5, #192                        ; =0xc0
    mov	w6, #128                        ; =0x80
    mov	w7, #7                          ; =0x7
    mov	w19, #15                        ; =0xf
    mov	w20, #65536                     ; =0x10000
    mov	w21, #2048                      ; =0x800
    mov	w22, #2                         ; =0x2
    mov	w23, #31                        ; =0x1f
LBB1_5:                                 ; %next.51
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_34 Depth 2
                                        ;     Child Loop BB1_66 Depth 2
    and	w10, w26, #0xff
    cmp	w10, #92
    b.eq	LBB1_9
; %bb.6:                                ; %next.51
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w10, #34
    b.eq	LBB1_68
; %bb.7:                                ; %next.59
                                        ;   in Loop: Header=BB1_5 Depth=1
    tbnz	w26, #7, LBB1_32
; %bb.8:                                ;   in Loop: Header=BB1_5 Depth=1
    mov	x25, x28
    b	LBB1_46
LBB1_9:                                 ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    add	x25, x24, #2
    add	x27, x25, x0
    ldrb	w26, [x27]
    cmp	w26, #101
    b.le	LBB1_28
; %bb.10:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #113
    b.le	LBB1_40
; %bb.11:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #114
    b.eq	LBB1_44
; %bb.12:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #116
    b.eq	LBB1_43
; %bb.13:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #117
    b.ne	LBB1_2
; %bb.14:                               ; %bb.escape_u
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w26, [x27, #1]
    sub	x25, x26, #48
    cmp	x25, #10
    b.lo	LBB1_17
; %bb.15:                               ; %next.9.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x26, #0x20
    sub	x25, x10, #103
    cmn	x25, #6
    b.lo	LBB1_2
; %bb.16:                               ; %next.17.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x25, x10, #87
LBB1_17:                                ; %bb.combine.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w28, [x27, #2]
    sub	x26, x28, #48
    cmp	x26, #10
    b.lo	LBB1_20
; %bb.18:                               ; %next.9.1.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x28, #0x20
    sub	x26, x10, #103
    cmn	x26, #6
    b.lo	LBB1_2
; %bb.19:                               ; %next.17.1.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x26, x10, #87
LBB1_20:                                ; %bb.combine.1.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w30, [x27, #3]
    sub	x28, x30, #48
    cmp	x28, #10
    b.lo	LBB1_23
; %bb.21:                               ; %next.9.2.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x30, #0x20
    sub	x28, x10, #103
    cmn	x28, #6
    b.lo	LBB1_2
; %bb.22:                               ; %next.17.2.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x28, x10, #87
LBB1_23:                                ; %bb.combine.2.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w30, [x27, #4]
    sub	x27, x30, #48
    cmp	x27, #10
    b.lo	LBB1_26
; %bb.24:                               ; %next.9.3.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x30, #0x20
    sub	x27, x10, #103
    cmn	x27, #6
    b.lo	LBB1_2
; %bb.25:                               ; %next.17.3.i
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x27, x10, #87
LBB1_26:                                ; %asmx_hex_word.exit
                                        ;   in Loop: Header=BB1_5 Depth=1
    lsl	x10, x26, #4
    orr	x10, x10, x25, lsl #8
    orr	x10, x10, x28
    orr	x27, x27, x10, lsl #4
    add	x26, x27, x14
    cmp	x26, #2047
    b.ls	LBB1_48
; %bb.27:                               ;   in Loop: Header=BB1_5 Depth=1
    add	x25, x24, #6
    b	LBB1_38
LBB1_28:                                ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	w10, w26, #34
    cmp	w10, #58
    b.hi	LBB1_30
; %bb.29:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    lsr	x10, x13, x10
    tbnz	w10, #0, LBB1_46
LBB1_30:                                ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #98
    b.ne	LBB1_2
; %bb.31:                               ; %bb.escape_b
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	w26, #8                         ; =0x8
    b	LBB1_46
LBB1_32:                                ; %bb.utf8
                                        ;   in Loop: Header=BB1_5 Depth=1
    add	w10, w26, #11
    and	w10, w10, #0xff
    cmp	w10, #205
    b.lo	LBB1_2
; %bb.33:                               ; %next.183
                                        ;   in Loop: Header=BB1_5 Depth=1
    and	x10, x26, #0xff
    and	w24, w26, #0xff
    cmp	w24, #240
    csel	x25, x19, x7, lo
    csel	x26, x21, x20, lo
    cinc	x27, x22, hs
    cmp	w24, #224
    csel	x25, x23, x25, lo
    csel	x24, x6, x26, lo
    csinc	x26, x27, xzr, hs
    and	x27, x25, x10
    add	x25, x26, x28
    add	x30, x11, x28
LBB1_34:                                ; %bb.utf8_more
                                        ;   Parent Loop BB1_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w10, [x30], #1
    sub	x10, x10, #128
    cmp	x10, #63
    b.hi	LBB1_2
; %bb.35:                               ; %next.208
                                        ;   in Loop: Header=BB1_34 Depth=2
    mov	x28, x27
    orr	x27, x10, x27, lsl #6
    subs	x26, x26, #1
    b.ne	LBB1_34
; %bb.36:                               ; %next.217
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	x27, x24
    lsr	x10, x27, #16
    ccmp	x10, #16, #2, hs
    b.hi	LBB1_2
; %bb.37:                               ; %next.217
                                        ;   in Loop: Header=BB1_5 Depth=1
    and	x10, x28, #0x7fe0
    cmp	x10, #864
    b.eq	LBB1_2
LBB1_38:                                ; %bb.encode
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	x27, #128
    b.hs	LBB1_65
; %bb.39:                               ; %bb.encode_one
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	x26, x27
    b	LBB1_46
LBB1_40:                                ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #102
    b.eq	LBB1_45
; %bb.41:                               ; %bb.escaped
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	w26, #110
    b.ne	LBB1_2
; %bb.42:                               ; %bb.escape_n
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	w26, #10                        ; =0xa
    b	LBB1_46
LBB1_43:                                ; %bb.escape_t
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	w26, #9                         ; =0x9
    b	LBB1_46
LBB1_44:                                ; %bb.escape_r
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	w26, #13                        ; =0xd
    b	LBB1_46
LBB1_45:                                ; %bb.escape_f
                                        ;   in Loop: Header=BB1_5 Depth=1
    mov	w26, #12                        ; =0xc
LBB1_46:                                ; %bb.emit_byte
                                        ;   in Loop: Header=BB1_5 Depth=1
    strb	w26, [x8, x1]
    add	x8, x8, #1
LBB1_47:                                ; %bb.scan.backedge
                                        ;   in Loop: Header=BB1_5 Depth=1
    add	x28, x25, #1
    ldrb	w26, [x28, x0]
    mov	x24, x25
    cmp	w26, #32
    b.hs	LBB1_5
    b	LBB1_2
LBB1_48:                                ; %next.130
                                        ;   in Loop: Header=BB1_5 Depth=1
    lsr	x10, x27, #10
    cmp	x10, #54
    b.hi	LBB1_2
; %bb.49:                               ; %next.134
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w10, [x9, x24]
    cmp	w10, #92
    b.ne	LBB1_2
; %bb.50:                               ; %next.143
                                        ;   in Loop: Header=BB1_5 Depth=1
    add	x10, x0, #8
    add	x27, x10, x24
    ldrb	w10, [x27]
    cmp	w10, #117
    b.ne	LBB1_2
; %bb.51:                               ; %next.152
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w28, [x27, #1]
    sub	x25, x28, #48
    cmp	x25, #10
    b.lo	LBB1_54
; %bb.52:                               ; %next.9.i100
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x28, #0x20
    sub	x25, x10, #103
    cmn	x25, #6
    b.lo	LBB1_2
; %bb.53:                               ; %next.17.i103
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x25, x10, #87
LBB1_54:                                ; %bb.combine.i105
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w30, [x27, #2]
    sub	x28, x30, #48
    cmp	x28, #10
    b.lo	LBB1_57
; %bb.55:                               ; %next.9.1.i113
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x30, #0x20
    sub	x28, x10, #103
    cmn	x28, #6
    b.lo	LBB1_2
; %bb.56:                               ; %next.17.1.i116
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x28, x10, #87
LBB1_57:                                ; %bb.combine.1.i118
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w10, [x27, #3]
    sub	x30, x10, #48
    cmp	x30, #10
    b.lo	LBB1_60
; %bb.58:                               ; %next.9.2.i126
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x10, #0x20
    sub	x30, x10, #103
    cmn	x30, #6
    b.lo	LBB1_2
; %bb.59:                               ; %next.17.2.i129
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x30, x10, #87
LBB1_60:                                ; %bb.combine.2.i131
                                        ;   in Loop: Header=BB1_5 Depth=1
    ldrb	w10, [x27, #4]
    sub	x27, x10, #48
    cmp	x27, #10
    b.lo	LBB1_63
; %bb.61:                               ; %next.9.3.i141
                                        ;   in Loop: Header=BB1_5 Depth=1
    orr	x10, x10, #0x20
    sub	x27, x10, #103
    cmn	x27, #6
    b.lo	LBB1_2
; %bb.62:                               ; %next.17.3.i144
                                        ;   in Loop: Header=BB1_5 Depth=1
    sub	x27, x10, #87
LBB1_63:                                ; %asmx_hex_word.exit151
                                        ;   in Loop: Header=BB1_5 Depth=1
    lsl	x10, x28, #4
    orr	x10, x10, x25, lsl #8
    orr	x10, x10, x30
    orr	x10, x27, x10, lsl #4
    add	x10, x10, x15
    cmp	x10, #1023
    b.hi	LBB1_2
; %bb.64:                               ; %bb.encode.thread
                                        ;   in Loop: Header=BB1_5 Depth=1
    add	x25, x24, #12
    add	x10, x10, x26, lsl #10
    add	x27, x10, #16, lsl #12          ; =65536
LBB1_65:                                ; %next.236
                                        ;   in Loop: Header=BB1_5 Depth=1
    cmp	x27, #16, lsl #12               ; =65536
    csel	x10, x17, x16, lo
    csel	w24, w3, w2, lo
    cmp	x27, #2048
    csel	x10, x4, x10, lo
    lsr	x26, x27, x10
    csel	w24, w5, w24, lo
    orr	w24, w26, w24
    strb	w24, [x8, x1]
    sub	x26, x10, #6
    mvn	x24, x8
    add	x8, x12, x8
LBB1_66:                                ; %bb.emit_rest
                                        ;   Parent Loop BB1_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    and	x10, x26, #0x3e
    lsr	x10, x27, x10
    mov	w28, #128                       ; =0x80
    bfxil	w28, w10, #0, #6
    strb	w28, [x8], #1
    sub	x26, x26, #6
    sub	x24, x24, #1
    cmn	x26, #6
    b.ne	LBB1_66
; %bb.67:                               ; %bb.scan.backedge.loopexit
                                        ;   in Loop: Header=BB1_5 Depth=1
    neg	x8, x24
    b	LBB1_47
LBB1_68:                                ; %bb.finish
    add	x9, x0, x24
    ldrb	w9, [x9, #2]
    cbnz	w9, LBB1_2
    b	LBB1_3
                                        ; -- End function
    .globl	_asmx_is_data_name              ; -- Begin function asmx_is_data_name
    .p2align	2
_asmx_is_data_name:                     ; @asmx_is_data_name
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    mov	x19, x0
    ldrb	w20, [x0]
    mov	x0, x20
    bl	_asmx_character_classes
    cmp	x20, #46
    and	x8, x0, #0x2
    cinc	x8, x8, eq
    cbz	x8, LBB2_4
; %bb.1:                                ; %bb.scan.preheader
    add	x21, x19, #1
    mov	w19, #1                         ; =0x1
LBB2_2:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w20, [x21], #1
    cbz	w20, LBB2_5
; %bb.3:                                ; %next.305
                                        ;   in Loop: Header=BB2_2 Depth=1
    mov	x0, x20
    bl	_asmx_character_classes
    and	x8, x0, #0x3
    cmp	w20, #46
    cset	w9, eq
    orr	x8, x8, x9
    cbnz	x8, LBB2_2
LBB2_4:
    mov	x19, #0                         ; =0x0
LBB2_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
.subsections_via_symbols
