    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_arm_register              ; -- Begin function asmx_arm_register
    .p2align	2
_asmx_arm_register:                     ; @asmx_arm_register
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
    cmp	x1, x8
    b.ne	LBB0_3
; %bb.1:                                ; %next.9
    mov	x19, x2
Lloh0:
    adrp	x1, _risc_zr@PAGE
Lloh1:
    add	x1, x1, _risc_zr@PAGEOFF
    mov	x20, x0
    add	x0, x0, #1
    bl	_asmx_streq
    cbz	x0, LBB0_5
; %bb.2:
Lloh2:
    adrp	x0, _risc_zero@PAGE
Lloh3:
    add	x0, x0, _risc_zero@PAGEOFF
    b	LBB0_4
LBB0_3:
    mov	x0, #0                          ; =0x0
LBB0_4:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB0_5:                                 ; %next.19
    add	x0, x20, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB0_4
; %bb.6:                                ; %next.26
Lloh4:
    adrp	x8, _risc_register_names@PAGE
Lloh5:
    add	x8, x8, _risc_register_names@PAGEOFF
    ldr	x9, [x19]
    add	x8, x8, x9, lsl #2
    cmp	x9, #18
    csel	x8, x8, xzr, ne
    cmp	x9, #29
    csel	x0, xzr, x8, hi
    b	LBB0_4
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_arm_preserved_index       ; -- Begin function asmx_arm_preserved_index
    .p2align	2
_asmx_arm_preserved_index:              ; @asmx_arm_preserved_index
; %bb.0:                                ; %entry
Lloh6:
    adrp	x8, _risc_register_names@PAGE
Lloh7:
    add	x8, x8, _risc_register_names@PAGEOFF
    sub	x8, x0, x8
    sub	x8, x8, #76
    lsr	x9, x8, #2
    cmp	x8, #40
    csinv	x0, x9, xzr, ls
    ret
    .loh AdrpAdd	Lloh6, Lloh7
                                        ; -- End function
    .globl	_asmx_rv_register               ; -- Begin function asmx_rv_register
    .p2align	2
_asmx_rv_register:                      ; @asmx_rv_register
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
    mov	x22, #0                         ; =0x0
Lloh8:
    adrp	x19, _risc_register_names@PAGE
Lloh9:
    add	x19, x19, _risc_register_names@PAGEOFF
Lloh10:
    adrp	x21, _rv_register_aliases@PAGE
Lloh11:
    add	x21, x21, _rv_register_aliases@PAGEOFF
    b	LBB2_2
LBB2_1:                                 ; %bb.advance
                                        ;   in Loop: Header=BB2_2 Depth=1
    add	x19, x19, #4
    add	x21, x21, #5
    add	x22, x22, #1
    cmp	x22, #32
    b.eq	LBB2_6
LBB2_2:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    cbz	w8, LBB2_1
; %bb.3:                                ; %next.72
                                        ;   in Loop: Header=BB2_2 Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB2_5
; %bb.4:                                ; %next.79
                                        ;   in Loop: Header=BB2_2 Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_streq
    cbz	x0, LBB2_1
LBB2_5:                                 ; %bb.known
Lloh12:
    adrp	x8, _risc_zero@PAGE
Lloh13:
    add	x8, x8, _risc_zero@PAGEOFF
    cmp	x22, #0
    csel	x0, x8, x19, eq
    b	LBB2_7
LBB2_6:
    mov	x0, #0                          ; =0x0
LBB2_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_rv_preserved_index        ; -- Begin function asmx_rv_preserved_index
    .p2align	2
_asmx_rv_preserved_index:               ; @asmx_rv_preserved_index
; %bb.0:                                ; %entry
Lloh14:
    adrp	x8, _risc_register_names@PAGE
Lloh15:
    add	x8, x8, _risc_register_names@PAGEOFF
    sub	x8, x0, x8
    lsr	x8, x8, #2
    sub	x9, x8, #8
    sub	x10, x8, #28
    sub	x8, x8, #16
    cmn	x10, #10
    csinv	x8, x8, xzr, hs
    cmp	x9, #2
    csel	x0, x9, x8, lo
    ret
    .loh AdrpAdd	Lloh14, Lloh15
                                        ; -- End function
    .globl	_asmx_risc_operand              ; -- Begin function asmx_risc_operand
    .p2align	2
