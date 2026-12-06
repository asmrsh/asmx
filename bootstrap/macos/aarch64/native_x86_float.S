    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_sync_low              ; -- Begin function asmx_x86_sync_low
    .p2align	2
_asmx_x86_sync_low:                     ; @asmx_x86_sync_low
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x2
    mov	x2, x1
    mov	x1, #0                          ; =0x0
    cmp	x3, #2
    b.gt	LBB0_5
; %bb.1:                                ; %entry
    cbz	x3, LBB0_9
; %bb.2:                                ; %entry
    cmp	x3, #1
    b.eq	LBB0_11
; %bb.3:                                ; %entry
    cmp	x3, #2
    b.ne	LBB0_14
; %bb.4:                                ; %bb.pack
Lloh0:
    adrp	x1, _sse_join_vector@PAGE
Lloh1:
    add	x1, x1, _sse_join_vector@PAGEOFF
    b	LBB0_13
LBB0_5:                                 ; %entry
    cmp	x3, #3
    b.eq	LBB0_10
; %bb.6:                                ; %entry
    cmp	x3, #4
    b.eq	LBB0_12
; %bb.7:                                ; %entry
    cmp	x3, #5
    b.ne	LBB0_14
; %bb.8:                                ; %bb.clear_mid
Lloh2:
    adrp	x1, _sse_clear_mid@PAGE
Lloh3:
    add	x1, x1, _sse_clear_mid@PAGEOFF
    b	LBB0_13
LBB0_9:
Lloh4:
    adrp	x1, _sse_join_low@PAGE
Lloh5:
    add	x1, x1, _sse_join_low@PAGEOFF
    b	LBB0_13
LBB0_10:                                ; %bb.unpack
Lloh6:
    adrp	x1, _sse_split_vector@PAGE
Lloh7:
    add	x1, x1, _sse_split_vector@PAGEOFF
    b	LBB0_13
LBB0_11:                                ; %bb.split
Lloh8:
    adrp	x1, _sse_split_low@PAGE
Lloh9:
    add	x1, x1, _sse_split_low@PAGEOFF
    b	LBB0_13
LBB0_12:                                ; %bb.clear_high
Lloh10:
    adrp	x1, _sse_clear_high@PAGE
Lloh11:
    add	x1, x1, _sse_clear_high@PAGEOFF
LBB0_13:                                ; %bb.emit
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    mov	x3, x8
    bl	_asmx_render
    mov	x1, x0
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
LBB0_14:                                ; %common.ret
    mov	x0, x1
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_x86_packed_name           ; -- Begin function asmx_x86_packed_name
    .p2align	2
_asmx_x86_packed_name:                  ; @asmx_x86_packed_name
; %bb.0:                                ; %entry
    mov	w8, #6                          ; =0x6
Lloh12:
    adrp	x9, _sse_register_roots@PAGE
Lloh13:
    add	x9, x9, _sse_register_roots@PAGEOFF
    madd	x8, x0, x8, x9
    cmp	x0, #15
    csel	x0, xzr, x8, hi
    ret
    .loh AdrpAdd	Lloh12, Lloh13
                                        ; -- End function
    .globl	_asmx_x86_fp_name               ; -- Begin function asmx_x86_fp_name
    .p2align	2
_asmx_x86_fp_name:                      ; @asmx_x86_fp_name
; %bb.0:                                ; %entry
    cmp	x0, #16
    b.lo	LBB2_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB2_2:                                 ; %next.42
    add	x8, x1, x0, lsl #1
    mov	w9, #12                         ; =0xc
Lloh14:
    adrp	x10, _sse_register_names@PAGE
Lloh15:
    add	x10, x10, _sse_register_names@PAGEOFF
    madd	x8, x8, x9, x10
    sub	x0, x8, #48
    ret
    .loh AdrpAdd	Lloh14, Lloh15
                                        ; -- End function
    .globl	_sse_register_number            ; -- Begin function sse_register_number
    .p2align	2
_sse_register_number:                   ; @sse_register_number
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldr	s0, [x0], #4
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #30757                      ; =0x7825
    movk	w9, #28013, lsl #16
    cmp	x8, x9
    b.ne	LBB3_3
; %bb.1:                                ; %next.66
    mov	x19, x1
    bl	_asmx_literal
    cbz	x0, LBB3_3
