    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function n64_convert_word
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_n64_convert_word
    .p2align	2
_n64_convert_word:                      ; @n64_convert_word
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x2
    mov	x2, x1
Lloh0:
    adrp	x1, _n64_plain_word@PAGE
Lloh1:
    add	x1, x1, _n64_plain_word@PAGEOFF
    cbz	x4, LBB0_10
; %bb.1:                                ; %next.6
    cmp	x3, #8
    b.gt	LBB0_5
; %bb.2:                                ; %next.6
    cmp	x3, #7
    b.eq	LBB0_8
; %bb.3:                                ; %next.6
    cmp	x3, #8
    b.ne	LBB0_10
; %bb.4:                                ; %bb.halves
Lloh2:
    adrp	x9, _n64_reverse_halves@PAGE
Lloh3:
    add	x9, x9, _n64_reverse_halves@PAGEOFF
Lloh4:
    adrp	x10, _n64_half@PAGE
Lloh5:
    add	x10, x10, _n64_half@PAGEOFF
    b	LBB0_9
LBB0_5:                                 ; %next.6
    cmp	x3, #9
    b.eq	LBB0_7
; %bb.6:                                ; %next.6
    cmp	x3, #11
    b.ne	LBB0_10
LBB0_7:                                 ; %bb.words
Lloh6:
    adrp	x9, _n64_reverse_words@PAGE
Lloh7:
    add	x9, x9, _n64_reverse_words@PAGEOFF
Lloh8:
    adrp	x10, _n64_word@PAGE
Lloh9:
    add	x10, x10, _n64_word@PAGEOFF
    b	LBB0_9
LBB0_8:
Lloh10:
    adrp	x9, _n64_reverse_bytes@PAGE
Lloh11:
    add	x9, x9, _n64_reverse_bytes@PAGEOFF
Lloh12:
    adrp	x10, _n64_byte@PAGE
Lloh13:
    add	x10, x10, _n64_byte@PAGEOFF
LBB0_9:                                 ; %bb.reversed
    dup.2d	v0, x10
Lloh14:
    adrp	x10, lCPI0_0@PAGE
