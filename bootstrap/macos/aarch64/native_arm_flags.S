    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_flag_operand_width             ; -- Begin function flag_operand_width
    .p2align	6
_flag_operand_width:                    ; @flag_operand_width
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    sub	w9, w8, #119
    .p2align	6, , 4
; %bb.1:                                ; %entry
    cmp	w9, #2
    csel	w0, w8, wzr, lo
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function flag_arithmetic_ir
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
    .globl	_flag_arithmetic_ir
    .p2align	6
_flag_arithmetic_ir:                    ; @flag_arithmetic_ir
    .cfi_startproc
; %bb.0:                                ; %entry
    lsl	x8, x5, #1
    add	x8, x8, #4
    cmp	x3, x8
    b.ne	LBB1_9
; %bb.1:                                ; %next.29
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
    mov	x8, x2
    ldr	x20, [x8, #8]!
    ldrb	w9, [x20]
    sub	w10, w9, #119
    .p2align	6, , 4
; %bb.2:                                ; %next.29
    cmp	w10, #2
    csel	w21, w9, wzr, lo
    cbz	w21, LBB1_10
; %bb.3:                                ; %next.40
    mov	x9, x2
    ldr	x10, [x9, #16]!
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB1_10
; %bb.4:                                ; %next.48
    lsl	x23, x5, #4
    ldr	x9, [x9, x23]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB1_10
; %bb.5:                                ; %next.59
    mov	x27, x2
    mov	x22, x0
    mov	x26, x4
    mov	x25, x5
    ldr	x0, [x8, x23]
    mov	x2, x1
    mov	x1, x21
    mov	x19, x2
    mov	w3, #2                          ; =0x2
    bl	_asmx_risc_operand
    cbz	x0, LBB1_11
; %bb.6:                                ; %next.72
    mov	x24, x0
    add	x8, x27, x23
    ldr	x0, [x8, #24]
    mov	x1, x21
    mov	x2, x19
    mov	w3, #2                          ; =0x2
    bl	_asmx_risc_operand
    cbz	x0, LBB1_11
; %bb.7:                                ; %next.87
    mov	x23, x0
    cbz	x25, LBB1_12
; %bb.8:                                ; %next.89
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_arm_register
    mov	x20, x0
    cbnz	x0, LBB1_13
    b	LBB1_11
LBB1_9:
    mov	x0, #0                          ; =0x0
    ret
LBB1_10:
    mov	x0, #0                          ; =0x0
LBB1_11:
    ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
    add	sp, sp, #160
    ret
LBB1_12:
    mov	x20, #0                         ; =0x0
LBB1_13:                                ; %bb.inputs
    dup.2d	v0, x24
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q4, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v4
    str	q4, [sp, #16]                   ; 16-byte Spill
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q5, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v5
    str	q5, [sp]                        ; 16-byte Spill
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q6, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v6
    str	q6, [sp, #48]                   ; 16-byte Spill
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q7, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    str	q7, [sp, #32]                   ; 16-byte Spill
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x23
    ushl.2d	v2, v1, v6
    ushl.2d	v3, v1, v7
    uzp1.4s	v2, v3, v2
    ushl.2d	v3, v1, v4
    ushl.2d	v1, v1, v5
    uzp1.4s	v1, v1, v3
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #8]
Lloh8:
    adrp	x8, _flag_inputs64@PAGE
Lloh9:
    add	x8, x8, _flag_inputs64@PAGEOFF
Lloh10:
    adrp	x9, _flag_inputs32@PAGE
Lloh11:
    add	x9, x9, _flag_inputs32@PAGEOFF
    cmp	w21, #119
    csel	x1, x9, x8, eq
Lloh12:
    adrp	x24, _flag_add@PAGE
Lloh13:
    add	x24, x24, _flag_add@PAGEOFF
Lloh14:
    adrp	x27, _flag_sub@PAGE
Lloh15:
    add	x27, x27, _flag_sub@PAGEOFF
    mov	w8, #63                         ; =0x3f
    mov	w9, #31                         ; =0x1f
Lloh16:
    adrp	x10, _flag_width64@PAGE
Lloh17:
    add	x10, x10, _flag_width64@PAGEOFF
Lloh18:
    adrp	x11, _flag_width32@PAGE
Lloh19:
    add	x11, x11, _flag_width32@PAGEOFF
    csel	w28, w9, w8, eq
    csel	x21, x11, x10, eq
    mov	x0, x22
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh20:
    adrp	x8, _flag_and@PAGE
Lloh21:
    add	x8, x8, _flag_and@PAGEOFF
    cmp	x26, #1
    csel	x9, x24, x27, eq
    cmp	x26, #2
    csel	x8, x8, x9, eq
    dup.2d	v0, x8
    ldp	q2, q1, [sp]                    ; 32-byte Folded Reload
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ldp	q4, q3, [sp, #32]               ; 32-byte Folded Reload
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w28
    str	d0, [x19, #24]
Lloh22:
    adrp	x1, _flag_calculate@PAGE
Lloh23:
    add	x1, x1, _flag_calculate@PAGEOFF
    mov	x2, x19
    mov	x3, x21
    bl	_asmx_render
    cmp	x26, #2
    b.ne	LBB1_15
; %bb.14:                               ; %bb.logical_flags
Lloh24:
    adrp	x1, _flag_no_overflow@PAGE
Lloh25:
    add	x1, x1, _flag_no_overflow@PAGEOFF
    b	LBB1_16
LBB1_15:                                ; %next.161
Lloh26:
    adrp	x1, _flag_arithmetic@PAGE
Lloh27:
    add	x1, x1, _flag_arithmetic@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh28:
    adrp	x8, _flag_subtraction@PAGE
Lloh29:
    add	x8, x8, _flag_subtraction@PAGEOFF
Lloh30:
    adrp	x9, _flag_addition@PAGE
Lloh31:
    add	x9, x9, _flag_addition@PAGEOFF
    cmp	x26, #1
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh32:
    adrp	x1, _flag_overflow@PAGE
Lloh33:
    add	x1, x1, _flag_overflow@PAGEOFF
LBB1_16:                                ; %bb.write_register
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbz	x25, LBB1_19
; %bb.17:                               ; %next.204
    ldrb	w8, [x20]
    cmp	w8, #48
    b.eq	LBB1_19
; %bb.18:                               ; %next.210
Lloh34:
    adrp	x1, _flag_assign@PAGE
Lloh35:
    add	x1, x1, _flag_assign@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB1_19:
    mov	w0, #1                          ; =0x1
    b	LBB1_11
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function flag_fp_ir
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
    .globl	_flag_fp_ir
    .p2align	2
_flag_fp_ir:                            ; @flag_fp_ir
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #4
    b.ne	LBB2_5
; %bb.1:                                ; %next.230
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
    mov	x19, x1
    mov	x20, x0
    ldr	x0, [x2, #8]
    ldrb	w23, [x0]
    cmp	w23, #115
    mov	w8, #4                          ; =0x4
    cinc	x21, x8, ne
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_arm_float_register
    cbz	x0, LBB2_9
; %bb.2:                                ; %next.247
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB2_6
; %bb.3:                                ; %next.255
    mov	x24, x0
    ldr	x22, [x22, #24]
Lloh36:
    adrp	x1, _flag_zero_float@PAGE
Lloh37:
    add	x1, x1, _flag_zero_float@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB2_7
; %bb.4:
Lloh38:
    adrp	x0, _flag_zero_bits@PAGE
Lloh39:
    add	x0, x0, _flag_zero_bits@PAGEOFF
    b	LBB2_8
LBB2_5:
    mov	x0, #0                          ; =0x0
    ret
LBB2_6:
    mov	x0, #0                          ; =0x0
    b	LBB2_9
LBB2_7:                                 ; %next.265
    mov	x0, x22
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_arm_float_register
    cbz	x0, LBB2_9
LBB2_8:                                 ; %bb.emit
    dup.2d	v0, x24
Lloh40:
    adrp	x8, lCPI2_0@PAGE
Lloh41:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh42:
    adrp	x8, lCPI2_1@PAGE
Lloh43:
    ldr	q3, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh44:
    adrp	x8, lCPI2_2@PAGE
Lloh45:
    ldr	q5, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh46:
    adrp	x8, lCPI2_3@PAGE
Lloh47:
    ldr	q7, [x8, lCPI2_3@PAGEOFF]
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
Lloh48:
    adrp	x8, _flag_float64@PAGE
Lloh49:
    add	x8, x8, _flag_float64@PAGEOFF
Lloh50:
    adrp	x9, _flag_float32@PAGE
Lloh51:
    add	x9, x9, _flag_float32@PAGEOFF
    cmp	w23, #115
    csel	x3, x9, x8, eq
Lloh52:
    adrp	x1, _flag_fp_compare@PAGE
Lloh53:
    add	x1, x1, _flag_fp_compare@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
LBB2_9:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdrp	Lloh42, Lloh44
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .cfi_endproc
                                        ; -- End function
    .globl	_flag_condition                 ; -- Begin function flag_condition
    .p2align	2
_flag_condition:                        ; @flag_condition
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
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
Lloh54:
    adrp	x22, _arm_conditions@PAGE
Lloh55:
    add	x22, x22, _arm_conditions@PAGEOFF
LBB3_1:                                 ; %next.307
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB3_4
; %bb.2:                                ; %next.314
                                        ;   in Loop: Header=BB3_1 Depth=1
    ldrb	w8, [x22, #4]!
    cbnz	w8, LBB3_1
; %bb.3:
    mov	x0, #0                          ; =0x0
    b	LBB3_21
LBB3_4:                                 ; %bb.found
    mov	x0, #0                          ; =0x0
    ldrb	w8, [x22, #3]
    sub	x21, x8, #1
    lsr	x8, x21, #1
    cmp	x8, #2
    b.le	LBB3_9
; %bb.5:                                ; %bb.found
    cmp	x8, #4
    b.gt	LBB3_13
; %bb.6:                                ; %bb.found
    cmp	x8, #3
    b.eq	LBB3_17
; %bb.7:                                ; %bb.found
    cmp	x8, #4
    b.ne	LBB3_21
; %bb.8:                                ; %bb.hi
Lloh56:
    adrp	x1, _flag_condition_hi@PAGE
Lloh57:
    add	x1, x1, _flag_condition_hi@PAGEOFF
    b	LBB3_20
LBB3_9:                                 ; %bb.found
    cbz	x8, LBB3_16
; %bb.10:                               ; %bb.found
    cmp	x8, #1
    b.eq	LBB3_19
; %bb.11:                               ; %bb.found
    cmp	x8, #2
    b.ne	LBB3_21
; %bb.12:                               ; %bb.n
Lloh58:
    adrp	x1, _flag_condition_n@PAGE
Lloh59:
    add	x1, x1, _flag_condition_n@PAGEOFF
    b	LBB3_20
LBB3_13:                                ; %bb.found
    cmp	x8, #5
    b.eq	LBB3_18
; %bb.14:                               ; %bb.found
    cmp	x8, #6
    b.ne	LBB3_21
; %bb.15:                               ; %bb.gt
Lloh60:
    adrp	x1, _flag_condition_gt@PAGE
Lloh61:
    add	x1, x1, _flag_condition_gt@PAGEOFF
    b	LBB3_20
LBB3_16:
Lloh62:
    adrp	x1, _flag_condition_z@PAGE
Lloh63:
    add	x1, x1, _flag_condition_z@PAGEOFF
    b	LBB3_20
LBB3_17:                                ; %bb.v
Lloh64:
    adrp	x1, _flag_condition_v@PAGE
Lloh65:
    add	x1, x1, _flag_condition_v@PAGEOFF
    b	LBB3_20
LBB3_18:                                ; %bb.ge
Lloh66:
    adrp	x1, _flag_condition_ge@PAGE
Lloh67:
    add	x1, x1, _flag_condition_ge@PAGEOFF
    b	LBB3_20
LBB3_19:                                ; %bb.c
Lloh68:
    adrp	x1, _flag_condition_c@PAGE
Lloh69:
    add	x1, x1, _flag_condition_c@PAGEOFF
LBB3_20:                                ; %bb.emit
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    tbnz	w21, #0, LBB3_22
LBB3_21:                                ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB3_22:                                ; %next.342
Lloh70:
    adrp	x1, _flag_condition_invert@PAGE
Lloh71:
    add	x1, x1, _flag_condition_invert@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh70, Lloh71
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_arm_flags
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
    .globl	_asmx_lower_arm_flags
    .p2align	6
_asmx_lower_arm_flags:                  ; @asmx_lower_arm_flags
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
    mov	x22, x3
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x23, [x2]
Lloh72:
    adrp	x1, _flag_cmp@PAGE
Lloh73:
    add	x1, x1, _flag_cmp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_2
; %bb.1:
    mov	x5, #0                          ; =0x0
    mov	x4, #0                          ; =0x0
    b	LBB4_11
LBB4_2:                                 ; %next.368
Lloh74:
    adrp	x1, _flag_subs@PAGE
Lloh75:
    add	x1, x1, _flag_subs@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_5
; %bb.3:
    mov	x4, #0                          ; =0x0
LBB4_4:                                 ; %bb.arithmetic
    mov	w5, #1                          ; =0x1
    b	LBB4_11
LBB4_5:                                 ; %next.376
Lloh76:
    adrp	x1, _flag_cmn@PAGE
Lloh77:
    add	x1, x1, _flag_cmn@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_7
; %bb.6:
    mov	x5, #0                          ; =0x0
    mov	w4, #1                          ; =0x1
    b	LBB4_11
LBB4_7:                                 ; %next.384
Lloh78:
    adrp	x1, _flag_adds@PAGE
Lloh79:
    add	x1, x1, _flag_adds@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_9
; %bb.8:
    mov	w5, #1                          ; =0x1
    mov	w4, #1                          ; =0x1
    b	LBB4_11
LBB4_9:                                 ; %next.392
Lloh80:
    adrp	x1, _flag_tst@PAGE
Lloh81:
    add	x1, x1, _flag_tst@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_12
; %bb.10:
    mov	x5, #0                          ; =0x0
    mov	w4, #2                          ; =0x2
LBB4_11:                                ; %bb.arithmetic
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    mov	x3, x22
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_flag_arithmetic_ir
LBB4_12:                                ; %next.400
Lloh82:
    adrp	x1, _flag_ands@PAGE
Lloh83:
    add	x1, x1, _flag_ands@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_14
; %bb.13:
    mov	w4, #2                          ; =0x2
    b	LBB4_4
LBB4_14:                                ; %next.408
Lloh84:
    adrp	x1, _flag_fcmp@PAGE
Lloh85:
    add	x1, x1, _flag_fcmp@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB4_16
; %bb.15:                               ; %next.416
Lloh86:
    adrp	x1, _flag_fcmpe@PAGE
Lloh87:
    add	x1, x1, _flag_fcmpe@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_17
LBB4_16:                                ; %bb.fp_compare
    mov	x0, x20
    mov	x1, x19
    mov	x2, x21
    mov	x3, x22
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_flag_fp_ir
LBB4_17:                                ; %next.424
    ldr	h0, [x23]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #11874                      ; =0x2e62
    cmp	x8, x9
    b.ne	LBB4_23
; %bb.18:                               ; %bb.branch_on_condition
    cmp	x22, #2
    b.ne	LBB4_45
; %bb.19:                               ; %next.484
    ldr	x0, [x21, #8]
    bl	_asmx_native_label
    cbz	x0, LBB4_46
; %bb.20:                               ; %next.491
    mov	x21, x0
    add	x2, x23, #2
    mov	x0, x20
    mov	x1, x19
    bl	_flag_condition
    cbz	x0, LBB4_46
; %bb.21:                               ; %next.502
Lloh88:
    adrp	x1, _flag_ir_jump@PAGE
Lloh89:
    add	x1, x1, _flag_ir_jump@PAGEOFF
    mov	x2, x19
    mov	x3, x21
LBB4_22:                                ; %common.ret
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB4_46
LBB4_23:                                ; %next.430
Lloh90:
    adrp	x1, _flag_cset@PAGE
Lloh91:
    add	x1, x1, _flag_cset@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbnz	x0, LBB4_25
; %bb.24:                               ; %next.438
Lloh92:
    adrp	x1, _flag_csetm@PAGE
Lloh93:
    add	x1, x1, _flag_csetm@PAGEOFF
    mov	x24, x0
    mov	x0, x23
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, x24
    cbz	x8, LBB4_33
LBB4_25:                                ; %bb.set
    cmp	x22, #4
    b.ne	LBB4_45
; %bb.26:                               ; %next.517
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_45
; %bb.27:                               ; %next.525
    mov	x24, x0
    ldr	x0, [x21, #8]
    ldrb	w22, [x0]
    sub	w8, w22, #121
    cmn	w8, #2
    b.lo	LBB4_45
; %bb.28:                               ; %next.532
    mov	x1, x22
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB4_46
; %bb.29:                               ; %next.541
    mov	x23, x0
    ldr	x2, [x21, #24]
    mov	x0, x20
    mov	x1, x19
    bl	_flag_condition
    cbz	x0, LBB4_46
; %bb.30:                               ; %next.552
    cbz	x24, LBB4_47
; %bb.31:                               ; %bb.set_bit
Lloh94:
    adrp	x1, _flag_ir_set@PAGE
Lloh95:
    add	x1, x1, _flag_ir_set@PAGEOFF
LBB4_32:                                ; %common.ret
    mov	x2, x19
    mov	x3, x23
    b	LBB4_22
LBB4_33:                                ; %next.446
Lloh96:
    adrp	x1, _flag_csel@PAGE
Lloh97:
    add	x1, x1, _flag_csel@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cmp	x22, #8
    ccmp	x0, #0, #4, eq
    b.eq	LBB4_45
; %bb.34:                               ; %next.591
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_45
; %bb.35:                               ; %next.607
    mov	x0, #0                          ; =0x0
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_46
; %bb.36:                               ; %next.607
    ldr	x8, [x21, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_46
; %bb.37:                               ; %next.615
    ldr	x0, [x21, #8]
    ldrb	w8, [x0]
    sub	w9, w8, #119
    .p2align	6, , 4
; %bb.38:                               ; %next.615
    cmp	w9, #2
    csel	w22, w8, wzr, lo
    cbz	w22, LBB4_45
; %bb.39:                               ; %next.622
    mov	x1, x22
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB4_46
; %bb.40:                               ; %next.631
    mov	x23, x0
    ldr	x0, [x21, #24]
    mov	x1, x22
    mov	x2, x19
    mov	w3, #2                          ; =0x2
    bl	_asmx_risc_operand
    cbz	x0, LBB4_46
; %bb.41:                               ; %next.643
    mov	x24, x0
    ldr	x0, [x21, #40]
    mov	x1, x22
    mov	x2, x19
    mov	w3, #2                          ; =0x2
    bl	_asmx_risc_operand
    cbz	x0, LBB4_46
; %bb.42:                               ; %next.655
    mov	x25, x0
    ldr	x2, [x21, #56]
    mov	x0, x20
    mov	x1, x19
    bl	_flag_condition
    cbz	x0, LBB4_46
; %bb.43:                               ; %next.666
    dup.2d	v0, x23
Lloh98:
    adrp	x8, lCPI4_0@PAGE
Lloh99:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh100:
    adrp	x8, lCPI4_1@PAGE
Lloh101:
    ldr	q3, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh102:
    adrp	x8, lCPI4_2@PAGE
Lloh103:
    ldr	q5, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh104:
    adrp	x8, lCPI4_3@PAGE
Lloh105:
    ldr	q7, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x24
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19, #8]
    dup.2d	v0, x25
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
Lloh106:
    adrp	x1, _flag_ir_select@PAGE
Lloh107:
    add	x1, x1, _flag_ir_select@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w22, #119
    b.ne	LBB4_48
; %bb.44:                               ; %next.688
Lloh108:
    adrp	x1, _flag_ir_narrow@PAGE
Lloh109:
    add	x1, x1, _flag_ir_narrow@PAGEOFF
    b	LBB4_32
LBB4_45:
    mov	x0, #0                          ; =0x0
LBB4_46:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB4_47:                                ; %next.554
Lloh110:
    adrp	x8, _flag_width64@PAGE
Lloh111:
    add	x8, x8, _flag_width64@PAGEOFF
Lloh112:
    adrp	x9, _flag_width32@PAGE
Lloh113:
    add	x9, x9, _flag_width32@PAGEOFF
    cmp	w22, #119
    dup.2d	v0, x23
    csel	x3, x9, x8, eq
Lloh114:
    adrp	x8, lCPI4_0@PAGE
Lloh115:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh116:
    adrp	x8, lCPI4_1@PAGE
Lloh117:
    ldr	q2, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh118:
    adrp	x8, lCPI4_2@PAGE
Lloh119:
    ldr	q3, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh120:
    adrp	x8, lCPI4_3@PAGE
Lloh121:
    ldr	q4, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh122:
    adrp	x1, _flag_ir_set_mask@PAGE
Lloh123:
    add	x1, x1, _flag_ir_set_mask@PAGEOFF
    mov	x2, x19
    b	LBB4_22
LBB4_48:
    mov	w0, #1                          ; =0x1
    b	LBB4_46
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdrp	Lloh100, Lloh102
    .loh AdrpLdr	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpLdr	Lloh120, Lloh121
    .loh AdrpAdrp	Lloh118, Lloh120
    .loh AdrpLdr	Lloh118, Lloh119
    .loh AdrpAdrp	Lloh116, Lloh118
    .loh AdrpLdr	Lloh116, Lloh117
    .loh AdrpAdrp	Lloh114, Lloh116
    .loh AdrpLdr	Lloh114, Lloh115
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh110, Lloh111
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm_conditions                 ; @arm_conditions
_arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"

    .globl	_flag_cmp                       ; @flag_cmp
_flag_cmp:
    .asciz	"cmp"

    .globl	_flag_cmn                       ; @flag_cmn
_flag_cmn:
    .asciz	"cmn"

    .globl	_flag_tst                       ; @flag_tst
_flag_tst:
    .asciz	"tst"

    .globl	_flag_subs                      ; @flag_subs
_flag_subs:
    .asciz	"subs"

    .globl	_flag_adds                      ; @flag_adds
_flag_adds:
    .asciz	"adds"

    .globl	_flag_ands                      ; @flag_ands
_flag_ands:
    .asciz	"ands"

    .globl	_flag_cset                      ; @flag_cset
_flag_cset:
    .asciz	"cset"

    .globl	_flag_csetm                     ; @flag_csetm
_flag_csetm:
    .asciz	"csetm"

    .globl	_flag_csel                      ; @flag_csel
_flag_csel:
    .asciz	"csel"

    .globl	_flag_fcmp                      ; @flag_fcmp
_flag_fcmp:
    .asciz	"fcmp"

    .globl	_flag_fcmpe                     ; @flag_fcmpe
_flag_fcmpe:
    .asciz	"fcmpe"

    .globl	_flag_zero_float                ; @flag_zero_float
_flag_zero_float:
    .asciz	"#0.0"

    .globl	_flag_zero_bits                 ; @flag_zero_bits
_flag_zero_bits:
    .asciz	"0"

    .globl	_flag_float32                   ; @flag_float32
_flag_float32:
    .asciz	".f32"

    .globl	_flag_float64                   ; @flag_float64
_flag_float64:
    .asciz	".f64"

    .globl	_flag_inputs64                  ; @flag_inputs64
_flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"

    .globl	_flag_inputs32                  ; @flag_inputs32
_flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"

    .globl	_flag_sub                       ; @flag_sub
_flag_sub:
    .asciz	"sub"

    .globl	_flag_add                       ; @flag_add
_flag_add:
    .asciz	"add"

    .globl	_flag_and                       ; @flag_and
_flag_and:
    .asciz	"and"

    .globl	_flag_width32                   ; @flag_width32
_flag_width32:
    .asciz	"32"

    .globl	_flag_width64                   ; @flag_width64
_flag_width64:
    .space	1

    .globl	_flag_calculate                 ; @flag_calculate
_flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"

    .globl	_flag_arithmetic                ; @flag_arithmetic
_flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"

    .globl	_flag_addition                  ; @flag_addition
_flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"

    .globl	_flag_subtraction               ; @flag_subtraction
_flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"

    .globl	_flag_overflow                  ; @flag_overflow
_flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"

    .globl	_flag_no_overflow               ; @flag_no_overflow
_flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"

    .globl	_flag_assign                    ; @flag_assign
_flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"

    .globl	_flag_fp_compare                ; @flag_fp_compare
_flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"

    .globl	_flag_condition_z               ; @flag_condition_z
_flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"

    .globl	_flag_condition_c               ; @flag_condition_c
_flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"

    .globl	_flag_condition_n               ; @flag_condition_n
_flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"

    .globl	_flag_condition_v               ; @flag_condition_v
_flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"

    .globl	_flag_condition_hi              ; @flag_condition_hi
_flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"

    .globl	_flag_condition_ge              ; @flag_condition_ge
_flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"

    .globl	_flag_condition_gt              ; @flag_condition_gt
_flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"

    .globl	_flag_condition_invert          ; @flag_condition_invert
_flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"

    .globl	_flag_ir_jump                   ; @flag_ir_jump
_flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"

    .globl	_flag_ir_set                    ; @flag_ir_set
_flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"

    .globl	_flag_ir_set_mask               ; @flag_ir_set_mask
_flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"

    .globl	_flag_ir_select                 ; @flag_ir_select
_flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"

    .globl	_flag_ir_narrow                 ; @flag_ir_narrow
_flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"

.subsections_via_symbols
