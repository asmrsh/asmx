    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_o32_register                   ; -- Begin function o32_register
    .p2align	2
_o32_register:                          ; @o32_register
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
    cmp	w8, #36
    b.ne	LBB0_6
; %bb.1:                                ; %next.7
    mov	x20, x1
    mov	x19, x0
Lloh0:
    adrp	x1, _o32_zero_name@PAGE
Lloh1:
    add	x1, x1, _o32_zero_name@PAGEOFF
    add	x0, x0, #1
    bl	_asmx_streq
    cbz	x0, LBB0_3
LBB0_2:
Lloh2:
    adrp	x0, _o32_zero_value@PAGE
Lloh3:
    add	x0, x0, _o32_zero_value@PAGEOFF
    b	LBB0_7
LBB0_3:                                 ; %next.17
    add	x0, x19, #1
    mov	x1, x20
    bl	_asmx_literal
    cbz	x0, LBB0_8
; %bb.4:                                ; %next.24
    ldr	x21, [x20]
    cbz	x21, LBB0_2
; %bb.5:                                ; %next.28
    sub	x8, x21, #2
    and	x9, x21, #0xfffffffffffffffe
    cmp	x9, #24
    ccmp	x8, #14, #0, ne
    b.lo	LBB0_12
LBB0_6:
    mov	x0, #0                          ; =0x0
LBB0_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB0_8:                                 ; %next.47.preheader
Lloh4:
    adrp	x20, _o32_aliases@PAGE+8
Lloh5:
    add	x20, x20, _o32_aliases@PAGEOFF+8
    mov	w21, #2                         ; =0x2
    b	LBB0_10
LBB0_9:                                 ; %bb.advance
                                        ;   in Loop: Header=BB0_10 Depth=1
    add	x21, x21, #1
    add	x20, x20, #4
    cmp	x21, #26
    b.eq	LBB0_6
LBB0_10:                                ; %next.47
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20]
    cbz	w8, LBB0_9
; %bb.11:                               ; %next.51
                                        ;   in Loop: Header=BB0_10 Depth=1
    add	x0, x19, #1
    mov	x1, x20
    bl	_asmx_streq
    cbz	x0, LBB0_9
LBB0_12:                                ; %bb.found
Lloh6:
    adrp	x8, _o32_names@PAGE
Lloh7:
    add	x8, x8, _o32_names@PAGEOFF
    add	x0, x8, x21, lsl #2
    b	LBB0_7
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_mips_o32_pointer_mask     ; -- Begin function asmx_mips_o32_pointer_mask
    .p2align	2
_asmx_mips_o32_pointer_mask:            ; @asmx_mips_o32_pointer_mask
; %bb.0:                                ; %entry
    cbz	x0, LBB1_4
; %bb.1:                                ; %next.77
    ldr	x9, [x0]
    cbz	x9, LBB1_4
; %bb.2:                                ; %next.84.lr.ph
    cmp	x9, #4
    b.hs	LBB1_5
; %bb.3:
    mov	x8, #0                          ; =0x0
    mov	x10, #0                         ; =0x0
    b	LBB1_8
LBB1_4:
    mov	x8, #0                          ; =0x0
    mov	x0, x8
    ret
LBB1_5:                                 ; %vector.ph
    mov	x11, #0                         ; =0x0
    mov	x8, #0                          ; =0x0
    mov	x12, #0                         ; =0x0
    mov	x13, #0                         ; =0x0
    mov	x14, #0                         ; =0x0
    and	x10, x9, #0xfffffffffffffffc
    mov	w15, #61                        ; =0x3d
