    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_neon_find                      ; -- Begin function neon_find
    .p2align	2
_neon_find:                             ; @neon_find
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
    .globl	_neon_character                 ; -- Begin function neon_character
    .p2align	2
_neon_character:                        ; @neon_character
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w0, [x8]
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function neon_arranged_register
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
    .globl	_neon_arranged_register
    .p2align	2
_neon_arranged_register:                ; @neon_arranged_register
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
    ldrb	w8, [x0]
    cmp	w8, #118
    b.ne	LBB2_11
; %bb.1:                                ; %next.38
    ldrb	w8, [x0, #1]!
    mov	x21, x0
    cmp	w8, #46
    b.eq	LBB2_5
; %bb.2:                                ; %next.47.preheader
    mov	x21, x0
LBB2_3:                                 ; %next.47
                                        ; =>This Inner Loop Header: Depth=1
    sub	w8, w8, #58
    cmn	w8, #10
    b.lo	LBB2_11
; %bb.4:                                ; %next.53
                                        ;   in Loop: Header=BB2_3 Depth=1
    ldrb	w8, [x21, #1]!
    cmp	w8, #46
    b.ne	LBB2_3
LBB2_5:                                 ; %bb.layout
    mov	x22, x0
    mov	x19, x1
Lloh0:
    adrp	x20, _neon_layouts@PAGE
Lloh1:
    add	x20, x20, _neon_layouts@PAGEOFF
LBB2_6:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    add	x0, x21, #1
    mov	x1, x20
    bl	_asmx_streq
    cbnz	x0, LBB2_8
; %bb.7:                                ; %next.13.i
                                        ;   in Loop: Header=BB2_6 Depth=1
    ldrb	w8, [x20, #20]!
    cbnz	w8, LBB2_6
    b	LBB2_11
LBB2_8:                                 ; %neon_find.exit
    cbz	x20, LBB2_11
; %bb.9:                                ; %next.66
    mov	x0, x22
    strb	wzr, [x21]
    mov	x1, x19
    bl	_asmx_literal
    mov	w8, #46                         ; =0x2e
    strb	w8, [x21]
    cbz	x0, LBB2_12
; %bb.10:                               ; %next.77
    dup.2d	v0, x20
    ldr	x0, [x19]
Lloh2:
    adrp	x8, lCPI2_0@PAGE
Lloh3:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh4:
    adrp	x8, lCPI2_1@PAGE
Lloh5:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh6:
    adrp	x8, lCPI2_2@PAGE
Lloh7:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh8:
    adrp	x8, lCPI2_3@PAGE
Lloh9:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #64]
    bl	_asmx_arm_fp_name
    b	LBB2_12
LBB2_11:
    mov	x0, #0                          ; =0x0
LBB2_12:                                ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpAdrp	Lloh6, Lloh8
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function neon_memory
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
    .globl	_neon_memory
    .p2align	2
_neon_memory:                           ; @neon_memory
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
    mov	x23, x2
    mov	x19, x1
    mov	x21, x0
    cmp	x3, #8
    b.eq	LBB3_2
; %bb.1:                                ; %entry
    cmp	x3, #6
    b.ne	LBB3_17
LBB3_2:                                 ; %next.102
    mov	x0, #0                          ; =0x0
    ldr	x8, [x23, #8]
    ldrb	w25, [x8]
    sub	w9, w25, #100
    cmp	w9, #15
    b.hi	LBB3_18
; %bb.3:                                ; %next.102
    mov	w10, #40961                     ; =0xa001
    lsr	w9, w10, w9
    tbz	w9, #0, LBB3_18
; %bb.4:                                ; %next.120
    mov	x26, x3
    mov	x24, x4
    add	x0, x8, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB3_18
; %bb.5:                                ; %next.129
    ldr	x0, [x19]
    bl	_asmx_arm_fp_name
    cbz	x0, LBB3_18
; %bb.6:                                ; %next.136
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_17
; %bb.7:                                ; %next.144
    ldr	x8, [x23, #24]
    ldrb	w8, [x8]
    cmp	w8, #91
    b.ne	LBB3_17
; %bb.8:                                ; %next.152
    mov	x20, x0
    ldr	x0, [x23, #32]
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB3_18
; %bb.9:                                ; %next.162
    cmp	x26, #6
    b.ne	LBB3_11
; %bb.10:
    mov	x9, x26
Lloh10:
    adrp	x22, _neon_zero@PAGE
Lloh11:
    add	x22, x22, _neon_zero@PAGEOFF
    b	LBB3_13
LBB3_11:                                ; %next.165
    ldr	x8, [x23, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_17
; %bb.12:                               ; %next.173
    ldr	x8, [x23, #48]
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x22, x8, x9, ne
    mov	x27, x0
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_literal
    mov	x9, x26
    mov	x8, x0
    mov	x0, x27
    cbz	x8, LBB3_17
LBB3_13:                                ; %bb.close
    add	x8, x23, x9, lsl #3
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB3_17
; %bb.14:                               ; %next.200
    cmp	w25, #113
    b.ne	LBB3_19
; %bb.15:                               ; %bb.packed
    mov	x8, x21
    cbz	x24, LBB3_21
; %bb.16:                               ; %next.249
    mov	x21, x0
    mov	x0, x8
    mov	x1, x19
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_arm_vector_low
    mov	x8, x0
Lloh12:
    adrp	x2, _neon_store@PAGE
Lloh13:
    add	x2, x2, _neon_store@PAGEOFF
    mov	x6, x20
    b	LBB3_22
LBB3_17:
    mov	x0, #0                          ; =0x0
LBB3_18:                                ; %common.ret
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
LBB3_19:                                ; %next.202
Lloh14:
    adrp	x8, _neon_scalar_load_wide@PAGE
Lloh15:
    add	x8, x8, _neon_scalar_load_wide@PAGEOFF
Lloh16:
    adrp	x9, _neon_scalar_load_word@PAGE
Lloh17:
    add	x9, x9, _neon_scalar_load_word@PAGEOFF
    cmp	w25, #115
    csel	x8, x9, x8, eq
Lloh18:
    adrp	x9, _neon_scalar_store_wide@PAGE
Lloh19:
    add	x9, x9, _neon_scalar_store_wide@PAGEOFF
Lloh20:
    adrp	x10, _neon_scalar_store_word@PAGE
Lloh21:
    add	x10, x10, _neon_scalar_store_word@PAGEOFF
    csel	x9, x10, x9, eq
    cmp	x24, #0
    csel	x1, x8, x9, eq
    dup.2d	v0, x20
Lloh22:
    adrp	x8, lCPI3_0@PAGE
Lloh23:
    ldr	q1, [x8, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh24:
    adrp	x8, lCPI3_1@PAGE
Lloh25:
    ldr	q3, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh26:
    adrp	x8, lCPI3_2@PAGE
Lloh27:
    ldr	q5, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh28:
    adrp	x8, lCPI3_3@PAGE
Lloh29:
    ldr	q7, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x0
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19, #8]
    dup.2d	v0, x22
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
    mov	x0, x21
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cbnz	x24, LBB3_26
; %bb.20:                               ; %next.237
    mov	x1, x19
    mov	x2, x20
    mov	w3, #2                          ; =0x2
    b	LBB3_25
LBB3_21:
    mov	x6, x22
    mov	x22, x0
    mov	x21, x20
Lloh30:
    adrp	x2, _neon_load@PAGE
Lloh31:
    add	x2, x2, _neon_load@PAGEOFF
LBB3_22:                                ; %bb.exchange
Lloh32:
    adrp	x3, _neon_qword@PAGE
Lloh33:
    add	x3, x3, _neon_qword@PAGEOFF
    mov	x23, x8
    mov	x0, x8
    mov	x1, x19
    mov	x4, x21
    mov	x5, x22
    mov	x7, #0                          ; =0x0
    bl	_asmx_expand_native_vector
    mov	x8, x0
    cmp	x0, #0
    cset	w0, ne
    cbnz	x24, LBB3_18
; %bb.23:                               ; %bb.exchange
    cbz	x8, LBB3_18
; %bb.24:                               ; %next.296
    mov	x0, x23
    bl	_strlen
    add	x0, x23, x0
    mov	x1, x19
    mov	x2, x20
    mov	w3, #1                          ; =0x1
LBB3_25:
    bl	_asmx_arm_vector_low
LBB3_26:
    mov	w0, #1                          ; =0x1
    b	LBB3_18
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_arm_packed          ; -- Begin function asmx_lower_arm_packed
    .p2align	2
_asmx_lower_arm_packed:                 ; @asmx_lower_arm_packed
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
    cmp	x3, #4
    b.hs	LBB4_3
LBB4_1:
    mov	x0, #0                          ; =0x0
LBB4_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB4_3:                                 ; %next.320
    mov	x20, x3
    mov	x21, x0
    mov	x19, x1
    mov	x22, x2
    ldr	x23, [x2]
Lloh34:
    adrp	x1, _neon_ldr@PAGE
Lloh35:
    add	x1, x1, _neon_ldr@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_5
; %bb.4:                                ; %bb.load
    mov	x0, x21
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    mov	x4, #0                          ; =0x0
    b	LBB4_7
LBB4_5:                                 ; %next.330
Lloh36:
    adrp	x1, _neon_str@PAGE
Lloh37:
    add	x1, x1, _neon_str@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB4_8
; %bb.6:                                ; %bb.store
    mov	x0, x21
    mov	x1, x19
    mov	x2, x22
    mov	x3, x20
    mov	w4, #1                          ; =0x1
LBB4_7:                                 ; %bb.load
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_neon_memory
LBB4_8:                                 ; %next.6.i.preheader
Lloh38:
    adrp	x24, _neon_codes@PAGE
Lloh39:
    add	x24, x24, _neon_codes@PAGEOFF
LBB4_9:                                 ; %next.6.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB4_11
; %bb.10:                               ; %next.13.i
                                        ;   in Loop: Header=BB4_9 Depth=1
    ldrb	w8, [x24, #10]!
    cbnz	w8, LBB4_9
    b	LBB4_1
LBB4_11:                                ; %neon_find.exit
    cbz	x24, LBB4_1
; %bb.12:                               ; %next.347
    ldrb	w26, [x24, #9]
    ands	x25, x26, #0x6
    mov	w9, #4                          ; =0x4
    mov	w10, #6                         ; =0x6
    csel	x9, x10, x9, eq
    cmp	x20, x9
    b.ne	LBB4_1
; %bb.13:                               ; %next.369
    mov	x8, x22
    ldr	x9, [x22, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB4_1
; %bb.14:                               ; %next.377
    ldrb	w23, [x24, #8]
    ldr	x0, [x8, #8]
    mov	x1, x19
    bl	_neon_arranged_register
    cbz	x0, LBB4_2
; %bb.15:                               ; %next.386
    mov	x20, x0
    mov	x1, x19
    ldr	x27, [x19, #64]
    ldr	x0, [x22, #24]
    bl	_neon_arranged_register
    cbz	x0, LBB4_2
; %bb.16:                               ; %next.397
    ldr	x8, [x19, #64]
    cmp	x8, x27
    b.ne	LBB4_1
; %bb.17:                               ; %next.404
    mov	x2, x19
    cbz	x25, LBB4_22
; %bb.18:
    mov	x22, x0
LBB4_19:                                ; %bb.evaluate
    cmp	w23, #5
    mov	x8, x21
    b.ne	LBB4_26
; %bb.20:                               ; %bb.evaluate
    cmp	x0, x22
    b.ne	LBB4_26
; %bb.21:                               ; %bb.zero
Lloh40:
    adrp	x1, _neon_clear_both@PAGE
Lloh41:
    add	x1, x1, _neon_clear_both@PAGEOFF
    mov	x0, x8
    mov	x3, x20
    bl	_asmx_render
    b	LBB4_30
LBB4_22:                                ; %next.407
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB4_1
; %bb.23:                               ; %next.415
    mov	x24, x0
    ldr	x0, [x22, #40]
    mov	x1, x2
    bl	_neon_arranged_register
    cbz	x0, LBB4_2
; %bb.24:                               ; %next.424
    ldr	x8, [x19, #64]
    cmp	x8, x27
    b.ne	LBB4_1
; %bb.25:
    mov	x22, x0
    mov	x2, x19
    mov	x0, x24
    b	LBB4_19
LBB4_26:                                ; %next.441
Lloh42:
    adrp	x9, _neon_portable@PAGE
Lloh43:
    add	x9, x9, _neon_portable@PAGEOFF
    add	x9, x9, x23, lsl #3
    str	x9, [sp, #8]                    ; 8-byte Spill
    tst	x26, #0x1
    mov	w9, #12                         ; =0xc
    mov	w10, #4                         ; =0x4
    csel	x28, x10, x9, eq
    tst	x26, #0x8
    csel	x23, x0, x22, eq
    csel	x24, x22, x0, eq
    mov	x21, x0
    mov	x0, x8
    mov	x1, x2
    mov	x2, x23
    mov	x3, #0                          ; =0x0
    bl	_asmx_arm_vector_low
    mov	x25, x0
    cmp	x21, x22
    b.eq	LBB4_28
; %bb.27:                               ; %next.470
    mov	x0, x25
    mov	x1, x19
    mov	x2, x24
    mov	x3, #0                          ; =0x0
    bl	_asmx_arm_vector_low
    mov	x25, x0
LBB4_28:                                ; %bb.expand
    add	x3, x27, x28
    and	x7, x26, #0x2
    mov	x0, x25
    mov	x1, x19
    ldr	x2, [sp, #8]                    ; 8-byte Reload
    mov	x4, x20
    mov	x5, x23
    mov	x6, x24
    bl	_asmx_expand_native_vector
    cbz	x0, LBB4_2
; %bb.29:                               ; %next.497
    mov	x0, x25
    bl	_strlen
    add	x0, x25, x0
    mov	x1, x19
    mov	x2, x20
    mov	w3, #1                          ; =0x1
    bl	_asmx_arm_vector_low
LBB4_30:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB4_2
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_neon_codes                     ; @neon_codes
_neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"

    .globl	_neon_portable                  ; @neon_portable
_neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"

    .globl	_neon_layouts                   ; @neon_layouts
_neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"

    .globl	_neon_ldr                       ; @neon_ldr
_neon_ldr:
    .asciz	"ldr"

    .globl	_neon_str                       ; @neon_str
_neon_str:
    .asciz	"str"

    .globl	_neon_load                      ; @neon_load
_neon_load:
    .asciz	"vload"

    .globl	_neon_store                     ; @neon_store
_neon_store:
    .asciz	"vstore"

    .globl	_neon_qword                     ; @neon_qword
_neon_qword:
    .asciz	"i64x2"

    .globl	_neon_zero                      ; @neon_zero
_neon_zero:
    .asciz	"0"

    .globl	_neon_scalar_load_word          ; @neon_scalar_load_word
_neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"

    .globl	_neon_scalar_load_wide          ; @neon_scalar_load_wide
_neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"

    .globl	_neon_scalar_store_word         ; @neon_scalar_store_word
_neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"

    .globl	_neon_scalar_store_wide         ; @neon_scalar_store_wide
_neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"

    .globl	_neon_clear_both                ; @neon_clear_both
_neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"

.subsections_via_symbols