_asmx_risc_operand:                     ; @asmx_risc_operand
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
    mov	x20, x2
    mov	x19, x0
    cmp	x3, #2
    b.ne	LBB4_3
; %bb.1:                                ; %next.138
    ldrb	w8, [x19]
    cmp	x8, #35
    b.ne	LBB4_9
; %bb.2:                                ; %next.144
    add	x19, x19, #1
    b	LBB4_16
LBB4_3:                                 ; %bb.next.i.preheader
    mov	x23, #0                         ; =0x0
Lloh16:
    adrp	x21, _risc_register_names@PAGE
Lloh17:
    add	x21, x21, _risc_register_names@PAGEOFF
Lloh18:
    adrp	x22, _rv_register_aliases@PAGE
Lloh19:
    add	x22, x22, _rv_register_aliases@PAGEOFF
    b	LBB4_5
LBB4_4:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB4_5 Depth=1
    add	x21, x21, #4
    add	x22, x22, #5
    add	x23, x23, #1
    cmp	x23, #32
    b.eq	LBB4_16
LBB4_5:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x22]
    cbz	w8, LBB4_4
; %bb.6:                                ; %next.72.i
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_streq
    cbnz	x0, LBB4_8
; %bb.7:                                ; %next.79.i
                                        ;   in Loop: Header=BB4_5 Depth=1
    mov	x0, x21
    mov	x1, x19
    bl	_asmx_streq
    cbz	x0, LBB4_4
LBB4_8:                                 ; %bb.known.i
Lloh20:
    adrp	x8, _risc_zero@PAGE
Lloh21:
    add	x8, x8, _risc_zero@PAGEOFF
    cmp	x23, #0
    csel	x0, x8, x21, eq
    b	LBB4_17
LBB4_9:                                 ; %bb.arm_register
    cmp	x1, x8
    b.ne	LBB4_16
; %bb.10:                               ; %next.9.i
Lloh22:
    adrp	x1, _risc_zr@PAGE
Lloh23:
    add	x1, x1, _risc_zr@PAGEOFF
    add	x0, x19, #1
    bl	_asmx_streq
    cbz	x0, LBB4_12
; %bb.11:
Lloh24:
    adrp	x0, _risc_zero@PAGE
Lloh25:
    add	x0, x0, _risc_zero@PAGEOFF
    b	LBB4_17
LBB4_12:                                ; %next.19.i
    add	x0, x19, #1
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB4_16
; %bb.13:                               ; %next.26.i
    ldr	x8, [x20]
    cmp	x8, #29
    b.hi	LBB4_16
; %bb.14:                               ; %next.26.i
    cmp	x8, #18
    b.eq	LBB4_16
; %bb.15:                               ; %asmx_arm_register.exit
Lloh26:
    adrp	x9, _risc_register_names@PAGE
Lloh27:
    add	x9, x9, _risc_register_names@PAGEOFF
    adds	x0, x9, x8, lsl #2
    b.ne	LBB4_17
LBB4_16:                                ; %bb.number
    mov	x0, x19
    mov	x1, x20
    bl	_asmx_literal
    cmp	x0, #0
    csel	x0, xzr, x19, eq
LBB4_17:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_risc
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
    .globl	_asmx_lower_risc
    .p2align	2
_asmx_lower_risc:                       ; @asmx_lower_risc
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #112
    stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 112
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
    mov	x20, x4
    mov	x19, x1
    ldr	x22, [x2]
    cmp	x3, #1
    b.ne	LBB5_4
; %bb.1:                                ; %bb.possible_return
    mov	x21, x0
Lloh28:
    adrp	x1, _risc_ret@PAGE
Lloh29:
    add	x1, x1, _risc_ret@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB5_22
; %bb.2:                                ; %next.346
Lloh30:
    adrp	x8, _rv_return_text@PAGE
Lloh31:
    add	x8, x8, _rv_return_text@PAGEOFF
Lloh32:
    adrp	x9, _arm_return_text@PAGE