LBB1_6:                                 ; %vector.body
                                        ; =>This Inner Loop Header: Depth=1
    add	w16, w11, #1
    add	w17, w11, #2
    add	w1, w11, #3
    add	x2, x0, x11
    ldrb	w3, [x2, #24]
    ldrb	w4, [x2, #25]
    ldrb	w5, [x2, #26]
    ldrb	w2, [x2, #27]
    cmp	w3, #3
    cset	w3, eq
    cmp	w4, #3
    cset	w4, eq
    cmp	w5, #3
    cset	w5, eq
    cmp	w2, #3
    cset	w2, eq
    and	x6, x11, #0x3c
    and	x16, x16, x15
    and	x17, x17, #0x3e
    lsl	x3, x3, x6
    lsl	x16, x4, x16
    lsl	x17, x5, x17
    lsl	x1, x2, x1
    orr	x8, x3, x8
    orr	x12, x16, x12
    orr	x13, x17, x13
    orr	x14, x1, x14
    add	x11, x11, #4
    cmp	x10, x11
    b.ne	LBB1_6
; %bb.7:                                ; %middle.block
    orr	x8, x12, x8
    orr	x11, x14, x13
    orr	x8, x11, x8
    cmp	x9, x10
    b.eq	LBB1_10
LBB1_8:                                 ; %next.84.preheader
    add	x11, x0, #24
LBB1_9:                                 ; %next.84
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w12, [x11, x10]
    cmp	w12, #3
    cset	w12, eq
    lsl	x12, x12, x10
    orr	x8, x12, x8
    add	x10, x10, #1
    cmp	x9, x10
    b.ne	LBB1_9
LBB1_10:                                ; %bb.done
    mov	x0, x8
    ret
                                        ; -- End function
    .globl	_o32_scalar_register            ; -- Begin function o32_scalar_register
    .p2align	2
_o32_scalar_register:                   ; @o32_scalar_register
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
    cmp	w8, #36
    b.ne	LBB2_13
; %bb.1:                                ; %next.7.i
    mov	x19, x2
    mov	x21, x1
    mov	x20, x0
Lloh8:
    adrp	x1, _o32_zero_name@PAGE
Lloh9:
    add	x1, x1, _o32_zero_name@PAGEOFF
    add	x0, x0, #1
    bl	_asmx_streq
    cbz	x0, LBB2_5
LBB2_2:
Lloh10:
    adrp	x0, _o32_zero_value@PAGE
Lloh11:
    add	x0, x0, _o32_zero_value@PAGEOFF
LBB2_3:                                 ; %next.111
    ldrb	w8, [x0, #1]
    sub	x8, x8, #52
    cmp	x8, #3
    b.hi	LBB2_14
; %bb.4:                                ; %next.119
    lsr	x8, x19, x8
    tbnz	w8, #0, LBB2_13
    b	LBB2_14
LBB2_5:                                 ; %next.17.i
    add	x0, x20, #1
    mov	x1, x21
    bl	_asmx_literal
    cbz	x0, LBB2_8
; %bb.6:                                ; %next.24.i
    ldr	x22, [x21]
    cbz	x22, LBB2_2
; %bb.7:                                ; %next.28.i
    sub	x8, x22, #2
    and	x9, x22, #0xfffffffffffffffe
    cmp	x9, #24
    ccmp	x8, #14, #0, ne
    b.lo	LBB2_12
    b	LBB2_13
LBB2_8:                                 ; %next.47.i.preheader
Lloh12:
    adrp	x21, _o32_aliases@PAGE+8
Lloh13:
    add	x21, x21, _o32_aliases@PAGEOFF+8
    mov	w22, #2                         ; =0x2
    b	LBB2_10
LBB2_9:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB2_10 Depth=1
    add	x22, x22, #1
    add	x21, x21, #4
    cmp	x22, #26
    b.eq	LBB2_13
LBB2_10:                                ; %next.47.i
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    cbz	w8, LBB2_9
; %bb.11:                               ; %next.51.i
                                        ;   in Loop: Header=BB2_10 Depth=1
    add	x0, x20, #1
    mov	x1, x21
    bl	_asmx_streq
    cbz	x0, LBB2_9
LBB2_12:                                ; %o32_register.exit
Lloh14:
    adrp	x8, _o32_names@PAGE
Lloh15:
    add	x8, x8, _o32_names@PAGEOFF
    adds	x0, x8, x22, lsl #2
    b.ne	LBB2_3
LBB2_13:                                ; %bb.invalid
    mov	x0, #0                          ; =0x0
LBB2_14:                                ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function o32_memory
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
    .globl	_o32_memory
    .p2align	6
_o32_memory:                            ; @o32_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    and	x8, x3, #0xfffffffffffffffe
    cmp	x8, #6
    b.ne	LBB3_10
; %bb.1:                                ; %next.144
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
    mov	x20, x2
    mov	x19, x1
    mov	x22, x3
    mov	x27, x5
    mov	x28, x0
    ldr	x0, [x2]
Lloh16:
    adrp	x1, _o32_memory_codes@PAGE
Lloh17:
    add	x1, x1, _o32_memory_codes@PAGEOFF
    mov	w2, #6                          ; =0x6
    bl	_asmx_x86_find
    cbz	x0, LBB3_22
; %bb.2:                                ; %next.155
    ldrb	w25, [x0, #4]
    ldrb	w26, [x0, #5]
    mov	x23, x20
    ldr	x0, [x23, #8]!
    mov	x1, x19
    mov	x2, x21
    bl	_o32_scalar_register
    cbz	x0, LBB3_22
; %bb.3:                                ; %next.176
    ldrb	w8, [x0]
    and	x9, x26, #0x2
    cmp	w8, #48
    ccmp	x9, #0, #0, eq
    b.eq	LBB3_21
; %bb.4:                                ; %next.187
    mov	x8, x20
    ldr	x9, [x8, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB3_21
; %bb.5:                                ; %next.195
    mov	w9, #32                         ; =0x20
    mov	w10, #24                        ; =0x18
    cmp	x22, #6
    csel	x9, x10, x9, eq
    ldr	x10, [x9, x20]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	LBB3_21
; %bb.6:                                ; %next.206
    ldr	x8, [x8, x9]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB3_21
; %bb.7:                                ; %next.217
    mov	x24, x0
    ldr	x0, [x23, x9]
    mov	x1, x19
    bl	_o32_register
    cbz	x0, LBB3_22
; %bb.8:                                ; %next.229
    mov	x23, x0
    cmp	x22, #6
    b.ne	LBB3_11
; %bb.9:
Lloh18:
    adrp	x22, _o32_zero_value@PAGE
Lloh19:
    add	x22, x22, _o32_zero_value@PAGEOFF
    mov	x0, x28
    b	LBB3_12
LBB3_10:
    mov	x0, #0                          ; =0x0
    ret
LBB3_11:                                ; %next.232
    ldr	x22, [x20, #24]
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_literal
    mov	x8, x0
    mov	x0, x28
    cbz	x8, LBB3_21
LBB3_12:                                ; %bb.endian
    lsr	x8, x26, #1
    and	x9, x27, #0x1
    cmp	w25, #0
    csel	x27, xzr, x9, eq
    cmp	w25, #1
    mov	w9, #32                         ; =0x20
    mov	w10, #16                        ; =0x10
    csel	x21, x10, x9, eq
    tst	x8, x27
    b.eq	LBB3_14
; %bb.13:                               ; %next.255
    mov	x1, x19
    mov	x2, x24
    mov	x3, x21
    bl	_asmx_native_byte_swap
Lloh20:
    adrp	x24, _o32_memory_bytes@PAGE
Lloh21:
    add	x24, x24, _o32_memory_bytes@PAGEOFF
LBB3_14:                                ; %bb.access
Lloh22:
    adrp	x8, _o32_memory_widths@PAGE
Lloh23:
    add	x8, x8, _o32_memory_widths@PAGEOFF
    add	x9, x25, x25, lsl #1
Lloh24:
    adrp	x10, _o32_memory_store@PAGE
Lloh25:
    add	x10, x10, _o32_memory_store@PAGEOFF
Lloh26:
    adrp	x11, _o32_memory_load@PAGE
Lloh27:
    add	x11, x11, _o32_memory_load@PAGEOFF
    tst	x26, #0x2
    csel	x1, x11, x10, eq
    mov	x20, x24
    dup.2d	v0, x24
Lloh28:
    adrp	x10, lCPI3_0@PAGE
Lloh29:
    ldr	q1, [x10, lCPI3_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh30:
    adrp	x10, lCPI3_1@PAGE
Lloh31:
    ldr	q3, [x10, lCPI3_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh32:
    adrp	x10, lCPI3_2@PAGE
Lloh33:
    ldr	q5, [x10, lCPI3_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh34:
    adrp	x10, lCPI3_3@PAGE
Lloh35:
    ldr	q7, [x10, lCPI3_3@PAGEOFF]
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
    add	x3, x9, x8
    mov	x2, x19
    bl	_asmx_render
    tbnz	w26, #1, LBB3_20
; %bb.15:                               ; %next.297
    cbz	x27, LBB3_17
; %bb.16:                               ; %next.299
    mov	x1, x19
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_native_byte_swap
Lloh36:
    adrp	x1, _o32_swapped_value@PAGE
Lloh37:
    add	x1, x1, _o32_swapped_value@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB3_17:                                ; %bb.signed_load
    tbz	w26, #0, LBB3_20
; %bb.18:                               ; %next.320
    mov	w8, #24                         ; =0x18
    mov	w9, #16                         ; =0x10
    .p2align	6, , 4
; %bb.19:                               ; %next.320
    cmp	w25, #1
    csel	w8, w9, w8, eq
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w8
    str	d0, [x19]
Lloh38:
    adrp	x1, _o32_sign_load@PAGE
Lloh39:
    add	x1, x1, _o32_sign_load@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB3_20:
    mov	w0, #1                          ; =0x1
    b	LBB3_22
LBB3_21:
    mov	x0, #0                          ; =0x0
LBB3_22:
    ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_mips_o32_reorder          ; -- Begin function asmx_mips_o32_reorder
    .p2align	2
_asmx_mips_o32_reorder:                 ; @asmx_mips_o32_reorder
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x2
    cmp	x1, #2
    b.ne	LBB4_8
; %bb.1:                                ; %next.344
    mov	x20, x0
    ldr	x0, [x0]
Lloh40:
    adrp	x1, _o32_set@PAGE
Lloh41:
    add	x1, x1, _o32_set@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_8
; %bb.2:                                ; %next.354
    ldr	x20, [x20, #8]
Lloh42:
    adrp	x1, _o32_noreorder@PAGE
Lloh43:
    add	x1, x1, _o32_noreorder@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB4_4
; %bb.3:
    mov	w19, #1                         ; =0x1
    b	LBB4_8
LBB4_4:                                 ; %next.364
Lloh44:
    adrp	x1, _o32_reorder@PAGE
Lloh45:
    add	x1, x1, _o32_reorder@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB4_7
; %bb.5:                                ; %next.372
Lloh46:
    adrp	x1, _o32_push@PAGE
Lloh47:
    add	x1, x1, _o32_push@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB4_7
; %bb.6:                                ; %next.380
Lloh48:
    adrp	x1, _o32_pop@PAGE
Lloh49:
    add	x1, x1, _o32_pop@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB4_8
LBB4_7:                                 ; %bb.unknown_order
    mov	x19, #0                         ; =0x0
LBB4_8:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh48, Lloh49
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function o32_trap
lCPI5_0:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI5_1:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI5_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI5_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_o32_trap
    .p2align	2
_o32_trap:                              ; @o32_trap
    .cfi_startproc
; %bb.0:                                ; %entry
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	LBB5_12
; %bb.1:                                ; %next.406
    sub	sp, sp, #128
    stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
    .cfi_def_cfa_offset 128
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
    mov	x21, x4
    mov	x22, x3
    mov	x23, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x0, [x2]
Lloh50:
    adrp	x1, _o32_traps@PAGE
Lloh51:
    add	x1, x1, _o32_traps@PAGEOFF
    mov	w2, #17                         ; =0x11
    bl	_asmx_x86_find
    cbz	x0, LBB5_11
; %bb.2:                                ; %next.417
    ldrb	w25, [x0, #16]
    cmp	x22, #6
    b.ne	LBB5_6
; %bb.3:                                ; %next.425
    tbnz	w25, #1, LBB5_10
; %bb.4:                                ; %next.427
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_10
; %bb.5:                                ; %next.435
    ldr	x8, [x23, #40]
    mov	x22, x0
    mov	x0, x8
    mov	x1, x19
    bl	_asmx_literal
    mov	x8, x0
    mov	x0, x22
    cbz	x8, LBB5_10
LBB5_6:                                 ; %bb.operands
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_10
; %bb.7:                                ; %next.452
    mov	x24, x0
    ldr	x0, [x23, #8]
    mov	x1, x19
    mov	x2, x21
    bl	_o32_scalar_register
    cbz	x0, LBB5_11
; %bb.8:                                ; %next.463
    mov	x22, x0
    ldr	x0, [x23, #24]
    mov	x1, x19
    tbnz	w25, #1, LBB5_13
; %bb.9:                                ; %next.467
    mov	x2, x21
    bl	_o32_scalar_register
    mov	x8, x0
    mov	x0, x20
    cbnz	x8, LBB5_15
LBB5_10:
    mov	x0, #0                          ; =0x0
LBB5_11:
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    add	sp, sp, #128
    ret
LBB5_12:
    mov	x0, #0                          ; =0x0
    ret
LBB5_13:                                ; %bb.constant
    bl	_asmx_literal
    cbz	x0, LBB5_11
; %bb.14:                               ; %next.483
    ldr	x8, [x19]
    sxth	x9, w8
    dup.2d	v0, x9
    dup.2d	v1, x8
Lloh52:
    adrp	x8, lCPI5_0@PAGE
Lloh53:
    ldr	q2, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v1, v2
Lloh54:
    adrp	x8, lCPI5_1@PAGE
Lloh55:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh56:
    adrp	x8, lCPI5_2@PAGE
Lloh57:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh58:
    adrp	x8, lCPI5_3@PAGE
Lloh59:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v1, v2
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
Lloh60:
    adrp	x1, _o32_narrow_immediate@PAGE
Lloh61:
    add	x1, x1, _o32_narrow_immediate@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh62:
    adrp	x8, _o32_immediate@PAGE
Lloh63:
    add	x8, x8, _o32_immediate@PAGEOFF
LBB5_15:                                ; %bb.operands_ready
    dup.2d	v0, x22
Lloh64:
    adrp	x9, lCPI5_1@PAGE
Lloh65:
    ldr	q5, [x9, lCPI5_1@PAGEOFF]
    ushl.2d	v1, v0, v5
Lloh66:
    adrp	x9, lCPI5_0@PAGE
Lloh67:
    ldr	q2, [x9, lCPI5_0@PAGEOFF]
    ushl.2d	v3, v0, v2
Lloh68:
    adrp	x9, lCPI5_2@PAGE
Lloh69:
    ldr	q6, [x9, lCPI5_2@PAGEOFF]
    ushl.2d	v4, v0, v6
Lloh70:
    adrp	x9, lCPI5_3@PAGE
Lloh71:
    ldr	q7, [x9, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    dup.2d	v1, x8
    ushl.2d	v3, v1, v5
    ushl.2d	v2, v1, v2
    ushl.2d	v4, v1, v6
    ushl.2d	v1, v1, v7
    uzp1.4s	v1, v1, v4
    uzp1.4s	v2, v2, v3
    uzp1.8h	v1, v2, v1
    xtn.8b	v1, v1
    stp	d0, d1, [x19, #16]
    tbz	w25, #0, LBB5_17
; %bb.16:                               ; %next.510
Lloh72:
    adrp	x1, _o32_sign_left@PAGE
Lloh73:
    add	x1, x1, _o32_sign_left@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    stp	q6, q5, [sp, #16]               ; 32-byte Folded Spill
    str	q7, [sp]                        ; 16-byte Spill
    bl	_asmx_render
Lloh74:
    adrp	x1, _o32_sign_right@PAGE
Lloh75:
    add	x1, x1, _o32_sign_right@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    ldp	q7, q6, [sp]                    ; 32-byte Folded Reload
    ldr	q5, [sp, #32]                   ; 16-byte Reload
Lloh76:
    adrp	x8, _o32_left@PAGE
Lloh77:
    add	x8, x8, _o32_left@PAGEOFF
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
Lloh78:
    adrp	x8, _o32_right@PAGE
Lloh79:
    add	x8, x8, _o32_right@PAGEOFF
    dup.2d	v1, x8
    ushl.2d	v2, v1, v7
    ushl.2d	v1, v1, v6
    xtn.2s	v1, v1
    xtn.2s	v2, v2
    mov.s	w9, v2[1]
    mov.b	v2[1], w9
    mov.b	v2[2], v1[0]
    mov.s	w9, v1[1]
    fmov	d1, x8
    mov.b	v2[3], w9
    zip1.2s	v1, v1, v2
    stp	d0, d1, [x19, #16]
LBB5_17:                                ; %bb.condition
    add	x8, x24, #8
    dup.2d	v0, x8
    ushl.2d	v1, v0, v5
    ushl.2d	v2, v0, v7
    ushl.2d	v0, v0, v6
    uzp1.4s	v0, v2, v0
    lsr	w9, w8, #8
    fmov	s2, w8
    mov.s	v2[1], w9
    xtn2.4s	v2, v1
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19]
Lloh80:
    adrp	x1, _o32_conditional_trap@PAGE
Lloh81:
    add	x1, x1, _o32_conditional_trap@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB5_11
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpAdrp	Lloh56, Lloh58
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh80, Lloh81
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function o32_branches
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
    .globl	_o32_branches
    .p2align	2
_o32_branches:                          ; @o32_branches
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
    mov	x19, x4
    mov	x23, x2
    mov	x20, x1
    mov	x21, x0
    ldr	x26, [x2]
    cmp	x3, #2
    b.ne	LBB6_4
; %bb.1:                                ; %bb.unconditional
Lloh82:
    adrp	x1, _o32_jump@PAGE
Lloh83:
    add	x1, x1, _o32_jump@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB6_21
; %bb.2:                                ; %next.676
    ldr	x0, [x23, #8]
    strb	wzr, [x21]
Lloh84:
    adrp	x21, _o32_branch_jump@PAGE
Lloh85:
    add	x21, x21, _o32_branch_jump@PAGEOFF
    bl	_asmx_native_label
    cbz	x0, LBB6_21
LBB6_3:                                 ; %next.686
    mov	x3, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x20
    bl	_asmx_render
    mov	w0, #3                          ; =0x3
    b	LBB6_21
LBB6_4:                                 ; %next.564
    mov	x24, x5
    mov	x25, x3
Lloh86:
    adrp	x1, _o32_ne@PAGE
Lloh87:
    add	x1, x1, _o32_ne@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    mov	x22, x0
    cbnz	x0, LBB6_6
; %bb.5:                                ; %next.572
Lloh88:
    adrp	x1, _o32_eq@PAGE
Lloh89:
    add	x1, x1, _o32_eq@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB6_10
LBB6_6:                                 ; %bb.two_registers
    cmp	x25, #6
    b.ne	LBB6_20
; %bb.7:                                ; %next.607
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_20
; %bb.8:                                ; %next.615
    ldr	x0, [x23, #24]
    mov	x1, x20
    mov	x2, x24
    bl	_o32_scalar_register
    cbz	x0, LBB6_21
; %bb.9:
    mov	x25, x0
    mov	w8, #40                         ; =0x28
    b	LBB6_17
LBB6_10:                                ; %next.580
Lloh90:
    adrp	x1, _o32_nez@PAGE
Lloh91:
    add	x1, x1, _o32_nez@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB6_13
; %bb.11:                               ; %bb.one_register
    cmp	x25, #4
    b.ne	LBB6_20
; %bb.12:
Lloh92:
    adrp	x25, _o32_zero_value@PAGE
Lloh93:
    add	x25, x25, _o32_zero_value@PAGEOFF
    mov	w22, #1                         ; =0x1
    b	LBB6_16
LBB6_13:                                ; %next.588
    mov	x22, x0
Lloh94:
    adrp	x1, _o32_eqz@PAGE
Lloh95:
    add	x1, x1, _o32_eqz@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    mov	x8, x0
    mov	x0, #0                          ; =0x0
    cmp	x25, #4
    b.ne	LBB6_21
; %bb.14:                               ; %next.588
    cbz	x8, LBB6_21
; %bb.15:
Lloh96:
    adrp	x25, _o32_zero_value@PAGE
Lloh97:
    add	x25, x25, _o32_zero_value@PAGEOFF
LBB6_16:                                ; %bb.left_operand
    mov	w8, #24                         ; =0x18
LBB6_17:                                ; %bb.left_operand
    ldr	x9, [x23, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB6_20
; %bb.18:                               ; %next.636
    ldr	x26, [x23, x8]
    ldr	x0, [x23, #8]
    mov	x1, x20
    mov	x2, x24
    bl	_o32_scalar_register
    cbz	x0, LBB6_21
; %bb.19:                               ; %next.647
    dup.2d	v0, x0
Lloh98:
    adrp	x8, lCPI6_0@PAGE
Lloh99:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh100:
    adrp	x8, lCPI6_1@PAGE
Lloh101:
    ldr	q3, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh102:
    adrp	x8, lCPI6_2@PAGE
Lloh103:
    ldr	q5, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh104:
    adrp	x8, lCPI6_3@PAGE
Lloh105:
    ldr	q7, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x25
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x20]
Lloh106:
    adrp	x8, _o32_branch_ne@PAGE
Lloh107:
    add	x8, x8, _o32_branch_ne@PAGEOFF
Lloh108:
    adrp	x9, _o32_branch_eq@PAGE
Lloh109:
    add	x9, x9, _o32_branch_eq@PAGEOFF
    cmp	x22, #0
    csel	x1, x9, x8, eq
    mov	x0, x21
    mov	x2, x20
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh110:
    adrp	x21, _o32_branch_conditional@PAGE
Lloh111:
    add	x21, x21, _o32_branch_conditional@PAGEOFF
    mov	x0, x26
    bl	_asmx_native_label
    cbnz	x0, LBB6_3
    b	LBB6_21
LBB6_20:
    mov	x0, #0                          ; =0x0
LBB6_21:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdrp	Lloh104, Lloh106
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdrp	Lloh100, Lloh102
    .loh AdrpLdr	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_mips_o32
lCPI7_0:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI7_1:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI7_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI7_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_lower_mips_o32
    .p2align	2
_asmx_lower_mips_o32:                   ; @asmx_lower_mips_o32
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
    mov	x23, x6
    mov	x21, x4
    mov	x22, x3
    mov	x24, x2
    mov	x19, x1
    mov	x20, x0
    cmp	x3, #2
    b.eq	LBB7_16
; %bb.1:                                ; %next.709
    mov	x25, x5
    orr	x8, x22, #0x2
    cmp	x8, #6
    b.ne	LBB7_13
; %bb.2:                                ; %next.718
    ldr	x0, [x24]
Lloh112:
    adrp	x1, _o32_operations@PAGE
Lloh113:
    add	x1, x1, _o32_operations@PAGEOFF
    mov	w2, #17                         ; =0x11
    mov	x26, x7
    bl	_asmx_x86_find
    mov	x7, x26
    cbz	x0, LBB7_13
; %bb.3:                                ; %next.729
    cmp	x22, #6
    cset	w8, eq
    ldrb	w9, [x0, #16]
    and	x25, x9, #0xff
    sub	x21, x25, #4
    sub	w9, w9, #1
    and	w9, w9, #0xff
    cmp	w9, #10
    ccmp	x21, #5, #0, lo
    cset	w9, hi
    cmp	w8, w9
    b.eq	LBB7_17
; %bb.4:                                ; %next.752
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_17
; %bb.5:                                ; %next.760
    mov	x27, x0
    ldr	x0, [x24, #8]
    mov	x1, x19
    mov	x2, x23
    bl	_o32_scalar_register
    cbz	x0, LBB7_18
; %bb.6:                                ; %next.771
    ldrb	w26, [x0]
    cmp	w25, #10
    b.hi	LBB7_8
; %bb.7:                                ; %next.771
    cmp	w26, #48
    b.eq	LBB7_17
LBB7_8:                                 ; %next.782
    str	x0, [sp, #8]                    ; 8-byte Spill
    ldr	x22, [x24, #24]
    and	x28, x25, #0xfe
    cmp	x28, #2
    b.ne	LBB7_21
; %bb.9:                                ; %bb.move_immediate
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB7_18
; %bb.10:                               ; %next.918
    cmp	w25, #3
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b.ne	LBB7_27
; %bb.11:
Lloh114:
    adrp	x24, _o32_sixteen@PAGE
Lloh115:
    add	x24, x24, _o32_sixteen@PAGEOFF
LBB7_12:                                ; %bb.binary_result
    mov	x9, x27
    b	LBB7_25
LBB7_13:                                ; %bb.memory
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x23
    mov	x5, x7
    bl	_o32_memory
    cbnz	x0, LBB7_15
; %bb.14:                               ; %next.1019
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x23
    bl	_o32_trap
    mov	x5, x25
    cbz	x0, LBB7_16
LBB7_15:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB7_18
LBB7_16:                                ; %bb.branch
    cbz	x5, LBB7_19
LBB7_17:
    mov	x0, #0                          ; =0x0
LBB7_18:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB7_19:                                ; %next.1034
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x21
    mov	x5, x23
    bl	_o32_branches
    cmp	x0, #0
    ccmp	x22, #2, #0, eq
    b.ne	LBB7_18
; %bb.20:                               ; %next.1053
    mov	x0, x21
    mov	x1, x19
    mov	x2, x24
    mov	w3, #2                          ; =0x2
    mov	w4, #14                         ; =0xe
    bl	_asmx_lower_other
    mov	w8, #4                          ; =0x4
    cmp	x0, #0
    csel	x0, xzr, x8, eq
    b	LBB7_18
LBB7_21:                                ; %next.791
    mov	x0, x22
    mov	x1, x19
    mov	x2, x23
    bl	_o32_scalar_register
    cbz	x0, LBB7_18
; %bb.22:                               ; %next.800
    mov	x22, x0
    cmp	w25, #1
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b.eq	LBB7_27
; %bb.23:                               ; %next.800
    cmp	w25, #10
    b.ne	LBB7_33
; %bb.24:
    mov	x9, x27
    mov	x24, x22
Lloh116:
    adrp	x22, _o32_zero_value@PAGE
Lloh117:
    add	x22, x22, _o32_zero_value@PAGEOFF
LBB7_25:                                ; %bb.binary_result
    dup.2d	v4, x24
Lloh118:
    adrp	x10, lCPI7_1@PAGE
Lloh119:
    ldr	q0, [x10, lCPI7_1@PAGEOFF]
    ushl.2d	v5, v4, v0
Lloh120:
    adrp	x10, lCPI7_0@PAGE
Lloh121:
    ldr	q1, [x10, lCPI7_0@PAGEOFF]
    ushl.2d	v6, v4, v1
Lloh122:
    adrp	x10, lCPI7_2@PAGE
Lloh123:
    ldr	q2, [x10, lCPI7_2@PAGEOFF]
    ushl.2d	v7, v4, v2
Lloh124:
    adrp	x10, lCPI7_3@PAGE
Lloh125:
    ldr	q3, [x10, lCPI7_3@PAGEOFF]
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    str	d4, [x19, #24]
    cmp	w25, #10
    b.hi	LBB7_30
; %bb.26:
Lloh126:
    adrp	x1, _o32_binary@PAGE
Lloh127:
    add	x1, x1, _o32_binary@PAGEOFF
    b	LBB7_28
LBB7_27:
Lloh128:
    adrp	x1, _o32_move@PAGE
Lloh129:
    add	x1, x1, _o32_move@PAGEOFF
    mov	x9, x27
LBB7_28:                                ; %bb.render
    add	x9, x9, #8
    dup.2d	v0, x9
Lloh130:
    adrp	x9, lCPI7_1@PAGE
Lloh131:
    ldr	q1, [x9, lCPI7_1@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh132:
    adrp	x9, lCPI7_0@PAGE
Lloh133:
    ldr	q3, [x9, lCPI7_0@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh134:
    adrp	x9, lCPI7_2@PAGE
Lloh135:
    ldr	q5, [x9, lCPI7_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh136:
    adrp	x9, lCPI7_3@PAGE
Lloh137:
    ldr	q7, [x9, lCPI7_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x8
    ushl.2d	v4, v2, v5
    ushl.2d	v6, v2, v7
    uzp1.4s	v4, v6, v4
    ushl.2d	v6, v2, v1
    ushl.2d	v2, v2, v3
    uzp1.4s	v2, v2, v6
    uzp1.8h	v2, v2, v4
    xtn.8b	v2, v2
    stp	d0, d2, [x19]
    dup.2d	v0, x22
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w25, #9
    b.ne	LBB7_15
; %bb.29:                               ; %next.954
Lloh138:
    adrp	x1, _o32_complement@PAGE
Lloh139:
    add	x1, x1, _o32_complement@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    b	LBB7_32
LBB7_30:                                ; %bb.overflow
    dup.2d	v4, x22
    ushl.2d	v0, v4, v0
    ushl.2d	v1, v4, v1
    ushl.2d	v2, v4, v2
    ushl.2d	v3, v4, v3
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x19, #16]
Lloh140:
    adrp	x8, _o32_add_overflow@PAGE
Lloh141:
    add	x8, x8, _o32_add_overflow@PAGEOFF
Lloh142:
    adrp	x9, _o32_sub_overflow@PAGE
Lloh143:
    add	x9, x9, _o32_sub_overflow@PAGEOFF
    cmp	w25, #13
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh144:
    adrp	x1, _o32_trap_overflow@PAGE
Lloh145:
    add	x1, x1, _o32_trap_overflow@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w26, #48
    b.eq	LBB7_15
; %bb.31:                               ; %next.993
Lloh146:
    adrp	x1, _o32_overflow_result@PAGE
Lloh147:
    add	x1, x1, _o32_overflow_result@PAGEOFF
    mov	x2, x19
    ldr	x3, [sp, #8]                    ; 8-byte Reload
LBB7_32:                                ; %common.ret
    bl	_asmx_render
    b	LBB7_15
LBB7_33:                                ; %next.808
    ldr	x8, [x24, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_17
; %bb.34:                               ; %next.816
    ldr	x24, [x24, #40]
    cmp	x21, #2
    b.lo	LBB7_37
; %bb.35:                               ; %switch.early.test
    cmp	w25, #12
    b.hi	LBB7_40
; %bb.36:                               ; %switch.early.test
    mov	w8, #4480                       ; =0x1180
    lsr	w8, w8, w25
    tbz	w8, #0, LBB7_40
LBB7_37:                                ; %bb.immediate_rhs
    mov	x0, x24
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB7_18
; %bb.38:                               ; %next.855
    cmp	w25, #4
    b.eq	LBB7_43
; %bb.39:                               ; %next.861
    ldr	x8, [x19]
    sxth	x9, w8
    dup.2d	v0, x9
    dup.2d	v1, x8
Lloh148:
    adrp	x8, lCPI7_0@PAGE
Lloh149:
    ldr	q2, [x8, lCPI7_0@PAGEOFF]
    ushl.2d	v1, v1, v2
Lloh150:
    adrp	x8, lCPI7_1@PAGE
Lloh151:
    ldr	q2, [x8, lCPI7_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh152:
    adrp	x8, lCPI7_2@PAGE
Lloh153:
    ldr	q3, [x8, lCPI7_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh154:
    adrp	x8, lCPI7_3@PAGE
Lloh155:
    ldr	q4, [x8, lCPI7_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v1, v2
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
Lloh156:
    adrp	x1, _o32_narrow_immediate@PAGE
Lloh157:
    add	x1, x1, _o32_narrow_immediate@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x20, x0
Lloh158:
    adrp	x24, _o32_immediate@PAGE
Lloh159:
    add	x24, x24, _o32_immediate@PAGEOFF
    b	LBB7_41
LBB7_40:                                ; %next.839
    mov	x0, x24
    mov	x1, x19
    mov	x2, x23
    bl	_o32_scalar_register
    mov	x24, x0
    cbz	x0, LBB7_18
LBB7_41:                                ; %bb.signed_inputs
    cmp	x28, #6
    b.ne	LBB7_43
; %bb.42:                               ; %next.885
    dup.2d	v0, x22
Lloh160:
    adrp	x8, lCPI7_1@PAGE
Lloh161:
    ldr	q1, [x8, lCPI7_1@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh162:
    adrp	x8, lCPI7_0@PAGE
Lloh163:
    ldr	q3, [x8, lCPI7_0@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh164:
    adrp	x8, lCPI7_2@PAGE
Lloh165:
    ldr	q5, [x8, lCPI7_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh166:
    adrp	x8, lCPI7_3@PAGE
Lloh167:
    ldr	q7, [x8, lCPI7_3@PAGEOFF]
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
    stp	d0, d1, [x19, #16]
Lloh168:
    adrp	x1, _o32_sign_left@PAGE
Lloh169:
    add	x1, x1, _o32_sign_left@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh170:
    adrp	x1, _o32_sign_right@PAGE
Lloh171:
    add	x1, x1, _o32_sign_right@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	x20, x0
Lloh172:
    adrp	x22, _o32_left@PAGE
Lloh173:
    add	x22, x22, _o32_left@PAGEOFF
Lloh174:
    adrp	x24, _o32_right@PAGE
Lloh175:
    add	x24, x24, _o32_right@PAGEOFF
LBB7_43:
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    b	LBB7_12
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpLdr	Lloh124, Lloh125
    .loh AdrpAdrp	Lloh122, Lloh124
    .loh AdrpLdr	Lloh122, Lloh123
    .loh AdrpAdrp	Lloh120, Lloh122
    .loh AdrpLdr	Lloh120, Lloh121
    .loh AdrpAdrp	Lloh118, Lloh120
    .loh AdrpLdr	Lloh118, Lloh119
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpLdr	Lloh136, Lloh137
    .loh AdrpAdrp	Lloh134, Lloh136
    .loh AdrpLdr	Lloh134, Lloh135
    .loh AdrpAdrp	Lloh132, Lloh134
    .loh AdrpLdr	Lloh132, Lloh133
    .loh AdrpAdrp	Lloh130, Lloh132
    .loh AdrpLdr	Lloh130, Lloh131
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh158, Lloh159
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpLdr	Lloh154, Lloh155
    .loh AdrpAdrp	Lloh152, Lloh154
    .loh AdrpLdr	Lloh152, Lloh153
    .loh AdrpAdrp	Lloh150, Lloh152
    .loh AdrpLdr	Lloh150, Lloh151
    .loh AdrpAdrp	Lloh148, Lloh150
    .loh AdrpLdr	Lloh148, Lloh149
    .loh AdrpAdd	Lloh174, Lloh175
    .loh AdrpAdd	Lloh172, Lloh173
    .loh AdrpAdd	Lloh170, Lloh171
    .loh AdrpAdd	Lloh168, Lloh169
    .loh AdrpLdr	Lloh166, Lloh167
    .loh AdrpAdrp	Lloh164, Lloh166
    .loh AdrpLdr	Lloh164, Lloh165
    .loh AdrpAdrp	Lloh162, Lloh164
    .loh AdrpLdr	Lloh162, Lloh163
    .loh AdrpAdrp	Lloh160, Lloh162
    .loh AdrpLdr	Lloh160, Lloh161
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_o32_operations                 ; @o32_operations
_o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"

    .globl	_o32_traps                      ; @o32_traps
_o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"

    .globl	_o32_aliases                    ; @o32_aliases
_o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"

    .globl	_o32_names                      ; @o32_names
_o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"

    .globl	_o32_zero_name                  ; @o32_zero_name
_o32_zero_name:
    .asciz	"zero"

    .globl	_o32_zero_value                 ; @o32_zero_value
_o32_zero_value:
    .asciz	"0"

    .globl	_o32_sixteen                    ; @o32_sixteen
_o32_sixteen:
    .asciz	"16"

    .globl	_o32_immediate                  ; @o32_immediate
_o32_immediate:
    .asciz	"__asmx_o32_imm"

    .globl	_o32_left                       ; @o32_left
_o32_left:
    .asciz	"__asmx_o32_left"

    .globl	_o32_right                      ; @o32_right
_o32_right:
    .asciz	"__asmx_o32_right"

    .globl	_o32_complement                 ; @o32_complement
_o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"

    .globl	_o32_narrow_immediate           ; @o32_narrow_immediate
_o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"

    .globl	_o32_move                       ; @o32_move
_o32_move:
    .asciz	"    #a #b, #c\n"

    .globl	_o32_binary                     ; @o32_binary
_o32_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_o32_sign_left                  ; @o32_sign_left
_o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"

    .globl	_o32_sign_right                 ; @o32_sign_right
_o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"

    .globl	_o32_jump                       ; @o32_jump
_o32_jump:
    .asciz	"b"

    .globl	_o32_eq                         ; @o32_eq
_o32_eq:
    .asciz	"beq"

    .globl	_o32_ne                         ; @o32_ne
_o32_ne:
    .asciz	"bne"

    .globl	_o32_eqz                        ; @o32_eqz
_o32_eqz:
    .asciz	"beqz"

    .globl	_o32_nez                        ; @o32_nez
_o32_nez:
    .asciz	"bnez"

    .globl	_o32_branch_jump                ; @o32_branch_jump
_o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_o32_branch_eq                  ; @o32_branch_eq
_o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"

    .globl	_o32_branch_ne                  ; @o32_branch_ne
_o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"

    .globl	_o32_branch_conditional         ; @o32_branch_conditional
_o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"

    .globl	_o32_set                        ; @o32_set
_o32_set:
    .asciz	".set"

    .globl	_o32_noreorder                  ; @o32_noreorder
_o32_noreorder:
    .asciz	"noreorder"

    .globl	_o32_reorder                    ; @o32_reorder
_o32_reorder:
    .asciz	"reorder"

    .globl	_o32_push                       ; @o32_push
_o32_push:
    .asciz	"push"

    .globl	_o32_pop                        ; @o32_pop
_o32_pop:
    .asciz	"pop"

    .globl	_o32_memory_codes               ; @o32_memory_codes
_o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"

    .globl	_o32_memory_widths              ; @o32_memory_widths
_o32_memory_widths:
    .asciz	"8\000\00016\00032"

    .globl	_o32_memory_load                ; @o32_memory_load
_o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"

    .globl	_o32_memory_store               ; @o32_memory_store
_o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	_o32_memory_bytes               ; @o32_memory_bytes
_o32_memory_bytes:
    .asciz	"__asmx_endian_value"

    .globl	_o32_swapped_value              ; @o32_swapped_value
_o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"

    .globl	_o32_sign_load                  ; @o32_sign_load
_o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"

    .globl	_o32_conditional_trap           ; @o32_conditional_trap
_o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	_o32_add_overflow               ; @o32_add_overflow
_o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"

    .globl	_o32_sub_overflow               ; @o32_sub_overflow
_o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"

    .globl	_o32_trap_overflow              ; @o32_trap_overflow
_o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	_o32_overflow_result            ; @o32_overflow_result
_o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"

.subsections_via_symbols
