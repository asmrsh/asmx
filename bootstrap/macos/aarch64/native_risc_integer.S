    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_integer_lookup                 ; -- Begin function integer_lookup
    .p2align	2
_integer_lookup:                        ; @integer_lookup
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldrb	w8, [x0]
    cbz	w8, LBB0_4
; %bb.1:                                ; %next.5.preheader
    mov	x20, x1
    mov	x19, x0
LBB0_2:                                 ; %next.5
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB0_5
; %bb.3:                                ; %next.12
                                        ;   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x19, #17]!
    cbnz	w8, LBB0_2
LBB0_4:
    mov	x19, #0                         ; =0x0
LBB0_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_integer_comma                  ; -- Begin function integer_comma
    .p2align	2
_integer_comma:                         ; @integer_comma
; %bb.0:                                ; %entry
    ldr	x8, [x1, x0]
    ldrb	w8, [x8]
    cmp	w8, #44
    cset	w0, eq
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function arm_integer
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
    .globl	_arm_integer
    .p2align	6
_arm_integer:                           ; @arm_integer
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #160
    stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
    stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    ldrb	w25, [x4, #16]
    cmp	w25, #8
    cset	w8, lo
    cmp	w25, #5
    cset	w9, ne
    ands	w26, w9, w8
    mov	w8, #8                          ; =0x8
    mov	w9, #6                          ; =0x6
    csel	x8, x9, x8, ne
    cmp	x3, x8
    b.ne	LBB2_6
; %bb.1:                                ; %next.51
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_6
; %bb.2:                                ; %next.57
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_6
; %bb.3:                                ; %next.63
    ldr	x8, [x2, #8]
    ldrb	w19, [x8]
    sub	w9, w19, #121
    cmn	w9, #2
    b.lo	LBB2_6
; %bb.4:                                ; %next.76
    cmp	w25, #3
    ccmp	w25, #6, #2, ne
    b.lo	LBB2_8
; %bb.5:                                ; %next.76
    cmp	w19, #119
    b.ne	LBB2_8
LBB2_6:
    mov	x0, #0                          ; =0x0
LBB2_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB2_8:                                 ; %next.88
    mov	x28, x2
    mov	x27, x4
    mov	x23, x0
    mov	x0, x8
    mov	x2, x1
    mov	x1, x19
    mov	x20, x2
    bl	_asmx_arm_register
    cbz	x0, LBB2_7
; %bb.9:                                ; %next.97
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	LBB2_12
; %bb.10:                               ; %bb.ignore
    strb	wzr, [x23]
LBB2_11:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB2_7
LBB2_12:                                ; %next.103
    mov	x21, x0
    cmp	w25, #5
    mov	w8, #119                        ; =0x77
    csel	x22, x8, x19, hi
    ldr	x0, [x28, #24]
    mov	x1, x22
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB2_7
; %bb.13:                               ; %next.117
    mov	x24, x0
    ldr	x0, [x28, #40]
    mov	x1, x22
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB2_7
; %bb.14:                               ; %next.128
    tbz	w26, #0, LBB2_16
; %bb.15:
Lloh0:
    adrp	x22, _risc_integer_zero@PAGE
Lloh1:
    add	x22, x22, _risc_integer_zero@PAGEOFF
    b	LBB2_18
LBB2_16:                                ; %next.131
    ldr	x8, [x28, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_6
; %bb.17:                               ; %next.137
    ldr	x8, [x28, #56]
    mov	x26, x0
    mov	x0, x8
    mov	x1, x19
    mov	x2, x20
    bl	_asmx_arm_register
    mov	x22, x0
    mov	x0, x26
    cbz	x22, LBB2_6
LBB2_18:                                ; %bb.operands
    dup.2d	v0, x24
    add	x24, x27, #8
Lloh2:
    adrp	x8, lCPI2_0@PAGE
Lloh3:
    ldr	q4, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh4:
    adrp	x8, lCPI2_1@PAGE
Lloh5:
    ldr	q5, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh6:
    adrp	x8, lCPI2_2@PAGE
Lloh7:
    ldr	q6, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh8:
    adrp	x8, lCPI2_3@PAGE
Lloh9:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    dup.2d	v1, x0
    xtn.8b	v0, v0
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    uzp1.4s	v2, v3, v2
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #8]
    cmp	w25, #5
    stp	q5, q4, [sp, #32]               ; 32-byte Folded Spill
    stp	q7, q6, [sp]                    ; 32-byte Folded Spill
    b.hi	LBB2_21
; %bb.19:                               ; %bb.operands
    cmp	w19, #119
    b.eq	LBB2_21
; %bb.20:
    mov	x8, x20
    mov	x0, x23
    b	LBB2_23
LBB2_21:                                ; %next.171
    cmp	w25, #2
    cset	w8, eq
    mov	w9, #6                          ; =0x6
    .p2align	6, , 4
; %bb.22:                               ; %next.171
    cmp	w25, #6
    csel	w9, w25, w9, hi
    orr	w8, w9, w8
Lloh10:
    adrp	x9, _risc_integer_signed_words@PAGE
Lloh11:
    add	x9, x9, _risc_integer_signed_words@PAGEOFF
Lloh12:
    adrp	x10, _risc_integer_low_words@PAGE
Lloh13:
    add	x10, x10, _risc_integer_low_words@PAGEOFF
    tst	w8, #0x1
    csel	x1, x10, x9, eq
    mov	x0, x23
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ldp	q5, q4, [sp, #32]               ; 32-byte Folded Reload
    mov	x8, x20
Lloh14:
    adrp	x9, _risc_integer_left@PAGE
Lloh15:
    add	x9, x9, _risc_integer_left@PAGEOFF
    dup.2d	v0, x9
    fmov	d1, x9
    ushl.2d	v2, v0, v7
    ushl.2d	v0, v0, v6
    xtn.2s	v0, v0
    mov.s	w9, v0[1]
    xtn.2s	v2, v2
    mov.s	w10, v2[1]
    mov.b	v2[1], w10
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w9
    zip1.2s	v0, v1, v2
Lloh16:
    adrp	x9, _risc_integer_right@PAGE
Lloh17:
    add	x9, x9, _risc_integer_right@PAGEOFF
    dup.2d	v1, x9
    ushl.2d	v2, v1, v7
    ushl.2d	v1, v1, v6
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w10, v2[1]
    mov.b	v2[1], w10
    mov.b	v2[2], v1[0]
    mov.s	w10, v1[1]
    fmov	d1, x9
    mov.b	v2[3], w10
    zip1.2s	v1, v1, v2
    stp	d0, d1, [x20, #8]
LBB2_23:                                ; %bb.arithmetic
    dup.2d	v0, x24
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x8]
    cmp	w25, #3
    b.ls	LBB2_25
; %bb.24:                               ; %bb.multiply
Lloh18:
    adrp	x1, _risc_integer_product@PAGE
Lloh19:
    add	x1, x1, _risc_integer_product@PAGEOFF
    mov	x23, x8
    mov	x2, x8
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    dup.2d	v0, x22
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
    str	d0, [x23, #8]
Lloh20:
    adrp	x1, _risc_integer_post_product@PAGE
Lloh21:
    add	x1, x1, _risc_integer_post_product@PAGEOFF
    mov	x2, x23
    b	LBB2_28
LBB2_25:                                ; %next.200
    b.ne	LBB2_27
; %bb.26:                               ; %bb.high
Lloh22:
    adrp	x1, _risc_integer_alu@PAGE
Lloh23:
    add	x1, x1, _risc_integer_alu@PAGEOFF
    b	LBB2_30
LBB2_27:                                ; %next.202
Lloh24:
    adrp	x1, _risc_integer_divisor@PAGE
Lloh25:
    add	x1, x1, _risc_integer_divisor@PAGEOFF
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh26:
    adrp	x1, _risc_integer_alu@PAGE
Lloh27:
    add	x1, x1, _risc_integer_alu@PAGEOFF
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
Lloh28:
    adrp	x1, _risc_integer_arm_div@PAGE
Lloh29:
    add	x1, x1, _risc_integer_arm_div@PAGEOFF
    mov	x2, x20
LBB2_28:                                ; %bb.narrow
    mov	x3, x21
    bl	_asmx_render
    cmp	w19, #119
    b.ne	LBB2_11
; %bb.29:                               ; %next.265
Lloh30:
    adrp	x1, _risc_integer_word@PAGE
Lloh31:
    add	x1, x1, _risc_integer_word@PAGEOFF
LBB2_30:                                ; %common.ret
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
    b	LBB2_11
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh30, Lloh31
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function rv_integer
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
    .globl	_rv_integer
    .p2align	2
_rv_integer:                            ; @rv_integer
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #6
    b.ne	LBB3_7
; %bb.1:                                ; %next.290
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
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
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_11
; %bb.2:                                ; %next.296
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_11
; %bb.3:                                ; %next.302
    mov	x24, x4
    mov	x21, x0
    mov	x23, x5
    mov	x19, x1
    mov	x25, x2
    ldr	x0, [x2, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB3_12
; %bb.4:                                ; %next.309
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	LBB3_8
; %bb.5:                                ; %bb.ignore
    strb	wzr, [x21]
LBB3_6:
    mov	w0, #1                          ; =0x1
    b	LBB3_12
LBB3_7:
    mov	x0, #0                          ; =0x0
    ret
LBB3_8:                                 ; %next.315
    mov	x20, x0
    ldr	x0, [x25, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB3_12
; %bb.9:                                ; %next.322
    mov	x22, x0
    ldr	x0, [x25, #40]
    bl	_asmx_rv_register
    cbz	x0, LBB3_12
; %bb.10:                               ; %next.329
    ldrb	w25, [x24, #16]
    sub	w8, w25, #3
    cmp	w8, #2
    cset	w9, lo
    tst	x23, x9
    b.eq	LBB3_13
LBB3_11:
    mov	x0, #0                          ; =0x0
LBB3_12:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB3_13:                                ; %next.340
    mov	x8, x23
    add	x26, x24, #8
    adrp	x13, lCPI3_0@PAGE
    adrp	x27, lCPI3_1@PAGE
    adrp	x28, lCPI3_2@PAGE
    adrp	x10, lCPI3_3@PAGE
    orr	x24, x23, x9
    cbz	x24, LBB3_15
; %bb.14:                               ; %next.347
Lloh32:
    adrp	x8, _risc_integer_low_words@PAGE
Lloh33:
    add	x8, x8, _risc_integer_low_words@PAGEOFF
Lloh34:
    adrp	x9, _risc_integer_signed_words@PAGE
Lloh35:
    add	x9, x9, _risc_integer_signed_words@PAGEOFF
    tst	w25, #0x1
    csel	x8, x9, x8, eq
Lloh36:
    adrp	x9, _risc_integer_mixed_words@PAGE
Lloh37:
    add	x9, x9, _risc_integer_mixed_words@PAGEOFF
    cmp	w25, #7
    csel	x1, x9, x8, eq
    dup.2d	v0, x22
    ldr	q1, [x13, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
    ldr	q3, [x27, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldr	q5, [x28, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
    ldr	q7, [x10, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x0
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    mov	x21, x10
    bl	_asmx_render
    adrp	x13, lCPI3_0@PAGE
    mov	x10, x21
    mov	x8, x23
    mov	x9, x19
    mov	x21, x0
Lloh38:
    adrp	x22, _risc_integer_left@PAGE
Lloh39:
    add	x22, x22, _risc_integer_left@PAGEOFF
Lloh40:
    adrp	x0, _risc_integer_right@PAGE
Lloh41:
    add	x0, x0, _risc_integer_right@PAGEOFF
    b	LBB3_16
LBB3_15:
    mov	x9, x19
LBB3_16:                                ; %bb.arithmetic
    dup.2d	v0, x26
    ldr	q1, [x13, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
    ldr	q3, [x27, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldr	q5, [x28, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
    ldr	q7, [x10, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    dup.2d	v2, x22
    xtn.8b	v0, v0
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    dup.2d	v4, x0
    stp	d0, d2, [x9]
    ushl.2d	v0, v4, v1
    ushl.2d	v1, v4, v3
    ushl.2d	v2, v4, v5
    ushl.2d	v3, v4, v7
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x9, #16]
    tst	x8, #0x1
    ccmp	w25, #5, #0, ne
    b.hs	LBB3_19
; %bb.17:                               ; %next.394
Lloh42:
    adrp	x1, _risc_integer_alu@PAGE
Lloh43:
    add	x1, x1, _risc_integer_alu@PAGEOFF
    mov	x0, x21
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
    cbz	x24, LBB3_6
; %bb.18:                               ; %next.406
Lloh44:
    adrp	x8, _risc_integer_word@PAGE
Lloh45:
    add	x8, x8, _risc_integer_word@PAGEOFF
Lloh46:
    adrp	x9, _risc_integer_sign_word@PAGE
Lloh47:
    add	x9, x9, _risc_integer_sign_word@PAGEOFF
    cmp	x23, #0
    csel	x1, x9, x8, eq
    b	LBB3_20
LBB3_19:                                ; %bb.product32
Lloh48:
    adrp	x1, _risc_integer_product@PAGE
Lloh49:
    add	x1, x1, _risc_integer_product@PAGEOFF
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh50:
    adrp	x1, _risc_integer_rv_high32@PAGE
Lloh51:
    add	x1, x1, _risc_integer_rv_high32@PAGEOFF
LBB3_20:
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
    b	LBB3_6
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_risc_integer        ; -- Begin function asmx_lower_risc_integer
    .p2align	2
_asmx_lower_risc_integer:               ; @asmx_lower_risc_integer
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 80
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
    mov	x23, x4
    mov	x19, x3
    mov	x20, x2
    mov	x21, x1
    mov	x22, x0
    ldr	x25, [x2]
Lloh52:
    adrp	x8, _risc_integer_rv@PAGE
Lloh53:
    add	x8, x8, _risc_integer_rv@PAGEOFF
Lloh54:
    adrp	x9, _risc_integer_arm@PAGE
Lloh55:
    add	x9, x9, _risc_integer_arm@PAGEOFF
    cmp	x4, #2
    csel	x24, x9, x8, eq
    ldrb	w8, [x24]
    cbz	w8, LBB4_6
LBB4_1:                                 ; %next.5.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x25
    bl	_asmx_streq
    cbnz	x0, LBB4_3
; %bb.2:                                ; %next.12.i
                                        ;   in Loop: Header=BB4_1 Depth=1
    ldrb	w8, [x24, #17]!
    cbnz	w8, LBB4_1
    b	LBB4_6
LBB4_3:                                 ; %integer_lookup.exit
    cbz	x24, LBB4_6
; %bb.4:                                ; %next.467
    cmp	x23, #2
    b.ne	LBB4_9
; %bb.5:                                ; %bb.lower_arm
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    mov	x4, x24
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_arm_integer
LBB4_6:                                 ; %bb.extra
    cmp	x23, #2
    b.ne	LBB4_8
; %bb.7:                                ; %common.ret
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB4_8:                                 ; %next.501
    cmp	x23, #11
    cset	w5, eq
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    mov	x4, x25
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_risc_rv_extra
LBB4_9:                                 ; %next.469
    cmp	x23, #11
    cset	w5, eq
    mov	x0, x22
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    mov	x4, x24
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_rv_integer
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function risc_rv_extra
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
    .globl	_risc_rv_extra
    .p2align	2
_risc_rv_extra:                         ; @risc_rv_extra
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
    stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 96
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
    cmp	x3, #4
    cset	w28, eq
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	LBB5_18
; %bb.1:                                ; %next.534
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_18
; %bb.2:                                ; %next.540
    mov	x21, x4
    mov	x27, x3
    mov	x24, x5
    mov	x25, x0
    mov	x20, x1
    mov	x23, x2
    ldr	x0, [x2, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB5_19
; %bb.3:                                ; %next.547
    mov	x19, x0
    ldrb	w26, [x0]
Lloh56:
    adrp	x22, _risc_rv_comparisons@PAGE
Lloh57:
    add	x22, x22, _risc_rv_comparisons@PAGEOFF
LBB5_4:                                 ; %next.5.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB5_6
; %bb.5:                                ; %next.12.i
                                        ;   in Loop: Header=BB5_4 Depth=1
    ldrb	w8, [x22, #17]!
    cbnz	w8, LBB5_4
    b	LBB5_13
LBB5_6:                                 ; %integer_lookup.exit
    cbz	x22, LBB5_13
; %bb.7:                                ; %next.559
    ldrb	w27, [x22, #16]
    and	x21, x27, #0x4
    cmp	x28, x21, lsr #2
    b.ne	LBB5_18
; %bb.8:                                ; %next.576
    ldr	x0, [x23, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB5_19
; %bb.9:                                ; %next.583
    mov	x28, x0
    cbnz	x21, LBB5_20
; %bb.10:                               ; %next.586
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_18
; %bb.11:                               ; %next.592
    ldr	x0, [x23, #40]
    tbnz	w27, #1, LBB5_26
; %bb.12:                               ; %next.596
    bl	_asmx_rv_register
    mov	x23, x0
    mov	x0, x25
    mov	x8, x24
    cbnz	x23, LBB5_22
    b	LBB5_18
LBB5_13:                                ; %bb.upper_immediate
    cmp	x27, #4
    b.ne	LBB5_18
; %bb.14:                               ; %next.676
Lloh58:
    adrp	x1, _risc_rv_lui_name@PAGE
Lloh59:
    add	x1, x1, _risc_rv_lui_name@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB5_19
; %bb.15:                               ; %next.684
    ldr	x0, [x23, #24]
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB5_19
; %bb.16:                               ; %next.693
    cmp	w26, #48
    mov	x0, x25
    b.eq	LBB5_23
; %bb.17:                               ; %next.695
    ldr	x8, [x20]
    lsl	x9, x8, #12
    lsl	w10, w8, #4
    lsr	x11, x8, #4
    lsr	x8, x8, #12
    dup.2d	v0, x9
Lloh60:
    adrp	x9, lCPI5_3@PAGE
Lloh61:
    ldr	q1, [x9, lCPI5_3@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh62:
    adrp	x9, lCPI5_2@PAGE
Lloh63:
    ldr	q2, [x9, lCPI5_2@PAGEOFF]
    ushl.2d	v0, v0, v2
    xtn.2s	v0, v0
    mov.s	w9, v0[1]
    xtn.2s	v1, v1
    mov.s	w12, v1[1]
    movi.2d	v2, #0000000000000000
    mov.b	v2[1], w10
    mov.b	v2[2], w11
    mov.b	v2[3], w8
    mov.b	v2[4], v1[0]
    mov.b	v2[5], w12
    mov.b	v2[6], v0[0]
    mov.b	v2[7], w9
    str	d2, [x20]
Lloh64:
    adrp	x8, _risc_rv_lui_word@PAGE
Lloh65:
    add	x8, x8, _risc_rv_lui_word@PAGEOFF
Lloh66:
    adrp	x9, _risc_rv_lui_sign@PAGE
Lloh67:
    add	x9, x9, _risc_rv_lui_sign@PAGEOFF
    cmp	x24, #0
    csel	x1, x9, x8, eq
    mov	x2, x20
    b	LBB5_30
LBB5_18:
    mov	x0, #0                          ; =0x0
LBB5_19:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB5_20:
Lloh68:
    adrp	x23, _risc_rv_zero@PAGE
Lloh69:
    add	x23, x23, _risc_rv_zero@PAGEOFF
LBB5_21:                                ; %bb.compare
    mov	x0, x25
    mov	x8, x24
LBB5_22:                                ; %bb.compare
    cmp	w26, #48
    b.ne	LBB5_24
LBB5_23:                                ; %bb.noop
    strb	wzr, [x0]
    b	LBB5_31
LBB5_24:                                ; %next.630
    add	x26, x22, #8
    adrp	x21, lCPI5_0@PAGE
    adrp	x25, lCPI5_1@PAGE
    adrp	x24, lCPI5_2@PAGE
    adrp	x22, lCPI5_3@PAGE
    cbz	x8, LBB5_28
; %bb.25:                               ; %next.632
    dup.2d	v0, x28
    ldr	q1, [x21, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
    ldr	q3, [x25, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldr	q5, [x24, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
    ldr	q7, [x22, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x23
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20, #8]
Lloh70:
    adrp	x8, _risc_integer_signed_words@PAGE
Lloh71:
    add	x8, x8, _risc_integer_signed_words@PAGEOFF
Lloh72:
    adrp	x9, _risc_integer_low_words@PAGE
Lloh73:
    add	x9, x9, _risc_integer_low_words@PAGEOFF
    tst	x27, #0x1
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x2, x20
Lloh74:
    adrp	x23, _risc_integer_right@PAGE
Lloh75:
    add	x23, x23, _risc_integer_right@PAGEOFF
Lloh76:
    adrp	x28, _risc_integer_left@PAGE
Lloh77:
    add	x28, x28, _risc_integer_left@PAGEOFF
    b	LBB5_29
LBB5_26:                                ; %bb.constant
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB5_19
; %bb.27:                               ; %next.608
    mov	x2, x20
    ldr	x8, [x20]
    sbfx	x9, x8, #0, #12
    fmov	d0, x8
    mov.d	v0[1], x9
    dup.2d	v1, x9
Lloh78:
    adrp	x8, lCPI5_0@PAGE
Lloh79:
    ldr	q2, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v1, v2
Lloh80:
    adrp	x8, lCPI5_1@PAGE
Lloh81:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v0, v0, v3
Lloh82:
    adrp	x8, lCPI5_2@PAGE
Lloh83:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v1, v3
Lloh84:
    adrp	x8, lCPI5_3@PAGE
Lloh85:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v1, v1, v4
    uzp1.4s	v1, v1, v3
    uzp1.4s	v0, v0, v2
    uzp1.8h	v0, v0, v1
    xtn.8b	v0, v0
    mov	x23, x20
    str	d0, [x23], #128
Lloh86:
    adrp	x1, _risc_rv_immediate@PAGE
Lloh87:
    add	x1, x1, _risc_rv_immediate@PAGEOFF
    mov	x0, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    b	LBB5_21
LBB5_28:
    mov	x2, x20
LBB5_29:                                ; %bb.emit
    dup.2d	v0, x26
    ldr	q1, [x21, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
    ldr	q3, [x25, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
    ldr	q5, [x24, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
    ldr	q7, [x22, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x28
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x2]
    dup.2d	v0, x23
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x2, #16]
Lloh88:
    adrp	x1, _risc_rv_comparison@PAGE
Lloh89:
    add	x1, x1, _risc_rv_comparison@PAGEOFF
LBB5_30:                                ; %common.ret
    mov	x3, x19
    bl	_asmx_render
LBB5_31:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB5_19
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpLdr	Lloh84, Lloh85
    .loh AdrpAdrp	Lloh82, Lloh84
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdd	Lloh88, Lloh89
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_risc_integer_arm               ; @risc_integer_arm
_risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"

    .globl	_risc_integer_rv                ; @risc_integer_rv
_risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"

    .globl	_risc_integer_zero              ; @risc_integer_zero
_risc_integer_zero:
    .asciz	"0"

    .globl	_risc_integer_left              ; @risc_integer_left
_risc_integer_left:
    .asciz	"__asmx_int_left"

    .globl	_risc_integer_right             ; @risc_integer_right
_risc_integer_right:
    .asciz	"__asmx_int_right"

    .globl	_risc_integer_low_words         ; @risc_integer_low_words
_risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	_risc_integer_signed_words      ; @risc_integer_signed_words
_risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"

    .globl	_risc_integer_mixed_words       ; @risc_integer_mixed_words
_risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	_risc_integer_alu               ; @risc_integer_alu
_risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"

    .globl	_risc_integer_word              ; @risc_integer_word
_risc_integer_word:
    .asciz	"    mov32 #s, #s\n"

    .globl	_risc_integer_sign_word         ; @risc_integer_sign_word
_risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	_risc_integer_divisor           ; @risc_integer_divisor
_risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"

    .globl	_risc_integer_arm_div           ; @risc_integer_arm_div
_risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"

    .globl	_risc_integer_product           ; @risc_integer_product
_risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"

    .globl	_risc_integer_post_product      ; @risc_integer_post_product
_risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"

    .globl	_risc_integer_rv_high32         ; @risc_integer_rv_high32
_risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"

    .globl	_risc_rv_comparisons            ; @risc_rv_comparisons
_risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"

    .globl	_risc_rv_zero                   ; @risc_rv_zero
_risc_rv_zero:
    .asciz	"0"

    .globl	_risc_rv_immediate              ; @risc_rv_immediate
_risc_rv_immediate:
    .asciz	"#0"

    .globl	_risc_rv_comparison             ; @risc_rv_comparison
_risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"

    .globl	_risc_rv_lui_name               ; @risc_rv_lui_name
_risc_rv_lui_name:
    .asciz	"lui"

    .globl	_risc_rv_lui_word               ; @risc_rv_lui_word
_risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"

    .globl	_risc_rv_lui_sign               ; @risc_rv_lui_sign
_risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"

.subsections_via_symbols