; %bb.2:                                ; %next.75
    ldr	x0, [x19]
    cmp	x0, #15
    b.ls	LBB3_4
LBB3_3:                                 ; %bb.invalid
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB3_4:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function sse_lower_conversion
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
    .globl	_sse_lower_conversion
    .p2align	2
_sse_lower_conversion:                  ; @sse_lower_conversion
    .cfi_startproc
; %bb.0:                                ; %entry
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
    ldrb	w25, [x4, #11]
    cmp	x25, #4
Lloh16:
    adrp	x8, _sse_f64@PAGE
Lloh17:
    add	x8, x8, _sse_f64@PAGEOFF
    cset	w11, eq
Lloh18:
    adrp	x9, _sse_f32@PAGE
Lloh19:
    add	x9, x9, _sse_f32@PAGEOFF
    cmp	w25, #4
    csel	x10, x9, x8, eq
    sub	x23, x3, #3
    lsl	x8, x23, #3
    add	x24, x2, #8
    ldr	x9, [x24, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB4_7
; %bb.1:                                ; %next.118
    mov	x28, x1
    ldrb	w21, [x4, #12]
    ldrb	w27, [x4, #13]
    add	x8, x8, x2
    ldr	x26, [x8, #16]
    ldr	x20, [x2, #8]
    cmp	w27, #0
    csel	x22, x20, x26, ne
    cmp	x3, #4
    ccmp	w27, #0, #4, ne
    b.eq	LBB4_9
; %bb.2:                                ; %bb.integer_memory
    cbz	w21, LBB4_7
; %bb.3:                                ; %bb.operands.thread
    str	x10, [sp, #56]                  ; 8-byte Spill
    cmp	w21, #52
    cset	w21, eq
Lloh20:
    adrp	x22, _sse_temp@PAGE
Lloh21:
    add	x22, x22, _sse_temp@PAGEOFF
LBB4_4:                                 ; %bb.float_register
    cmp	w27, #0
    csel	x8, x26, x20, ne
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #30757                     ; =0x7825
    movk	w10, #28013, lsl #16
    cmp	x9, x10
    b.ne	LBB4_7
; %bb.5:                                ; %next.66.i
    str	x11, [sp, #64]                  ; 8-byte Spill
    mov	x20, x3
    mov	x19, x0
    add	x0, x8, #4
    mov	x1, x28
    bl	_asmx_literal
    cbz	x0, LBB4_8
; %bb.6:                                ; %next.75.i
    ldr	x8, [x28]
    cmp	x8, #15
    b.ls	LBB4_23
LBB4_7:
    mov	x0, #0                          ; =0x0
LBB4_8:                                 ; %common.ret
    ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
    add	sp, sp, #176
    ret
LBB4_9:                                 ; %bb.integer_register
    stp	x10, x11, [sp, #56]             ; 16-byte Folded Spill
    str	x28, [sp, #32]                  ; 8-byte Spill
    mov	x28, x3
    mov	x19, x0
    cbnz	w21, LBB4_11
; %bb.10:                               ; %next.137
    mov	w21, #52                        ; =0x34
    mov	x0, x22
    mov	w1, #52                         ; =0x34
    bl	_asmx_x86_register
    mov	w8, #56                         ; =0x38
    cmp	x0, #0
    csel	x21, x8, x21, eq
LBB4_11:                                ; %bb.explicit
    mov	x0, x22
    mov	x1, x21
    bl	_asmx_x86_register
    cbz	x0, LBB4_8
; %bb.12:                               ; %bb.operands
    mov	x22, x0
    cmp	x21, #52
    cset	w21, eq
    mov	x3, x28
    mov	x0, x19
    cmp	x28, #4
    b.eq	LBB4_22
; %bb.13:                               ; %bb.operands
    ldr	x28, [sp, #32]                  ; 8-byte Reload
    cbnz	w27, LBB4_21
; %bb.14:
    mov	x19, #0                         ; =0x0
Lloh22:
    adrp	x26, _sse_temp@PAGE
Lloh23:
    add	x26, x26, _sse_temp@PAGEOFF
LBB4_15:                                ; %bb.memory
    mov	x1, x24
    mov	x2, x23
    mov	x3, x28
    bl	_asmx_x86_address
    cbz	x0, LBB4_8
; %bb.16:                               ; %next.207
    cmp	w27, #0
    ldr	x8, [sp, #64]                   ; 8-byte Reload
    csel	x8, x21, x8, ne
Lloh24:
    adrp	x9, _sse_width32@PAGE
Lloh25:
    add	x9, x9, _sse_width32@PAGEOFF
Lloh26:
    adrp	x10, _sse_width64@PAGE
Lloh27:
    add	x10, x10, _sse_width64@PAGEOFF
    cmp	x8, #0
    csel	x3, x10, x9, eq
Lloh28:
    adrp	x1, _sse_load@PAGE
Lloh29:
    add	x1, x1, _sse_load@PAGEOFF
    mov	x2, x28
    bl	_asmx_render
    cbz	w27, LBB4_26
LBB4_17:                                ; %bb.to_float
    dup.2d	v0, x22
Lloh30:
    adrp	x8, lCPI4_0@PAGE
Lloh31:
    ldr	q4, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v1, v0, v4
Lloh32:
    adrp	x8, lCPI4_1@PAGE
Lloh33:
    ldr	q5, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v2, v0, v5
Lloh34:
    adrp	x8, lCPI4_2@PAGE
Lloh35:
    ldr	q6, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v3, v0, v6
Lloh36:
    adrp	x8, lCPI4_3@PAGE
Lloh37:
    ldr	q7, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x28, #16]
    cbz	w21, LBB4_19
; %bb.18:                               ; %next.272
Lloh38:
    adrp	x1, _sse_sign_input@PAGE
Lloh39:
    add	x1, x1, _sse_sign_input@PAGEOFF
    mov	x2, x28
    mov	x3, #0                          ; =0x0
    str	q4, [sp, #64]                   ; 16-byte Spill
    stp	q6, q5, [sp, #16]               ; 32-byte Folded Spill
    str	q7, [sp]                        ; 16-byte Spill
    bl	_asmx_render
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ldr	q5, [sp, #32]                   ; 16-byte Reload
    ldr	q4, [sp, #64]                   ; 16-byte Reload
Lloh40:
    adrp	x8, _sse_signed_input@PAGE
Lloh41:
    add	x8, x8, _sse_signed_input@PAGEOFF
    dup.2d	v0, x8
    fmov	d1, x8
    ushl.2d	v2, v0, v7
    ushl.2d	v0, v0, v6
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    str	d0, [x28, #16]
LBB4_19:                                ; %bb.write_float
    ldr	x3, [sp, #56]                   ; 8-byte Reload
    dup.2d	v0, x26
    ushl.2d	v1, v0, v4
    ushl.2d	v2, v0, v5
    ushl.2d	v3, v0, v6
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x28, #8]
Lloh42:
    adrp	x1, _sse_integer_to_float@PAGE
Lloh43:
    add	x1, x1, _sse_integer_to_float@PAGEOFF
    mov	x2, x28
    bl	_asmx_render
    cmp	w25, #4
    b.eq	LBB4_28
; %bb.20:                               ; %next.300
Lloh44:
    adrp	x1, _sse_split_low@PAGE
Lloh45:
    add	x1, x1, _sse_split_low@PAGEOFF
    mov	x2, x28
    mov	x3, x19
    b	LBB4_27
LBB4_21:
    ldr	x11, [sp, #64]                  ; 8-byte Reload
    b	LBB4_4
LBB4_22:
    ldr	x28, [sp, #32]                  ; 8-byte Reload
    ldr	x11, [sp, #64]                  ; 8-byte Reload
    b	LBB4_4
LBB4_23:                                ; %asmx_x86_fp_name.exit
    add	x9, x25, x8, lsl #1
    mov	w10, #12                        ; =0xc
Lloh46:
    adrp	x11, _sse_register_names@PAGE
Lloh47:
    add	x11, x11, _sse_register_names@PAGEOFF
    madd	x9, x9, x10, x11
    sub	x26, x9, #48
    mov	w9, #6                          ; =0x6
Lloh48:
    adrp	x10, _sse_register_roots@PAGE
Lloh49:
    add	x10, x10, _sse_register_roots@PAGEOFF
    madd	x9, x8, x9, x10
    cmp	x20, #4
    b.ne	LBB4_29
; %bb.24:                               ; %bb.gather
    ldr	x8, [sp, #64]                   ; 8-byte Reload
    orr	x8, x27, x8
    mov	x0, x19
    cbz	x8, LBB4_30
; %bb.25:
    mov	x19, x9
    cbnz	w27, LBB4_17
LBB4_26:                                ; %next.232
Lloh50:
    adrp	x8, _sse_f64_i32_limit@PAGE
Lloh51:
    add	x8, x8, _sse_f64_i32_limit@PAGEOFF
Lloh52:
    adrp	x9, _sse_f32_i32_limit@PAGE
Lloh53:
    add	x9, x9, _sse_f32_i32_limit@PAGEOFF
    cmp	w25, #4
    csel	x8, x9, x8, eq
Lloh54:
    adrp	x9, _sse_f64_i64_limit@PAGE
Lloh55:
    add	x9, x9, _sse_f64_i64_limit@PAGEOFF
Lloh56:
    adrp	x10, _sse_f32_i64_limit@PAGE
Lloh57:
    add	x10, x10, _sse_f32_i64_limit@PAGEOFF
    csel	x9, x10, x9, eq
    dup.2d	v0, x22
Lloh58:
    adrp	x10, lCPI4_0@PAGE
Lloh59:
    ldr	q1, [x10, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh60:
    adrp	x10, lCPI4_1@PAGE
Lloh61:
    ldr	q3, [x10, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh62:
    adrp	x10, lCPI4_2@PAGE
Lloh63:
    ldr	q5, [x10, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh64:
    adrp	x10, lCPI4_3@PAGE
Lloh65:
    ldr	q7, [x10, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x26
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x28, #8]
    cmp	w21, #0
    csel	x8, x8, x9, ne
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x28, #24]
Lloh66:
    adrp	x8, _sse_truncate_integer@PAGE
Lloh67:
    add	x8, x8, _sse_truncate_integer@PAGEOFF
Lloh68:
    adrp	x9, _sse_truncate_word@PAGE
Lloh69:
    add	x9, x9, _sse_truncate_word@PAGEOFF
    csel	x1, x9, x8, ne
    mov	x2, x28
    ldr	x3, [sp, #56]                   ; 8-byte Reload
LBB4_27:                                ; %common.ret
    bl	_asmx_render
LBB4_28:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB4_8
LBB4_29:
    mov	x0, x19
    mov	x19, x9
    b	LBB4_15
LBB4_30:                                ; %next.222
Lloh70:
    adrp	x1, _sse_join_low@PAGE
Lloh71:
    add	x1, x1, _sse_join_low@PAGEOFF
    mov	x2, x28
    mov	x19, x9
    mov	x3, x9
    bl	_asmx_render
    cbnz	w27, LBB4_17
    b	LBB4_26
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdrp	Lloh62, Lloh64
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdrp	Lloh60, Lloh62
    .loh AdrpLdr	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh70, Lloh71
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_float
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
    .globl	_asmx_lower_x86_float
    .p2align	2
_asmx_lower_x86_float:                  ; @asmx_lower_x86_float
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
    sub	x8, x3, #6
    cmp	x8, #6
    ccmp	x3, #4, #4, hs
    b.ne	LBB5_31
; %bb.1:                                ; %next.326
    mov	x21, x4
    mov	x23, x3
    mov	x22, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x24, [x2]
Lloh72:
    adrp	x1, _sse_operations@PAGE
Lloh73:
    add	x1, x1, _sse_operations@PAGEOFF
    mov	x0, x24
    mov	w2, #20                         ; =0x14
    bl	_asmx_x86_find
    cbnz	x0, LBB5_3
; %bb.2:                                ; %next.337
Lloh74:
    adrp	x1, _sse_compare_codes@PAGE
Lloh75:
    add	x1, x1, _sse_compare_codes@PAGEOFF
    mov	x0, x24
    mov	w2, #20                         ; =0x14
    bl	_asmx_x86_find
    cbz	x0, LBB5_24
LBB5_3:                                 ; %bb.scalar
    ldrb	w27, [x0, #17]
    ldrb	w24, [x0, #18]
    ldrb	w25, [x0, #19]
    mov	x1, x22
    ldr	x8, [x1, #8]!
    cmp	x23, #4
    b.ne	LBB5_11
; %bb.4:                                ; %bb.register_source
    ldr	x9, [x22, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_31
; %bb.5:                                ; %next.434
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    mov	w10, #30757                     ; =0x7825
    movk	w10, #28013, lsl #16
    cmp	x9, x10
    b.ne	LBB5_31
; %bb.6:                                ; %next.66.i
    mov	x28, x0
    add	x0, x8, #4
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB5_32
; %bb.7:                                ; %next.75.i
    ldr	x8, [x19]
    cmp	x8, #15
    b.hi	LBB5_31
; %bb.8:                                ; %asmx_x86_fp_name.exit
    add	x9, x27, x8, lsl #1
    mov	w10, #12                        ; =0xc
Lloh76:
    adrp	x11, _sse_register_names@PAGE
Lloh77:
    add	x11, x11, _sse_register_names@PAGEOFF
    madd	x9, x9, x10, x11
    sub	x26, x9, #48
    cmp	w27, #5
    b.ne	LBB5_10
; %bb.9:                                ; %next.452
    mov	w9, #6                          ; =0x6
Lloh78:
    adrp	x10, _sse_register_roots@PAGE
Lloh79:
    add	x10, x10, _sse_register_roots@PAGEOFF
    madd	x3, x8, x9, x10
Lloh80:
    adrp	x1, _sse_join_low@PAGE
Lloh81:
    add	x1, x1, _sse_join_low@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
LBB5_10:                                ; %bb.register_target
    ldr	x22, [x22, #24]
    mov	w23, #1                         ; =0x1
    b	LBB5_16
LBB5_11:                                ; %next.359
    ldrb	w9, [x8]
    cmp	w9, #37
    b.ne	LBB5_13
; %bb.12:                               ; %next.365
    ldr	s0, [x8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x9, d0
    sub	x10, x9, #1846, lsl #12         ; =7561216
    cmp	x10, #1573
    b.ne	LBB5_26
LBB5_13:                                ; %bb.memory_source
    sub	x2, x23, #3
    lsl	x8, x2, #3
    ldr	x9, [x1, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_31
; %bb.14:                               ; %next.386
    mov	x28, x0
    add	x8, x22, x8
    ldr	x22, [x8, #16]
    mov	x0, x20
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB5_32
; %bb.15:                               ; %next.404
Lloh82:
    adrp	x8, _sse_width64@PAGE
Lloh83:
    add	x8, x8, _sse_width64@PAGEOFF
Lloh84:
    adrp	x9, _sse_width32@PAGE
Lloh85:
    add	x9, x9, _sse_width32@PAGEOFF
    cmp	w27, #4
    csel	x3, x9, x8, eq
Lloh86:
    adrp	x1, _sse_load@PAGE
Lloh87:
    add	x1, x1, _sse_load@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    cmp	w25, #1
    cset	w23, ne
Lloh88:
    adrp	x26, _sse_temp@PAGE
Lloh89:
    add	x26, x26, _sse_temp@PAGEOFF
LBB5_16:                                ; %bb.operands
    ldr	s0, [x22]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #30757                      ; =0x7825
    movk	w9, #28013, lsl #16
    cmp	x8, x9
    b.ne	LBB5_31
; %bb.17:                               ; %next.66.i149
    add	x0, x22, #4
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB5_32
; %bb.18:                               ; %next.75.i153
    ldr	x8, [x19]
    cmp	x8, #15
    b.hi	LBB5_31
; %bb.19:                               ; %asmx_x86_fp_name.exit167
    add	x28, x28, #9
    add	x9, x24, x8, lsl #1
    mov	w10, #12                        ; =0xc
Lloh90:
    adrp	x11, _sse_register_names@PAGE
Lloh91:
    add	x11, x11, _sse_register_names@PAGEOFF
    madd	x9, x9, x10, x11
    sub	x27, x9, #48
Lloh92:
    adrp	x9, _sse_register_roots@PAGE
Lloh93:
    add	x9, x9, _sse_register_roots@PAGEOFF
    mov	w10, #6                         ; =0x6
    madd	x22, x8, x10, x9
    cmp	w25, #2
    ccmp	w25, #4, #4, ne
    cset	w8, eq
    cmp	w24, #5
    b.ne	LBB5_22
; %bb.20:                               ; %asmx_x86_fp_name.exit167
    cbz	w8, LBB5_22
; %bb.21:                               ; %next.496
Lloh94:
    adrp	x1, _sse_join_low@PAGE
Lloh95:
    add	x1, x1, _sse_join_low@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x22
    bl	_asmx_render
    mov	x20, x0
LBB5_22:                                ; %bb.render_scalar
    dup.2d	v0, x28
Lloh96:
    adrp	x8, lCPI5_0@PAGE
Lloh97:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh98:
    adrp	x8, lCPI5_1@PAGE
Lloh99:
    ldr	q3, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh100:
    adrp	x8, lCPI5_2@PAGE
Lloh101:
    ldr	q5, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh102:
    adrp	x8, lCPI5_3@PAGE
Lloh103:
    ldr	q7, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x27
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x26
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    cmp	w25, #4
    b.ne	LBB5_33
; %bb.23:                               ; %bb.compare
Lloh104:
    adrp	x8, _sse_f64@PAGE
Lloh105:
    add	x8, x8, _sse_f64@PAGEOFF
Lloh106:
    adrp	x9, _sse_f32@PAGE
Lloh107:
    add	x9, x9, _sse_f32@PAGEOFF
    cmp	w24, #4
    csel	x3, x9, x8, eq
Lloh108:
    adrp	x1, _sse_flag_text@PAGE
Lloh109:
    add	x1, x1, _sse_flag_text@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    strb	w0, [x21]
    b	LBB5_32
LBB5_24:                                ; %bb.conversion
Lloh110:
    adrp	x1, _sse_conversions@PAGE
Lloh111:
    add	x1, x1, _sse_conversions@PAGEOFF
    mov	x0, x24
    mov	w2, #14                         ; =0xe
    bl	_asmx_x86_find
    cbz	x0, LBB5_32
; %bb.25:                               ; %next.695
    mov	x4, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    b	_sse_lower_conversion
LBB5_26:                                ; %bb.store
    cmp	w25, #1
    b.ne	LBB5_31
; %bb.27:                               ; %next.614
    mov	x0, #0                          ; =0x0
    mov	w10, #30757                     ; =0x7825
    movk	w10, #28013, lsl #16
    cmp	x9, x10
    b.ne	LBB5_32
; %bb.28:                               ; %next.614
    ldr	x9, [x22, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB5_32
; %bb.29:                               ; %next.66.i192
    add	x0, x8, #4
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB5_32
; %bb.30:                               ; %next.75.i196
    ldr	x21, [x19]
    cmp	x21, #15
    b.ls	LBB5_35
LBB5_31:
    mov	x0, #0                          ; =0x0
LBB5_32:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB5_33:                                ; %next.515
    cmp	w25, #1
    b.ne	LBB5_38
; %bb.34:                               ; %bb.move
Lloh112:
    adrp	x8, _sse_move@PAGE
Lloh113:
    add	x8, x8, _sse_move@PAGEOFF
Lloh114:
    adrp	x9, _sse_move_word@PAGE
Lloh115:
    add	x9, x9, _sse_move_word@PAGEOFF
    cmp	w24, #4
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    b	LBB5_39
LBB5_35:                                ; %asmx_x86_fp_name.exit210
    sub	x2, x23, #3
    add	x1, x22, #24
    mov	x0, x20
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB5_32
; %bb.36:                               ; %next.651
    add	x8, x27, x21, lsl #1
    mov	w9, #12                         ; =0xc
Lloh116:
    adrp	x10, _sse_register_names@PAGE
Lloh117:
    add	x10, x10, _sse_register_names@PAGEOFF
    madd	x8, x8, x9, x10
    sub	x20, x8, #48
    cmp	w27, #4
    b.ne	LBB5_46
; %bb.37:
Lloh118:
    adrp	x3, _sse_width32@PAGE
Lloh119:
    add	x3, x3, _sse_width32@PAGEOFF
    b	LBB5_47
LBB5_38:                                ; %next.519
Lloh120:
    adrp	x8, _sse_unary@PAGE
Lloh121:
    add	x8, x8, _sse_unary@PAGEOFF
Lloh122:
    adrp	x9, _sse_binary@PAGE
Lloh123:
    add	x9, x9, _sse_binary@PAGEOFF
    cmp	w25, #2
    csel	x1, x9, x8, eq
Lloh124:
    adrp	x8, _sse_f64@PAGE
Lloh125:
    add	x8, x8, _sse_f64@PAGEOFF
Lloh126:
    adrp	x9, _sse_f32@PAGE
Lloh127:
    add	x9, x9, _sse_f32@PAGEOFF
    cmp	w24, #4
    csel	x3, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
LBB5_39:                                ; %bb.alias
    bl	_asmx_render
    cmp	w24, #5
    b.ne	LBB5_42
; %bb.40:                               ; %bb.clear_upper
Lloh128:
    adrp	x1, _sse_split_low@PAGE
Lloh129:
    add	x1, x1, _sse_split_low@PAGEOFF
    mov	x2, x19
    mov	x3, x22
    bl	_asmx_render
    tbnz	w23, #0, LBB5_43
; %bb.41:                               ; %next.591
Lloh130:
    adrp	x1, _sse_clear_high@PAGE
Lloh131:
    add	x1, x1, _sse_clear_high@PAGEOFF
    b	LBB5_45
LBB5_42:                                ; %bb.clear_upper.thread
    tbz	w23, #0, LBB5_44
LBB5_43:
    mov	w0, #1                          ; =0x1
    b	LBB5_32
LBB5_44:                                ; %next.601
Lloh132:
    adrp	x1, _sse_clear_high@PAGE
Lloh133:
    add	x1, x1, _sse_clear_high@PAGEOFF
    mov	x2, x19
    mov	x3, x22
    bl	_asmx_render
Lloh134:
    adrp	x1, _sse_clear_mid@PAGE
Lloh135:
    add	x1, x1, _sse_clear_mid@PAGEOFF
LBB5_45:                                ; %common.ret
    mov	x2, x19
    mov	x3, x22
    b	LBB5_48
LBB5_46:                                ; %next.655
    mov	w8, #6                          ; =0x6
Lloh136:
    adrp	x9, _sse_register_roots@PAGE
Lloh137:
    add	x9, x9, _sse_register_roots@PAGEOFF
    madd	x3, x21, x8, x9
Lloh138:
    adrp	x1, _sse_join_low@PAGE
Lloh139:
    add	x1, x1, _sse_join_low@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
Lloh140:
    adrp	x3, _sse_width64@PAGE
Lloh141:
    add	x3, x3, _sse_width64@PAGEOFF
LBB5_47:                                ; %bb.store_value
    dup.2d	v0, x20
Lloh142:
    adrp	x8, lCPI5_0@PAGE
Lloh143:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh144:
    adrp	x8, lCPI5_1@PAGE
Lloh145:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh146:
    adrp	x8, lCPI5_2@PAGE
Lloh147:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh148:
    adrp	x8, lCPI5_3@PAGE
Lloh149:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh150:
    adrp	x1, _sse_store@PAGE
Lloh151:
    add	x1, x1, _sse_store@PAGEOFF
    mov	x2, x19
LBB5_48:                                ; %common.ret
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB5_32
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdrp	Lloh100, Lloh102
    .loh AdrpLdr	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdrp	Lloh96, Lloh98
    .loh AdrpLdr	Lloh96, Lloh97
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpLdr	Lloh148, Lloh149
    .loh AdrpAdrp	Lloh146, Lloh148
    .loh AdrpLdr	Lloh146, Lloh147
    .loh AdrpAdrp	Lloh144, Lloh146
    .loh AdrpLdr	Lloh144, Lloh145
    .loh AdrpAdrp	Lloh142, Lloh144
    .loh AdrpLdr	Lloh142, Lloh143
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_x86_float_condition
lCPI6_0:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI6_1:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_x86_float_condition
    .p2align	2
_asmx_x86_float_condition:              ; @asmx_x86_float_condition
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x1
    mov	x20, x0
Lloh152:
    adrp	x1, _sse_branch_codes@PAGE
Lloh153:
    add	x1, x1, _sse_branch_codes@PAGEOFF
    mov	x0, x2
    mov	w2, #6                          ; =0x6
    bl	_asmx_x86_find
    cbz	x0, LBB6_2
; %bb.1:                                ; %next.721
    ldrb	w8, [x0, #5]
    and	w9, w8, #0x1
    lsl	x8, x8, #3
Lloh154:
    adrp	x10, _sse_branch_inputs@PAGE
Lloh155:
    add	x10, x10, _sse_branch_inputs@PAGEOFF
    and	x8, x8, #0x7f0
    add	x8, x8, x10
    dup.2d	v0, x8
    fmov	d1, x8
Lloh156:
    adrp	x8, lCPI6_0@PAGE
Lloh157:
    ldr	q2, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh158:
    adrp	x8, lCPI6_1@PAGE
Lloh159:
    ldr	q3, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v0, v0, v3
    movi.2d	v3, #0000000000000000
    mov.b	v3[0], w9
    xtn.2s	v0, v0
    mov.s	w8, v0[1]
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v0[0]
    mov.b	v2[3], w8
    zip1.2s	v0, v1, v2
    stp	d3, d0, [x19]
Lloh160:
    adrp	x1, _sse_condition@PAGE
Lloh161:
    add	x1, x1, _sse_condition@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB6_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh160, Lloh161
    .loh AdrpLdr	Lloh158, Lloh159
    .loh AdrpAdrp	Lloh156, Lloh158
    .loh AdrpLdr	Lloh156, Lloh157
    .loh AdrpAdd	Lloh154, Lloh155
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_sse_register_names             ; @sse_register_names
_sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"

    .globl	_sse_operations                 ; @sse_operations
_sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"

    .globl	_sse_f32                        ; @sse_f32
_sse_f32:
    .asciz	".f32"

    .globl	_sse_f64                        ; @sse_f64
_sse_f64:
    .asciz	".f64"

    .globl	_sse_binary                     ; @sse_binary
_sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"

    .globl	_sse_unary                      ; @sse_unary
_sse_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	_sse_move                       ; @sse_move
_sse_move:
    .asciz	"    mov #b, #c\n"

    .globl	_sse_move_word                  ; @sse_move_word
_sse_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	_sse_join_low                   ; @sse_join_low
_sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"

    .globl	_sse_split_low                  ; @sse_split_low
_sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"

    .globl	_sse_join_vector                ; @sse_join_vector
_sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"

    .globl	_sse_split_vector               ; @sse_split_vector
_sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"

    .globl	_sse_clear_high                 ; @sse_clear_high
_sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

    .globl	_sse_clear_mid                  ; @sse_clear_mid
_sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"

    .globl	_sse_load                       ; @sse_load
_sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"

    .globl	_sse_store                      ; @sse_store
_sse_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	_sse_temp                       ; @sse_temp
_sse_temp:
    .asciz	"__asmx_sse_input"

    .globl	_sse_width32                    ; @sse_width32
_sse_width32:
    .asciz	"32"

    .globl	_sse_width64                    ; @sse_width64
_sse_width64:
    .asciz	"64"

    .globl	_sse_conversions                ; @sse_conversions
_sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"

    .globl	_sse_sign_input                 ; @sse_sign_input
_sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"

    .globl	_sse_signed_input               ; @sse_signed_input
_sse_signed_input:
    .asciz	"__asmx_sse_signed"

    .globl	_sse_truncate_integer           ; @sse_truncate_integer
_sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"

    .globl	_sse_truncate_word              ; @sse_truncate_word
_sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"

    .globl	_sse_f32_i32_limit              ; @sse_f32_i32_limit
_sse_f32_i32_limit:
    .asciz	"0x4f000000"

    .globl	_sse_f32_i64_limit              ; @sse_f32_i64_limit
_sse_f32_i64_limit:
    .asciz	"0x5f000000"

    .globl	_sse_f64_i32_limit              ; @sse_f64_i32_limit
_sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"

    .globl	_sse_f64_i64_limit              ; @sse_f64_i64_limit
_sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"

    .globl	_sse_integer_to_float           ; @sse_integer_to_float
_sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	_sse_compare_codes              ; @sse_compare_codes
_sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"

    .globl	_sse_flag_text                  ; @sse_flag_text
_sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"

    .globl	_sse_branch_codes               ; @sse_branch_codes
_sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"

    .globl	_sse_branch_inputs              ; @sse_branch_inputs
_sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_sse_condition                  ; @sse_condition
_sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"

    .globl	_sse_register_roots             ; @sse_register_roots
_sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"

.subsections_via_symbols
