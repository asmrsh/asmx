    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_native_atomic_punct            ; -- Begin function native_atomic_punct
    .p2align	2
_native_atomic_punct:                   ; @native_atomic_punct
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
                                        ; -- End function
    .globl	_native_atomic_order            ; -- Begin function native_atomic_order
    .p2align	2
_native_atomic_order:                   ; @native_atomic_order
; %bb.0:                                ; %entry
    sub	x8, x0, #1
    cmp	x8, #3
    b.hi	LBB1_2
; %bb.1:                                ; %switch.lookup
Lloh0:
    adrp	x9, l_switch.table.asmx_native_atomic_emit@PAGE
Lloh1:
    add	x9, x9, l_switch.table.asmx_native_atomic_emit@PAGEOFF
    ldr	x0, [x9, x8, lsl #3]
    ret
LBB1_2:
Lloh2:
    adrp	x0, _native_atomic_relaxed@PAGE
Lloh3:
    add	x0, x0, _native_atomic_relaxed@PAGEOFF
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_native_atomic_emit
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
    .globl	_asmx_native_atomic_emit
    .p2align	2
_asmx_native_atomic_emit:               ; @asmx_native_atomic_emit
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
    mov	x21, x7
    mov	x8, x3
    mov	x19, x1
    ldr	x20, [sp, #48]
Lloh4:
    adrp	x9, _native_atomic_sizes@PAGE
Lloh5:
    add	x9, x9, _native_atomic_sizes@PAGEOFF
    add	x3, x9, x5, lsl #1
    sub	x9, x6, #1
    cmp	x9, #3
    b.hi	LBB2_2
; %bb.1:                                ; %switch.lookup
Lloh6:
    adrp	x10, l_switch.table.asmx_native_atomic_emit@PAGE
Lloh7:
    add	x10, x10, l_switch.table.asmx_native_atomic_emit@PAGEOFF
    ldr	x9, [x10, x9, lsl #3]
    b	LBB2_3
LBB2_2:
Lloh8:
    adrp	x9, _native_atomic_relaxed@PAGE
Lloh9:
    add	x9, x9, _native_atomic_relaxed@PAGEOFF
LBB2_3:                                 ; %native_atomic_order.exit
    ldrb	w10, [x2]
    dup.2d	v0, x9
Lloh10:
    adrp	x9, lCPI2_0@PAGE
Lloh11:
    ldr	q1, [x9, lCPI2_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh12:
    adrp	x9, lCPI2_1@PAGE
Lloh13:
    ldr	q3, [x9, lCPI2_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh14:
    adrp	x9, lCPI2_2@PAGE
Lloh15:
    ldr	q5, [x9, lCPI2_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh16:
    adrp	x9, lCPI2_3@PAGE
Lloh17:
    ldr	q7, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
Lloh18:
    adrp	x9, _native_atomic_ignored@PAGE
Lloh19:
    add	x9, x9, _native_atomic_ignored@PAGEOFF
    str	d0, [x19]
    cmp	w10, #48
    csel	x9, x9, x2, eq
    dup.2d	v0, x9
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
    dup.2d	v0, x8
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    dup.2d	v0, x4
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #24]
Lloh20:
    adrp	x1, _native_atomic_head@PAGE
Lloh21:
    add	x1, x1, _native_atomic_head@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
Lloh22:
    adrp	x1, _native_atomic_argument@PAGE
Lloh23:
    add	x1, x1, _native_atomic_argument@PAGEOFF
    mov	x2, x19
    mov	x3, x21
    bl	_asmx_render
    cbz	x20, LBB2_5
; %bb.4:                                ; %next.92
Lloh24:
    adrp	x1, _native_atomic_argument@PAGE
Lloh25:
    add	x1, x1, _native_atomic_argument@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB2_5:                                 ; %bb.finish
Lloh26:
    adrp	x1, _native_atomic_newline@PAGE
Lloh27:
    add	x1, x1, _native_atomic_newline@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .globl	_native_atomic_rv_order         ; -- Begin function native_atomic_rv_order
    .p2align	2
_native_atomic_rv_order:                ; @native_atomic_rv_order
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
    cbz	w8, LBB3_3
; %bb.1:                                ; %next.117
    mov	x19, x0
Lloh28:
    adrp	x1, _native_atomic_rv_aq@PAGE
Lloh29:
    add	x1, x1, _native_atomic_rv_aq@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB3_4
; %bb.2:
    mov	w0, #1                          ; =0x1
    b	LBB3_7
LBB3_3:
    mov	x0, #0                          ; =0x0
    b	LBB3_7
LBB3_4:                                 ; %next.125
Lloh30:
    adrp	x1, _native_atomic_rv_rl@PAGE
Lloh31:
    add	x1, x1, _native_atomic_rv_rl@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB3_6
; %bb.5:
    mov	w0, #2                          ; =0x2
    b	LBB3_7
LBB3_6:                                 ; %next.133
Lloh32:
    adrp	x1, _native_atomic_rv_aqrl@PAGE
Lloh33:
    add	x1, x1, _native_atomic_rv_aqrl@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cmp	x0, #0
    mov	w8, #3                          ; =0x3
    csinv	x0, x8, xzr, ne
LBB3_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh32, Lloh33
    .cfi_endproc
                                        ; -- End function
    .globl	_native_atomic_fence_operand    ; -- Begin function native_atomic_fence_operand
    .p2align	2
_native_atomic_fence_operand:           ; @native_atomic_fence_operand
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
Lloh34:
    adrp	x21, _native_atomic_fence_rv@PAGE
Lloh35:
    add	x21, x21, _native_atomic_fence_rv@PAGEOFF
    mov	w19, #1                         ; =0x1
LBB4_1:                                 ; %next.152
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	_asmx_streq
    cbnz	x0, LBB4_4
; %bb.2:                                ; %next.159
                                        ;   in Loop: Header=BB4_1 Depth=1
    ldrb	w8, [x21, #5]!
    add	x19, x19, #1
    cbnz	w8, LBB4_1
; %bb.3:
    mov	x19, #0                         ; =0x0
LBB4_4:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .globl	_native_atomic_fence_riscv      ; -- Begin function native_atomic_fence_riscv
    .p2align	2
_native_atomic_fence_riscv:             ; @native_atomic_fence_riscv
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
    mov	x22, x3
    mov	x21, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x23, [x2]
Lloh36:
    adrp	x1, _native_atomic_rv_tso@PAGE
Lloh37:
    add	x1, x1, _native_atomic_rv_tso@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB5_3
; %bb.1:                                ; %bb.ordering_tso
    cmp	x22, #1
    b.ne	LBB5_19
; %bb.2:
Lloh38:
    adrp	x3, _native_atomic_acqrel@PAGE
Lloh39:
    add	x3, x3, _native_atomic_acqrel@PAGEOFF
    b	LBB5_18
LBB5_3:                                 ; %next.180
Lloh40:
    adrp	x1, _native_atomic_fence@PAGE
Lloh41:
    add	x1, x1, _native_atomic_fence@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB5_20
; %bb.4:                                ; %next.188
    cmp	x22, #1
    b.eq	LBB5_17
; %bb.5:                                ; %next.188
    cmp	x22, #4
    b.ne	LBB5_19
; %bb.6:                                ; %next.196
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB5_19
; %bb.7:                                ; %next.203
    ldr	x22, [x21, #8]
Lloh42:
    adrp	x23, _native_atomic_fence_rv@PAGE
Lloh43:
    add	x23, x23, _native_atomic_fence_rv@PAGEOFF
    mov	w24, #3                         ; =0x3
LBB5_8:                                 ; %next.152.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x23
    bl	_asmx_streq
    cbnz	x0, LBB5_10
; %bb.9:                                ; %next.159.i
                                        ;   in Loop: Header=BB5_8 Depth=1
    ldrb	w8, [x23, #5]!
    sub	x24, x24, #1
    cbnz	w8, LBB5_8
    b	LBB5_20
LBB5_10:                                ; %native_atomic_fence_operand.exit
    cmp	x24, #4
    b.eq	LBB5_19
; %bb.11:                               ; %next.210
    ldr	x21, [x21, #24]
Lloh44:
    adrp	x22, _native_atomic_fence_rv@PAGE
Lloh45:
    add	x22, x22, _native_atomic_fence_rv@PAGEOFF
    mov	w23, #3                         ; =0x3
LBB5_12:                                ; %next.152.i26
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB5_14
; %bb.13:                               ; %next.159.i32
                                        ;   in Loop: Header=BB5_12 Depth=1
    ldrb	w8, [x22, #5]!
    sub	x23, x23, #1
    cbnz	w8, LBB5_12
    b	LBB5_20
LBB5_14:                                ; %native_atomic_fence_operand.exit38
    cmp	x23, #4
    b.eq	LBB5_19
; %bb.15:                               ; %next.217
    cmp	x24, #0
    cset	w8, eq
    cmp	x23, #0
    cset	w9, ne
    cmp	w8, w9
    b.eq	LBB5_19
; %bb.16:                               ; %next.226
    cmp	x24, #3
    ccmp	x23, #1, #0, eq
    cset	w8, eq
    cmp	x24, #1
    cset	w9, eq
    cmp	x23, #2
    cset	w10, eq
    ands	w9, w9, w10
Lloh46:
    adrp	x10, _native_atomic_acquire@PAGE
Lloh47:
    add	x10, x10, _native_atomic_acquire@PAGEOFF
Lloh48:
    adrp	x11, _native_atomic_release@PAGE
Lloh49:
    add	x11, x11, _native_atomic_release@PAGEOFF
    csel	x3, x11, x10, ne
    orr	w8, w9, w8
    tbnz	w8, #0, LBB5_18
LBB5_17:                                ; %bb.sequential.i
Lloh50:
    adrp	x3, _native_atomic_seq@PAGE
Lloh51:
    add	x3, x3, _native_atomic_seq@PAGEOFF
LBB5_18:                                ; %native_atomic_order.exit
Lloh52:
    adrp	x1, _native_atomic_fence_ir@PAGE
Lloh53:
    add	x1, x1, _native_atomic_fence_ir@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB5_20
LBB5_19:
    mov	x0, #0                          ; =0x0
LBB5_20:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh48, Lloh49
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh52, Lloh53
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_rv_atomic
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
    .globl	_asmx_lower_rv_atomic
    .p2align	2
_asmx_lower_rv_atomic:                  ; @asmx_lower_rv_atomic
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
    ldr	x22, [x2]
    ldr	h0, [x22]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #28001                      ; =0x6d61
    cmp	x8, x9
    b.ne	LBB6_4
; %bb.1:                                ; %bb.operation
    sub	x25, x3, #8
    cmp	x25, #1
    b.ls	LBB6_5
LBB6_2:
    mov	x0, #0                          ; =0x0
LBB6_3:                                 ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB6_4:                                 ; %next.277
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_native_atomic_fence_riscv
LBB6_5:                                 ; %next.299.preheader
    mov	x28, x3
    mov	x27, x2
    mov	x21, x0
    mov	x26, x4
    mov	x19, x1
Lloh54:
    adrp	x23, _native_atomic_rv@PAGE
Lloh55:
    add	x23, x23, _native_atomic_rv@PAGEOFF
    add	x20, x23, #8
    b	LBB6_7
LBB6_6:                                 ; %bb.advance
                                        ;   in Loop: Header=BB6_7 Depth=1
    ldrb	w8, [x20, #9]!
    mov	x23, x20
    add	x20, x20, #8
    cbz	w8, LBB6_2
LBB6_7:                                 ; %next.299
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	_strncmp
    cbnz	w0, LBB6_6
; %bb.8:                                ; %next.311
                                        ;   in Loop: Header=BB6_7 Depth=1
    add	x24, x22, x24
    ldrb	w8, [x24]
    cmp	w8, #46
    b.ne	LBB6_6
; %bb.9:                                ; %bb.size
    mov	x0, #0                          ; =0x0
    ldrb	w10, [x24, #1]
    cmp	w10, #103
    b.gt	LBB6_14
; %bb.10:                               ; %bb.size
    cmp	w10, #98
    mov	x1, x19
    mov	x8, x27
    mov	x9, x28
    b.eq	LBB6_17
; %bb.11:                               ; %bb.size
    cmp	w10, #100
    b.ne	LBB6_3
; %bb.12:                               ; %bb.double
    cmp	x26, #11
    b.eq	LBB6_2
; %bb.13:
    mov	w22, #1                         ; =0x1
    mov	w0, #3                          ; =0x3
    b	LBB6_19
LBB6_14:                                ; %bb.size
    cmp	w10, #119
    mov	x1, x19
    mov	x8, x27
    mov	x9, x28
    b.eq	LBB6_18
; %bb.15:                               ; %bb.size
    cmp	w10, #104
    b.ne	LBB6_3
; %bb.16:                               ; %bb.half
    mov	w22, #0                         ; =0x0
    mov	w0, #1                          ; =0x1
    b	LBB6_19
LBB6_17:
    mov	w22, #0                         ; =0x0
    b	LBB6_19
LBB6_18:                                ; %bb.word
    mov	w22, #0                         ; =0x0
    mov	w0, #2                          ; =0x2
LBB6_19:                                ; %bb.syntax
    ldurb	w10, [x24, #2]
    cbz	w10, LBB6_22
; %bb.20:                               ; %next.117.i
    mov	x23, x0
Lloh56:
    adrp	x1, _native_atomic_rv_aq@PAGE
Lloh57:
    add	x1, x1, _native_atomic_rv_aq@PAGEOFF
    add	x0, x24, #2
    bl	_asmx_streq
    cbz	x0, LBB6_23
; %bb.21:
    mov	x24, x22
    mov	w22, #1                         ; =0x1
    b	LBB6_27
LBB6_22:
    mov	x24, x22
    mov	x22, #0                         ; =0x0
    b	LBB6_28
LBB6_23:                                ; %next.125.i
Lloh58:
    adrp	x1, _native_atomic_rv_rl@PAGE
Lloh59:
    add	x1, x1, _native_atomic_rv_rl@PAGEOFF
    add	x0, x24, #2
    bl	_asmx_streq
    cbz	x0, LBB6_25
; %bb.24:
    mov	x24, x22
    mov	w22, #2                         ; =0x2
    b	LBB6_27
LBB6_25:                                ; %next.133.i
Lloh60:
    adrp	x1, _native_atomic_rv_aqrl@PAGE
Lloh61:
    add	x1, x1, _native_atomic_rv_aqrl@PAGEOFF
    add	x0, x24, #2
    bl	_asmx_streq
    cbz	x0, LBB6_3
; %bb.26:
    mov	x24, x22
    mov	w22, #3                         ; =0x3
LBB6_27:                                ; %next.339
    mov	x1, x19
    mov	x8, x27
    mov	x0, x23
    mov	x9, x28
LBB6_28:                                ; %next.339
    ldr	x10, [x8, #16]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB6_2
; %bb.29:                               ; %next.346
    ldr	x10, [x8, #32]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB6_2
; %bb.30:                               ; %next.353
    lsl	x28, x9, #3
    add	x9, x8, x28
    ldur	x10, [x9, #-24]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	LBB6_2
; %bb.31:                               ; %next.363
    ldur	x9, [x9, #-8]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	LBB6_2
; %bb.32:                               ; %next.373
    str	x0, [sp, #8]                    ; 8-byte Spill
    cbz	x25, LBB6_35
; %bb.33:                               ; %next.375
    ldr	x0, [x8, #40]
    bl	_asmx_literal
    cbz	x0, LBB6_3
; %bb.34:                               ; %next.384
    ldr	x9, [x19]
    mov	x8, x27
    cbnz	x9, LBB6_2
LBB6_35:                                ; %bb.operands
    ldr	x0, [x8, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB6_3
; %bb.36:                               ; %next.395
    mov	x23, x0
    ldr	x0, [x27, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB6_3
; %bb.37:                               ; %next.402
    mov	x25, x0
    add	x8, x27, x28
    ldur	x0, [x8, #-16]
    bl	_asmx_rv_register
    cbz	x0, LBB6_3
; %bb.38:                               ; %next.414
    mov	x3, x0
    ldrb	w8, [x20, #8]
    cmp	w8, #2
    csel	x8, x23, xzr, eq
    str	x8, [sp]
    mov	x0, x21
    mov	x1, x19
    mov	x2, x23
    mov	x4, x25
    ldr	x5, [sp, #8]                    ; 8-byte Reload
    mov	x6, x22
    mov	x7, x20
    bl	_asmx_native_atomic_emit
    ldrb	w8, [x23]
    cmp	w8, #48
    csinc	w8, w24, wzr, ne
    tbnz	w8, #0, LBB6_41
; %bb.39:                               ; %next.452
    mov	w9, #-8                         ; =0xfffffff8
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    lsl	w8, w9, w8
    add	w8, w8, #64
    dup.2d	v0, x23
Lloh62:
    adrp	x9, lCPI6_0@PAGE
Lloh63:
    ldr	q1, [x9, lCPI6_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh64:
    adrp	x9, lCPI6_1@PAGE
Lloh65:
    ldr	q2, [x9, lCPI6_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh66:
    adrp	x9, lCPI6_2@PAGE
Lloh67:
    ldr	q3, [x9, lCPI6_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh68:
    adrp	x9, lCPI6_3@PAGE
Lloh69:
    ldr	q4, [x9, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    movi.2d	v4, #0000000000000000
    mov.b	v4[0], w8
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x19
    stp	d4, d0, [x19]
Lloh70:
    adrp	x1, _native_atomic_extend@PAGE
Lloh71:
    add	x1, x1, _native_atomic_extend@PAGEOFF
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	x26, #11
    b.ne	LBB6_41
; %bb.40:                               ; %next.475
Lloh72:
    adrp	x1, _native_atomic_32@PAGE
Lloh73:
    add	x1, x1, _native_atomic_32@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
LBB6_41:
    mov	w0, #1                          ; =0x1
    b	LBB6_3
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh70, Lloh71
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .loh AdrpAdrp	Lloh62, Lloh64
    .loh AdrpLdr	Lloh62, Lloh63
    .loh AdrpAdd	Lloh72, Lloh73
    .cfi_endproc
                                        ; -- End function
    .globl	_native_atomic_fence_a64        ; -- Begin function native_atomic_fence_a64
    .p2align	2
_native_atomic_fence_a64:               ; @native_atomic_fence_a64
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #2
    b.ne	LBB7_8
; %bb.1:                                ; %next.494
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
    mov	x19, x1
    mov	x20, x0
Lloh74:
    adrp	x22, _native_atomic_fence_arm@PAGE
Lloh75:
    add	x22, x22, _native_atomic_fence_arm@PAGEOFF
    add	x24, x22, #4
    ldr	x21, [x2, #8]
LBB7_2:                                 ; %next.501
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    bl	_strlen
    mov	x23, x0
    mov	x0, x21
    mov	x1, x22
    mov	x2, x23
    bl	_strncmp
    cbz	w0, LBB7_9
; %bb.3:                                ; %bb.scope
                                        ;   in Loop: Header=BB7_2 Depth=1
    mov	x22, x24
    ldrb	w8, [x24], #4
    cbnz	w8, LBB7_2
; %bb.4:                                ; %bb.suffix
    ldrb	w8, [x21]
    cbz	w8, LBB7_10
LBB7_5:                                 ; %next.522
    ldr	h0, [x21]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #29811                      ; =0x7473
    cmp	x8, x9
    mov	w9, #25708                      ; =0x646c
    ccmp	w8, w9, #4, ne
    b.ne	LBB7_7
; %bb.6:                                ; %next.533
    ldrb	w9, [x21, #2]
    cbz	w9, LBB7_11
LBB7_7:
    mov	x0, #0                          ; =0x0
    b	LBB7_13
LBB7_8:
    mov	x0, #0                          ; =0x0
    ret
LBB7_9:                                 ; %bb.scoped
    add	x21, x21, x23
    ldrb	w8, [x21]
    cbnz	w8, LBB7_5
LBB7_10:
Lloh76:
    adrp	x3, _native_atomic_seq@PAGE
Lloh77:
    add	x3, x3, _native_atomic_seq@PAGEOFF
    b	LBB7_12
LBB7_11:                                ; %next.537
Lloh78:
    adrp	x9, _native_atomic_release@PAGE
Lloh79:
    add	x9, x9, _native_atomic_release@PAGEOFF
Lloh80:
    adrp	x10, _native_atomic_acquire@PAGE
Lloh81:
    add	x10, x10, _native_atomic_acquire@PAGEOFF
    mov	w11, #25708                     ; =0x646c
    cmp	x8, x11
    csel	x3, x10, x9, eq
LBB7_12:                                ; %native_atomic_order.exit
Lloh82:
    adrp	x1, _native_atomic_fence_ir@PAGE
Lloh83:
    add	x1, x1, _native_atomic_fence_ir@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
LBB7_13:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh76, Lloh77
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpAdd	Lloh82, Lloh83
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_arm_atomic          ; -- Begin function asmx_lower_arm_atomic
    .p2align	2
_asmx_lower_arm_atomic:                 ; @asmx_lower_arm_atomic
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
    mov	x23, x3
    mov	x22, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x24, [x2]
Lloh84:
    adrp	x1, _native_atomic_dmb@PAGE
Lloh85:
    add	x1, x1, _native_atomic_dmb@PAGEOFF
    mov	x0, x24
    bl	_asmx_streq
    cbz	x0, LBB8_9
; %bb.1:                                ; %bb.fence
    cmp	x23, #2
    b.ne	LBB8_42
; %bb.2:                                ; %next.494.i
Lloh86:
    adrp	x23, _native_atomic_fence_arm@PAGE
Lloh87:
    add	x23, x23, _native_atomic_fence_arm@PAGEOFF
    add	x24, x23, #4
    ldr	x21, [x22, #8]
LBB8_3:                                 ; %next.501.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	_strlen
    mov	x22, x0
    mov	x0, x21
    mov	x1, x23
    mov	x2, x22
    bl	_strncmp
    cbz	w0, LBB8_14
; %bb.4:                                ; %bb.scope.i
                                        ;   in Loop: Header=BB8_3 Depth=1
    mov	x23, x24
    ldrb	w8, [x24], #4
    cbnz	w8, LBB8_3
; %bb.5:                                ; %bb.suffix.i
    ldrb	w8, [x21]
    cbz	w8, LBB8_15
LBB8_6:                                 ; %next.522.i
    ldr	h0, [x21]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #29811                      ; =0x7473
    cmp	x8, x9
    mov	w9, #25708                      ; =0x646c
    ccmp	w8, w9, #4, ne
    b.ne	LBB8_42
; %bb.7:                                ; %next.533.i
    ldrb	w9, [x21, #2]
    cbnz	w9, LBB8_42
; %bb.8:                                ; %next.537.i
Lloh88:
    adrp	x9, _native_atomic_release@PAGE
Lloh89:
    add	x9, x9, _native_atomic_release@PAGEOFF
Lloh90:
    adrp	x10, _native_atomic_acquire@PAGE
Lloh91:
    add	x10, x10, _native_atomic_acquire@PAGEOFF
    mov	w11, #25708                     ; =0x646c
    cmp	x8, x11
    csel	x3, x10, x9, eq
    b	LBB8_16
LBB8_9:                                 ; %next.568
    cmp	x23, #8
    b.eq	LBB8_11
; %bb.10:                               ; %next.568
    cmp	x23, #6
    b.ne	LBB8_42
LBB8_11:                                ; %next.577
Lloh92:
    adrp	x25, _native_atomic_arm@PAGE
Lloh93:
    add	x25, x25, _native_atomic_arm@PAGEOFF
    add	x21, x25, #8
LBB8_12:                                ; %next.582
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x25
    bl	_strlen
    mov	x26, x0
    mov	x0, x24
    mov	x1, x25
    mov	x2, x26
    bl	_strncmp
    cbz	w0, LBB8_18
; %bb.13:                               ; %next.594
                                        ;   in Loop: Header=BB8_12 Depth=1
    ldrb	w8, [x21, #9]!
    mov	x25, x21
    add	x21, x21, #8
    cbnz	w8, LBB8_12
    b	LBB8_42
LBB8_14:                                ; %bb.scoped.i
    add	x21, x21, x22
    ldrb	w8, [x21]
    cbnz	w8, LBB8_6
LBB8_15:
Lloh94:
    adrp	x3, _native_atomic_seq@PAGE
Lloh95:
    add	x3, x3, _native_atomic_seq@PAGEOFF
LBB8_16:                                ; %native_atomic_order.exit.i
Lloh96:
    adrp	x1, _native_atomic_fence_ir@PAGE
Lloh97:
    add	x1, x1, _native_atomic_fence_ir@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
LBB8_17:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB8_43
LBB8_18:                                ; %bb.suffix
    cmp	x23, #6
    cset	w8, eq
    ldrb	w27, [x21, #8]
    cmp	w27, #2
    cset	w9, lo
    cmp	w8, w9
    b.eq	LBB8_42
; %bb.19:                               ; %next.608
    add	x9, x24, x26
    mov	x10, x9
    ldrb	w8, [x10], #1
    cmp	w8, #97
    csel	x9, x9, x10, ne
    mov	x10, x9
    ldrb	w11, [x10], #1
    cmp	w11, #108
    csel	x9, x9, x10, ne
    mov	w10, #2                         ; =0x2
    csel	x10, x10, xzr, eq
    cmp	w8, #97
    cinc	x10, x10, eq
    cmp	w27, #2
    b.ne	LBB8_21
; %bb.20:                               ; %next.608
    cmp	w8, #97
    b.eq	LBB8_42
LBB8_21:                                ; %next.634
    cmp	w8, #97
    mov	w8, #108                        ; =0x6c
    ccmp	w11, w8, #4, ne
    cset	w8, eq
    cmp	w27, #3
    b.lo	LBB8_23
; %bb.22:                               ; %next.634
    tbnz	w8, #0, LBB8_42
LBB8_23:                                ; %next.643
    cmp	w27, #3
    csinc	x8, x10, xzr, ne
    cmp	w27, #4
    mov	w10, #2                         ; =0x2
    csel	x24, x10, x8, eq
    mov	x8, x22
    ldr	x28, [x8, #8]!
    ldrb	w26, [x28]
    sub	w10, w26, #121
    cmn	w10, #2
    b.lo	LBB8_42
; %bb.24:                               ; %next.666
    ldrb	w10, [x9]
    cbz	w10, LBB8_30
; %bb.25:                               ; %next.670
    cmp	w26, #120
    b.eq	LBB8_42
; %bb.26:                               ; %next.672
    ldrb	w9, [x9, #1]
    cbnz	w9, LBB8_42
; %bb.27:                               ; %next.676
    cmp	w10, #104
    b.eq	LBB8_29
; %bb.28:                               ; %next.676
    cmp	w10, #98
    b.ne	LBB8_42
LBB8_29:                                ; %next.685
    cmp	w10, #98
    cset	w25, ne
    b	LBB8_31
LBB8_30:                                ; %bb.natural
    cmp	w26, #119
    mov	w9, #2                          ; =0x2
    cinc	x25, x9, ne
LBB8_31:                                ; %bb.shape
    mov	x9, x22
    ldr	x10, [x9, #16]!
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	LBB8_42
; %bb.32:                               ; %next.696
    mov	w10, #40                        ; =0x28
    mov	w11, #24                        ; =0x18
    cmp	x23, #6
    csel	x10, x11, x10, eq
    ldr	x11, [x10, x22]
    ldrb	w11, [x11]
    cmp	w11, #91
    b.ne	LBB8_42
; %bb.33:                               ; %next.706
    ldr	x9, [x9, x10]
    ldrb	w9, [x9]
    cmp	w9, #93
    b.ne	LBB8_42
; %bb.34:                               ; %next.716
    ldr	x0, [x8, x10]
    mov	w1, #120                        ; =0x78
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB8_43
; %bb.35:                               ; %next.731
    str	x0, [sp, #8]                    ; 8-byte Spill
    mov	x0, x28
    mov	x1, x26
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB8_43
; %bb.36:                               ; %next.740
    mov	x28, x0
    cmp	x23, #6
    b.ne	LBB8_39
; %bb.37:                               ; %bb.short_form
    cmp	w27, #3
    b.ne	LBB8_44
; %bb.38:                               ; %next.777
    mov	x8, #0                          ; =0x0
    mov	x2, x28
Lloh98:
    adrp	x28, _native_atomic_zero@PAGE
Lloh99:
    add	x28, x28, _native_atomic_zero@PAGEOFF
    b	LBB8_45
LBB8_39:                                ; %next.744
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB8_42
; %bb.40:                               ; %next.751
    ldr	x0, [x22, #24]
    mov	x1, x26
    mov	x2, x19
    bl	_asmx_arm_register
    cbz	x0, LBB8_43
; %bb.41:                               ; %next.762
    cmp	w27, #1
    csel	x2, x28, x0, eq
    csel	x8, x28, xzr, eq
    csel	x28, x0, x28, eq
    b	LBB8_45
LBB8_42:
    mov	x0, #0                          ; =0x0
LBB8_43:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB8_44:
    mov	x8, #0                          ; =0x0
Lloh100:
    adrp	x2, _native_atomic_zero@PAGE
Lloh101:
    add	x2, x2, _native_atomic_zero@PAGEOFF
LBB8_45:                                ; %bb.emit
    str	x8, [sp]
    mov	x0, x20
    mov	x1, x19
    ldr	x3, [sp, #8]                    ; 8-byte Reload
    mov	x4, x28
    mov	x5, x25
    mov	x6, x24
    mov	x7, x21
    bl	_asmx_native_atomic_emit
    b	LBB8_17
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh100, Lloh101
    .cfi_endproc
                                        ; -- End function
    .globl	_native_atomic_fence_x64        ; -- Begin function native_atomic_fence_x64
    .p2align	2
_native_atomic_fence_x64:               ; @native_atomic_fence_x64
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #1
    b.ne	LBB9_3
; %bb.1:                                ; %next.821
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
Lloh102:
    adrp	x1, _native_atomic_mfence@PAGE
Lloh103:
    add	x1, x1, _native_atomic_mfence@PAGEOFF
    mov	x0, x2
    bl	_asmx_streq
    cbz	x0, LBB9_4
; %bb.2:
Lloh104:
    adrp	x3, _native_atomic_seq@PAGE
Lloh105:
    add	x3, x3, _native_atomic_seq@PAGEOFF
    b	LBB9_8
LBB9_3:
    mov	x0, #0                          ; =0x0
    ret
LBB9_4:                                 ; %next.829
Lloh106:
    adrp	x1, _native_atomic_lfence@PAGE
Lloh107:
    add	x1, x1, _native_atomic_lfence@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB9_6
; %bb.5:
Lloh108:
    adrp	x3, _native_atomic_acquire@PAGE
Lloh109:
    add	x3, x3, _native_atomic_acquire@PAGEOFF
    b	LBB9_8
LBB9_6:                                 ; %next.837
Lloh110:
    adrp	x1, _native_atomic_sfence@PAGE
Lloh111:
    add	x1, x1, _native_atomic_sfence@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB9_9
; %bb.7:
Lloh112:
    adrp	x3, _native_atomic_release@PAGE
Lloh113:
    add	x3, x3, _native_atomic_release@PAGEOFF
LBB9_8:                                 ; %bb.emit
Lloh114:
    adrp	x1, _native_atomic_fence_ir@PAGE
Lloh115:
    add	x1, x1, _native_atomic_fence_ir@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
LBB9_9:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh102, Lloh103
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh114, Lloh115
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_x86_atomic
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
    .globl	_asmx_lower_x86_atomic
    .p2align	2
_asmx_lower_x86_atomic:                 ; @asmx_lower_x86_atomic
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
    mov	x24, x3
    mov	x25, x2
    mov	x19, x1
    mov	x21, x0
    ldr	x22, [x2]
Lloh116:
    adrp	x1, _native_atomic_lock@PAGE
Lloh117:
    add	x1, x1, _native_atomic_lock@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    mov	x26, x0
    cbz	x0, LBB10_3
; %bb.1:                                ; %next.875
    cmp	x24, #2
    b.lo	LBB10_30
; %bb.2:                                ; %next.879
    ldr	x22, [x25, #8]!
    sub	x24, x24, #1
    b	LBB10_6
LBB10_3:                                ; %bb.unprefixed
    cmp	x24, #1
    b.ne	LBB10_6
; %bb.4:                                ; %next.821.i
Lloh118:
    adrp	x1, _native_atomic_mfence@PAGE
Lloh119:
    add	x1, x1, _native_atomic_mfence@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB10_17
; %bb.5:
Lloh120:
    adrp	x3, _native_atomic_seq@PAGE
Lloh121:
    add	x3, x3, _native_atomic_seq@PAGEOFF
    b	LBB10_21
LBB10_6:                                ; %bb.opcode
Lloh122:
    adrp	x23, _native_atomic_x86@PAGE
Lloh123:
    add	x23, x23, _native_atomic_x86@PAGEOFF
LBB10_7:                                ; %next.906
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x23
    bl	_asmx_streq
    cbnz	x0, LBB10_9
; %bb.8:                                ; %next.913
                                        ;   in Loop: Header=BB10_7 Depth=1
    ldrb	w8, [x23, #19]!
    cbnz	w8, LBB10_7
    b	LBB10_30
LBB10_9:                                ; %bb.decoded
    ldrb	w27, [x23, #17]
    cmp	w27, #2
    cset	w8, eq
    orr	x8, x26, x8
    cbz	x8, LBB10_30
; %bb.10:                               ; %next.924
    ldrb	w22, [x23, #18]
    cmp	w27, #4
    b.ne	LBB10_13
; %bb.11:                               ; %bb.unary_operands
    sub	x8, x24, #10
    cmn	x8, #6
    b.lo	LBB10_30
; %bb.12:
Lloh124:
    adrp	x26, _native_atomic_one@PAGE
Lloh125:
    add	x26, x26, _native_atomic_one@PAGEOFF
    mov	x8, #-1                         ; =0xffffffffffffffff
    mov	w9, #8                          ; =0x8
    b	LBB10_27
LBB10_13:                               ; %next.934
    sub	x8, x24, #12
    cmn	x8, #6
    b.lo	LBB10_30
; %bb.14:                               ; %next.940
    ldr	x8, [x25, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB10_30
; %bb.15:                               ; %next.947
Lloh126:
    adrp	x8, _native_atomic_x86_widths@PAGE
Lloh127:
    add	x8, x8, _native_atomic_x86_widths@PAGEOFF
    ldrb	w1, [x22, x8]
    ldr	x0, [x25, #8]
    cbz	w27, LBB10_24
; %bb.16:                               ; %next.953
    bl	_asmx_x86_register
    b	LBB10_25
LBB10_17:                               ; %next.829.i
Lloh128:
    adrp	x1, _native_atomic_lfence@PAGE
Lloh129:
    add	x1, x1, _native_atomic_lfence@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB10_19
; %bb.18:
Lloh130:
    adrp	x3, _native_atomic_acquire@PAGE
Lloh131:
    add	x3, x3, _native_atomic_acquire@PAGEOFF
    b	LBB10_21
LBB10_19:                               ; %next.837.i
Lloh132:
    adrp	x1, _native_atomic_sfence@PAGE
Lloh133:
    add	x1, x1, _native_atomic_sfence@PAGEOFF
    mov	x0, x22
    bl	_asmx_streq
    cbz	x0, LBB10_31
; %bb.20:
Lloh134:
    adrp	x3, _native_atomic_release@PAGE
Lloh135:
    add	x3, x3, _native_atomic_release@PAGEOFF
LBB10_21:                               ; %bb.emit.i
Lloh136:
    adrp	x1, _native_atomic_fence_ir@PAGE
Lloh137:
    add	x1, x1, _native_atomic_fence_ir@PAGEOFF
    mov	x0, x21
LBB10_22:                               ; %common.ret
    mov	x2, x19
    bl	_asmx_render
LBB10_23:                               ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB10_31
LBB10_24:                               ; %bb.literal
    mov	x2, x19
    bl	_asmx_x86_operand
LBB10_25:                               ; %bb.memory
    mov	x26, x0
    cbz	x0, LBB10_30
; %bb.26:
    mov	x8, #-3                         ; =0xfffffffffffffffd
    mov	w9, #24                         ; =0x18
LBB10_27:                               ; %bb.render
    add	x1, x25, x9
    add	x2, x24, x8
    mov	x0, x21
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB10_31
; %bb.28:                               ; %next.993
Lloh138:
    adrp	x1, _native_atomic_x86_base@PAGE
Lloh139:
    add	x1, x1, _native_atomic_x86_base@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    cmp	w27, #3
    b.ne	LBB10_32
; %bb.29:                               ; %bb.compare
Lloh140:
    adrp	x1, _native_atomic_x86_cmp_before@PAGE
Lloh141:
    add	x1, x1, _native_atomic_x86_cmp_before@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
Lloh142:
    adrp	x2, _native_atomic_rax@PAGE
Lloh143:
    add	x2, x2, _native_atomic_rax@PAGEOFF
    str	x2, [sp]
Lloh144:
    adrp	x3, _native_atomic_x86_address@PAGE
Lloh145:
    add	x3, x3, _native_atomic_x86_address@PAGEOFF
    add	x7, x23, #9
    mov	x1, x19
    mov	x4, x26
    mov	x5, x22
    mov	w6, #3                          ; =0x3
    bl	_asmx_native_atomic_emit
Lloh146:
    adrp	x1, _native_atomic_x86_cmp_after@PAGE
Lloh147:
    add	x1, x1, _native_atomic_x86_cmp_after@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w8, #56                         ; =0x38
    strb	w8, [x20]
    b	LBB10_23
LBB10_30:
    mov	x0, #0                          ; =0x0
LBB10_31:                               ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB10_32:                               ; %next.1060
    sub	w8, w27, #1
    orr	w21, w22, w8
Lloh148:
    adrp	x9, _native_atomic_zero@PAGE
Lloh149:
    add	x9, x9, _native_atomic_zero@PAGEOFF
    tst	w8, #0xfe
    csel	x8, x26, x9, eq
Lloh150:
    adrp	x9, _native_atomic_x86_old@PAGE
Lloh151:
    add	x9, x9, _native_atomic_x86_old@PAGEOFF
    tst	w21, #0xfe
    csel	x2, x8, x9, ne
    str	xzr, [sp]
Lloh152:
    adrp	x3, _native_atomic_x86_address@PAGE
Lloh153:
    add	x3, x3, _native_atomic_x86_address@PAGEOFF
    add	x7, x23, #9
    mov	x1, x19
    mov	x4, x26
    mov	x5, x22
    mov	w6, #3                          ; =0x3
    bl	_asmx_native_atomic_emit
    cmp	w27, #2
    b.eq	LBB10_34
; %bb.33:                               ; %next.1062
    strb	wzr, [x20]
LBB10_34:                               ; %bb.preserve
    and	w8, w21, #0xff
    cmp	w8, #1
    b.hi	LBB10_23
; %bb.35:                               ; %next.1066
Lloh154:
    adrp	x8, _native_atomic_keep_word@PAGE
Lloh155:
    add	x8, x8, _native_atomic_keep_word@PAGEOFF
Lloh156:
    adrp	x9, _native_atomic_keep_byte@PAGE
Lloh157:
    add	x9, x9, _native_atomic_keep_byte@PAGEOFF
    cmp	w22, #0
    dup.2d	v0, x26
    csel	x3, x9, x8, eq
Lloh158:
    adrp	x8, lCPI10_0@PAGE
Lloh159:
    ldr	q1, [x8, lCPI10_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh160:
    adrp	x8, lCPI10_1@PAGE
Lloh161:
    ldr	q2, [x8, lCPI10_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh162:
    adrp	x8, lCPI10_2@PAGE
Lloh163:
    ldr	q3, [x8, lCPI10_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh164:
    adrp	x8, lCPI10_3@PAGE
Lloh165:
    ldr	q4, [x8, lCPI10_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
Lloh166:
    adrp	x1, _native_atomic_x86_low@PAGE
Lloh167:
    add	x1, x1, _native_atomic_x86_low@PAGEOFF
    b	LBB10_22
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh130, Lloh131
    .loh AdrpAdd	Lloh132, Lloh133
    .loh AdrpAdd	Lloh134, Lloh135
    .loh AdrpAdd	Lloh136, Lloh137
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpAdd	Lloh148, Lloh149
    .loh AdrpAdd	Lloh166, Lloh167
    .loh AdrpLdr	Lloh164, Lloh165
    .loh AdrpAdrp	Lloh162, Lloh164
    .loh AdrpLdr	Lloh162, Lloh163
    .loh AdrpAdrp	Lloh160, Lloh162
    .loh AdrpLdr	Lloh160, Lloh161
    .loh AdrpAdrp	Lloh158, Lloh160
    .loh AdrpLdr	Lloh158, Lloh159
    .loh AdrpAdd	Lloh156, Lloh157
    .loh AdrpAdd	Lloh154, Lloh155
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_atomic_rv               ; @native_atomic_rv
_native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"

    .globl	_native_atomic_arm              ; @native_atomic_arm
_native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"

    .globl	_native_atomic_sizes            ; @native_atomic_sizes
_native_atomic_sizes:
    .asciz	"1\0002\0004\0008"

    .globl	_native_atomic_relaxed          ; @native_atomic_relaxed
_native_atomic_relaxed:
    .asciz	"monotonic"

    .globl	_native_atomic_acquire          ; @native_atomic_acquire
_native_atomic_acquire:
    .asciz	"acquire"

    .globl	_native_atomic_release          ; @native_atomic_release
_native_atomic_release:
    .asciz	"release"

    .globl	_native_atomic_seq              ; @native_atomic_seq
_native_atomic_seq:
    .asciz	"seq_cst"

    .globl	_native_atomic_acqrel           ; @native_atomic_acqrel
_native_atomic_acqrel:
    .asciz	"acq_rel"

    .globl	_native_atomic_ignored          ; @native_atomic_ignored
_native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"

    .globl	_native_atomic_zero             ; @native_atomic_zero
_native_atomic_zero:
    .asciz	"0"

    .globl	_native_atomic_rv_aq            ; @native_atomic_rv_aq
_native_atomic_rv_aq:
    .asciz	".aq"

    .globl	_native_atomic_rv_rl            ; @native_atomic_rv_rl
_native_atomic_rv_rl:
    .asciz	".rl"

    .globl	_native_atomic_rv_aqrl          ; @native_atomic_rv_aqrl
_native_atomic_rv_aqrl:
    .asciz	".aqrl"

    .globl	_native_atomic_rv_tso           ; @native_atomic_rv_tso
_native_atomic_rv_tso:
    .asciz	"fence.tso"

    .globl	_native_atomic_fence            ; @native_atomic_fence
_native_atomic_fence:
    .asciz	"fence"

    .globl	_native_atomic_dmb              ; @native_atomic_dmb
_native_atomic_dmb:
    .asciz	"dmb"

    .globl	_native_atomic_x86              ; @native_atomic_x86
_native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"

    .globl	_native_atomic_lock             ; @native_atomic_lock
_native_atomic_lock:
    .asciz	"lock"

    .globl	_native_atomic_mfence           ; @native_atomic_mfence
_native_atomic_mfence:
    .asciz	"mfence"

    .globl	_native_atomic_lfence           ; @native_atomic_lfence
_native_atomic_lfence:
    .asciz	"lfence"

    .globl	_native_atomic_sfence           ; @native_atomic_sfence
_native_atomic_sfence:
    .asciz	"sfence"

    .globl	_native_atomic_x86_widths       ; @native_atomic_x86_widths
_native_atomic_x86_widths:
    .ascii	"1248"

    .globl	_native_atomic_one              ; @native_atomic_one
_native_atomic_one:
    .asciz	"1"

    .globl	_native_atomic_rax              ; @native_atomic_rax
_native_atomic_rax:
    .asciz	"rax"

    .globl	_native_atomic_x86_address      ; @native_atomic_x86_address
_native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"

    .globl	_native_atomic_x86_old          ; @native_atomic_x86_old
_native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"

    .globl	_native_atomic_x86_base         ; @native_atomic_x86_base
_native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"

    .globl	_native_atomic_x86_cmp_before   ; @native_atomic_x86_cmp_before
_native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"

    .globl	_native_atomic_x86_cmp_after    ; @native_atomic_x86_cmp_after
_native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"

    .globl	_native_atomic_x86_low          ; @native_atomic_x86_low
_native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"

    .globl	_native_atomic_keep_byte        ; @native_atomic_keep_byte
_native_atomic_keep_byte:
    .asciz	"-256"

    .globl	_native_atomic_keep_word        ; @native_atomic_keep_word
_native_atomic_keep_word:
    .asciz	"-65536"

    .globl	_native_atomic_fence_rv         ; @native_atomic_fence_rv
_native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"

    .globl	_native_atomic_fence_arm        ; @native_atomic_fence_arm
_native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"

    .globl	_native_atomic_head             ; @native_atomic_head
_native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"

    .globl	_native_atomic_argument         ; @native_atomic_argument
_native_atomic_argument:
    .asciz	", #s"

    .globl	_native_atomic_newline          ; @native_atomic_newline
_native_atomic_newline:
    .asciz	"\n"

    .globl	_native_atomic_extend           ; @native_atomic_extend
_native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"

    .globl	_native_atomic_32               ; @native_atomic_32
_native_atomic_32:
    .asciz	"    mov32 #b, #b\n"

    .globl	_native_atomic_fence_ir         ; @native_atomic_fence_ir
_native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"

    .section	__DATA,__const
    .p2align	3, 0x0                          ; @switch.table.asmx_native_atomic_emit
l_switch.table.asmx_native_atomic_emit:
    .quad	_native_atomic_acquire
    .quad	_native_atomic_release
    .quad	_native_atomic_seq
    .quad	_native_atomic_acqrel

.subsections_via_symbols
