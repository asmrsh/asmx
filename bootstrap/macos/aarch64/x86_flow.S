    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_find                  ; -- Begin function asmx_x86_find
    .p2align	2
_asmx_x86_find:                         ; @asmx_x86_find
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
    ldrb	w8, [x1]
    cbz	w8, LBB0_4
; %bb.1:                                ; %next.6.preheader
    mov	x20, x2
    mov	x19, x1
    mov	x21, x0
LBB0_2:                                 ; %next.6
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x19
    bl	_asmx_streq
    cbnz	x0, LBB0_5
; %bb.3:                                ; %next.13
                                        ;   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x20
    ldrb	w8, [x19]
    cbnz	w8, LBB0_2
LBB0_4:
    mov	x19, #0                         ; =0x0
LBB0_5:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_x86_operand               ; -- Begin function asmx_x86_operand
    .p2align	2
_asmx_x86_operand:                      ; @asmx_x86_operand
    .cfi_startproc
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	LBB1_2
; %bb.1:                                ; %bb.constant
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
    add	x0, x0, #1
    mov	x1, x2
    bl	_asmx_literal
    cmp	x0, #0
    csinc	x0, xzr, x19, eq
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB1_2:                                 ; %next.28
    b	_asmx_x86_register
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_control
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
    .globl	_asmx_x86_control
    .p2align	2
_asmx_x86_control:                      ; @asmx_x86_control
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
    mov	x21, x4
    mov	x25, x3
    mov	x24, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x23, [x2]
Lloh0:
    adrp	x22, _x86_compare_codes@PAGE
Lloh1:
    add	x22, x22, _x86_compare_codes@PAGEOFF