Lloh33:
    add	x9, x9, _arm_return_text@PAGEOFF
    cmp	x20, #2
    csel	x1, x9, x8, eq
    mov	w20, #2                         ; =0x2
    mov	x0, x21
LBB5_3:                                 ; %common.ret.sink.split
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x0, x20
    b	LBB5_22
LBB5_4:                                 ; %next.185
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	LBB5_21
; %bb.5:                                ; %next.194
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_21
; %bb.6:                                ; %next.202
Lloh34:
    adrp	x8, _rv_opcodes@PAGE
Lloh35:
    add	x8, x8, _rv_opcodes@PAGEOFF
Lloh36:
    adrp	x9, _rv32_opcodes@PAGE
Lloh37:
    add	x9, x9, _rv32_opcodes@PAGEOFF
    cmp	x20, #11
    csel	x8, x9, x8, eq
    mov	w9, #24                         ; =0x18
    mov	w10, #32                        ; =0x20
    cmp	x20, #2
    csel	x23, x10, x9, eq
    mov	w10, #16                        ; =0x10
    csel	x28, x9, x10, eq
Lloh38:
    adrp	x9, _arm_opcodes@PAGE
Lloh39:
    add	x9, x9, _arm_opcodes@PAGEOFF
    csel	x21, x9, x8, eq
    ldrb	w8, [x21]
    cbz	w8, LBB5_21