Lloh15:
    ldr	q1, [x10, lCPI0_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh16:
    adrp	x10, lCPI0_1@PAGE
Lloh17:
    ldr	q3, [x10, lCPI0_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh18:
    adrp	x10, lCPI0_2@PAGE
Lloh19:
    ldr	q5, [x10, lCPI0_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh20:
    adrp	x10, lCPI0_3@PAGE
Lloh21:
    ldr	q7, [x10, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x9
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x2, #16]
Lloh22:
    adrp	x1, _n64_reverse_word@PAGE
Lloh23:
    add	x1, x1, _n64_reverse_word@PAGEOFF
LBB0_10:                                ; %common.ret
    mov	x3, x8
    b	_asmx_render
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_receive_n64_vector
lCPI1_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI1_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI1_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI1_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_receive_n64_vector
    .p2align	2
_asmx_receive_n64_vector:               ; @asmx_receive_n64_vector
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #192
    stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
    stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
    stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
    stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 192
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    mov	x19, x7
    mov	x20, x6
    mov	x21, x5
    mov	x26, x4
    mov	x27, x3
    mov	x25, x2
    mov	x22, x1
    mov	x24, x0
    mov	x0, x1
    bl	_asmx_is_identifier
    cbz	x0, LBB1_32
; %bb.1:                                ; %next.57
    ldr	x8, [sp, #192]
    str	x8, [sp, #72]                   ; 8-byte Spill
    ldrb	w20, [x20, #1]
    ldr	x28, [x21, #8]
    add	x23, x19, #2, lsl #12           ; =8192
    mov	w9, #12320                      ; =0x3020
    dup.2d	v0, x27
Lloh24:
    adrp	x8, lCPI1_0@PAGE
Lloh25:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    str	q1, [sp, #48]                   ; 16-byte Spill
    ushl.2d	v1, v0, v1
Lloh26:
    adrp	x8, lCPI1_1@PAGE
Lloh27:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    str	q2, [sp, #32]                   ; 16-byte Spill
    ushl.2d	v2, v0, v2
Lloh28:
    adrp	x8, lCPI1_2@PAGE
Lloh29:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    str	q3, [sp, #16]                   ; 16-byte Spill
    ushl.2d	v3, v0, v3
Lloh30:
    adrp	x8, lCPI1_3@PAGE
Lloh31:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    str	q4, [sp]                        ; 16-byte Spill
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    str	d8, [x19, #8192]
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #8200]
    cbz	x26, LBB1_3
; %bb.2:                                ; %bb.parameter
Lloh32:
    adrp	x1, _n64_named_operand@PAGE
Lloh33:
    add	x1, x1, _n64_named_operand@PAGEOFF
    add	x0, x19, x9
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x25
    bl	_asmx_render
    mov	x0, x19
    b	LBB1_4
LBB1_3:                                 ; %next.76
Lloh34:
    adrp	x1, _n64_extract_word@PAGE
Lloh35:
    add	x1, x1, _n64_extract_word@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x25
    mov	w23, #12320                     ; =0x3020
    bl	_asmx_render
    mov	x27, x0
Lloh36:
    adrp	x1, _n64_raw_operand@PAGE
Lloh37:
    add	x1, x1, _n64_raw_operand@PAGEOFF
    add	x0, x19, x23
    add	x23, x19, #2, lsl #12           ; =8192
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x27
LBB1_4:                                 ; %bb.convert
    mov	w10, #12320                     ; =0x3020
Lloh38:
    adrp	x1, _n64_plain_word@PAGE
Lloh39:
    add	x1, x1, _n64_plain_word@PAGEOFF
    cbz	w20, LBB1_14
; %bb.5:                                ; %next.6.i
    cmp	x24, #8
    b.gt	LBB1_9
; %bb.6:                                ; %next.6.i
    cmp	x24, #7
    b.eq	LBB1_12
; %bb.7:                                ; %next.6.i
    cmp	x24, #8
    b.ne	LBB1_14
; %bb.8:                                ; %bb.halves.i
Lloh40:
    adrp	x8, _n64_reverse_halves@PAGE
Lloh41:
    add	x8, x8, _n64_reverse_halves@PAGEOFF
Lloh42:
    adrp	x9, _n64_half@PAGE
Lloh43:
    add	x9, x9, _n64_half@PAGEOFF
    b	LBB1_13
LBB1_9:                                 ; %next.6.i
    cmp	x24, #9
    b.eq	LBB1_11
; %bb.10:                               ; %next.6.i
    cmp	x24, #11
    b.ne	LBB1_14
LBB1_11:                                ; %bb.words.i
Lloh44:
    adrp	x8, _n64_reverse_words@PAGE
Lloh45:
    add	x8, x8, _n64_reverse_words@PAGEOFF
Lloh46:
    adrp	x9, _n64_word@PAGE
Lloh47:
    add	x9, x9, _n64_word@PAGEOFF
    b	LBB1_13
LBB1_12:
Lloh48:
    adrp	x8, _n64_reverse_bytes@PAGE
Lloh49:
    add	x8, x8, _n64_reverse_bytes@PAGEOFF
Lloh50:
    adrp	x9, _n64_byte@PAGE
Lloh51:
    add	x9, x9, _n64_byte@PAGEOFF
LBB1_13:                                ; %bb.reversed.i
    dup.2d	v0, x9
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x8
    str	d0, [x19, #8208]
    ushl.2d	v0, v1, v4
    ushl.2d	v2, v1, v5
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh52:
    adrp	x1, _n64_reverse_word@PAGE
Lloh53:
    add	x1, x1, _n64_reverse_word@PAGEOFF
LBB1_14:                                ; %n64_convert_word.exit
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x10
    bl	_asmx_render
    mov	x27, x0
    movi.2d	v0, #0000000000000000
    str	d0, [x23]
Lloh54:
    adrp	x1, _n64_symbol_slot@PAGE
Lloh55:
    add	x1, x1, _n64_symbol_slot@PAGEOFF
    mov	w23, #8224                      ; =0x2020
    add	x0, x19, x23
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x22
    bl	_asmx_render
    add	x0, x19, x23
    mov	x1, x21
    ldr	x2, [sp, #72]                   ; 8-byte Reload
    bl	_asmx_write_register
    cbz	x0, LBB1_32
; %bb.15:                               ; %next.138
    str	d8, [x19, #8192]
Lloh56:
    adrp	x1, _n64_store_word@PAGE
Lloh57:
    add	x1, x1, _n64_store_word@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x23
    mov	x0, x27
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x28
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB1_32
; %bb.16:                               ; %bb.word.1
    str	d8, [x19, #8192]
    mov	w8, #1                          ; =0x1
    str	x8, [x19, #8200]
    cbz	x26, LBB1_18
; %bb.17:                               ; %bb.parameter.1
Lloh58:
    adrp	x1, _n64_named_operand@PAGE
Lloh59:
    add	x1, x1, _n64_named_operand@PAGEOFF
    mov	w8, #12320                      ; =0x3020
    add	x0, x19, x8
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x25
    bl	_asmx_render
    mov	x0, x19
    b	LBB1_19
LBB1_18:                                ; %next.76.1
Lloh60:
    adrp	x1, _n64_extract_word@PAGE
Lloh61:
    add	x1, x1, _n64_extract_word@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, x25
    bl	_asmx_render
    mov	x25, x0
Lloh62:
    adrp	x1, _n64_raw_operand@PAGE
Lloh63:
    add	x1, x1, _n64_raw_operand@PAGEOFF
    mov	w8, #12320                      ; =0x3020
    add	x0, x19, x8
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x25
LBB1_19:                                ; %bb.convert.1
    add	x23, x19, #2, lsl #12           ; =8192
    mov	w10, #12320                     ; =0x3020
Lloh64:
    adrp	x1, _n64_plain_word@PAGE
Lloh65:
    add	x1, x1, _n64_plain_word@PAGEOFF
    cbz	w20, LBB1_24
; %bb.20:                               ; %next.6.i.1
    cmp	x24, #8
    b.gt	LBB1_25
; %bb.21:                               ; %next.6.i.1
    cmp	x24, #7
    mov	w20, #8224                      ; =0x2020
    b.eq	LBB1_28
; %bb.22:                               ; %next.6.i.1
    cmp	x24, #8
    b.ne	LBB1_30
; %bb.23:                               ; %bb.halves.i.1
Lloh66:
    adrp	x8, _n64_reverse_halves@PAGE
Lloh67:
    add	x8, x8, _n64_reverse_halves@PAGEOFF
Lloh68:
    adrp	x9, _n64_half@PAGE
Lloh69:
    add	x9, x9, _n64_half@PAGEOFF
    b	LBB1_29
LBB1_24:
    mov	w20, #8224                      ; =0x2020
    b	LBB1_30
LBB1_25:                                ; %next.6.i.1
    cmp	x24, #11
    mov	w20, #8224                      ; =0x2020
    b.eq	LBB1_27
; %bb.26:                               ; %next.6.i.1
    cmp	x24, #9
    b.ne	LBB1_30
LBB1_27:                                ; %bb.words.i.1
Lloh70:
    adrp	x8, _n64_reverse_words@PAGE
Lloh71:
    add	x8, x8, _n64_reverse_words@PAGEOFF
Lloh72:
    adrp	x9, _n64_word@PAGE
Lloh73:
    add	x9, x9, _n64_word@PAGEOFF
    b	LBB1_29
LBB1_28:
Lloh74:
    adrp	x8, _n64_reverse_bytes@PAGE
Lloh75:
    add	x8, x8, _n64_reverse_bytes@PAGEOFF
Lloh76:
    adrp	x9, _n64_byte@PAGE
Lloh77:
    add	x9, x9, _n64_byte@PAGEOFF
LBB1_29:                                ; %bb.reversed.i.1
    dup.2d	v0, x9
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x8
    str	d0, [x19, #8208]
    ushl.2d	v0, v1, v4
    ushl.2d	v2, v1, v5
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh78:
    adrp	x1, _n64_reverse_word@PAGE
Lloh79:
    add	x1, x1, _n64_reverse_word@PAGEOFF
LBB1_30:                                ; %n64_convert_word.exit.1
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x10
    bl	_asmx_render
    mov	x24, x0
    mov	w8, #1                          ; =0x1
    str	x8, [x23]
Lloh80:
    adrp	x1, _n64_symbol_slot@PAGE
Lloh81:
    add	x1, x1, _n64_symbol_slot@PAGEOFF
    add	x0, x19, x20
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x22
    bl	_asmx_render
    add	x0, x19, x20
    mov	x1, x21
    ldr	x2, [sp, #72]                   ; 8-byte Reload
    bl	_asmx_write_register
    cbz	x0, LBB1_32
; %bb.31:                               ; %next.138.1
    str	d8, [x19, #8192]
Lloh82:
    adrp	x1, _n64_store_word@PAGE
Lloh83:
    add	x1, x1, _n64_store_word@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x20
    mov	x0, x24
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x28
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB1_33
LBB1_32:
    mov	w0, #1                          ; =0x1
LBB1_33:                                ; %common.ret
                                        ; kill: def $w0 killed $w0 killed $x0
    ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
    add	sp, sp, #192
    ret
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_send_n64_vector
lCPI2_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI2_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI2_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI2_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_send_n64_vector
    .p2align	2
_asmx_send_n64_vector:                  ; @asmx_send_n64_vector
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #176
    stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    mov	x22, x6
    mov	x19, x5
    mov	x20, x4
    mov	x23, x3
    mov	x25, x2
    mov	x24, x1
    mov	x21, x0
    mov	x0, x1
    bl	_asmx_is_identifier
    cbz	x0, LBB2_2
; %bb.1:                                ; %next.180
    ldrb	w27, [x20, #1]
    ldr	x20, [x23, #8]
    mov	w28, #8224                      ; =0x2020
    mov	w26, #12320                     ; =0x3020
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #8192]
Lloh84:
    adrp	x1, _n64_symbol_slot@PAGE
Lloh85:
    add	x1, x1, _n64_symbol_slot@PAGEOFF
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x24
    bl	_asmx_render
    add	x0, x19, x28
    add	x1, x19, x26
    mov	x2, x23
    mov	x3, x22
    bl	_asmx_read_operand
    cbz	w0, LBB2_4
LBB2_2:
    mov	w0, #1                          ; =0x1
LBB2_3:                                 ; %common.ret
                                        ; kill: def $w0 killed $w0 killed $x0
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB2_4:                                 ; %next.214
    dup.2d	v0, x25
Lloh86:
    adrp	x8, lCPI2_0@PAGE
Lloh87:
    ldr	q4, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh88:
    adrp	x8, lCPI2_1@PAGE
Lloh89:
    ldr	q5, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh90:
    adrp	x8, lCPI2_2@PAGE
Lloh91:
    ldr	q6, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh92:
    adrp	x8, lCPI2_3@PAGE
Lloh93:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v8, v0
    str	d8, [x19, #8192]
    movi.2d	v0, #0000000000000000
    str	d0, [x19, #8200]
Lloh94:
    adrp	x1, _n64_plain_word@PAGE
Lloh95:
    add	x1, x1, _n64_plain_word@PAGEOFF
    cbz	w27, LBB2_9
; %bb.5:                                ; %next.6.i
    cmp	x21, #8
    add	x25, x19, #2, lsl #12           ; =8192
    b.gt	LBB2_10
; %bb.6:                                ; %next.6.i
    cmp	x21, #7
    b.eq	LBB2_13
; %bb.7:                                ; %next.6.i
    cmp	x21, #8
    b.ne	LBB2_15
; %bb.8:                                ; %bb.halves.i
Lloh96:
    adrp	x8, _n64_reverse_halves@PAGE
Lloh97:
    add	x8, x8, _n64_reverse_halves@PAGEOFF
Lloh98:
    adrp	x9, _n64_half@PAGE
Lloh99:
    add	x9, x9, _n64_half@PAGEOFF
    b	LBB2_14
LBB2_9:
    add	x25, x19, #2, lsl #12           ; =8192
    b	LBB2_15
LBB2_10:                                ; %next.6.i
    cmp	x21, #9
    b.eq	LBB2_12
; %bb.11:                               ; %next.6.i
    cmp	x21, #11
    b.ne	LBB2_15
LBB2_12:                                ; %bb.words.i
Lloh100:
    adrp	x8, _n64_reverse_words@PAGE
Lloh101:
    add	x8, x8, _n64_reverse_words@PAGEOFF
Lloh102:
    adrp	x9, _n64_word@PAGE
Lloh103:
    add	x9, x9, _n64_word@PAGEOFF
    b	LBB2_14
LBB2_13:
Lloh104:
    adrp	x8, _n64_reverse_bytes@PAGE
Lloh105:
    add	x8, x8, _n64_reverse_bytes@PAGEOFF
Lloh106:
    adrp	x9, _n64_byte@PAGE
Lloh107:
    add	x9, x9, _n64_byte@PAGEOFF
LBB2_14:                                ; %bb.reversed.i
    dup.2d	v0, x9
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x8
    str	d0, [x19, #8208]
    ushl.2d	v0, v1, v4
    ushl.2d	v2, v1, v5
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh108:
    adrp	x1, _n64_reverse_word@PAGE
Lloh109:
    add	x1, x1, _n64_reverse_word@PAGEOFF
LBB2_15:                                ; %n64_convert_word.exit
    stp	q7, q6, [sp]                    ; 32-byte Folded Spill
    stp	q5, q4, [sp, #32]               ; 32-byte Folded Spill
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x26
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_2
; %bb.16:                               ; %next.240
    mov	w8, #1                          ; =0x1
    str	x8, [x25]
Lloh110:
    adrp	x1, _n64_symbol_slot@PAGE
Lloh111:
    add	x1, x1, _n64_symbol_slot@PAGEOFF
    add	x0, x19, x28
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x24
    bl	_asmx_render
    add	x0, x19, x28
    add	x1, x19, x26
    mov	x2, x23
    mov	x3, x22
    bl	_asmx_read_operand
    mov	x8, x0
    mov	w0, #1                          ; =0x1
    cbnz	w8, LBB2_3
; %bb.17:                               ; %next.214.1
    str	d8, [x19, #8192]
    mov	w8, #1                          ; =0x1
    str	x8, [x19, #8200]
Lloh112:
    adrp	x1, _n64_plain_word@PAGE
Lloh113:
    add	x1, x1, _n64_plain_word@PAGEOFF
    cbz	w27, LBB2_27
; %bb.18:                               ; %next.6.i.1
    cmp	x21, #8
    b.gt	LBB2_22
; %bb.19:                               ; %next.6.i.1
    cmp	x21, #7
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    b.eq	LBB2_25
; %bb.20:                               ; %next.6.i.1
    cmp	x21, #8
    b.ne	LBB2_27
; %bb.21:                               ; %bb.halves.i.1
Lloh114:
    adrp	x8, _n64_reverse_halves@PAGE
Lloh115:
    add	x8, x8, _n64_reverse_halves@PAGEOFF
Lloh116:
    adrp	x9, _n64_half@PAGE
Lloh117:
    add	x9, x9, _n64_half@PAGEOFF
    b	LBB2_26
LBB2_22:                                ; %next.6.i.1
    cmp	x21, #11
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    b.eq	LBB2_24
; %bb.23:                               ; %next.6.i.1
    cmp	x21, #9
    b.ne	LBB2_27
LBB2_24:                                ; %bb.words.i.1
Lloh118:
    adrp	x8, _n64_reverse_words@PAGE
Lloh119:
    add	x8, x8, _n64_reverse_words@PAGEOFF
Lloh120:
    adrp	x9, _n64_word@PAGE
Lloh121:
    add	x9, x9, _n64_word@PAGEOFF
    b	LBB2_26
LBB2_25:
Lloh122:
    adrp	x8, _n64_reverse_bytes@PAGE
Lloh123:
    add	x8, x8, _n64_reverse_bytes@PAGEOFF
Lloh124:
    adrp	x9, _n64_byte@PAGE
Lloh125:
    add	x9, x9, _n64_byte@PAGEOFF
LBB2_26:                                ; %bb.reversed.i.1
    dup.2d	v0, x9
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x8
    str	d0, [x19, #8208]
    ushl.2d	v0, v1, v4
    ushl.2d	v2, v1, v5
    ushl.2d	v3, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v2, v0
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    str	d0, [x19, #8216]
Lloh126:
    adrp	x1, _n64_reverse_word@PAGE
Lloh127:
    add	x1, x1, _n64_reverse_word@PAGEOFF
LBB2_27:                                ; %n64_convert_word.exit.1
    add	x2, x19, #2, lsl #12            ; =8192
    add	x3, x19, x26
    mov	x0, x19
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    b.eq	LBB2_2
; %bb.28:                               ; %next.240.1
Lloh128:
    adrp	x1, _n64_pack_words@PAGE
Lloh129:
    add	x1, x1, _n64_pack_words@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    b	LBB2_3
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpLdr	Lloh92, Lloh93
    .loh AdrpAdrp	Lloh90, Lloh92
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdrp	Lloh88, Lloh90
    .loh AdrpLdr	Lloh88, Lloh89
    .loh AdrpAdrp	Lloh86, Lloh88
    .loh AdrpLdr	Lloh86, Lloh87
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh128, Lloh129
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_n64_parameter
lCPI3_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI3_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI3_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI3_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_n64_parameter
    .p2align	2
_asmx_n64_parameter:                    ; @asmx_n64_parameter
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    .cfi_offset w21, -40
    .cfi_offset w22, -48
    .cfi_offset w23, -56
    .cfi_offset w24, -64
    mov	x19, x4
    mov	x21, x3
    mov	x23, x2
    mov	x22, x1
    mov	x20, x0
    add	x24, x4, #2, lsl #12            ; =8192
    cbz	x2, LBB3_4
; %bb.1:                                ; %next.275
Lloh130:
    adrp	x1, _n64_comma@PAGE
Lloh131:
    add	x1, x1, _n64_comma@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldrb	w8, [x21, #2]
    tbz	w8, #0, LBB3_3
LBB3_2:                                 ; %next.290
    dup.2d	v0, x23
Lloh132:
    adrp	x8, lCPI3_0@PAGE
Lloh133:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh134:
    adrp	x8, lCPI3_1@PAGE
Lloh135:
    ldr	q2, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh136:
    adrp	x8, lCPI3_2@PAGE
Lloh137:
    ldr	q3, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh138:
    adrp	x8, lCPI3_3@PAGE
Lloh139:
    ldr	q4, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x24]
Lloh140:
    adrp	x1, _n64_parameter_padding@PAGE
Lloh141:
    add	x1, x1, _n64_parameter_padding@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB3_3:                                 ; %bb.pair
Lloh142:
    adrp	x1, _n64_parameter_pair@PAGE
Lloh143:
    add	x1, x1, _n64_parameter_pair@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, x22
    bl	_asmx_render
    strb	wzr, [x21, #2]
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB3_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, LBB3_2
    b	LBB3_3
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpLdr	Lloh138, Lloh139
    .loh AdrpAdrp	Lloh136, Lloh138
    .loh AdrpLdr	Lloh136, Lloh137
    .loh AdrpAdrp	Lloh134, Lloh136
    .loh AdrpLdr	Lloh134, Lloh135
    .loh AdrpAdrp	Lloh132, Lloh134
    .loh AdrpLdr	Lloh132, Lloh133
    .loh AdrpAdd	Lloh142, Lloh143
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_n64_argument
lCPI4_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI4_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI4_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI4_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_n64_argument
    .p2align	2
_asmx_n64_argument:                     ; @asmx_n64_argument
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
    mov	x19, x4
    mov	x21, x3
    mov	x22, x1
    mov	x20, x0
    cbz	x2, LBB4_4
; %bb.1:                                ; %next.333
Lloh144:
    adrp	x1, _n64_comma@PAGE
Lloh145:
    add	x1, x1, _n64_comma@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x0, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldrb	w8, [x21, #2]
    tbz	w8, #0, LBB4_3
LBB4_2:                                 ; %next.348
Lloh146:
    adrp	x1, _n64_argument_padding@PAGE
Lloh147:
    add	x1, x1, _n64_argument_padding@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB4_3:                                 ; %bb.pair
    dup.2d	v0, x22
Lloh148:
    adrp	x8, lCPI4_0@PAGE
Lloh149:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh150:
    adrp	x8, lCPI4_1@PAGE
Lloh151:
    ldr	q2, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh152:
    adrp	x8, lCPI4_2@PAGE
Lloh153:
    ldr	q3, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh154:
    adrp	x8, lCPI4_3@PAGE
Lloh155:
    ldr	q4, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8192]
Lloh156:
    adrp	x1, _n64_argument_pair@PAGE
Lloh157:
    add	x1, x1, _n64_argument_pair@PAGEOFF
    add	x2, x19, #2, lsl #12            ; =8192
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    strb	wzr, [x21, #2]
    mov	x0, x19
    mov	x1, x20
    bl	_fputs
    cmn	w0, #1
    cset	w0, eq
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB4_4:
    mov	x0, x19
    ldrb	w8, [x21, #2]
    tbnz	w8, #0, LBB4_2
    b	LBB4_3
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpLdr	Lloh154, Lloh155
    .loh AdrpAdrp	Lloh152, Lloh154
    .loh AdrpLdr	Lloh152, Lloh153
    .loh AdrpAdrp	Lloh150, Lloh152
    .loh AdrpLdr	Lloh150, Lloh151
    .loh AdrpAdrp	Lloh148, Lloh150
    .loh AdrpLdr	Lloh148, Lloh149
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_n64_byte                       ; @n64_byte
_n64_byte:
    .asciz	"<8 x i8>"

    .globl	_n64_half                       ; @n64_half
_n64_half:
    .asciz	"<4 x i16>"

    .globl	_n64_word                       ; @n64_word
_n64_word:
    .asciz	"<2 x i32>"

    .globl	_n64_reverse_bytes              ; @n64_reverse_bytes
_n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_n64_reverse_halves             ; @n64_reverse_halves
_n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	_n64_reverse_words              ; @n64_reverse_words
_n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	_n64_plain_word                 ; @n64_plain_word
_n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"

    .globl	_n64_reverse_word               ; @n64_reverse_word
_n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"

    .globl	_n64_symbol_slot                ; @n64_symbol_slot
_n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	_n64_extract_word               ; @n64_extract_word
_n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"

    .globl	_n64_raw_operand                ; @n64_raw_operand
_n64_raw_operand:
    .asciz	"%mraw.#0.#1"

    .globl	_n64_named_operand              ; @n64_named_operand
_n64_named_operand:
    .asciz	"#s.#1"

    .globl	_n64_store_word                 ; @n64_store_word
_n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"

    .globl	_n64_pack_words                 ; @n64_pack_words
_n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"

    .globl	_n64_comma                      ; @n64_comma
_n64_comma:
    .asciz	", "

    .globl	_n64_parameter_padding          ; @n64_parameter_padding
_n64_parameter_padding:
    .asciz	"i64 %padding.#0, "

    .globl	_n64_argument_padding           ; @n64_argument_padding
_n64_argument_padding:
    .asciz	"i64 undef, "

    .globl	_n64_parameter_pair             ; @n64_parameter_pair
_n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"

    .globl	_n64_argument_pair              ; @n64_argument_pair
_n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"

.subsections_via_symbols
