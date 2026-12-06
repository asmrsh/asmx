    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_arm_vector_low            ; -- Begin function asmx_arm_vector_low
    .p2align	2
_asmx_arm_vector_low:                   ; @asmx_arm_vector_low
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x2
    mov	x2, x1
Lloh0:
    adrp	x9, _arm_float_clear_upper@PAGE
Lloh1:
    add	x9, x9, _arm_float_clear_upper@PAGEOFF
Lloh2:
    adrp	x10, _arm_float_unpack_low@PAGE
Lloh3:
    add	x10, x10, _arm_float_unpack_low@PAGEOFF
    cmp	x3, #1
    csel	x9, x10, x9, eq
Lloh4:
    adrp	x10, _arm_float_pack_low@PAGE
Lloh5:
    add	x10, x10, _arm_float_pack_low@PAGEOFF
    cmp	x3, #0
    csel	x1, x10, x9, eq
    mov	x3, x8
    b	_asmx_render
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_arm_fp_name               ; -- Begin function asmx_arm_fp_name
    .p2align	2
_asmx_arm_fp_name:                      ; @asmx_arm_fp_name
; %bb.0:                                ; %entry
Lloh6:
    adrp	x8, _arm_float_registers@PAGE
Lloh7:
    add	x8, x8, _arm_float_registers@PAGEOFF
    add	x8, x8, x0, lsl #2
    cmp	x0, #31
    csel	x0, xzr, x8, hi
    ret
    .loh AdrpAdd	Lloh6, Lloh7
                                        ; -- End function
    .globl	_arm_float_precision            ; -- Begin function arm_float_precision
    .p2align	2
_arm_float_precision:                   ; @arm_float_precision
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #100
    mov	w9, #5                          ; =0x5
    csel	x9, x9, xzr, eq
    cmp	w8, #115
    mov	w8, #4                          ; =0x4
    csel	x0, x8, x9, eq
    ret
                                        ; -- End function
    .globl	_asmx_arm_float_register        ; -- Begin function asmx_arm_float_register
    .p2align	2
_asmx_arm_float_register:               ; @asmx_arm_float_register
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldrb	w8, [x0], #1
    cmp	w8, #100
    mov	w9, #5                          ; =0x5
    csel	x9, x9, xzr, eq
    cmp	w8, #115
    mov	w8, #4                          ; =0x4
    csel	x8, x8, x9, eq
    cmp	x8, #0
    ccmp	x8, x1, #0, ne
    b.eq	LBB3_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    b	LBB3_4
LBB3_2:                                 ; %next.70
    mov	x19, x2
    mov	x1, x2
    bl	_asmx_literal
    cbz	x0, LBB3_4
; %bb.3:                                ; %next.79
    ldr	x8, [x19]
Lloh8:
    adrp	x9, _arm_float_registers@PAGE
Lloh9:
    add	x9, x9, _arm_float_registers@PAGEOFF
    add	x9, x9, x8, lsl #2
    cmp	x8, #31
    csel	x0, xzr, x9, hi
LBB3_4:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .globl	_arm_float_gp                   ; -- Begin function arm_float_gp
    .p2align	2
_arm_float_gp:                          ; @arm_float_gp
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #4
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    b	_asmx_arm_register
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_arm_float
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
    .globl	_asmx_lower_arm_float
    .p2align	2
_asmx_lower_arm_float:                  ; @asmx_lower_arm_float
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x3, #4
    cmp	x8, #4
    cset	w8, hi
    orr	w8, w8, w3
    tbnz	w8, #0, LBB5_10