; %bb.7:                                ; %next.215.preheader
    mov	x26, x3
    mov	x27, x2
    str	x0, [sp, #8]                    ; 8-byte Spill
LBB5_8:                                 ; %next.215
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_10
; %bb.9:                                ; %next.222
                                        ;   in Loop: Header=BB5_8 Depth=1
    add	x21, x21, x23
    ldrb	w8, [x21]
    cbnz	w8, LBB5_8
    b	LBB5_21
LBB5_10:                                ; %bb.destination
    ldr	x22, [x27, #8]
    cmp	x20, #2
    b.ne	LBB5_14
; %bb.11:                               ; %next.229
    ldrb	w24, [x22]
    sub	w8, w24, #121
    cmn	w8, #2
    b.lo	LBB5_21
; %bb.12:                               ; %next.9.i
Lloh40:
    adrp	x1, _risc_zr@PAGE
Lloh41:
    add	x1, x1, _risc_zr@PAGEOFF
    add	x0, x22, #1
    bl	_asmx_streq
    cbz	x0, LBB5_27
; %bb.13:
Lloh42:
    adrp	x23, _risc_zero@PAGE
Lloh43:
    add	x23, x23, _risc_zero@PAGEOFF
    b	LBB5_20
LBB5_14:                                ; %bb.next.i.preheader
    mov	x25, #0                         ; =0x0
Lloh44:
    adrp	x23, _risc_register_names@PAGE
Lloh45:
    add	x23, x23, _risc_register_names@PAGEOFF
Lloh46:
    adrp	x24, _rv_register_aliases@PAGE
Lloh47:
    add	x24, x24, _rv_register_aliases@PAGEOFF
    b	LBB5_16
LBB5_15:                                ; %bb.advance.i
                                        ;   in Loop: Header=BB5_16 Depth=1
    mov	x0, #0                          ; =0x0
    add	x23, x23, #4
    add	x24, x24, #5
    add	x25, x25, #1
    cmp	x25, #32
    b.eq	LBB5_22
LBB5_16:                                ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x24]
    cbz	w8, LBB5_15
; %bb.17:                               ; %next.72.i
                                        ;   in Loop: Header=BB5_16 Depth=1
    mov	x0, x24
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_19
; %bb.18:                               ; %next.79.i
                                        ;   in Loop: Header=BB5_16 Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	_asmx_streq
    cbz	x0, LBB5_15
LBB5_19:                                ; %bb.known.i
    mov	w24, #0                         ; =0x0
Lloh48:
    adrp	x8, _risc_zero@PAGE
Lloh49:
    add	x8, x8, _risc_zero@PAGEOFF
    cmp	x25, #0
    csel	x23, x8, x23, eq
LBB5_20:                                ; %next.252
    ldrb	w8, [x23]
    cmp	w8, #48
    b.ne	LBB5_23
LBB5_21:
    mov	x0, #0                          ; =0x0
LBB5_22:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB5_23:                                ; %next.258
    mov	w22, w24
    ldr	x0, [x27, #24]
    mov	x1, x22
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_risc_operand
    cbz	x0, LBB5_22
; %bb.24:                               ; %next.271
    ldrb	w8, [x28, x21]
    cmp	w8, #109
    b.ne	LBB5_31
; %bb.25:                               ; %bb.move_shape
    mov	x24, x0
    mov	x0, #0                          ; =0x0
    cmp	x26, #4
    ldr	x25, [sp, #8]                   ; 8-byte Reload
    b.ne	LBB5_22
; %bb.26:
Lloh50:
    adrp	x1, _risc_move_text@PAGE
Lloh51:
    add	x1, x1, _risc_move_text@PAGEOFF
    b	LBB5_35
LBB5_27:                                ; %next.19.i
    add	x0, x22, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB5_22
; %bb.28:                               ; %next.26.i
    mov	x0, #0                          ; =0x0
    ldr	x8, [x19]
    cmp	x8, #29
    b.hi	LBB5_22
; %bb.29:                               ; %next.26.i
    cmp	x8, #18
    b.eq	LBB5_22
; %bb.30:                               ; %bb.check_destination
Lloh52:
    adrp	x9, _risc_register_names@PAGE
Lloh53:
    add	x9, x9, _risc_register_names@PAGEOFF
    adds	x23, x9, x8, lsl #2
    b.ne	LBB5_20
    b	LBB5_21
LBB5_31:                                ; %next.278
    cmp	x26, #6
    b.ne	LBB5_21
; %bb.32:                               ; %next.282
    ldr	x8, [x27, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_21
; %bb.33:                               ; %next.290
    mov	x24, x0
    ldr	x0, [x27, #40]
    mov	x1, x22
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_risc_operand
    cbz	x0, LBB5_22
; %bb.34:
Lloh54:
    adrp	x1, _risc_binary_text@PAGE
Lloh55:
    add	x1, x1, _risc_binary_text@PAGEOFF
    ldr	x25, [sp, #8]                   ; 8-byte Reload
LBB5_35:                                ; %bb.render
    cmp	w22, #119
    mov	w8, #8                          ; =0x8
    mov	w9, #16                         ; =0x10
    csel	x8, x9, x8, eq
    add	x8, x8, x21
    dup.2d	v0, x8
Lloh56:
    adrp	x8, lCPI5_0@PAGE
Lloh57:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh58:
    adrp	x8, lCPI5_1@PAGE
Lloh59:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh60:
    adrp	x8, lCPI5_2@PAGE
Lloh61:
    ldr	q5, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh62:
    adrp	x8, lCPI5_3@PAGE
Lloh63:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x23
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x24
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    dup.2d	v2, x0
    xtn.8b	v0, v0
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #16]
    mov	w20, #1                         ; =0x1
    mov	x0, x25
    b	LBB5_3
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm_opcodes                    ; @arm_opcodes
_arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_opcodes                     ; @rv_opcodes
_rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv32_opcodes                   ; @rv32_opcodes
_rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_risc_register_names            ; @risc_register_names
_risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"

    .globl	_rv_register_aliases            ; @rv_register_aliases
_rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"

    .globl	_risc_zero                      ; @risc_zero
_risc_zero:
    .asciz	"0"

    .globl	_risc_zr                        ; @risc_zr
_risc_zr:
    .asciz	"zr"

    .globl	_risc_ret                       ; @risc_ret
_risc_ret:
    .asciz	"ret"

    .globl	_arm_return_text                ; @arm_return_text
_arm_return_text:
    .asciz	"    ret x0\n"

    .globl	_rv_return_text                 ; @rv_return_text
_rv_return_text:
    .asciz	"    ret x10\n"

    .globl	_risc_move_text                 ; @risc_move_text
_risc_move_text:
    .asciz	"    #a #b, #c\n"

    .globl	_risc_binary_text               ; @risc_binary_text
_risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"

.subsections_via_symbols
