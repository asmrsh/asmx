    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_type                      ; -- Begin function asmx_type
    .p2align	2
_asmx_type:                             ; @asmx_type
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
    mov	x20, x0
Lloh0:
    adrp	x21, _signature_types@PAGE
Lloh1:
    add	x21, x21, _signature_types@PAGEOFF
    mov	w19, #1                         ; =0x1
LBB0_1:                                 ; %next.5
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB0_4
; %bb.2:                                ; %next.12
                                        ;   in Loop: Header=BB0_1 Depth=1
    ldrb	w8, [x21, #8]!
    add	x19, x19, #1
    cbnz	w8, LBB0_1
; %bb.3:
    mov	x19, #0                         ; =0x0
LBB0_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_type_name                 ; -- Begin function asmx_type_name
    .p2align	2
_asmx_type_name:                        ; @asmx_type_name
; %bb.0:                                ; %entry
    sub	x8, x0, #1
Lloh2:
    adrp	x9, _signature_types@PAGE
Lloh3:
    add	x9, x9, _signature_types@PAGEOFF
    add	x9, x9, x8, lsl #3
    cmp	x8, #17
    csel	x0, xzr, x9, hi
    ret
    .loh AdrpAdd	Lloh2, Lloh3
                                        ; -- End function
    .globl	_asmx_is_identifier             ; -- Begin function asmx_is_identifier
    .p2align	2
_asmx_is_identifier:                    ; @asmx_is_identifier
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
    ldrb	w0, [x0]
    bl	_asmx_character_classes
    tbz	w0, #1, LBB2_4
; %bb.1:                                ; %bb.scan.preheader
    add	x20, x19, #1
    mov	w19, #1                         ; =0x1
LBB2_2:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w0, [x20], #1
    cbz	x0, LBB2_5
; %bb.3:                                ; %next.51
                                        ;   in Loop: Header=BB2_2 Depth=1
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.ne	LBB2_2
LBB2_4:
    mov	x19, #0                         ; =0x0
LBB2_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_native_signature_skip          ; -- Begin function native_signature_skip
    .p2align	2
_native_signature_skip:                 ; @native_signature_skip
; %bb.0:                                ; %entry
    b	LBB3_2
LBB3_1:                                 ; %next.74
                                        ;   in Loop: Header=BB3_2 Depth=1
    add	x0, x0, #1
LBB3_2:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB3_1
; %bb.3:                                ; %bb.next
                                        ;   in Loop: Header=BB3_2 Depth=1
    cmp	w8, #32
    b.eq	LBB3_1
; %bb.4:                                ; %bb.done
    ret
                                        ; -- End function
    .globl	_native_signature_word          ; -- Begin function native_signature_word
    .p2align	2
_native_signature_word:                 ; @native_signature_word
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
    mov	x19, x1
    mov	x20, x0
    ldrb	w21, [x0]
    and	x0, x21, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_9
; %bb.1:                                ; %next.90.preheader
    fmov	s0, w21
    str	b0, [x19]
    mov	x21, x20
    ldrb	w22, [x21, #1]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_10
; %bb.2:                                ; %next.90.1
    fmov	s0, w22
    stur	b0, [x19, #1]
    mov	x21, x20
    ldrb	w22, [x21, #2]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_11
; %bb.3:                                ; %next.90.2
    fmov	s0, w22
    stur	b0, [x19, #2]
    mov	x21, x20
    ldrb	w22, [x21, #3]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_12
; %bb.4:                                ; %next.90.3
    fmov	s0, w22
    stur	b0, [x19, #3]
    mov	x21, x20
    ldrb	w22, [x21, #4]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_13
; %bb.5:                                ; %next.90.4
    fmov	s0, w22
    stur	b0, [x19, #4]
    mov	x21, x20
    ldrb	w22, [x21, #5]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_14
; %bb.6:                                ; %next.90.5
    fmov	s0, w22
    stur	b0, [x19, #5]
    mov	x21, x20
    ldrb	w22, [x21, #6]!
    and	x0, x22, #0xff
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_15
; %bb.7:                                ; %next.90.6
    fmov	s0, w22
    stur	b0, [x19, #6]
    ldrb	w0, [x20, #7]!
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.eq	LBB4_19
; %bb.8:
    mov	x20, #0                         ; =0x0
    b	LBB4_18
LBB4_9:
    mov	x8, #0                          ; =0x0
    b	LBB4_17
LBB4_10:
    mov	w8, #1                          ; =0x1
    b	LBB4_16
LBB4_11:
    mov	w8, #2                          ; =0x2
    b	LBB4_16
LBB4_12:
    mov	w8, #3                          ; =0x3
    b	LBB4_16
LBB4_13:
    mov	w8, #4                          ; =0x4
    b	LBB4_16
LBB4_14:
    mov	w8, #5                          ; =0x5
    b	LBB4_16
LBB4_15:
    mov	w8, #6                          ; =0x6
LBB4_16:                                ; %common.ret
    mov	x20, x21
LBB4_17:                                ; %common.ret
    strb	wzr, [x8, x19]
LBB4_18:                                ; %common.ret
    mov	x0, x20
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB4_19:
    mov	w8, #7                          ; =0x7
    b	LBB4_17
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_parse_native_contract
lCPI5_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI5_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI5_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI5_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_parse_native_contract
    .p2align	2
_asmx_parse_native_contract:            ; @asmx_parse_native_contract
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
    stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 144
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    mov	x20, x2
    mov	x19, x1
    b	LBB5_2
LBB5_1:                                 ; %next.74.i
                                        ;   in Loop: Header=BB5_2 Depth=1
    add	x0, x0, #1
LBB5_2:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB5_1
; %bb.3:                                ; %bb.next.i
                                        ;   in Loop: Header=BB5_2 Depth=1
    cmp	w8, #32
    b.eq	LBB5_1
; %bb.4:                                ; %native_signature_skip.exit
    mov	x1, x20
    bl	_native_signature_word
    cbz	x0, LBB5_43
; %bb.5:                                ; %next.5.i.preheader
    mov	x21, x0
Lloh4:
    adrp	x22, _signature_types@PAGE
Lloh5:
    add	x22, x22, _signature_types@PAGEOFF
    mov	w23, #1                         ; =0x1
LBB5_6:                                 ; %next.5.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_8
; %bb.7:                                ; %next.12.i
                                        ;   in Loop: Header=BB5_6 Depth=1
    ldrb	w8, [x22, #8]!
    add	x23, x23, #1
    cbnz	w8, LBB5_6
    b	LBB5_43
LBB5_8:                                 ; %asmx_type.exit
    cbz	x23, LBB5_43
; %bb.9:                                ; %next.127
    dup.2d	v0, x23
Lloh6:
    adrp	x8, lCPI5_0@PAGE
Lloh7:
    ldr	q4, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh8:
    adrp	x8, lCPI5_1@PAGE
Lloh9:
    ldr	q5, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh10:
    adrp	x8, lCPI5_2@PAGE
Lloh11:
    ldr	q6, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh12:
    adrp	x8, lCPI5_3@PAGE
Lloh13:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    b	LBB5_11
LBB5_10:                                ; %next.74.i36
                                        ;   in Loop: Header=BB5_11 Depth=1
    add	x21, x21, #1
LBB5_11:                                ; %bb.next.i32
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB5_10
; %bb.12:                               ; %bb.next.i32
                                        ;   in Loop: Header=BB5_11 Depth=1
    cmp	w8, #32
    b.eq	LBB5_10
; %bb.13:                               ; %bb.next.i32
    cmp	w8, #40
    b.ne	LBB5_43
; %bb.14:                               ; %bb.next.i39.preheader
    add	x0, x21, #1
    b	LBB5_16
LBB5_15:                                ; %bb.next.i39.backedge
                                        ;   in Loop: Header=BB5_16 Depth=1
    add	x0, x0, #1
LBB5_16:                                ; %bb.next.i39
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB5_15
; %bb.17:                               ; %bb.next.i39
                                        ;   in Loop: Header=BB5_16 Depth=1
    cmp	w8, #32
    b.eq	LBB5_15
; %bb.18:                               ; %bb.next.i39
    cmp	w8, #41
    b.ne	LBB5_26
; %bb.19:                               ; %bb.close.loopexit116
    mov	x23, #0                         ; =0x0
    mov	x21, x0
LBB5_20:                                ; %bb.close
    add	x8, x21, #1
    b	LBB5_22
LBB5_21:                                ; %bb.next.i73.backedge
                                        ;   in Loop: Header=BB5_22 Depth=1
    add	x8, x8, #1
LBB5_22:                                ; %bb.next.i73
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w9, [x8]
    sub	w10, w9, #9
    cmp	w10, #5
    b.lo	LBB5_21
; %bb.23:                               ; %bb.next.i73
                                        ;   in Loop: Header=BB5_22 Depth=1
    cmp	w9, #32
    b.eq	LBB5_21
; %bb.24:                               ; %bb.next.i73
    cbnz	w9, LBB5_43
; %bb.25:                               ; %next.205
    dup.2d	v0, x23
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    mov	w8, #1                          ; =0x1
    b	LBB5_44
LBB5_26:                                ; %bb.parameter.preheader
    stp	q7, q6, [sp]                    ; 32-byte Folded Spill
    stp	q5, q4, [sp, #32]               ; 32-byte Folded Spill
    mov	x23, #0                         ; =0x0
    add	x24, x19, #24
Lloh14:
    adrp	x25, _signature_types@PAGE
Lloh15:
    add	x25, x25, _signature_types@PAGEOFF
LBB5_27:                                ; %next.154
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_29 Depth 2
                                        ;     Child Loop BB5_35 Depth 2
                                        ;     Child Loop BB5_39 Depth 2
    mov	x1, x20
    bl	_native_signature_word
    cbz	x0, LBB5_43
; %bb.28:                               ; %next.5.i46.preheader
                                        ;   in Loop: Header=BB5_27 Depth=1
    mov	x21, x0
    mov	x22, x25
    mov	w26, #1                         ; =0x1
LBB5_29:                                ; %next.5.i46
                                        ;   Parent Loop BB5_27 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x20
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_31
; %bb.30:                               ; %next.12.i52
                                        ;   in Loop: Header=BB5_29 Depth=2
    ldrb	w8, [x22, #8]!
    add	x26, x26, #1
    cbnz	w8, LBB5_29
    b	LBB5_43
LBB5_31:                                ; %asmx_type.exit58
                                        ;   in Loop: Header=BB5_27 Depth=1
    mov	x8, #0                          ; =0x0
    cbz	x26, LBB5_44
; %bb.32:                               ; %asmx_type.exit58
                                        ;   in Loop: Header=BB5_27 Depth=1
    cmp	x26, #6
    b.eq	LBB5_44
; %bb.33:                               ; %next.170
                                        ;   in Loop: Header=BB5_27 Depth=1
    strb	w26, [x24, x23]
    add	x0, x21, #1
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    b	LBB5_35
LBB5_34:                                ; %next.74.i63
                                        ;   in Loop: Header=BB5_35 Depth=2
    add	x21, x21, #1
    add	x0, x0, #1
LBB5_35:                                ; %bb.next.i59
                                        ;   Parent Loop BB5_27 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w8, [x21]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB5_34
; %bb.36:                               ; %bb.next.i59
                                        ;   in Loop: Header=BB5_35 Depth=2
    cmp	w8, #32
    b.eq	LBB5_34
; %bb.37:                               ; %native_signature_skip.exit65
                                        ;   in Loop: Header=BB5_27 Depth=1
    add	x23, x23, #1
    cmp	w8, #44
    b.eq	LBB5_39
    b	LBB5_42
LBB5_38:                                ; %bb.next.i66.backedge
                                        ;   in Loop: Header=BB5_39 Depth=2
    add	x0, x0, #1
LBB5_39:                                ; %bb.next.i66
                                        ;   Parent Loop BB5_27 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w8, [x0]
    sub	w9, w8, #9
    cmp	w9, #5
    b.lo	LBB5_38
; %bb.40:                               ; %bb.next.i66
                                        ;   in Loop: Header=BB5_39 Depth=2
    cmp	w8, #32
    b.eq	LBB5_38
; %bb.41:                               ; %bb.parameter.loopexit
                                        ;   in Loop: Header=BB5_27 Depth=1
    mov	x8, #0                          ; =0x0
    cmp	x23, #8
    b.ne	LBB5_27
    b	LBB5_44
LBB5_42:                                ; %native_signature_skip.exit65
    cmp	w8, #41
    b.eq	LBB5_20
LBB5_43:                                ; %common.ret.loopexit117
    mov	x8, #0                          ; =0x0
LBB5_44:                                ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_word_contract      ; -- Begin function asmx_native_word_contract
    .p2align	2
_asmx_native_word_contract:             ; @asmx_native_word_contract
; %bb.0:                                ; %entry
    ldr	x8, [x0, #16]
    cbz	x8, LBB6_39
; %bb.1:                                ; %next.216
    cmp	x1, #11
    b.eq	LBB6_17
; %bb.2:                                ; %next.216
    cmp	x1, #16
    b.ne	LBB6_24
; %bb.3:                                ; %bb.sparc_result
    cmp	x8, #6
    b.hi	LBB6_33
; %bb.4:                                ; %next.347
    ldr	x8, [x0]
    cmp	x8, #6
    b.hi	LBB6_33
; %bb.5:                                ; %bb.sparc_parameter.preheader
    cbz	x8, LBB6_39
; %bb.6:                                ; %next.358
    ldrb	w9, [x0, #24]
    cmp	w9, #6
    b.hs	LBB6_33
; %bb.7:                                ; %bb.sparc_parameter
    cmp	x8, #1
    b.eq	LBB6_39
; %bb.8:                                ; %next.358.1
    ldrb	w9, [x0, #25]
    cmp	w9, #5
    b.hi	LBB6_33
; %bb.9:                                ; %bb.sparc_parameter.1
    cmp	x8, #2
    b.eq	LBB6_39
; %bb.10:                               ; %next.358.2
    ldrb	w9, [x0, #26]
    cmp	w9, #5
    b.hi	LBB6_33
; %bb.11:                               ; %bb.sparc_parameter.2
    cmp	x8, #3
    b.eq	LBB6_39
; %bb.12:                               ; %next.358.3
    ldrb	w9, [x0, #27]
    cmp	w9, #5
    b.hi	LBB6_33
; %bb.13:                               ; %bb.sparc_parameter.3
    cmp	x8, #4
    b.eq	LBB6_39
; %bb.14:                               ; %next.358.4
    ldrb	w9, [x0, #28]
    cmp	w9, #5
    b.hi	LBB6_33
; %bb.15:                               ; %bb.sparc_parameter.4
    cmp	x8, #5
    b.eq	LBB6_39
; %bb.16:                               ; %next.358.5
    ldrb	w8, [x0, #29]
    cmp	w8, #6
    cset	w0, lo
    ret
LBB6_17:                                ; %bb.rv32_result
    mov	x9, x0
    mov	x0, #0                          ; =0x0
    cmp	x8, #6
    b.hi	LBB6_38
; %bb.18:                               ; %bb.rv32_result
    mov	w10, #70                        ; =0x46
    lsr	x8, x10, x8
    tbz	w8, #0, LBB6_38
; %bb.19:                               ; %next.276
    ldr	x8, [x9]
    cbz	x8, LBB6_39
; %bb.20:                               ; %next.283.preheader
    mov	x10, x9
    mov	x9, #0                          ; =0x0
    add	x10, x10, #24
    mov	w0, #1                          ; =0x1
LBB6_21:                                ; %next.283
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, #3
    b.hi	LBB6_33
; %bb.22:                               ; %next.292
                                        ;   in Loop: Header=BB6_21 Depth=1
    cmp	w11, #1
    cinc	x9, x9, eq
    add	x9, x9, #1
    cmp	x9, #8
    b.hi	LBB6_33
; %bb.23:                               ; %bb.rv32_parameter
                                        ;   in Loop: Header=BB6_21 Depth=1
    subs	x8, x8, #1
    b.ne	LBB6_21
    b	LBB6_38
LBB6_24:                                ; %next.224
    and	x9, x1, #0xfffffffffffffffe
    cmp	x9, #14
    b.ne	LBB6_31
; %bb.25:                               ; %bb.o32_result
    and	x8, x8, #0xfffffffffffffffb
    cmp	x8, #2
    b.ne	LBB6_33
; %bb.26:                               ; %next.314
    ldr	x8, [x0]
    cmp	x8, #4
    b.hi	LBB6_33
; %bb.27:                               ; %bb.o32_parameter.preheader
    cbz	x8, LBB6_39
; %bb.28:                               ; %next.325
    ldrb	w9, [x0, #24]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	LBB6_33
; %bb.29:                               ; %bb.o32_parameter
    cmp	x8, #1
    b.ne	LBB6_40
; %bb.30:
    mov	w0, #1                          ; =0x1
    ret
LBB6_31:                                ; %next.230
    cmp	x1, #3
    b.hi	LBB6_33
; %bb.32:                               ; %next.234
    mov	w9, #6                          ; =0x6
    mov	w10, #12                        ; =0xc
    cmp	x1, #2
    csel	x9, x10, x9, eq
    mov	w10, #18                        ; =0x12
    cmp	x1, #1
    csel	x9, x10, x9, eq
    cmp	x8, x9
    b.ls	LBB6_34
LBB6_33:
    mov	x0, #0                          ; =0x0
    ret
LBB6_34:                                ; %next.248
    ldr	x8, [x0]
    cbz	x8, LBB6_39
; %bb.35:                               ; %next.255.preheader
    add	x10, x0, #24
    mov	w0, #1                          ; =0x1
LBB6_36:                                ; %next.255
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.hi	LBB6_33
; %bb.37:                               ; %bb.parameter
                                        ;   in Loop: Header=BB6_36 Depth=1
    subs	x8, x8, #1
    b.ne	LBB6_36
LBB6_38:                                ; %common.ret
    ret
LBB6_39:
    mov	w0, #1                          ; =0x1
    ret
LBB6_40:                                ; %next.325.1
    ldrb	w9, [x0, #25]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	LBB6_33
; %bb.41:                               ; %bb.o32_parameter.1
    cmp	x8, #2
    b.ne	LBB6_43
; %bb.42:
    mov	w0, #1                          ; =0x1
    ret
LBB6_43:                                ; %next.325.2
    ldrb	w9, [x0, #26]
    and	w9, w9, #0xfe
    cmp	w9, #2
    b.ne	LBB6_33
; %bb.44:                               ; %bb.o32_parameter.2
    cmp	x8, #3
    b.ne	LBB6_46
; %bb.45:
    mov	w0, #1                          ; =0x1
    ret
LBB6_46:                                ; %next.325.3
    ldrb	w8, [x0, #27]
    and	w8, w8, #0xfe
    cmp	w8, #2
    cset	w0, eq
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_native_extern_line
lCPI7_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI7_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI7_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI7_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_extern_line
    .p2align	2
_asmx_native_extern_line:               ; @asmx_native_extern_line
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #144
    stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 144
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    mov	x20, x2
    mov	x19, x1
Lloh16:
    adrp	x1, _native_extern_open@PAGE
Lloh17:
    add	x1, x1, _native_extern_open@PAGEOFF
    add	x3, x2, #40
    mov	x2, x19
    bl	_asmx_render
    ldr	x24, [x20]
    ldr	x23, [x20, #16]
Lloh18:
    adrp	x22, _signature_types@PAGE
Lloh19:
    add	x22, x22, _signature_types@PAGEOFF
    cbz	x24, LBB7_5
; %bb.1:                                ; %bb.type.peel
    cbz	x23, LBB7_3
; %bb.2:                                ; %next.409.peel
    ldrb	w8, [x20, #24]
    lsl	x8, x8, #3
    sub	x8, x8, #8
    b	LBB7_4
LBB7_3:
    mov	x8, #0                          ; =0x0
LBB7_4:                                 ; %bb.render.peel
    movi.2d	v0, #0000000000000000
    str	d0, [x19]
Lloh20:
    adrp	x1, _native_extern_parameter@PAGE
Lloh21:
    add	x1, x1, _native_extern_parameter@PAGEOFF
    add	x3, x8, x22
    mov	x2, x19
    bl	_asmx_render
    cmp	x24, #1
    b.ne	LBB7_6
LBB7_5:                                 ; %bb.finish
    subs	x8, x23, #1
    csel	x8, xzr, x8, lo
    add	x3, x22, x8, lsl #3
Lloh22:
    adrp	x1, _native_extern_end@PAGE
Lloh23:
    add	x1, x1, _native_extern_end@PAGEOFF
    mov	x2, x19
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #144
    b	_asmx_render
LBB7_6:                                 ; %bb.type.preheader
    add	x25, x20, #25
    mov	w26, #1                         ; =0x1
Lloh24:
    adrp	x8, lCPI7_0@PAGE
Lloh25:
    ldr	q0, [x8, lCPI7_0@PAGEOFF]
    str	q0, [sp, #48]                   ; 16-byte Spill
Lloh26:
    adrp	x8, lCPI7_1@PAGE
Lloh27:
    ldr	q0, [x8, lCPI7_1@PAGEOFF]
    str	q0, [sp, #32]                   ; 16-byte Spill
Lloh28:
    adrp	x20, _native_extern_comma@PAGE
Lloh29:
    add	x20, x20, _native_extern_comma@PAGEOFF
Lloh30:
    adrp	x8, lCPI7_2@PAGE
Lloh31:
    ldr	q0, [x8, lCPI7_2@PAGEOFF]
    str	q0, [sp, #16]                   ; 16-byte Spill
Lloh32:
    adrp	x8, lCPI7_3@PAGE
Lloh33:
    ldr	q0, [x8, lCPI7_3@PAGEOFF]
    str	q0, [sp]                        ; 16-byte Spill
Lloh34:
    adrp	x21, _native_extern_parameter@PAGE
Lloh35:
    add	x21, x21, _native_extern_parameter@PAGEOFF
    b	LBB7_9
LBB7_7:                                 ; %next.409
                                        ;   in Loop: Header=BB7_9 Depth=1
    ldrb	w8, [x25]
    lsl	x8, x8, #3
    sub	x8, x8, #8
LBB7_8:                                 ; %bb.render
                                        ;   in Loop: Header=BB7_9 Depth=1
    dup.2d	v0, x26
    ldp	q2, q1, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    add	x3, x8, x22
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    add	x26, x26, #1
    add	x25, x25, #1
    cmp	x24, x26
    b.eq	LBB7_5
LBB7_9:                                 ; %bb.type
                                        ; =>This Inner Loop Header: Depth=1
    mov	x1, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbnz	x23, LBB7_7
; %bb.10:                               ;   in Loop: Header=BB7_9 Depth=1
    mov	x8, #0                          ; =0x0
    b	LBB7_8
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh30
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_signature
lCPI8_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI8_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI8_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI8_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_signature
    .p2align	2
_asmx_signature:                        ; @asmx_signature
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #4
    b.hs	LBB8_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB8_2:                                 ; %next.467
    sub	sp, sp, #176
    stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 176
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    .cfi_offset w25, -72
    .cfi_offset w26, -80
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x19, x1
    mov	x22, x2
    mov	x25, x0
    ldr	x20, [x0, #8]
    ldrb	w0, [x20]
    bl	_asmx_character_classes
    tbz	w0, #1, LBB8_40
; %bb.3:                                ; %bb.scan.i.preheader
    lsl	x24, x19, #3
    add	x19, x20, #1
LBB8_4:                                 ; %bb.scan.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w0, [x19], #1
    cbz	x0, LBB8_6
; %bb.5:                                ; %next.51.i
                                        ;   in Loop: Header=BB8_4 Depth=1
    bl	_asmx_character_classes
    tst	x0, #0x3
    b.ne	LBB8_4
    b	LBB8_40
LBB8_6:                                 ; %next.476
    dup.2d	v0, x20
Lloh36:
    adrp	x8, lCPI8_0@PAGE
Lloh37:
    ldr	q4, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh38:
    adrp	x8, lCPI8_1@PAGE
Lloh39:
    ldr	q5, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh40:
    adrp	x8, lCPI8_2@PAGE
Lloh41:
    ldr	q6, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh42:
    adrp	x8, lCPI8_3@PAGE
Lloh43:
    ldr	q7, [x8, lCPI8_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #16]
    mov	x26, x25
    ldr	x10, [x26, #16]!
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	LBB8_40
; %bb.7:                                ; %next.487
    mov	x9, x22
    mov	x8, x25
    ldr	x10, [x25, #24]
    ldrb	w10, [x10]
    cmp	w10, #41
    b.ne	LBB8_12
; %bb.8:
    mov	x23, #0                         ; =0x0
    mov	w20, #24                        ; =0x18
LBB8_9:                                 ; %bb.result_type
    add	x10, x20, #8
    cmp	x10, x24
    b.ne	LBB8_34
; %bb.10:
    mov	w21, #1                         ; =0x1
LBB8_11:                                ; %bb.valid
    dup.2d	v0, x23
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    dup.2d	v1, x21
    xtn.8b	v0, v0
    ushl.2d	v2, v1, v4
    ushl.2d	v3, v1, v5
    ushl.2d	v4, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v3, v2
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x9]
    mov	w0, #1                          ; =0x1
    b	LBB8_41
LBB8_12:                                ; %bb.parameter.preheader
    cmp	x24, #25
    b.lo	LBB8_40
; %bb.13:                               ; %next.501.lr.ph
    stp	q7, q6, [sp, #16]               ; 32-byte Folded Spill
    stp	q5, q4, [sp, #48]               ; 32-byte Folded Spill
    mov	x23, #0                         ; =0x0
    add	x10, x9, #24
    add	x8, x9, #32
    stp	x8, x10, [sp]                   ; 16-byte Folded Spill
    mov	w27, #24                        ; =0x18
LBB8_14:                                ; %next.501
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_16 Depth 2
                                        ;     Child Loop BB8_19 Depth 2
                                        ;     Child Loop BB8_25 Depth 2
    ldr	x19, [x27, x25]
    ldrb	w0, [x19]
    bl	_asmx_character_classes
    tbz	w0, #1, LBB8_40
; %bb.15:                               ; %bb.scan.i97.preheader
                                        ;   in Loop: Header=BB8_14 Depth=1
    add	x20, x19, #1
LBB8_16:                                ; %bb.scan.i97
                                        ;   Parent Loop BB8_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w0, [x20], #1
    cbz	x0, LBB8_18
; %bb.17:                               ; %next.51.i103
                                        ;   in Loop: Header=BB8_16 Depth=2
    bl	_asmx_character_classes
    mov	x8, x0
    mov	x0, #0                          ; =0x0
    tst	x8, #0x3
    b.ne	LBB8_16
    b	LBB8_41
LBB8_18:                                ; %bb.duplicate.preheader
                                        ;   in Loop: Header=BB8_14 Depth=1
    mov	x20, x23
    add	x21, x22, #24
    cbz	x23, LBB8_21
LBB8_19:                                ; %next.514
                                        ;   Parent Loop BB8_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x1, [x21], #16
    mov	x0, x19
    bl	_asmx_streq
    cbnz	x0, LBB8_40
; %bb.20:                               ; %bb.duplicate
                                        ;   in Loop: Header=BB8_19 Depth=2
    subs	x20, x20, #1
    b.ne	LBB8_19
LBB8_21:                                ; %bb.parameter_type
                                        ;   in Loop: Header=BB8_14 Depth=1
    add	x20, x27, #8
    cmp	x20, x24
    ldp	q5, q4, [sp, #48]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #16]               ; 32-byte Folded Reload
    b.hs	LBB8_40
; %bb.22:                               ; %next.537
                                        ;   in Loop: Header=BB8_14 Depth=1
    mov	x8, x25
    ldr	x9, [x20, x25]
    ldrb	w9, [x9]
    cmp	w9, #58
    b.ne	LBB8_27
; %bb.23:                               ; %next.546
                                        ;   in Loop: Header=BB8_14 Depth=1
    add	x9, x27, #16
    cmp	x9, x24
    b.hs	LBB8_40
; %bb.24:                               ; %next.553
                                        ;   in Loop: Header=BB8_14 Depth=1
    ldr	x20, [x9, x8]
Lloh44:
    adrp	x21, _signature_types@PAGE
Lloh45:
    add	x21, x21, _signature_types@PAGEOFF
    mov	w28, #1                         ; =0x1
LBB8_25:                                ; %next.5.i
                                        ;   Parent Loop BB8_14 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB8_28
; %bb.26:                               ; %next.12.i
                                        ;   in Loop: Header=BB8_25 Depth=2
    ldrb	w8, [x21, #8]!
    add	x28, x28, #1
    cbnz	w8, LBB8_25
    b	LBB8_41
LBB8_27:                                ;   in Loop: Header=BB8_14 Depth=1
    mov	w28, #1                         ; =0x1
    b	LBB8_32
LBB8_28:                                ; %asmx_type.exit
                                        ;   in Loop: Header=BB8_14 Depth=1
    mov	x0, #0                          ; =0x0
    cbz	x28, LBB8_41
; %bb.29:                               ; %asmx_type.exit
                                        ;   in Loop: Header=BB8_14 Depth=1
    cmp	x28, #6
    b.eq	LBB8_41
; %bb.30:                               ; %next.565
                                        ;   in Loop: Header=BB8_14 Depth=1
    add	x20, x27, #24
    cmp	x20, x24
    b.hs	LBB8_40
; %bb.31:                               ; %next.572
                                        ;   in Loop: Header=BB8_14 Depth=1
    mov	x8, x25
    ldr	x9, [x20, x25]
    ldrb	w9, [x9]
    ldp	q5, q4, [sp, #48]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #16]               ; 32-byte Folded Reload
LBB8_32:                                ; %bb.append
                                        ;   in Loop: Header=BB8_14 Depth=1
    lsl	x10, x23, #4
    dup.2d	v0, x19
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    ldr	x11, [sp, #8]                   ; 8-byte Reload
    str	d0, [x11, x10]
    dup.2d	v0, x28
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    ldr	x11, [sp]                       ; 8-byte Reload
    str	d0, [x11, x10]
    add	x23, x23, #1
    cmp	w9, #44
    b.ne	LBB8_42
; %bb.33:                               ; %next.601
                                        ;   in Loop: Header=BB8_14 Depth=1
    mov	x0, #0                          ; =0x0
    add	x27, x20, #8
    cmp	x27, x24
    b.lo	LBB8_14
    b	LBB8_41
LBB8_34:                                ; %next.610
    add	x9, x20, #24
    cmp	x9, x24
    b.ne	LBB8_40
; %bb.35:                               ; %next.617
    stp	q7, q6, [sp, #16]               ; 32-byte Folded Spill
    stp	q5, q4, [sp, #48]               ; 32-byte Folded Spill
    ldr	x0, [x10, x8]
Lloh46:
    adrp	x1, _signature_arrow@PAGE
Lloh47:
    add	x1, x1, _signature_arrow@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB8_41
; %bb.36:                               ; %next.628
    ldr	x19, [x26, x20]
Lloh48:
    adrp	x20, _signature_types@PAGE
Lloh49:
    add	x20, x20, _signature_types@PAGEOFF
    mov	w21, #1                         ; =0x1
LBB8_37:                                ; %next.5.i111
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB8_39
; %bb.38:                               ; %next.12.i117
                                        ;   in Loop: Header=BB8_37 Depth=1
    ldrb	w8, [x20, #8]!
    add	x21, x21, #1
    cbnz	w8, LBB8_37
    b	LBB8_41
LBB8_39:                                ; %asmx_type.exit123
    mov	x9, x22
    ldp	q5, q4, [sp, #48]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp, #16]               ; 32-byte Folded Reload
    cbnz	x21, LBB8_11
LBB8_40:
    mov	x0, #0                          ; =0x0
LBB8_41:
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB8_42:                                ; %bb.append
    cmp	w9, #41
    b.ne	LBB8_40
; %bb.43:                               ; %bb.result_type.loopexit
    mov	x9, x22
    b	LBB8_9
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh48, Lloh49
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_signature_types                ; @signature_types
_signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"

    .globl	_signature_arrow                ; @signature_arrow
_signature_arrow:
    .asciz	"->"

    .globl	_native_extern_open             ; @native_extern_open
_native_extern_open:
    .asciz	".extern #s("

    .globl	_native_extern_comma            ; @native_extern_comma
_native_extern_comma:
    .asciz	", "

    .globl	_native_extern_parameter        ; @native_extern_parameter
_native_extern_parameter:
    .asciz	"arg#0:#s"

    .globl	_native_extern_end              ; @native_extern_end
_native_extern_end:
    .asciz	") -> #s\n"

.subsections_via_symbols