; %bb.1:                                ; %next.117
    sub	sp, sp, #144
    stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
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
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_65
; %bb.2:                                ; %next.129
    ldp	x25, x26, [x2]
    ldr	x27, [x2, #24]
    ldrb	w21, [x26]
    cmp	w21, #100
    mov	w8, #5                          ; =0x5
    csel	x9, x8, xzr, eq
    ldrb	w23, [x27]
    cmp	w23, #100
    csel	x8, x8, xzr, eq
    cmp	w23, #115
    cset	w10, eq
    str	w10, [sp, #36]                  ; 4-byte Spill
    mov	w10, #4                         ; =0x4
    csel	x20, x10, x8, eq
    cmp	w21, #115
    cset	w22, eq
    csel	x8, x10, x9, eq
    str	x8, [sp, #40]                   ; 8-byte Spill
    str	x2, [sp, #24]                   ; 8-byte Spill
    b.eq	LBB5_4
; %bb.3:                                ; %next.129
    mov	x19, #0                         ; =0x0
    cmp	w21, #100
    b.ne	LBB5_6
LBB5_4:                                 ; %next.70.i
    mov	x28, x3
    mov	x24, x0
    add	x0, x26, #1
    mov	x19, x1
    bl	_asmx_literal
    cbz	x0, LBB5_66
; %bb.5:                                ; %next.79.i
    mov	x1, x19
    ldr	x8, [x19]
Lloh10:
    adrp	x9, _arm_float_registers@PAGE
Lloh11:
    add	x9, x9, _arm_float_registers@PAGEOFF
    add	x19, x9, x8, lsl #2
    cmp	x19, #0
    ccmp	x8, #31, #2, ne
    mov	x0, x24
    mov	x3, x28
    b.hi	LBB5_65
LBB5_6:                                 ; %bb.describe_input
    cbz	x20, LBB5_11
; %bb.7:                                ; %next.151
    cmp	w23, #115
    cset	w8, eq
    ldrb	w9, [x27]
    cmp	w9, #100
    mov	w10, #5                         ; =0x5
    csel	x10, x10, xzr, eq
    cmp	x10, x20
    cset	w10, eq
    cmp	w9, #115
    csel	w8, w8, w10, eq
    cbz	w8, LBB5_65
; %bb.8:                                ; %next.70.i175
    str	x19, [sp, #16]                  ; 8-byte Spill
    mov	x28, x3
    mov	x24, x0
    add	x0, x27, #1
    mov	x19, x1
    bl	_asmx_literal
    cbz	x0, LBB5_66
; %bb.9:                                ; %next.79.i179
    mov	x1, x19
    ldr	x8, [x19]
Lloh12:
    adrp	x9, _arm_float_registers@PAGE
Lloh13:
    add	x9, x9, _arm_float_registers@PAGEOFF
    add	x9, x9, x8, lsl #2
    cmp	x9, #0
    ccmp	x8, #31, #2, ne
    mov	x0, x24
    mov	x24, x9
    mov	x3, x28
    ldr	x19, [sp, #16]                  ; 8-byte Reload
    b.hi	LBB5_65
    b	LBB5_12
LBB5_10:
    mov	x0, #0                          ; =0x0
    ret
LBB5_11:
    mov	x24, #0                         ; =0x0
LBB5_12:                                ; %bb.classify
Lloh14:
    adrp	x8, _arm_float_f64@PAGE
Lloh15:
    add	x8, x8, _arm_float_f64@PAGEOFF
Lloh16:
    adrp	x9, _arm_float_f32@PAGE
Lloh17:
    add	x9, x9, _arm_float_f32@PAGEOFF
    cmp	w21, #115
    csel	x28, x9, x8, eq
    cmp	x3, #4
    b.ne	LBB5_47
; %bb.13:                               ; %next.172
    stp	x3, x0, [sp]                    ; 16-byte Folded Spill
    str	x1, [sp, #16]                   ; 8-byte Spill
Lloh18:
    adrp	x1, _arm_float_fmov@PAGE
Lloh19:
    add	x1, x1, _arm_float_fmov@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB5_17
; %bb.14:                               ; %bb.move
    cbz	x19, LBB5_22
; %bb.15:                               ; %bb.move_into_float
    cbz	x24, LBB5_25
; %bb.16:                               ; %bb.move_same
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    cmp	x20, x8
    b.ne	LBB5_65
    b	LBB5_27
LBB5_17:                                ; %next.180
Lloh20:
    adrp	x1, _arm_float_fcvt@PAGE
Lloh21:
    add	x1, x1, _arm_float_fcvt@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB5_33
; %bb.18:                               ; %bb.convert
    mov	x0, #0                          ; =0x0
    cbz	x19, LBB5_66
; %bb.19:                               ; %bb.convert
    cbz	x24, LBB5_66
; %bb.20:                               ; %bb.convert
    ldr	x8, [sp, #40]                   ; 8-byte Reload
    cmp	x20, x8
    b.eq	LBB5_66
; %bb.21:                               ; %next.400
Lloh22:
    adrp	x8, _arm_float_extend@PAGE
Lloh23:
    add	x8, x8, _arm_float_extend@PAGEOFF
Lloh24:
    adrp	x9, _arm_float_truncate@PAGE
Lloh25:
    add	x9, x9, _arm_float_truncate@PAGEOFF
    cmp	w21, #115
    csel	x1, x9, x8, eq
    b	LBB5_28
LBB5_22:                                ; %next.355
    cbz	x24, LBB5_65
; %bb.23:                               ; %next.357
    cmp	w23, #115
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x0, x26
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_register
    cbz	x0, LBB5_66
; %bb.24:
    mov	x19, x0
    ldr	w22, [sp, #36]                  ; 4-byte Reload
    b	LBB5_27
LBB5_25:                                ; %next.369
    cmp	w21, #115
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x0, x27
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_register
    cbz	x0, LBB5_66
; %bb.26:
    mov	x24, x0
LBB5_27:                                ; %bb.move_bits
Lloh26:
    adrp	x8, _arm_float_move@PAGE
Lloh27:
    add	x8, x8, _arm_float_move@PAGEOFF
Lloh28:
    adrp	x9, _arm_float_move_word@PAGE
Lloh29:
    add	x9, x9, _arm_float_move_word@PAGEOFF
    cmp	w22, #0
    csel	x1, x9, x8, ne
LBB5_28:                                ; %bb.single_operation
    ldp	x0, x2, [sp, #8]                ; 16-byte Folded Reload
LBB5_29:                                ; %bb.single_operation
    dup.2d	v0, x19
Lloh30:
    adrp	x8, lCPI5_0@PAGE
Lloh31:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh32:
    adrp	x8, lCPI5_1@PAGE
Lloh33:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh34:
    adrp	x8, lCPI5_2@PAGE
Lloh35:
    ldr	q5, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh36:
    adrp	x8, lCPI5_3@PAGE
Lloh37:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x24
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x2, #8]
    mov	x3, x28
    bl	_asmx_render
LBB5_30:                                ; %bb.success
    ldrb	w8, [x19]
    cmp	w8, #118
    b.ne	LBB5_32
; %bb.31:                               ; %next.344
Lloh38:
    adrp	x1, _arm_float_clear_upper@PAGE
Lloh39:
    add	x1, x1, _arm_float_clear_upper@PAGEOFF
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    mov	x3, x19
    bl	_asmx_render
LBB5_32:
    mov	w0, #1                          ; =0x1
    b	LBB5_66
LBB5_33:                                ; %next.188
Lloh40:
    adrp	x1, _arm_float_scvtf@PAGE
Lloh41:
    add	x1, x1, _arm_float_scvtf@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    mov	x22, x0
    cbnz	x0, LBB5_35
; %bb.34:                               ; %next.196
Lloh42:
    adrp	x1, _arm_float_ucvtf@PAGE
Lloh43:
    add	x1, x1, _arm_float_ucvtf@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    cbz	x0, LBB5_40
LBB5_35:                                ; %bb.from_int
    mov	x0, #0                          ; =0x0
    cbnz	x20, LBB5_66
; %bb.36:                               ; %bb.from_int
    cbz	x19, LBB5_66
; %bb.37:                               ; %bb.gp_input
    mov	x20, x19
    ldrb	w19, [x27]
    cmp	w19, #119
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x0, x27
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_register
    cbz	x0, LBB5_66
; %bb.38:                               ; %next.425
    mov	x24, x0
    cmp	w19, #119
    b.ne	LBB5_67
; %bb.39:                               ; %next.427
    dup.2d	v0, x24
Lloh44:
    adrp	x8, lCPI5_0@PAGE
Lloh45:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh46:
    adrp	x8, lCPI5_1@PAGE
Lloh47:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh48:
    adrp	x8, lCPI5_2@PAGE
Lloh49:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh50:
    adrp	x8, lCPI5_3@PAGE
Lloh51:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x19, x22
    ldp	x0, x22, [sp, #8]               ; 16-byte Folded Reload
    str	d0, [x22, #16]
Lloh52:
    adrp	x8, _arm_float_sign_word@PAGE
Lloh53:
    add	x8, x8, _arm_float_sign_word@PAGEOFF
Lloh54:
    adrp	x9, _arm_float_zero_word@PAGE
Lloh55:
    add	x9, x9, _arm_float_zero_word@PAGEOFF
    cmp	x19, #0
    csel	x1, x9, x8, eq
    mov	x2, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x2, x22
    mov	x22, x19
Lloh56:
    adrp	x24, _arm_float_integer@PAGE
Lloh57:
    add	x24, x24, _arm_float_integer@PAGEOFF
    b	LBB5_68
LBB5_40:                                ; %next.204
Lloh58:
    adrp	x1, _arm_float_fcvtzs@PAGE
Lloh59:
    add	x1, x1, _arm_float_fcvtzs@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    mov	x27, x0
    cbnz	x0, LBB5_42
; %bb.41:                               ; %next.212
Lloh60:
    adrp	x1, _arm_float_fcvtzu@PAGE
Lloh61:
    add	x1, x1, _arm_float_fcvtzu@PAGEOFF
    mov	x0, x25
    bl	_asmx_streq
    ldr	x1, [sp, #16]                   ; 8-byte Reload
    mov	x8, x0
    ldp	x3, x0, [sp]                    ; 16-byte Folded Reload
    cbz	x8, LBB5_47
LBB5_42:                                ; %bb.to_int
    mov	x0, #0                          ; =0x0
    cbz	x24, LBB5_66
; %bb.43:                               ; %switch.early.test
    cmp	w21, #100
    b.eq	LBB5_66
; %bb.44:                               ; %switch.early.test
    cmp	w21, #115
    b.eq	LBB5_66
; %bb.45:                               ; %next.455
    ldrb	w19, [x26]
    cmp	w19, #119
    mov	w8, #119                        ; =0x77
    cinc	x1, x8, ne
    mov	x0, x26
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_register
    cbz	x0, LBB5_66
; %bb.46:                               ; %next.470
    mov	x11, x0
    cmp	w23, #115
Lloh62:
    adrp	x8, _arm_float_to_signed@PAGE
Lloh63:
    add	x8, x8, _arm_float_to_signed@PAGEOFF
Lloh64:
    adrp	x9, _arm_float_f64@PAGE
Lloh65:
    add	x9, x9, _arm_float_f64@PAGEOFF
Lloh66:
    adrp	x10, _arm_float_f32@PAGE
Lloh67:
    add	x10, x10, _arm_float_f32@PAGEOFF
    csel	x28, x10, x9, eq
Lloh68:
    adrp	x9, _arm_float_to_signed32@PAGE
Lloh69:
    add	x9, x9, _arm_float_to_signed32@PAGEOFF
    cmp	w19, #119
Lloh70:
    adrp	x10, _arm_float_to_unsigned@PAGE
Lloh71:
    add	x10, x10, _arm_float_to_unsigned@PAGEOFF
    csel	x8, x9, x8, eq
Lloh72:
    adrp	x9, _arm_float_to_unsigned32@PAGE
Lloh73:
    add	x9, x9, _arm_float_to_unsigned32@PAGEOFF
    csel	x9, x9, x10, eq
    cmp	x27, #0
    csel	x1, x9, x8, eq
    ldp	x0, x2, [sp, #8]                ; 16-byte Folded Reload
    mov	x19, x11
    b	LBB5_29
LBB5_47:                                ; %bb.common
    mov	x23, x0
    mov	x0, #0                          ; =0x0
    cbz	x19, LBB5_66
; %bb.48:                               ; %bb.common
    cbz	x24, LBB5_66
; %bb.49:                               ; %bb.common
    str	x1, [sp, #16]                   ; 8-byte Spill
    ldr	x27, [sp, #40]                  ; 8-byte Reload
    cmp	x27, x20
    b.ne	LBB5_66
; %bb.50:                               ; %next.234.preheader
    mov	x21, x19
    mov	x19, x3
Lloh74:
    adrp	x26, _arm_float_operations@PAGE
Lloh75:
    add	x26, x26, _arm_float_operations@PAGEOFF
LBB5_51:                                ; %next.234
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x25
    mov	x1, x26
    bl	_asmx_streq
    cbnz	x0, LBB5_53
; %bb.52:                               ; %next.241
                                        ;   in Loop: Header=BB5_51 Depth=1
    ldrb	w8, [x26, #17]!
    cbnz	w8, LBB5_51
    b	LBB5_66
LBB5_53:                                ; %bb.operands
    ldrb	w20, [x26, #16]
    ubfiz	x8, x20, #1, #32
    add	x8, x8, #2
    cmp	x19, x8
    b.ne	LBB5_65
; %bb.54:                               ; %next.254
    cmp	w20, #1
    b.ne	LBB5_59
; %bb.55:
    mov	x22, x24
    mov	x24, #0                         ; =0x0
    mov	x0, #0                          ; =0x0
    mov	w19, #0                         ; =0x0
Lloh76:
    adrp	x1, _arm_float_unary@PAGE
Lloh77:
    add	x1, x1, _arm_float_unary@PAGEOFF
LBB5_56:                                ; %bb.render
    add	x8, x26, #8
    dup.2d	v0, x8
Lloh78:
    adrp	x8, lCPI5_0@PAGE
Lloh79:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh80:
    adrp	x8, lCPI5_1@PAGE
Lloh81:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh82:
    adrp	x8, lCPI5_2@PAGE
Lloh83:
    ldr	q5, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh84:
    adrp	x8, lCPI5_3@PAGE
Lloh85:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x21
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    stp	d0, d2, [x2]
    dup.2d	v0, x22
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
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
    stp	d0, d1, [x2, #16]
    mov	x0, x23
    mov	x3, x28
    bl	_asmx_render
    cbz	w19, LBB5_58
; %bb.57:                               ; %next.328
Lloh86:
    adrp	x1, _arm_float_fused_tail@PAGE
Lloh87:
    add	x1, x1, _arm_float_fused_tail@PAGEOFF
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    mov	x3, x24
    bl	_asmx_render
LBB5_58:                                ; %bb.success
    mov	x19, x21
    b	LBB5_30
LBB5_59:                                ; %next.260
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    ldr	x9, [x8, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_65
; %bb.60:                               ; %next.268
    ldr	x0, [x8, #40]
    mov	x1, x27
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_float_register
    cbz	x0, LBB5_66
; %bb.61:                               ; %next.279
    cmp	w20, #3
    b.ne	LBB5_69
; %bb.62:                               ; %bb.fused_operand
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    ldr	x9, [x8, #48]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_65
; %bb.63:                               ; %next.292
    mov	x22, x24
    mov	x20, x0
    ldr	x0, [x8, #56]
    mov	x1, x27
    ldr	x2, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_arm_float_register
    cbz	x0, LBB5_66
; %bb.64:
    mov	x24, x0
Lloh88:
    adrp	x1, _arm_float_fused_head@PAGE
Lloh89:
    add	x1, x1, _arm_float_fused_head@PAGEOFF
    mov	w19, #1                         ; =0x1
    mov	x0, x20
    b	LBB5_56
LBB5_65:
    mov	x0, #0                          ; =0x0
LBB5_66:
    ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #144
    ret
LBB5_67:
    ldp	x0, x2, [sp, #8]                ; 16-byte Folded Reload
LBB5_68:                                ; %bb.from_int_cast
    mov	x19, x20
Lloh90:
    adrp	x8, _arm_float_int_signed@PAGE
Lloh91:
    add	x8, x8, _arm_float_int_signed@PAGEOFF
Lloh92:
    adrp	x9, _arm_float_int_unsigned@PAGE
Lloh93:
    add	x9, x9, _arm_float_int_unsigned@PAGEOFF
    cmp	x22, #0
    csel	x1, x9, x8, eq
    b	LBB5_29
LBB5_69:
    mov	x22, x24
    mov	x24, #0                         ; =0x0
    mov	w19, #0                         ; =0x0
Lloh94:
    adrp	x1, _arm_float_binary@PAGE
Lloh95:
    add	x1, x1, _arm_float_binary@PAGEOFF
    b	LBB5_56
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .loh AdrpAdrp	Lloh44, Lloh46
    .loh AdrpLdr	Lloh44, Lloh45
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpLdr	Lloh84, Lloh85
    .loh AdrpAdrp	Lloh82, Lloh84
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh94, Lloh95
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_arm_float_registers            ; @arm_float_registers
_arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"

    .globl	_arm_float_operations           ; @arm_float_operations
_arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"

    .globl	_arm_float_f32                  ; @arm_float_f32
_arm_float_f32:
    .asciz	".f32"

    .globl	_arm_float_f64                  ; @arm_float_f64
_arm_float_f64:
    .asciz	".f64"

    .globl	_arm_float_fmov                 ; @arm_float_fmov
_arm_float_fmov:
    .asciz	"fmov"

    .globl	_arm_float_fcvt                 ; @arm_float_fcvt
_arm_float_fcvt:
    .asciz	"fcvt"

    .globl	_arm_float_scvtf                ; @arm_float_scvtf
_arm_float_scvtf:
    .asciz	"scvtf"

    .globl	_arm_float_ucvtf                ; @arm_float_ucvtf
_arm_float_ucvtf:
    .asciz	"ucvtf"

    .globl	_arm_float_fcvtzs               ; @arm_float_fcvtzs
_arm_float_fcvtzs:
    .asciz	"fcvtzs"

    .globl	_arm_float_fcvtzu               ; @arm_float_fcvtzu
_arm_float_fcvtzu:
    .asciz	"fcvtzu"

    .globl	_arm_float_extend               ; @arm_float_extend
_arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"

    .globl	_arm_float_truncate             ; @arm_float_truncate
_arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"

    .globl	_arm_float_move                 ; @arm_float_move
_arm_float_move:
    .asciz	"    mov #b, #c\n"

    .globl	_arm_float_move_word            ; @arm_float_move_word
_arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	_arm_float_sign_word            ; @arm_float_sign_word
_arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"

    .globl	_arm_float_zero_word            ; @arm_float_zero_word
_arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"

    .globl	_arm_float_integer              ; @arm_float_integer
_arm_float_integer:
    .asciz	"__asmx_fp_integer"

    .globl	_arm_float_int_signed           ; @arm_float_int_signed
_arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	_arm_float_int_unsigned         ; @arm_float_int_unsigned
_arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"

    .globl	_arm_float_to_signed            ; @arm_float_to_signed
_arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"

    .globl	_arm_float_to_unsigned          ; @arm_float_to_unsigned
_arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"

    .globl	_arm_float_to_signed32          ; @arm_float_to_signed32
_arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"

    .globl	_arm_float_to_unsigned32        ; @arm_float_to_unsigned32
_arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"

    .globl	_arm_float_unary                ; @arm_float_unary
_arm_float_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	_arm_float_binary               ; @arm_float_binary
_arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	_arm_float_fused_head           ; @arm_float_fused_head
_arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	_arm_float_fused_tail           ; @arm_float_fused_tail
_arm_float_fused_tail:
    .asciz	"#s\n"

    .globl	_arm_float_pack_low             ; @arm_float_pack_low
_arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"

    .globl	_arm_float_unpack_low           ; @arm_float_unpack_low
_arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"

    .globl	_arm_float_clear_upper          ; @arm_float_clear_upper
_arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

.subsections_via_symbols