LBB2_1:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB2_3
; %bb.2:                                ; %next.13.i
                                        ;   in Loop: Header=BB2_1 Depth=1
    ldrb	w8, [x22, #20]!
    cbnz	w8, LBB2_1
    b	LBB2_9
LBB2_3:                                 ; %asmx_x86_find.exit
    cbz	x22, LBB2_9
; %bb.4:                                ; %next.63
    cmp	x25, #4
    b.ne	LBB2_21
; %bb.5:                                ; %next.67
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_21
; %bb.6:                                ; %next.77
    ldrb	w27, [x22, #16]
    and	x26, x27, #0xff
    ldr	x0, [x24, #24]
    and	x1, x27, #0xff
    bl	_asmx_x86_register
    cbz	x0, LBB2_22
; %bb.7:                                ; %next.86
    mov	x25, x0
    ldr	x0, [x24, #8]
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	LBB2_18
; %bb.8:                                ; %bb.constant.i
    add	x23, x0, #1
    mov	x0, x23
    mov	x1, x19
    bl	_asmx_literal
    cbnz	x0, LBB2_19
    b	LBB2_22
LBB2_9:                                 ; %bb.branch
    cmp	x25, #2
    b.ne	LBB2_15
; %bb.10:                               ; %next.126
    ldr	x0, [x24, #8]
    bl	_asmx_native_label
    cbz	x0, LBB2_22
; %bb.11:                               ; %next.133
    mov	x22, x0
Lloh2:
    adrp	x1, _x86_jmp@PAGE
Lloh3:
    add	x1, x1, _x86_jmp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB2_13
; %bb.12:                               ; %next.141
Lloh4:
    adrp	x1, _x86_jmpq@PAGE
Lloh5:
    add	x1, x1, _x86_jmpq@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB2_16
LBB2_13:                                ; %bb.unconditional
    dup.2d	v0, x22
Lloh6:
    adrp	x8, lCPI2_0@PAGE
Lloh7:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh8:
    adrp	x8, lCPI2_1@PAGE
Lloh9:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh10:
    adrp	x8, lCPI2_2@PAGE
Lloh11:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh12:
    adrp	x8, lCPI2_3@PAGE
Lloh13:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
    strb	wzr, [x21]
Lloh14:
    adrp	x1, _x86_branch_jump@PAGE
Lloh15:
    add	x1, x1, _x86_branch_jump@PAGEOFF
LBB2_14:                                ; %bb.emit
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB2_22
LBB2_15:                                ; %bb.conditional_move
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x25
    mov	x4, x21
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    b	_x86_lift_cmov
LBB2_16:                                ; %next.149
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x21
    bl	_x86_read_condition
    cbz	x0, LBB2_22
; %bb.17:                               ; %next.160
    mov	x20, x0
    dup.2d	v0, x22
Lloh16:
    adrp	x8, lCPI2_0@PAGE
Lloh17:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh18:
    adrp	x8, lCPI2_1@PAGE
Lloh19:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh20:
    adrp	x8, lCPI2_2@PAGE
Lloh21:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh22:
    adrp	x8, lCPI2_3@PAGE
Lloh23:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh24:
    adrp	x1, _x86_branch@PAGE
Lloh25:
    add	x1, x1, _x86_branch@PAGEOFF
    b	LBB2_14
LBB2_18:                                ; %next.28.i
    and	x1, x27, #0xff
    bl	_asmx_x86_register
    mov	x23, x0
LBB2_19:                                ; %asmx_x86_operand.exit
    cbz	x23, LBB2_21
; %bb.20:                               ; %next.97
    fmov	s0, w27
    dup.2d	v1, x25
Lloh26:
    adrp	x8, lCPI2_0@PAGE
Lloh27:
    ldr	q2, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v3, v1, v2
Lloh28:
    adrp	x8, lCPI2_1@PAGE
Lloh29:
    ldr	q4, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v5, v1, v4
Lloh30:
    adrp	x8, lCPI2_2@PAGE
Lloh31:
    ldr	q6, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v7, v1, v6
Lloh32:
    adrp	x8, lCPI2_3@PAGE
Lloh33:
    ldr	q16, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v1, v1, v16
    uzp1.4s	v1, v1, v7
    uzp1.4s	v3, v5, v3
    uzp1.8h	v1, v3, v1
    xtn.8b	v1, v1
    dup.2d	v3, x23
    ushl.2d	v2, v3, v2
    ushl.2d	v4, v3, v4
    ushl.2d	v5, v3, v6
    ushl.2d	v3, v3, v16
    uzp1.4s	v3, v3, v5
    uzp1.4s	v2, v4, v2
    uzp1.8h	v2, v2, v3
    xtn.8b	v2, v2
    stp	d1, d2, [x19]
    ldrb	w8, [x22, #8]
Lloh34:
    adrp	x9, _x86_compare_wide@PAGE
Lloh35:
    add	x9, x9, _x86_compare_wide@PAGEOFF
Lloh36:
    adrp	x10, _x86_compare_word@PAGE
Lloh37:
    add	x10, x10, _x86_compare_word@PAGEOFF
    cmp	w26, #52
    csel	x9, x10, x9, eq
Lloh38:
    adrp	x10, _x86_test_wide@PAGE
Lloh39:
    add	x10, x10, _x86_test_wide@PAGEOFF
Lloh40:
    adrp	x11, _x86_test_word@PAGE
Lloh41:
    add	x11, x11, _x86_test_word@PAGEOFF
    csel	x10, x11, x10, eq
    cmp	w8, #116
    csel	x1, x10, x9, eq
    str	b0, [x21]
    b	LBB2_14
LBB2_21:
    mov	x0, #0                          ; =0x0
LBB2_22:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_read_condition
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
    .globl	_x86_read_condition
    .p2align	2
_x86_read_condition:                    ; @x86_read_condition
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
    mov	x8, x0
    ldrb	w0, [x3]
    cbz	w0, LBB3_9
; %bb.1:                                ; %entry
    mov	x20, x2
    cmp	w0, #1
    b.ne	LBB3_3
; %bb.2:                                ; %bb.float
    mov	x0, x8
    mov	x2, x20
    bl	_asmx_x86_float_condition
    b	LBB3_9
LBB3_3:                                 ; %next.6.i.preheader
    mov	x21, x8
    mov	x22, x1
    mov	x23, x0
Lloh42:
    adrp	x19, _x86_branch_codes@PAGE
Lloh43:
    add	x19, x19, _x86_branch_codes@PAGEOFF
LBB3_4:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x19
    bl	_asmx_streq
    cbnz	x0, LBB3_6
; %bb.5:                                ; %next.13.i
                                        ;   in Loop: Header=BB3_4 Depth=1
    ldrb	w8, [x19, #20]!
    cbnz	w8, LBB3_4
    b	LBB3_8
LBB3_6:                                 ; %asmx_x86_find.exit
    cbz	x19, LBB3_8
; %bb.7:                                ; %next.214
    mov	x9, x19
    ldrb	w10, [x9, #8]!
    cmp	w10, #106
    b.ne	LBB3_10
LBB3_8:
    mov	x0, #0                          ; =0x0
LBB3_9:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB3_10:                                ; %next.222
    mov	x8, x23
    mov	x2, x22
    mov	x0, x21
    dup.2d	v0, x9
Lloh44:
    adrp	x9, lCPI3_0@PAGE
Lloh45:
    ldr	q1, [x9, lCPI3_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh46:
    adrp	x9, lCPI3_1@PAGE
Lloh47:
    ldr	q2, [x9, lCPI3_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh48:
    adrp	x9, lCPI3_2@PAGE
Lloh49:
    ldr	q3, [x9, lCPI3_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh50:
    adrp	x9, lCPI3_3@PAGE
Lloh51:
    ldr	q4, [x9, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22]
    ldrb	w9, [x19, #16]
    cmp	w9, #115
    mov	w9, #52                         ; =0x34
Lloh52:
    adrp	x10, _x86_condition_sign@PAGE
Lloh53:
    add	x10, x10, _x86_condition_sign@PAGEOFF
Lloh54:
    adrp	x11, _x86_condition@PAGE
Lloh55:
    add	x11, x11, _x86_condition@PAGEOFF
    ccmp	w8, w9, #0, eq
    csel	x1, x11, x10, ne
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .cfi_endproc
                                        ; -- End function
    .globl	_x86_condition_name             ; -- Begin function x86_condition_name
    .p2align	2
_x86_condition_name:                    ; @x86_condition_name
; %bb.0:                                ; %entry
    mov	w8, #106                        ; =0x6a
    strb	w8, [x1]
    ldrb	w8, [x0]
    cbz	w8, LBB4_5
; %bb.1:                                ; %next.266.preheader
    fmov	s0, w8
    stur	b0, [x1, #1]
    ldrb	w8, [x0, #1]
    cbz	w8, LBB4_6
; %bb.2:                                ; %next.266.1
    fmov	s0, w8
    stur	b0, [x1, #2]
    ldrb	w8, [x0, #2]
    cbz	w8, LBB4_7
; %bb.3:                                ; %next.266.2
    fmov	s0, w8
    stur	b0, [x1, #3]
    ldrb	w8, [x0, #3]
    cbz	w8, LBB4_8
; %bb.4:                                ; %next.266.3
    fmov	s0, w8
    stur	b0, [x1, #4]
    ldrb	w8, [x0, #4]
    cbz	w8, LBB4_9
LBB4_5:
    mov	x0, #0                          ; =0x0
    ret
LBB4_6:
    mov	w0, #2                          ; =0x2
    strb	wzr, [x0, x1]
    ret
LBB4_7:
    mov	w0, #3                          ; =0x3
    strb	wzr, [x0, x1]
    ret
LBB4_8:
    mov	w0, #4                          ; =0x4
    strb	wzr, [x0, x1]
    ret
LBB4_9:
    mov	w0, #5                          ; =0x5
    strb	wzr, [x0, x1]
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_lift_cmov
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
    .globl	_x86_lift_cmov
    .p2align	2
_x86_lift_cmov:                         ; @x86_lift_cmov
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #4
    b.ne	LBB5_8
; %bb.1:                                ; %next.297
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
    ldr	x8, [x2]
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #28003                     ; =0x6d63
    movk	w10, #30319, lsl #16
    cmp	x9, x10
    b.ne	LBB5_41
; %bb.2:                                ; %next.305
    mov	w9, #106                        ; =0x6a
    mov	x20, x1
    strb	w9, [x20, #80]!
    ldrb	w9, [x8, #4]
    cbz	w9, LBB5_41
; %bb.3:                                ; %next.266.preheader.i
    fmov	s0, w9
    stur	b0, [x1, #81]
    ldrb	w9, [x8, #5]
    mov	x19, x1
    cbz	w9, LBB5_9
; %bb.4:                                ; %next.266.1.i
    fmov	s0, w9
    stur	b0, [x1, #82]
    ldrb	w9, [x8, #6]
    cbz	w9, LBB5_10
; %bb.5:                                ; %next.266.2.i
    fmov	s0, w9
    stur	b0, [x1, #83]
    ldrb	w9, [x8, #7]
    cbz	w9, LBB5_11
; %bb.6:                                ; %next.266.3.i
    fmov	s0, w9
    stur	b0, [x1, #84]
    ldrb	w8, [x8, #8]
    cbnz	w8, LBB5_41
; %bb.7:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #5                         ; =0x5
    b	LBB5_12
LBB5_8:
    mov	x0, #0                          ; =0x0
    ret
LBB5_9:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #2                         ; =0x2
    b	LBB5_12
LBB5_10:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #3                         ; =0x3
    b	LBB5_12
LBB5_11:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #4                         ; =0x4
LBB5_12:                                ; %next.316
    strb	wzr, [x23, x20]
    mov	x25, x4
    ldrb	w26, [x4]
    cbz	w26, LBB5_22
; %bb.13:                               ; %next.316
    cmp	w26, #1
    b.ne	LBB5_16
; %bb.14:                               ; %bb.float.i
    mov	x0, x22
    mov	x1, x19
    mov	x2, x20
    bl	_asmx_x86_float_condition
    cbz	x0, LBB5_22
LBB5_15:
    mov	x21, #0                         ; =0x0
    b	LBB5_27
LBB5_16:                                ; %next.6.i.i.preheader
Lloh56:
    adrp	x21, _x86_branch_codes@PAGE
Lloh57:
    add	x21, x21, _x86_branch_codes@PAGEOFF
LBB5_17:                                ; %next.6.i.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB5_19
; %bb.18:                               ; %next.13.i.i
                                        ;   in Loop: Header=BB5_17 Depth=1
    ldrb	w8, [x21, #20]!
    cbnz	w8, LBB5_17
    b	LBB5_22
LBB5_19:                                ; %asmx_x86_find.exit.i
    cbz	x21, LBB5_22
; %bb.20:                               ; %next.214.i
    mov	x8, x21
    ldrb	w9, [x8, #8]!
    cmp	w9, #106
    b.eq	LBB5_22
; %bb.21:                               ; %next.222.i
    dup.2d	v0, x8
Lloh58:
    adrp	x8, lCPI5_0@PAGE
Lloh59:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh60:
    adrp	x8, lCPI5_1@PAGE
Lloh61:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh62:
    adrp	x8, lCPI5_2@PAGE
Lloh63:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh64:
    adrp	x8, lCPI5_3@PAGE
Lloh65:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x19
    str	d0, [x19]
    ldrb	w8, [x21, #16]
    cmp	w8, #115
    mov	w8, #52                         ; =0x34
    ccmp	w26, w8, #0, eq
Lloh66:
    adrp	x8, _x86_condition_sign@PAGE
Lloh67:
    add	x8, x8, _x86_condition_sign@PAGEOFF
Lloh68:
    adrp	x9, _x86_condition@PAGE
Lloh69:
    add	x9, x9, _x86_condition@PAGEOFF
    csel	x1, x9, x8, ne
    mov	x0, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbnz	x0, LBB5_15
LBB5_22:                                ; %next.327
    mov	x1, x19
    add	x8, x19, #79
    ldrb	w9, [x8, x23]
    cmp	w9, #113
    b.eq	LBB5_24
; %bb.23:                               ; %next.327
    cmp	w9, #108
    b.ne	LBB5_41
LBB5_24:                                ; %next.341
    cmp	w9, #108
    mov	w9, #56                         ; =0x38
    mov	w10, #52                        ; =0x34
    csel	x21, x10, x9, eq
    strb	wzr, [x23, x8]
    ldrb	w25, [x25]
    cbz	w25, LBB5_35
; %bb.25:                               ; %next.341
    cmp	w25, #1
    b.ne	LBB5_36
; %bb.26:                               ; %bb.float.i48
    mov	x0, x22
    mov	x2, x20
    bl	_asmx_x86_float_condition
    cbz	x0, LBB5_42
LBB5_27:                                ; %bb.operands
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_41
; %bb.28:                               ; %next.365
    mov	x20, x0
    mov	x23, x24
    ldr	x0, [x24, #24]
    cbnz	x21, LBB5_30
; %bb.29:                               ; %next.369
    mov	w22, #52                        ; =0x34
    mov	x21, x0
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    mov	x8, x0
    mov	x0, x21
    mov	w9, #56                         ; =0x38
    cmp	x8, #0
    csel	x21, x9, x22, eq
LBB5_30:                                ; %bb.explicit
    mov	x1, x21
    bl	_asmx_x86_register
    cbz	x0, LBB5_42
; %bb.31:                               ; %next.382
    mov	x22, x0
    ldr	x0, [x23, #8]
    mov	x1, x21
    bl	_asmx_x86_register
    cbz	x0, LBB5_42
; %bb.32:                               ; %next.391
    dup.2d	v0, x22
Lloh70:
    adrp	x8, lCPI5_0@PAGE
Lloh71:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh72:
    adrp	x8, lCPI5_1@PAGE
Lloh73:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh74:
    adrp	x8, lCPI5_2@PAGE
Lloh75:
    ldr	q5, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh76:
    adrp	x8, lCPI5_3@PAGE
Lloh77:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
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
    mov	x2, x19
    stp	d0, d1, [x19, #8]
Lloh78:
    adrp	x1, _x86_cmov@PAGE
Lloh79:
    add	x1, x1, _x86_cmov@PAGEOFF
    mov	x0, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	x21, #52
    b.ne	LBB5_34
; %bb.33:                               ; %next.410
Lloh80:
    adrp	x1, _x86_load_trunc@PAGE
Lloh81:
    add	x1, x1, _x86_load_trunc@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB5_34:
    mov	w0, #1                          ; =0x1
    b	LBB5_42
LBB5_35:
    mov	x0, x25
    b	LBB5_42
LBB5_36:                                ; %next.6.i.i52.preheader
Lloh82:
    adrp	x23, _x86_branch_codes@PAGE
Lloh83:
    add	x23, x23, _x86_branch_codes@PAGEOFF
LBB5_37:                                ; %next.6.i.i52
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x23
    bl	_asmx_streq
    cbnz	x0, LBB5_39
; %bb.38:                               ; %next.13.i.i96
                                        ;   in Loop: Header=BB5_37 Depth=1
    ldrb	w8, [x23, #20]!
    cbnz	w8, LBB5_37
    b	LBB5_42
LBB5_39:                                ; %asmx_x86_find.exit.i56
    cbz	x23, LBB5_41
; %bb.40:                               ; %next.214.i58
    mov	x8, x23
    ldrb	w9, [x8, #8]!
    cmp	w9, #106
    b.ne	LBB5_43
LBB5_41:
    mov	x0, #0                          ; =0x0
LBB5_42:
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB5_43:                                ; %next.222.i63
    mov	x2, x19
    dup.2d	v0, x8
Lloh84:
    adrp	x8, lCPI5_0@PAGE
Lloh85:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh86:
    adrp	x8, lCPI5_1@PAGE
Lloh87:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh88:
    adrp	x8, lCPI5_2@PAGE
Lloh89:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh90:
    adrp	x8, lCPI5_3@PAGE
Lloh91:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    ldrb	w8, [x23, #16]
    cmp	w8, #115
    mov	w8, #52                         ; =0x34
    ccmp	w25, w8, #0, eq
Lloh92:
    adrp	x8, _x86_condition_sign@PAGE
Lloh93:
    add	x8, x8, _x86_condition_sign@PAGEOFF
Lloh94:
    adrp	x9, _x86_condition@PAGE
Lloh95:
    add	x9, x9, _x86_condition@PAGEOFF
    csel	x1, x9, x8, ne
    mov	x0, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbnz	x0, LBB5_27
    b	LBB5_42
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdrp	Lloh62, Lloh64
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdrp	Lloh72, Lloh74
    .loh AdrpLdr	Lloh72, Lloh73
    .loh AdrpAdrp	Lloh70, Lloh72
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpLdr	Lloh90, Lloh91
    .loh AdrpAdrp	Lloh88, Lloh90
    .loh AdrpLdr	Lloh88, Lloh89
    .loh AdrpAdrp	Lloh86, Lloh88
    .loh AdrpLdr	Lloh86, Lloh87
    .loh AdrpAdrp	Lloh84, Lloh86
    .loh AdrpLdr	Lloh84, Lloh85
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_setcc
lCPI6_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI6_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI6_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI6_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_x86_setcc
    .p2align	2
_asmx_lower_x86_setcc:                  ; @asmx_lower_x86_setcc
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
    mov	x19, x2
    ldr	x20, [x5, #168]
    ldr	x21, [x2]
    cbz	x20, LBB6_4
; %bb.1:                                ; %bb.extend
    cmp	x3, #4
    b.ne	LBB6_19
; %bb.2:                                ; %next.487
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
Lloh96:
    adrp	x1, _x86_movzbl@PAGE
Lloh97:
    add	x1, x1, _x86_movzbl@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB6_13
; %bb.3:
    mov	w21, #52                        ; =0x34
    b	LBB6_15
LBB6_4:                                 ; %next.433
    cmp	x3, #2
    b.ne	LBB6_12
; %bb.5:                                ; %next.437
    ldr	h0, [x21]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #25971                      ; =0x6573
    cmp	x8, x9
    b.ne	LBB6_12
; %bb.6:                                ; %next.443
    ldrb	w8, [x21, #2]
    cmp	w8, #116
    b.ne	LBB6_12
; %bb.7:                                ; %next.449
    mov	w8, #106                        ; =0x6a
    mov	x20, x1
    strb	w8, [x20, #80]!
    ldrb	w8, [x21, #3]
    cbz	w8, LBB6_12
; %bb.8:                                ; %next.266.preheader.i
    fmov	s0, w8
    stur	b0, [x1, #81]
    ldrb	w8, [x21, #4]
    cbz	w8, LBB6_21
; %bb.9:                                ; %next.266.1.i
    fmov	s0, w8
    stur	b0, [x1, #82]
    ldrb	w8, [x21, #5]
    cbz	w8, LBB6_22
; %bb.10:                               ; %next.266.2.i
    fmov	s0, w8
    stur	b0, [x1, #83]
    ldrb	w8, [x21, #6]
    cbz	w8, LBB6_23
; %bb.11:                               ; %next.266.3.i
    fmov	s0, w8
    stur	b0, [x1, #84]
    ldrb	w8, [x21, #7]
    cbz	w8, LBB6_24
LBB6_12:
    mov	x0, #0                          ; =0x0
    b	LBB6_20
LBB6_13:                                ; %next.495
Lloh98:
    adrp	x1, _x86_movzbq@PAGE
Lloh99:
    add	x1, x1, _x86_movzbq@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB6_19
; %bb.14:
    mov	w21, #56                        ; =0x38
LBB6_15:                                ; %bb.decode
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_19
; %bb.16:                               ; %next.513
    ldr	x0, [x19, #8]
    mov	w1, #49                         ; =0x31
    bl	_asmx_x86_register
    cmp	x0, x20
    b.ne	LBB6_19
; %bb.17:                               ; %next.524
    ldr	x0, [x19, #24]
    mov	x1, x21
    bl	_asmx_x86_register
    cmp	x0, x20
    b.ne	LBB6_19
; %bb.18:                               ; %next.536
Lloh100:
    adrp	x1, _x86_set_value@PAGE
Lloh101:
    add	x1, x1, _x86_set_value@PAGEOFF
    mov	x0, x23
    mov	x2, x22
    mov	x3, x20
    bl	_asmx_render
    movi.2d	v0, #0000000000000000
    b	LBB6_28
LBB6_19:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB6_20:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB6_21:
    mov	x21, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #2                          ; =0x2
    b	LBB6_25
LBB6_22:
    mov	x21, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #3                          ; =0x3
    b	LBB6_25
LBB6_23:
    mov	x21, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #4                          ; =0x4
    b	LBB6_25
LBB6_24:
    mov	x21, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #5                          ; =0x5
LBB6_25:                                ; %next.460
    strb	wzr, [x8, x20]
    ldr	x0, [x19, #8]
    mov	w1, #49                         ; =0x31
    bl	_asmx_x86_register
    cbz	x0, LBB6_20
; %bb.26:                               ; %next.468
    mov	x19, x0
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	_x86_read_condition
    cbz	x0, LBB6_20
; %bb.27:                               ; %next.479
    dup.2d	v0, x19
Lloh102:
    adrp	x8, lCPI6_0@PAGE
Lloh103:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh104:
    adrp	x8, lCPI6_1@PAGE
Lloh105:
    ldr	q2, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh106:
    adrp	x8, lCPI6_2@PAGE
Lloh107:
    ldr	q3, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh108:
    adrp	x8, lCPI6_3@PAGE
Lloh109:
    ldr	q4, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
LBB6_28:                                ; %common.ret.sink.split
    str	d0, [x24, #168]
    mov	w0, #1                          ; =0x1
    b	LBB6_20
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpLdr	Lloh108, Lloh109
    .loh AdrpAdrp	Lloh106, Lloh108
    .loh AdrpLdr	Lloh106, Lloh107
    .loh AdrpAdrp	Lloh104, Lloh106
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_mark_initial_tls
lCPI7_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI7_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_mark_initial_tls
    .p2align	2
_asmx_x86_mark_initial_tls:             ; @asmx_x86_mark_initial_tls
; %bb.0:                                ; %entry
Lloh110:
    adrp	x8, _x86_fs_name@PAGE
Lloh111:
    add	x8, x8, _x86_fs_name@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh112:
    adrp	x8, lCPI7_0@PAGE
Lloh113:
    ldr	q2, [x8, lCPI7_0@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh114:
    adrp	x8, lCPI7_1@PAGE
Lloh115:
    ldr	q3, [x8, lCPI7_1@PAGEOFF]
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    str	d0, [x1, x0]
    ret
    .loh AdrpLdr	Lloh114, Lloh115
    .loh AdrpAdrp	Lloh112, Lloh114
    .loh AdrpLdr	Lloh112, Lloh113
    .loh AdrpAdd	Lloh110, Lloh111
                                        ; -- End function
    .globl	_asmx_x86_initial_symbol        ; -- Begin function asmx_x86_initial_symbol
    .p2align	2
_asmx_x86_initial_symbol:               ; @asmx_x86_initial_symbol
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
    cbz	w8, LBB8_3
LBB8_1:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB8_4
; %bb.2:                                ; %next.568
                                        ;   in Loop: Header=BB8_1 Depth=1
    add	x0, x0, #1
    ldrb	w8, [x0]
    cbnz	w8, LBB8_1
LBB8_3:                                 ; %bb.invalid
    mov	x0, #0                          ; =0x0
    b	LBB8_7
LBB8_4:                                 ; %bb.model
Lloh116:
    adrp	x1, _x86_initial_relocation@PAGE
Lloh117:
    add	x1, x1, _x86_initial_relocation@PAGEOFF
    mov	x19, x0
    bl	_asmx_streq
    cbnz	x0, LBB8_6
; %bb.5:                                ; %next.578
Lloh118:
    adrp	x1, _x86_initial_relocation_lower@PAGE
Lloh119:
    add	x1, x1, _x86_initial_relocation_lower@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB8_3
LBB8_6:
    mov	x0, x19
LBB8_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_x86_module_symbol         ; -- Begin function asmx_x86_module_symbol
    .p2align	2
_asmx_x86_module_symbol:                ; @asmx_x86_module_symbol
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cbz	w8, LBB9_5
LBB9_1:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB9_3
; %bb.2:                                ; %next.599
                                        ;   in Loop: Header=BB9_1 Depth=1
    add	x0, x0, #1
    ldrb	w8, [x0]
    cbnz	w8, LBB9_1
    b	LBB9_5
LBB9_3:                                 ; %bb.model
    ldur	s0, [x0, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #21572                      ; =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	LBB9_5
; %bb.4:                                ; %next.609
    ldur	h0, [x0, #5]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #57311                      ; =0xdfdf
    and	x8, x8, x9
    mov	w9, #17990                      ; =0x4646
    cmp	x8, x9
    b.eq	LBB9_6
LBB9_5:                                 ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB9_6:                                 ; %common.ret
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_initial_tls
lCPI10_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI10_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI10_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI10_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_initial_tls
    .p2align	2
_asmx_x86_initial_tls:                  ; @asmx_x86_initial_tls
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
    mov	x23, x3
    mov	x20, x2
    mov	x21, x1
    mov	x19, x2
    ldrb	w8, [x19]
    cbz	w8, LBB10_3
LBB10_1:                                ; %bb.scan.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB10_4
; %bb.2:                                ; %next.568.i
                                        ;   in Loop: Header=BB10_1 Depth=1
    add	x19, x19, #1
    ldrb	w8, [x19]
    cbnz	w8, LBB10_1
LBB10_3:                                ; %common.ret.loopexit
    mov	x0, #0                          ; =0x0
    b	LBB10_9
LBB10_4:                                ; %bb.model.i
    mov	x22, x0
Lloh120:
    adrp	x1, _x86_initial_relocation@PAGE
Lloh121:
    add	x1, x1, _x86_initial_relocation@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbnz	x0, LBB10_6
; %bb.5:                                ; %next.578.i
Lloh122:
    adrp	x1, _x86_initial_relocation_lower@PAGE
Lloh123:
    add	x1, x1, _x86_initial_relocation_lower@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB10_9
LBB10_6:                                ; %next.629
    strb	wzr, [x19]
    mov	x0, x20
    bl	_asmx_is_data_name
    cbz	x0, LBB10_8
; %bb.7:                                ; %next.636
    dup.2d	v0, x23
Lloh124:
    adrp	x8, lCPI10_0@PAGE
Lloh125:
    ldr	q1, [x8, lCPI10_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh126:
    adrp	x8, lCPI10_1@PAGE
Lloh127:
    ldr	q2, [x8, lCPI10_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh128:
    adrp	x8, lCPI10_2@PAGE
Lloh129:
    ldr	q3, [x8, lCPI10_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh130:
    adrp	x8, lCPI10_3@PAGE
Lloh131:
    ldr	q4, [x8, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21, #8]
Lloh132:
    adrp	x1, _x86_tls_address@PAGE
Lloh133:
    add	x1, x1, _x86_tls_address@PAGEOFF
    mov	x0, x22
    mov	x2, x21
    mov	x3, x20
    bl	_asmx_render
LBB10_8:                                ; %bb.restore
    mov	w8, #64                         ; =0x40
    strb	w8, [x19]
LBB10_9:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpLdr	Lloh130, Lloh131
    .loh AdrpAdrp	Lloh128, Lloh130
    .loh AdrpLdr	Lloh128, Lloh129
    .loh AdrpAdrp	Lloh126, Lloh128
    .loh AdrpLdr	Lloh126, Lloh127
    .loh AdrpAdrp	Lloh124, Lloh126
    .loh AdrpLdr	Lloh124, Lloh125
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_address
lCPI11_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI11_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI11_2:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI11_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_address
    .p2align	2
_asmx_x86_address:                      ; @asmx_x86_address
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
    ldr	x19, [x1]
    ldr	x8, [x3, #32]
    cmp	x8, x19
    b.ne	LBB11_4
; %bb.1:
    mov	x23, x19
    ldrb	w8, [x23]
    cbz	w8, LBB11_42
LBB11_2:                                ; %bb.scan.i.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB11_8
; %bb.3:                                ; %next.599.i.i
                                        ;   in Loop: Header=BB11_2 Depth=1
    add	x23, x23, #1
    ldrb	w8, [x23]
    cbnz	w8, LBB11_2
    b	LBB11_42
LBB11_4:                                ; %next.670
Lloh134:
    adrp	x8, _x86_fs_name@PAGE
Lloh135:
    add	x8, x8, _x86_fs_name@PAGEOFF
    cmp	x19, x8
    b.ne	LBB11_15
; %bb.5:                                ; %bb.initial_pointer
    cmp	x2, #5
    b.eq	LBB11_23
; %bb.6:                                ; %bb.initial_pointer
    cmp	x2, #6
    b.ne	LBB11_42
; %bb.7:                                ; %next.809
    ldr	x19, [x1, #16]
Lloh136:
    adrp	x22, _x86_initial_tls_slot@PAGE
Lloh137:
    add	x22, x22, _x86_initial_tls_slot@PAGEOFF
    b	LBB11_24
LBB11_8:                                ; %bb.model.i.i
    ldur	s0, [x23, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #21572                      ; =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	LBB11_42
; %bb.9:                                ; %next.609.i.i
    ldur	h0, [x23, #5]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #57311                      ; =0xdfdf
    and	x8, x8, x9
    mov	w9, #17990                      ; =0x4646
    cmp	x8, x9
    b.ne	LBB11_42
; %bb.10:                               ; %next.996.i
    mov	x8, x23
    ldrb	w9, [x8, #7]!
    cbz	w9, LBB11_44
; %bb.11:                               ; %next.996.i
    cmp	w9, #45
    b.eq	LBB11_13
; %bb.12:                               ; %next.996.i
    cmp	w9, #43
    b.ne	LBB11_42
LBB11_13:                               ; %next.1012.i
    mov	x20, x0
    mov	x0, x8
    mov	x24, x3
    mov	x1, x3
    bl	_asmx_literal
    cbz	x0, LBB11_43
; %bb.14:
Lloh138:
    adrp	x21, _x86_tls_displaced@PAGE
Lloh139:
    add	x21, x21, _x86_tls_displaced@PAGEOFF
    b	LBB11_45
LBB11_15:                               ; %next.676
    mov	x23, x2
    mov	x22, x1
    mov	x20, x3
    mov	x21, x0
Lloh140:
    adrp	x1, _x86_fs_name@PAGE
Lloh141:
    add	x1, x1, _x86_fs_name@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB11_21
; %bb.16:                               ; %bb.thread_pointer
    cmp	x23, #3
    b.ne	LBB11_42
; %bb.17:                               ; %next.931.i
    ldr	x8, [x22, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB11_42
; %bb.18:                               ; %next.939.i
    ldr	x19, [x22, #16]
    mov	x24, x19
    mov	x1, x20
    ldrb	w8, [x24]
    cbz	w8, LBB11_42
LBB11_19:                               ; %bb.modifier.i.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB11_34
; %bb.20:                               ; %next.971.i.i
                                        ;   in Loop: Header=BB11_19 Depth=1
    add	x24, x24, #1
    ldrb	w8, [x24]
    cbnz	w8, LBB11_19
    b	LBB11_42
LBB11_21:                               ; %next.683
    ldrb	w8, [x19]
    cmp	w8, #40
    mov	x1, x20
    mov	x3, x23
    b.ne	LBB11_25
; %bb.22:
    mov	x2, x22
    mov	x22, #0                         ; =0x0
Lloh142:
    adrp	x19, _x86_zero_offset@PAGE
Lloh143:
    add	x19, x19, _x86_zero_offset@PAGEOFF
    b	LBB11_27
LBB11_23:
Lloh144:
    adrp	x22, _x86_initial_tls_slot@PAGE
Lloh145:
    add	x22, x22, _x86_initial_tls_slot@PAGEOFF
Lloh146:
    adrp	x19, _x86_zero_offset@PAGE
Lloh147:
    add	x19, x19, _x86_zero_offset@PAGEOFF
LBB11_24:                               ; %bb.ready
    dup.2d	v0, x22
Lloh148:
    adrp	x8, lCPI11_2@PAGE
Lloh149:
    ldr	q1, [x8, lCPI11_2@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh150:
    adrp	x8, lCPI11_3@PAGE
Lloh151:
    ldr	q3, [x8, lCPI11_3@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh152:
    adrp	x8, lCPI11_1@PAGE
Lloh153:
    ldr	q5, [x8, lCPI11_1@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh154:
    adrp	x8, lCPI11_0@PAGE
Lloh155:
    ldr	q7, [x8, lCPI11_0@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x19
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x3, #16]
    b	LBB11_43
LBB11_25:                               ; %next.689
    cmp	x3, #4
    b.lo	LBB11_42
; %bb.26:                               ; %next.693
    mov	x0, x19
    bl	_asmx_literal
    mov	x2, x22
    mov	x1, x20
    cmp	x0, #0
    csel	x22, x19, xzr, eq
    add	x2, x2, #8
    sub	x3, x23, #1
LBB11_27:                               ; %bb.base
    ldr	x8, [x2]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB11_42
; %bb.28:                               ; %next.715
    cmp	x3, #3
    b.ne	LBB11_41
; %bb.29:                               ; %next.719
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB11_42
; %bb.30:                               ; %next.727
    ldr	x23, [x2, #8]
Lloh156:
    adrp	x1, _x86_rip_name@PAGE
Lloh157:
    add	x1, x1, _x86_rip_name@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB11_51
; %bb.31:                               ; %bb.pc_relative
    cbz	x22, LBB11_42
; %bb.32:                               ; %next.761
    mov	x0, x21
    mov	x1, x20
    mov	x2, x22
    bl	_x86_rip_relative
    cbz	x0, LBB11_43
; %bb.33:
Lloh158:
    adrp	x22, _x86_rip_slot@PAGE
Lloh159:
    add	x22, x22, _x86_rip_slot@PAGEOFF
    b	LBB11_47
LBB11_34:                               ; %bb.suffix.i.i
    ldur	s0, [x24, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #20564                      ; =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	LBB11_42
; %bb.35:                               ; %next.981.i.i
    ldrb	w8, [x24, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	LBB11_42
; %bb.36:                               ; %bb.address.i.i
    mov	x0, x24
    ldrb	w8, [x0, #6]!
    cbz	w8, LBB11_53
; %bb.37:                               ; %bb.address.i.i
    cmp	w8, #45
    b.eq	LBB11_39
; %bb.38:                               ; %bb.address.i.i
    cmp	w8, #43
    b.ne	LBB11_42
LBB11_39:                               ; %next.1012.i.i
    bl	_asmx_literal
    cbz	x0, LBB11_43
; %bb.40:
Lloh160:
    adrp	x23, _x86_tls_displaced@PAGE
Lloh161:
    add	x23, x23, _x86_tls_displaced@PAGEOFF
    b	LBB11_54
LBB11_41:                               ; %bb.indexed
    cbz	x22, LBB11_49
LBB11_42:                               ; %common.ret.loopexit100
    mov	x0, #0                          ; =0x0
LBB11_43:                               ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB11_44:
    mov	x24, x3
    mov	x20, x0
Lloh162:
    adrp	x21, _x86_tls_address@PAGE
Lloh163:
    add	x21, x21, _x86_tls_address@PAGEOFF
LBB11_45:                               ; %bb.named.i
    strb	wzr, [x23]
    mov	x0, x19
    bl	_asmx_is_data_name
    cbz	x0, LBB11_48
; %bb.46:                               ; %x86_tls_symbol.exit
Lloh164:
    adrp	x22, _x86_tls_slot@PAGE
Lloh165:
    add	x22, x22, _x86_tls_slot@PAGEOFF
    fmov	d0, x22
Lloh166:
    adrp	x8, lCPI11_0@PAGE
Lloh167:
    ldr	q1, [x8, lCPI11_0@PAGEOFF]
    dup.2d	v2, x22
    ushl.2d	v1, v2, v1
Lloh168:
    adrp	x8, lCPI11_1@PAGE
Lloh169:
    ldr	q3, [x8, lCPI11_1@PAGEOFF]
    ushl.2d	v2, v2, v3
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    xtn.2s	v1, v1
    mov.s	w9, v1[1]
    mov.b	v1[1], w9
    mov.b	v1[2], v2[0]
    mov.b	v1[3], w8
    zip1.2s	v0, v0, v1
    mov	x2, x24
    str	d0, [x24, #8]
    mov	x0, x20
    mov	x1, x21
    mov	x20, x24
    mov	x3, x19
    bl	_asmx_render
    mov	w8, #64                         ; =0x40
    strb	w8, [x23]
    cbz	x0, LBB11_43
LBB11_47:
Lloh170:
    adrp	x19, _x86_zero_offset@PAGE
Lloh171:
    add	x19, x19, _x86_zero_offset@PAGEOFF
    mov	x3, x20
    b	LBB11_24
LBB11_48:                               ; %x86_tls_symbol.exit.thread66
    mov	w8, #64                         ; =0x40
    strb	w8, [x23]
    b	LBB11_43
LBB11_49:                               ; %next.747
    mov	x0, x21
    bl	_x86_indexed_address
    cbz	x0, LBB11_43
; %bb.50:
Lloh172:
    adrp	x22, _x86_index_slot@PAGE
Lloh173:
    add	x22, x22, _x86_index_slot@PAGEOFF
    mov	x3, x20
    b	LBB11_24
LBB11_51:                               ; %next.737
    cbnz	x22, LBB11_42
; %bb.52:                               ; %next.739
    mov	x0, x23
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    mov	x22, x0
    mov	x0, x21
    mov	x3, x20
    cbnz	x22, LBB11_24
    b	LBB11_42
LBB11_53:
Lloh174:
    adrp	x23, _x86_tls_address@PAGE
Lloh175:
    add	x23, x23, _x86_tls_address@PAGEOFF
LBB11_54:                               ; %bb.named.i.i
    strb	wzr, [x24]
    mov	x0, x19
    bl	_asmx_is_data_name
    cbz	x0, LBB11_56
; %bb.55:                               ; %x86_fs_address.exit
Lloh176:
    adrp	x22, _x86_tls_slot@PAGE
Lloh177:
    add	x22, x22, _x86_tls_slot@PAGEOFF
    fmov	d0, x22
Lloh178:
    adrp	x8, lCPI11_0@PAGE
Lloh179:
    ldr	q1, [x8, lCPI11_0@PAGEOFF]
    dup.2d	v2, x22
    ushl.2d	v1, v2, v1
Lloh180:
    adrp	x8, lCPI11_1@PAGE
Lloh181:
    ldr	q3, [x8, lCPI11_1@PAGEOFF]
    ushl.2d	v2, v2, v3
    xtn.2s	v2, v2
    mov.s	w8, v2[1]
    xtn.2s	v1, v1
    mov.s	w9, v1[1]
    mov.b	v1[1], w9
    mov.b	v1[2], v2[0]
    mov.b	v1[3], w8
    zip1.2s	v0, v0, v1
    mov	x2, x20
    str	d0, [x20, #8]
    mov	x0, x21
    mov	x1, x23
    mov	x3, x19
    bl	_asmx_render
    mov	w8, #64                         ; =0x40
    strb	w8, [x24]
    cbnz	x0, LBB11_47
    b	LBB11_43
LBB11_56:                               ; %x86_fs_address.exit.thread61
    mov	w8, #64                         ; =0x40
    strb	w8, [x24]
    b	LBB11_43
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpLdr	Lloh154, Lloh155
    .loh AdrpAdrp	Lloh152, Lloh154
    .loh AdrpLdr	Lloh152, Lloh153
    .loh AdrpAdrp	Lloh150, Lloh152
    .loh AdrpLdr	Lloh150, Lloh151
    .loh AdrpAdrp	Lloh148, Lloh150
    .loh AdrpLdr	Lloh148, Lloh149
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpAdd	Lloh160, Lloh161
    .loh AdrpAdd	Lloh162, Lloh163
    .loh AdrpLdr	Lloh168, Lloh169
    .loh AdrpAdrp	Lloh166, Lloh168
    .loh AdrpLdr	Lloh166, Lloh167
    .loh AdrpAdd	Lloh164, Lloh165
    .loh AdrpAdd	Lloh170, Lloh171
    .loh AdrpAdd	Lloh172, Lloh173
    .loh AdrpAdd	Lloh174, Lloh175
    .loh AdrpLdr	Lloh180, Lloh181
    .loh AdrpAdrp	Lloh178, Lloh180
    .loh AdrpLdr	Lloh178, Lloh179
    .loh AdrpAdd	Lloh176, Lloh177
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_indexed_address
lCPI12_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI12_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI12_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI12_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_indexed_address
    .p2align	2
_x86_indexed_address:                   ; @x86_indexed_address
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
    cmp	x3, #4
    b.lo	LBB12_17
; %bb.1:                                ; %next.828
    mov	x22, x3
    mov	x19, x1
    mov	x20, x0
    mov	x23, x2
    ldr	x0, [x23, #8]!
    ldrb	w8, [x0]
    cmp	w8, #44
    b.ne	LBB12_3
; %bb.2:
Lloh182:
    adrp	x21, _x86_zero_offset@PAGE
Lloh183:
    add	x21, x21, _x86_zero_offset@PAGEOFF
    b	LBB12_5
LBB12_3:                                ; %next.836
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB12_17
; %bb.4:                                ; %next.842
    mov	x21, x0
    sub	x22, x22, #1
    mov	x2, x23
LBB12_5:                                ; %bb.punctuation
    orr	x8, x22, #0x2
    cmp	x8, #6
    b.ne	LBB12_17
; %bb.6:                                ; %next.856
    ldr	x8, [x2, #8]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB12_17
; %bb.7:                                ; %next.864
    ldr	x0, [x2, #16]
    mov	w1, #56                         ; =0x38
    mov	x23, x2
    bl	_asmx_x86_register
    cbz	x0, LBB12_17
; %bb.8:                                ; %next.872
    mov	x8, x23
    ldr	x9, [x23, #24]
    cmp	x22, #4
    b.ne	LBB12_12
; %bb.9:
    mov	w8, #0                          ; =0x0
LBB12_10:                               ; %bb.close
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	LBB12_17
; %bb.11:                               ; %next.902
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    dup.2d	v1, x21
Lloh184:
    adrp	x8, lCPI12_0@PAGE
Lloh185:
    ldr	q2, [x8, lCPI12_0@PAGEOFF]
    ushl.2d	v3, v1, v2
Lloh186:
    adrp	x8, lCPI12_2@PAGE
Lloh187:
    ldr	q4, [x8, lCPI12_2@PAGEOFF]
    ushl.2d	v5, v1, v4
Lloh188:
    adrp	x8, lCPI12_3@PAGE
Lloh189:
    ldr	q6, [x8, lCPI12_3@PAGEOFF]
    ushl.2d	v7, v1, v6
    uzp1.4s	v5, v7, v5
Lloh190:
    adrp	x8, lCPI12_1@PAGE
Lloh191:
    ldr	q7, [x8, lCPI12_1@PAGEOFF]
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v5
    xtn.8b	v1, v1
    stp	d0, d1, [x19]
    dup.2d	v0, x0
    ushl.2d	v1, v0, v2
    ushl.2d	v2, v0, v7
    ushl.2d	v3, v0, v4
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
Lloh192:
    adrp	x1, _x86_index_address@PAGE
Lloh193:
    add	x1, x1, _x86_index_address@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_asmx_render
LBB12_12:                               ; %next.876
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB12_17
; %bb.13:                               ; %next.882
    ldr	x8, [x8, #32]
    mov	x22, x0
    mov	x0, x8
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB12_17
; %bb.14:                               ; %next.891
    ldr	x8, [x19]
    sub	x9, x8, #1
    eor	x10, x8, x9
    cmp	x10, x9
    b.ls	LBB12_17
; %bb.15:                               ; %next.891.split
    rbit	x8, x8
    clz	x8, x8
    cmp	x8, #3
    b.hi	LBB12_17
; %bb.16:                               ; %bb.end_scale
    mov	x0, x22
    ldr	x9, [x23, #40]
    b	LBB12_10
LBB12_17:                               ; %common.ret
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh182, Lloh183
    .loh AdrpAdd	Lloh192, Lloh193
    .loh AdrpLdr	Lloh190, Lloh191
    .loh AdrpAdrp	Lloh188, Lloh190
    .loh AdrpLdr	Lloh188, Lloh189
    .loh AdrpAdrp	Lloh186, Lloh188
    .loh AdrpLdr	Lloh186, Lloh187
    .loh AdrpAdrp	Lloh184, Lloh186
    .loh AdrpLdr	Lloh184, Lloh185
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_fs_address
lCPI13_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI13_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_fs_address
    .p2align	2
_x86_fs_address:                        ; @x86_fs_address
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #3
    b.ne	LBB13_5
; %bb.1:                                ; %next.931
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
    ldr	x8, [x2, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB13_13
; %bb.2:                                ; %next.939
    ldr	x19, [x2, #16]
    mov	x22, x19
    ldrb	w8, [x22]
    cbz	w8, LBB13_13
LBB13_3:                                ; %bb.modifier.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB13_6
; %bb.4:                                ; %next.971.i
                                        ;   in Loop: Header=BB13_3 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, LBB13_3
    b	LBB13_13
LBB13_5:
    mov	x0, #0                          ; =0x0
    ret
LBB13_6:                                ; %bb.suffix.i
    ldur	s0, [x22, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #20564                      ; =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	LBB13_13
; %bb.7:                                ; %next.981.i
    ldrb	w8, [x22, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	LBB13_13
; %bb.8:                                ; %bb.address.i
    mov	x8, x22
    ldrb	w9, [x8, #6]!
    cbz	w9, LBB13_15
; %bb.9:                                ; %bb.address.i
    cmp	w9, #45
    b.eq	LBB13_11
; %bb.10:                               ; %bb.address.i
    cmp	w9, #43
    b.ne	LBB13_13
LBB13_11:                               ; %next.1012.i
    mov	x20, x0
    mov	x0, x8
    mov	x23, x1
    bl	_asmx_literal
    cbz	x0, LBB13_14
; %bb.12:
Lloh194:
    adrp	x21, _x86_tls_displaced@PAGE
Lloh195:
    add	x21, x21, _x86_tls_displaced@PAGEOFF
    b	LBB13_16
LBB13_13:                               ; %common.ret.loopexit
    mov	x0, #0                          ; =0x0
LBB13_14:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB13_15:
    mov	x20, x0
    mov	x23, x1
Lloh196:
    adrp	x21, _x86_tls_address@PAGE
Lloh197:
    add	x21, x21, _x86_tls_address@PAGEOFF
LBB13_16:                               ; %bb.named.i
    strb	wzr, [x22]
    mov	x0, x19
    bl	_asmx_is_data_name
    cbz	x0, LBB13_18
; %bb.17:                               ; %next.1027.i
Lloh198:
    adrp	x8, _x86_tls_slot@PAGE
Lloh199:
    add	x8, x8, _x86_tls_slot@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
Lloh200:
    adrp	x8, lCPI13_0@PAGE
Lloh201:
    ldr	q2, [x8, lCPI13_0@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh202:
    adrp	x8, lCPI13_1@PAGE
Lloh203:
    ldr	q3, [x8, lCPI13_1@PAGEOFF]
    ushl.2d	v0, v0, v3
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    mov	x2, x23
    str	d0, [x23, #8]
    mov	x0, x20
    mov	x1, x21
    mov	x3, x19
    bl	_asmx_render
LBB13_18:                               ; %bb.restore.i
    mov	w8, #64                         ; =0x40
    strb	w8, [x22]
    b	LBB13_14
    .loh AdrpAdd	Lloh194, Lloh195
    .loh AdrpAdd	Lloh196, Lloh197
    .loh AdrpLdr	Lloh202, Lloh203
    .loh AdrpAdrp	Lloh200, Lloh202
    .loh AdrpLdr	Lloh200, Lloh201
    .loh AdrpAdd	Lloh198, Lloh199
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_tls_symbol
lCPI14_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI14_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI14_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI14_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_tls_symbol
    .p2align	2
_x86_tls_symbol:                        ; @x86_tls_symbol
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
    mov	x22, x2
    cbz	x4, LBB14_5
; %bb.1:                                ; %bb.scan.i
    ldrb	w8, [x22]
    cbz	w8, LBB14_21
LBB14_2:                                ; %bb.scan.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB14_11
; %bb.3:                                ; %next.599.i
                                        ;   in Loop: Header=BB14_2 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, LBB14_2
    b	LBB14_21
LBB14_4:                                ; %next.971
                                        ;   in Loop: Header=BB14_5 Depth=1
    add	x22, x22, #1
LBB14_5:                                ; %bb.modifier
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x22]
    cbz	w8, LBB14_21
; %bb.6:                                ; %bb.modifier
                                        ;   in Loop: Header=BB14_5 Depth=1
    cmp	w8, #64
    b.ne	LBB14_4
; %bb.7:                                ; %bb.suffix
    ldur	s0, [x22, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #20564                      ; =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	LBB14_21
; %bb.8:                                ; %next.981
    ldrb	w8, [x22, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	LBB14_21
; %bb.9:                                ; %bb.address
    add	x8, x22, #6
    ldrb	w9, [x8]
    cbnz	w9, LBB14_14
LBB14_10:
    mov	x24, x3
    mov	x19, x0
    mov	x23, x1
Lloh204:
    adrp	x20, _x86_tls_address@PAGE
Lloh205:
    add	x20, x20, _x86_tls_address@PAGEOFF
    b	LBB14_18
LBB14_11:                               ; %bb.model.i
    ldur	s0, [x22, #1]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #-538976289                 ; =0xdfdfdfdf
    and	x8, x8, x9
    mov	w9, #21572                      ; =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	LBB14_21
; %bb.12:                               ; %next.609.i
    ldur	h0, [x22, #5]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #57311                      ; =0xdfdf
    and	x8, x8, x9
    mov	w9, #17990                      ; =0x4646
    cmp	x8, x9
    b.ne	LBB14_21
; %bb.13:                               ; %next.996
    add	x8, x22, #7
    ldrb	w9, [x8]
    cbz	w9, LBB14_10
LBB14_14:                               ; %bb.addend
    cmp	w9, #45
    b.eq	LBB14_16
; %bb.15:                               ; %bb.addend
    cmp	w9, #43
    b.ne	LBB14_21
LBB14_16:                               ; %next.1012
    mov	x24, x3
    mov	x19, x0
    mov	x21, x2
    mov	x0, x8
    mov	x23, x1
    bl	_asmx_literal
    cbz	x0, LBB14_22
; %bb.17:
Lloh206:
    adrp	x20, _x86_tls_displaced@PAGE
Lloh207:
    add	x20, x20, _x86_tls_displaced@PAGEOFF
    mov	x2, x21
LBB14_18:                               ; %bb.named
    strb	wzr, [x22]
    mov	x21, x2
    mov	x0, x2
    bl	_asmx_is_data_name
    cbz	x0, LBB14_20
; %bb.19:                               ; %next.1027
    dup.2d	v0, x24
Lloh208:
    adrp	x8, lCPI14_0@PAGE
Lloh209:
    ldr	q1, [x8, lCPI14_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh210:
    adrp	x8, lCPI14_1@PAGE
Lloh211:
    ldr	q2, [x8, lCPI14_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh212:
    adrp	x8, lCPI14_2@PAGE
Lloh213:
    ldr	q3, [x8, lCPI14_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh214:
    adrp	x8, lCPI14_3@PAGE
Lloh215:
    ldr	q4, [x8, lCPI14_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x23
    str	d0, [x23, #8]
    mov	x0, x19
    mov	x1, x20
    mov	x3, x21
    bl	_asmx_render
LBB14_20:                               ; %bb.restore
    mov	w8, #64                         ; =0x40
    strb	w8, [x22]
    b	LBB14_22
LBB14_21:                               ; %common.ret.loopexit57
    mov	x0, #0                          ; =0x0
LBB14_22:                               ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh204, Lloh205
    .loh AdrpAdd	Lloh206, Lloh207
    .loh AdrpLdr	Lloh214, Lloh215
    .loh AdrpAdrp	Lloh212, Lloh214
    .loh AdrpLdr	Lloh212, Lloh213
    .loh AdrpAdrp	Lloh210, Lloh212
    .loh AdrpLdr	Lloh210, Lloh211
    .loh AdrpAdrp	Lloh208, Lloh210
    .loh AdrpLdr	Lloh208, Lloh209
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_tls_pointer
lCPI15_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI15_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI15_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI15_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_x86_tls_pointer
    .p2align	2
_asmx_lower_x86_tls_pointer:            ; @asmx_lower_x86_tls_pointer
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
    mov	x19, x2
    ldr	x20, [x4, #160]
    ldr	x23, [x2]
    cbz	x20, LBB15_5
; %bb.1:                                ; %bb.complete_pointer
    cmp	x3, #7
    b.ne	LBB15_27
; %bb.2:                                ; %next.1132
    mov	x22, x0
    mov	x21, x1
    mov	x24, x4
Lloh216:
    adrp	x1, _x86_lea_q@PAGE
Lloh217:
    add	x1, x1, _x86_lea_q@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB15_14
; %bb.3:                                ; %bb.complete_address.thread
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB15_27
; %bb.4:                                ; %next.1162
    mov	x25, x0
    ldr	x0, [x19, #24]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cmp	x0, x20
    b.eq	LBB15_17
    b	LBB15_27
LBB15_5:                                ; %next.1058
    cmp	x3, #6
    b.ne	LBB15_13
; %bb.6:                                ; %next.1062
    mov	x21, x0
    mov	x20, x1
    mov	x22, x4
Lloh218:
    adrp	x1, _x86_move_q@PAGE
Lloh219:
    add	x1, x1, _x86_move_q@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB15_28
; %bb.7:                                ; %next.1070
    ldr	x0, [x19, #8]
Lloh220:
    adrp	x1, _x86_fs_name@PAGE
Lloh221:
    add	x1, x1, _x86_fs_name@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB15_28
; %bb.8:                                ; %next.1080
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	LBB15_13
; %bb.9:                                ; %next.1088
    ldr	x0, [x19, #24]
Lloh222:
    adrp	x1, _x86_zero_offset@PAGE
Lloh223:
    add	x1, x1, _x86_zero_offset@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB15_28
; %bb.10:                               ; %next.1098
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB15_27
; %bb.11:                               ; %next.1106
    ldr	x0, [x19, #40]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB15_27
; %bb.12:                               ; %next.1114
    mov	x3, x0
    dup.2d	v0, x0
Lloh224:
    adrp	x8, lCPI15_0@PAGE
Lloh225:
    ldr	q1, [x8, lCPI15_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh226:
    adrp	x8, lCPI15_1@PAGE
Lloh227:
    ldr	q2, [x8, lCPI15_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh228:
    adrp	x8, lCPI15_2@PAGE
Lloh229:
    ldr	q3, [x8, lCPI15_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh230:
    adrp	x8, lCPI15_3@PAGE
Lloh231:
    ldr	q4, [x8, lCPI15_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #160]
Lloh232:
    adrp	x1, _x86_tls_kill_base@PAGE
Lloh233:
    add	x1, x1, _x86_tls_kill_base@PAGEOFF
    mov	x0, x21
    mov	x2, x20
    bl	_asmx_render
    b	LBB15_26
LBB15_13:
    mov	x0, #0                          ; =0x0
    b	LBB15_28
LBB15_14:                               ; %next.1140
    mov	x25, x0
Lloh234:
    adrp	x1, _x86_add_q@PAGE
Lloh235:
    add	x1, x1, _x86_add_q@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB15_27
; %bb.15:                               ; %bb.complete_address
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB15_27
; %bb.16:                               ; %bb.initial_rip
    ldr	x0, [x19, #24]
Lloh236:
    adrp	x1, _x86_rip_name@PAGE
Lloh237:
    add	x1, x1, _x86_rip_name@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB15_27
LBB15_17:                               ; %bb.closing_paren
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB15_27
; %bb.18:                               ; %next.1187
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB15_27
; %bb.19:                               ; %next.1195
    ldr	x0, [x19, #48]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB15_27
; %bb.20:                               ; %next.1203
    mov	x3, x0
    ldr	x2, [x19, #8]
    cbz	x25, LBB15_22
; %bb.21:                               ; %next.1207
    mov	x0, x22
    mov	x1, x21
    mov	x4, #0                          ; =0x0
    bl	_x86_tls_symbol
    b	LBB15_24
LBB15_22:                               ; %bb.initial_tls
    cmp	x3, x20
    b.ne	LBB15_27
; %bb.23:                               ; %next.1222
    mov	x0, x22
    mov	x1, x21
    mov	x3, x20
    bl	_asmx_x86_initial_tls
    movi.2d	v0, #0000000000000000
    str	d0, [x24, #40]
LBB15_24:                               ; %bb.validated
    cbz	x0, LBB15_27
; %bb.25:                               ; %next.1235
    movi.2d	v0, #0000000000000000
    str	d0, [x24, #160]
LBB15_26:                               ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB15_28
LBB15_27:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB15_28:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh216, Lloh217
    .loh AdrpAdd	Lloh218, Lloh219
    .loh AdrpAdd	Lloh220, Lloh221
    .loh AdrpAdd	Lloh222, Lloh223
    .loh AdrpAdd	Lloh232, Lloh233
    .loh AdrpLdr	Lloh230, Lloh231
    .loh AdrpAdrp	Lloh228, Lloh230
    .loh AdrpLdr	Lloh228, Lloh229
    .loh AdrpAdrp	Lloh226, Lloh228
    .loh AdrpLdr	Lloh226, Lloh227
    .loh AdrpAdrp	Lloh224, Lloh226
    .loh AdrpLdr	Lloh224, Lloh225
    .loh AdrpAdd	Lloh234, Lloh235
    .loh AdrpAdd	Lloh236, Lloh237
    .cfi_endproc
                                        ; -- End function
    .globl	_x86_rip_relative               ; -- Begin function x86_rip_relative
    .p2align	2
_x86_rip_relative:                      ; @x86_rip_relative
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #80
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
    mov	x19, x2
    mov	x20, x1
    mov	x22, x0
    mov	x21, x2
    ldrb	w23, [x21]
    cbz	w23, LBB16_4
LBB16_1:                                ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w23, #43
    b.eq	LBB16_6
; %bb.2:                                ; %bb.scan
                                        ;   in Loop: Header=BB16_1 Depth=1
    cmp	w23, #45
    b.eq	LBB16_6
; %bb.3:                                ; %next.1257
                                        ;   in Loop: Header=BB16_1 Depth=1
    add	x21, x21, #1
    ldrb	w23, [x21]
    cbnz	w23, LBB16_1
LBB16_4:                                ; %bb.direct
    mov	x0, x19
    bl	_asmx_is_data_name
    cbz	x0, LBB16_10
; %bb.5:                                ; %next.1264
Lloh238:
    adrp	x1, _x86_rip_address@PAGE
Lloh239:
    add	x1, x1, _x86_rip_address@PAGEOFF
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #80
    b	_asmx_render
LBB16_6:                                ; %bb.displaced
    mov	x0, x21
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB16_10
; %bb.7:                                ; %next.1283
    fmov	s0, w23
    str	q0, [sp]                        ; 16-byte Spill
    strb	wzr, [x21]
    mov	x0, x19
    bl	_asmx_is_data_name
    cbz	x0, LBB16_9
; %bb.8:                                ; %next.1290
Lloh240:
    adrp	x1, _x86_rip_displaced@PAGE
Lloh241:
    add	x1, x1, _x86_rip_displaced@PAGEOFF
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
    ldr	q0, [sp]                        ; 16-byte Reload
    str	b0, [x21]
    b	LBB16_11
LBB16_9:                                ; %bb.bad_name
    ldr	q0, [sp]                        ; 16-byte Reload
    str	b0, [x21]
LBB16_10:                               ; %common.ret
    mov	x0, #0                          ; =0x0
LBB16_11:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #80
    ret
    .loh AdrpAdd	Lloh238, Lloh239
    .loh AdrpAdd	Lloh240, Lloh241
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_lea
lCPI17_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI17_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI17_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI17_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_lea
    .p2align	2
_x86_lea:                               ; @x86_lea
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x3, #12
    cmn	x8, #6
    b.hs	LBB17_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB17_2:                                ; %next.1319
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
    mov	x22, x2
    mov	x24, x3
    mov	x21, x0
    mov	x19, x1
    ldr	x23, [x2]
Lloh242:
    adrp	x1, _x86_lea_q@PAGE
Lloh243:
    add	x1, x1, _x86_lea_q@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    mov	x20, x0
    cbnz	x0, LBB17_4
; %bb.3:                                ; %next.1329
Lloh244:
    adrp	x1, _x86_lea_l@PAGE
Lloh245:
    add	x1, x1, _x86_lea_l@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB17_12
LBB17_4:                                ; %bb.operands
    mov	x23, x22
    ldr	x0, [x23, #8]!
Lloh246:
    adrp	x1, _x86_fs_name@PAGE
Lloh247:
    add	x1, x1, _x86_fs_name@PAGEOFF
    bl	_asmx_streq
    cbnz	x0, LBB17_11
; %bb.5:                                ; %next.1347
    sub	x24, x24, #3
    lsl	x8, x24, #3
    ldr	x9, [x23, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB17_11
; %bb.6:                                ; %next.1362
    add	x8, x22, x8
    ldr	x0, [x8, #16]
    mov	w8, #56                         ; =0x38
    mov	w9, #52                         ; =0x34
    cmp	x20, #0
    csel	x1, x9, x8, eq
    bl	_asmx_x86_register
    cbz	x0, LBB17_12
; %bb.7:                                ; %next.1376
    mov	x22, x0
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB17_12
; %bb.8:                                ; %next.1389
    dup.2d	v0, x22
Lloh248:
    adrp	x8, lCPI17_0@PAGE
Lloh249:
    ldr	q1, [x8, lCPI17_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh250:
    adrp	x8, lCPI17_1@PAGE
Lloh251:
    ldr	q2, [x8, lCPI17_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh252:
    adrp	x8, lCPI17_2@PAGE
Lloh253:
    ldr	q3, [x8, lCPI17_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh254:
    adrp	x8, lCPI17_3@PAGE
Lloh255:
    ldr	q4, [x8, lCPI17_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x19
    str	d0, [x19, #8]
Lloh256:
    adrp	x1, _x86_lea_address@PAGE
Lloh257:
    add	x1, x1, _x86_lea_address@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbnz	x20, LBB17_10
; %bb.9:                                ; %next.1403
Lloh258:
    adrp	x1, _x86_load_trunc@PAGE
Lloh259:
    add	x1, x1, _x86_load_trunc@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB17_10:
    mov	w0, #1                          ; =0x1
    b	LBB17_12
LBB17_11:
    mov	x0, #0                          ; =0x0
LBB17_12:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh242, Lloh243
    .loh AdrpAdd	Lloh244, Lloh245
    .loh AdrpAdd	Lloh246, Lloh247
    .loh AdrpAdd	Lloh256, Lloh257
    .loh AdrpLdr	Lloh254, Lloh255
    .loh AdrpAdrp	Lloh252, Lloh254
    .loh AdrpLdr	Lloh252, Lloh253
    .loh AdrpAdrp	Lloh250, Lloh252
    .loh AdrpLdr	Lloh250, Lloh251
    .loh AdrpAdrp	Lloh248, Lloh250
    .loh AdrpLdr	Lloh248, Lloh249
    .loh AdrpAdd	Lloh258, Lloh259
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_got
lCPI18_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI18_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI18_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI18_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_got
    .p2align	2
_x86_got:                               ; @x86_got
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #7
    b.ne	LBB18_12
; %bb.1:                                ; %next.1422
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
    mov	x22, x1
    ldr	x0, [x2]
Lloh260:
    adrp	x1, _x86_move_q@PAGE
Lloh261:
    add	x1, x1, _x86_move_q@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB18_11
; %bb.2:                                ; %next.1432
    ldr	x0, [x20, #24]
Lloh262:
    adrp	x1, _x86_rip_name@PAGE
Lloh263:
    add	x1, x1, _x86_rip_name@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB18_11
; %bb.3:                                ; %next.1442
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB18_10
; %bb.4:                                ; %next.1450
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB18_10
; %bb.5:                                ; %next.1458
    ldr	x8, [x20, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB18_10
; %bb.6:                                ; %next.1466
    ldr	x0, [x20, #48]
    mov	w1, #56                         ; =0x38
    bl	_asmx_x86_register
    cbz	x0, LBB18_11
; %bb.7:                                ; %next.1474
    ldr	x21, [x20, #8]
    mov	x20, x21
    ldrb	w8, [x20]
    cbz	w8, LBB18_10
LBB18_8:                                ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	LBB18_13
; %bb.9:                                ; %next.1485
                                        ;   in Loop: Header=BB18_8 Depth=1
    add	x20, x20, #1
    ldrb	w8, [x20]
    cbnz	w8, LBB18_8
LBB18_10:                               ; %common.ret.loopexit
    mov	x0, #0                          ; =0x0
LBB18_11:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB18_12:
    mov	x0, #0                          ; =0x0
    ret
LBB18_13:                               ; %bb.suffix
    mov	x23, x0
Lloh264:
    adrp	x1, _x86_got_suffix@PAGE
Lloh265:
    add	x1, x1, _x86_got_suffix@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB18_15
; %bb.14:                               ; %next.1495
Lloh266:
    adrp	x1, _x86_got_suffix_lower@PAGE
Lloh267:
    add	x1, x1, _x86_got_suffix_lower@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB18_11
LBB18_15:                               ; %bb.address
    strb	wzr, [x20]
    mov	x0, x21
    bl	_asmx_is_data_name
    cbz	x0, LBB18_17
; %bb.16:                               ; %next.1510
    dup.2d	v0, x23
Lloh268:
    adrp	x8, lCPI18_0@PAGE
Lloh269:
    ldr	q1, [x8, lCPI18_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh270:
    adrp	x8, lCPI18_1@PAGE
Lloh271:
    ldr	q2, [x8, lCPI18_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh272:
    adrp	x8, lCPI18_2@PAGE
Lloh273:
    ldr	q3, [x8, lCPI18_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh274:
    adrp	x8, lCPI18_3@PAGE
Lloh275:
    ldr	q4, [x8, lCPI18_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x22
    str	d0, [x22, #8]
Lloh276:
    adrp	x1, _x86_got_address@PAGE
Lloh277:
    add	x1, x1, _x86_got_address@PAGEOFF
    mov	x22, x0
    mov	x0, x19
    mov	x3, x21
    bl	_asmx_render
    mov	x0, x22
LBB18_17:                               ; %bb.restore
    mov	w8, #64                         ; =0x40
    strb	w8, [x20]
    b	LBB18_11
    .loh AdrpAdd	Lloh260, Lloh261
    .loh AdrpAdd	Lloh262, Lloh263
    .loh AdrpAdd	Lloh264, Lloh265
    .loh AdrpAdd	Lloh266, Lloh267
    .loh AdrpAdd	Lloh276, Lloh277
    .loh AdrpLdr	Lloh274, Lloh275
    .loh AdrpAdrp	Lloh272, Lloh274
    .loh AdrpLdr	Lloh272, Lloh273
    .loh AdrpAdrp	Lloh270, Lloh272
    .loh AdrpLdr	Lloh270, Lloh271
    .loh AdrpAdrp	Lloh268, Lloh270
    .loh AdrpLdr	Lloh268, Lloh269
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_memory
lCPI19_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI19_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI19_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI19_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_memory
    .p2align	2
_asmx_x86_memory:                       ; @asmx_x86_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x3, #12
    cmn	x8, #6
    b.hs	LBB19_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB19_2:                                ; %next.1540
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
    mov	x21, x2
    mov	x26, x3
    mov	x20, x0
    mov	x19, x1
    ldr	x22, [x2]
Lloh278:
    adrp	x25, _x86_memory_codes@PAGE+16
Lloh279:
    add	x25, x25, _x86_memory_codes@PAGEOFF+16
LBB19_3:                                ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    sub	x1, x25, #16
    mov	x0, x22
    bl	_asmx_streq
    cbnz	x0, LBB19_5
; %bb.4:                                ; %next.13.i
                                        ;   in Loop: Header=BB19_3 Depth=1
    ldrb	w8, [x25, #16]
    add	x25, x25, #32
    cbnz	w8, LBB19_3
    b	LBB19_21
LBB19_5:                                ; %asmx_x86_find.exit
    cmp	x25, #16
    b.eq	LBB19_21
; %bb.6:                                ; %next.1551
    ldrb	w22, [x25, #8]
    mov	x23, x21
    ldr	x24, [x23, #8]!
    ldrb	w8, [x24]
    cmp	w8, #37
    b.ne	LBB19_8
; %bb.7:                                ; %next.1561
Lloh280:
    adrp	x1, _x86_fs_name@PAGE
Lloh281:
    add	x1, x1, _x86_fs_name@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB19_16
LBB19_8:                                ; %bb.load_instruction
    mov	x27, x25
    ldrb	w8, [x27, #-8]!
    cbz	w8, LBB19_21
; %bb.9:                                ; %next.1573
    sub	x24, x26, #3
    lsl	x8, x24, #3
    ldr	x9, [x23, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB19_21
; %bb.10:                               ; %next.1588
    add	x8, x21, x8
    ldr	x0, [x8, #16]
    mov	x1, x22
    bl	_asmx_x86_register
    cbz	x0, LBB19_22
; %bb.11:                               ; %next.1600
    mov	x22, x0
    mov	x0, x20
    mov	x1, x23
    mov	x2, x24
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB19_22
; %bb.12:                               ; %next.1613
    ldrb	w8, [x25, #9]
    cmp	w8, #116
    cset	w20, ne
Lloh282:
    adrp	x1, _x86_load@PAGE
Lloh283:
    add	x1, x1, _x86_load@PAGEOFF
    mov	x25, x27
LBB19_13:                               ; %bb.render
    dup.2d	v0, x25
Lloh284:
    adrp	x8, lCPI19_0@PAGE
Lloh285:
    ldr	q1, [x8, lCPI19_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh286:
    adrp	x8, lCPI19_1@PAGE
Lloh287:
    ldr	q3, [x8, lCPI19_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh288:
    adrp	x8, lCPI19_2@PAGE
Lloh289:
    ldr	q5, [x8, lCPI19_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh290:
    adrp	x8, lCPI19_3@PAGE
Lloh291:
    ldr	q7, [x8, lCPI19_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x22
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    mov	x2, x19
    stp	d0, d1, [x19]
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbnz	w20, #0, LBB19_15
; %bb.14:                               ; %next.1673
Lloh292:
    adrp	x1, _x86_load_trunc@PAGE
Lloh293:
    add	x1, x1, _x86_load_trunc@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB19_15:
    mov	w0, #1                          ; =0x1
    b	LBB19_22
LBB19_16:                               ; %bb.store_instruction
    ldrb	w8, [x25]
    cbz	w8, LBB19_21
; %bb.17:                               ; %next.1624
    mov	x0, x24
    mov	x1, x22
    bl	_asmx_x86_register
    cbz	x0, LBB19_22
; %bb.18:                               ; %next.1631
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB19_21
; %bb.19:                               ; %next.1639
    mov	x22, x0
    sub	x2, x26, #3
    add	x1, x21, #24
    mov	x0, x20
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB19_22
; %bb.20:
Lloh294:
    adrp	x1, _x86_store@PAGE
Lloh295:
    add	x1, x1, _x86_store@PAGEOFF
    mov	w20, #1                         ; =0x1
    b	LBB19_13
LBB19_21:
    mov	x0, #0                          ; =0x0
LBB19_22:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh278, Lloh279
    .loh AdrpAdd	Lloh280, Lloh281
    .loh AdrpAdd	Lloh282, Lloh283
    .loh AdrpLdr	Lloh290, Lloh291
    .loh AdrpAdrp	Lloh288, Lloh290
    .loh AdrpLdr	Lloh288, Lloh289
    .loh AdrpAdrp	Lloh286, Lloh288
    .loh AdrpLdr	Lloh286, Lloh287
    .loh AdrpAdrp	Lloh284, Lloh286
    .loh AdrpLdr	Lloh284, Lloh285
    .loh AdrpAdd	Lloh292, Lloh293
    .loh AdrpAdd	Lloh294, Lloh295
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function x86_memory_alu
lCPI20_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI20_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI20_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI20_3:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_x86_memory_alu
    .p2align	2
_x86_memory_alu:                        ; @x86_memory_alu
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x3, #12
    cmn	x8, #6
    b.hs	LBB20_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB20_2:                                ; %next.1695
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
    mov	x20, x3
    mov	x23, x2
    mov	x22, x0
    mov	x19, x1
    mov	x26, x4
    ldr	x24, [x2]
Lloh296:
    adrp	x21, _x86_memory_alu_codes@PAGE
Lloh297:
    add	x21, x21, _x86_memory_alu_codes@PAGEOFF
LBB20_3:                                ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB20_5
; %bb.4:                                ; %next.13.i
                                        ;   in Loop: Header=BB20_3 Depth=1
    ldrb	w8, [x21, #17]!
    cbnz	w8, LBB20_3
    b	LBB20_10
LBB20_5:                                ; %asmx_x86_find.exit
    cbz	x21, LBB20_10
; %bb.6:                                ; %next.1706
    sub	x24, x20, #3
    lsl	x8, x24, #3
    add	x25, x23, #8
    ldr	x9, [x25, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB20_10
; %bb.7:                                ; %next.1723
    ldrb	w20, [x21, #16]
    add	x8, x23, x8
    ldr	x0, [x8, #16]
    mov	x1, x20
    bl	_asmx_x86_register
    cbz	x0, LBB20_11
; %bb.8:                                ; %next.1735
    mov	x23, x0
    mov	x0, x22
    mov	x1, x25
    mov	x2, x24
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB20_11
; %bb.9:                                ; %next.1748
    add	x8, x21, #8
    dup.2d	v0, x8
Lloh298:
    adrp	x9, lCPI20_0@PAGE
Lloh299:
    ldr	q1, [x9, lCPI20_0@PAGEOFF]
Lloh300:
    adrp	x9, lCPI20_1@PAGE
Lloh301:
    ldr	q2, [x9, lCPI20_1@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh302:
    adrp	x9, lCPI20_2@PAGE
Lloh303:
    ldr	q4, [x9, lCPI20_2@PAGEOFF]
    ushl.2d	v5, v0, v4
    uzp1.4s	v3, v3, v5
    lsr	w9, w8, #8
    fmov	s5, w8
    mov.s	v5[1], w9
    ushl.2d	v0, v0, v1
    xtn2.4s	v5, v0
    uzp1.8h	v0, v5, v3
    xtn.8b	v0, v0
    dup.2d	v3, x23
    ushl.2d	v1, v3, v1
Lloh304:
    adrp	x8, lCPI20_3@PAGE
Lloh305:
    ldr	q5, [x8, lCPI20_3@PAGEOFF]
    ushl.2d	v5, v3, v5
    ushl.2d	v4, v3, v4
    ushl.2d	v2, v3, v2
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v5, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19]
Lloh306:
    adrp	x8, _x86_memory_alu_word@PAGE
Lloh307:
    add	x8, x8, _x86_memory_alu_word@PAGEOFF
Lloh308:
    adrp	x9, _x86_memory_alu_wide@PAGE
Lloh309:
    add	x9, x9, _x86_memory_alu_wide@PAGEOFF
    cmp	w20, #56
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    strb	wzr, [x26]
    mov	w0, #1                          ; =0x1
    b	LBB20_11
LBB20_10:
    mov	x0, #0                          ; =0x0
LBB20_11:
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh296, Lloh297
    .loh AdrpAdd	Lloh308, Lloh309
    .loh AdrpAdd	Lloh306, Lloh307
    .loh AdrpAdrp	Lloh304, Lloh306
    .loh AdrpLdr	Lloh304, Lloh305
    .loh AdrpLdr	Lloh302, Lloh303
    .loh AdrpAdrp	Lloh300, Lloh302
    .loh AdrpLdr	Lloh300, Lloh301
    .loh AdrpAdrp	Lloh298, Lloh300
    .loh AdrpLdr	Lloh298, Lloh299
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_x86_full            ; -- Begin function asmx_lower_x86_full
    .p2align	2
_asmx_lower_x86_full:                   ; @asmx_lower_x86_full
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
    mov	x20, x2
    mov	x22, x1
    mov	x23, x0
    bl	_asmx_x86_control
    cbz	x0, LBB21_2
LBB21_1:
    mov	w0, #1                          ; =0x1
    b	LBB21_3
LBB21_2:                                ; %next.1794
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	_x86_got
    cbz	x0, LBB21_4
LBB21_3:                                ; %bb.done
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB21_4:                                ; %next.1805
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_x86_memory
    cbnz	x0, LBB21_1
; %bb.5:                                ; %next.1816
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    mov	x4, x19
    bl	_x86_memory_alu
    cbnz	x0, LBB21_1
; %bb.6:                                ; %next.1829
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	_x86_lea
    cbnz	x0, LBB21_1
; %bb.7:                                ; %next.1840
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_lower_x86
    cbz	x0, LBB21_3
; %bb.8:                                ; %next.1851
    ldr	x8, [x20]
    ldrb	w9, [x8]
    cmp	w9, #109
    b.ne	LBB21_11
; %bb.9:                                ; %next.1859
    ldrb	w9, [x8, #1]
    cmp	w9, #111
    b.ne	LBB21_11
; %bb.10:                               ; %next.1865
    ldrb	w8, [x8, #2]
    cmp	w8, #118
    b.eq	LBB21_3
LBB21_11:                               ; %bb.clobber
    strb	wzr, [x19]
    b	LBB21_3
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_x86_compare_codes              ; @x86_compare_codes
_x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_branch_codes               ; @x86_branch_codes
_x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_memory_codes               ; @x86_memory_codes
_x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_compare_wide               ; @x86_compare_wide
_x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"

    .globl	_x86_compare_word               ; @x86_compare_word
_x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"

    .globl	_x86_test_wide                  ; @x86_test_wide
_x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	_x86_test_word                  ; @x86_test_word
_x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	_x86_condition                  ; @x86_condition
_x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"

    .globl	_x86_condition_sign             ; @x86_condition_sign
_x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"

    .globl	_x86_branch                     ; @x86_branch
_x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"

    .globl	_x86_branch_jump                ; @x86_branch_jump
_x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"

    .globl	_x86_jmp                        ; @x86_jmp
_x86_jmp:
    .asciz	"jmp"

    .globl	_x86_jmpq                       ; @x86_jmpq
_x86_jmpq:
    .asciz	"jmpq"

    .globl	_x86_cmov                       ; @x86_cmov
_x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"

    .globl	_x86_set_value                  ; @x86_set_value
_x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"

    .globl	_x86_movzbl                     ; @x86_movzbl
_x86_movzbl:
    .asciz	"movzbl"

    .globl	_x86_movzbq                     ; @x86_movzbq
_x86_movzbq:
    .asciz	"movzbq"

    .globl	_x86_load                       ; @x86_load
_x86_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_x86_store                      ; @x86_store
_x86_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	_x86_load_trunc                 ; @x86_load_trunc
_x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"

    .globl	_x86_zero_offset                ; @x86_zero_offset
_x86_zero_offset:
    .asciz	"0"

    .globl	_x86_rip_name                   ; @x86_rip_name
_x86_rip_name:
    .asciz	"%rip"

    .globl	_x86_rip_slot                   ; @x86_rip_slot
_x86_rip_slot:
    .asciz	"__asmx_rip_address"

    .globl	_x86_index_slot                 ; @x86_index_slot
_x86_index_slot:
    .asciz	"__asmx_x86_indexed"

    .globl	_x86_index_address              ; @x86_index_address
_x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"

    .globl	_x86_fs_name                    ; @x86_fs_name
_x86_fs_name:
    .asciz	"%fs"

    .globl	_x86_tls_slot                   ; @x86_tls_slot
_x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"

    .globl	_x86_tls_address                ; @x86_tls_address
_x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	_x86_tls_displaced              ; @x86_tls_displaced
_x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"

    .globl	_x86_tls_kill_base              ; @x86_tls_kill_base
_x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"

    .globl	_x86_initial_tls_slot           ; @x86_initial_tls_slot
_x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"

    .globl	_x86_initial_relocation         ; @x86_initial_relocation
_x86_initial_relocation:
    .asciz	"@GOTTPOFF"

    .globl	_x86_initial_relocation_lower   ; @x86_initial_relocation_lower
_x86_initial_relocation_lower:
    .asciz	"@gottpoff"

    .globl	_x86_add_q                      ; @x86_add_q
_x86_add_q:
    .asciz	"addq"

    .globl	_x86_rip_address                ; @x86_rip_address
_x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"

    .globl	_x86_rip_displaced              ; @x86_rip_displaced
_x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"

    .globl	_x86_lea_address                ; @x86_lea_address
_x86_lea_address:
    .asciz	"    add #b, #c, #d\n"

    .globl	_x86_lea_q                      ; @x86_lea_q
_x86_lea_q:
    .asciz	"leaq"

    .globl	_x86_lea_l                      ; @x86_lea_l
_x86_lea_l:
    .asciz	"leal"

    .globl	_x86_move_q                     ; @x86_move_q
_x86_move_q:
    .asciz	"movq"

    .globl	_x86_got_suffix                 ; @x86_got_suffix
_x86_got_suffix:
    .asciz	"@GOTPCREL"

    .globl	_x86_got_suffix_lower           ; @x86_got_suffix_lower
_x86_got_suffix_lower:
    .asciz	"@gotpcrel"

    .globl	_x86_got_address                ; @x86_got_address
_x86_got_address:
    .asciz	"    addr #b, #s\n"

    .globl	_x86_memory_alu_codes           ; @x86_memory_alu_codes
_x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"

    .globl	_x86_memory_alu_wide            ; @x86_memory_alu_wide
_x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

    .globl	_x86_memory_alu_word            ; @x86_memory_alu_word
_x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

.subsections_via_symbols
