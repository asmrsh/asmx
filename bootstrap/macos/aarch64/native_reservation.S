    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_clear_reservation         ; -- Begin function asmx_clear_reservation
    .p2align	2
_asmx_clear_reservation:                ; @asmx_clear_reservation
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #80]
    bl	_free
    movi.2d	v0, #0000000000000000
    str	q0, [x19, #80]
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_reservation_label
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
    .globl	_asmx_reservation_label
    .p2align	2
_asmx_reservation_label:                ; @asmx_reservation_label
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    mov	x19, x1
    mov	x20, x0
    ldr	x0, [x0, #80]
    bl	_free
    movi.2d	v0, #0000000000000000
    str	q0, [x20, #80]
    mov	x0, x19
    bl	_strdup
    dup.2d	v0, x0
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #80]
    cmp	x0, #0
    cset	w0, ne
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
                                        ; -- End function
    .globl	_reserve_punct                  ; -- Begin function reserve_punct
    .p2align	2
_reserve_punct:                         ; @reserve_punct
; %bb.0:                                ; %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
                                        ; -- End function
    .globl	_reserve_width                  ; -- Begin function reserve_width
    .p2align	2
_reserve_width:                         ; @reserve_width
; %bb.0:                                ; %entry
    ldrb	w8, [x0, #3]
    cmp	w8, #100
    mov	w9, #3                          ; =0x3
    csel	x9, x9, xzr, eq
    cmp	w8, #119
    mov	w8, #2                          ; =0x2
    csel	x0, x8, x9, eq
    ret
                                        ; -- End function
    .globl	_reserve_order                  ; -- Begin function reserve_order
    .p2align	2
_reserve_order:                         ; @reserve_order
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x19, x0
    ldrb	w8, [x19, #4]!
    cbz	w8, LBB4_3
; %bb.1:                                ; %next.58
Lloh8:
    adrp	x1, _reservation_acquire@PAGE
Lloh9:
    add	x1, x1, _reservation_acquire@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB4_4
; %bb.2:
    mov	w0, #1                          ; =0x1
    b	LBB4_7
LBB4_3:
    mov	x0, #0                          ; =0x0
    b	LBB4_7
LBB4_4:                                 ; %next.66
Lloh10:
    adrp	x1, _reservation_release@PAGE
Lloh11:
    add	x1, x1, _reservation_release@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cbz	x0, LBB4_6
; %bb.5:
    mov	w0, #2                          ; =0x2
    b	LBB4_7
LBB4_6:                                 ; %next.74
Lloh12:
    adrp	x1, _reservation_full@PAGE
Lloh13:
    add	x1, x1, _reservation_full@PAGEOFF
    mov	x0, x19
    bl	_asmx_streq
    cmp	x0, #0
    mov	w8, #3                          ; =0x3
    csinv	x0, x8, xzr, ne
LBB4_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .globl	_reserve_address                ; -- Begin function reserve_address
    .p2align	2
_reserve_address:                       ; @reserve_address
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	x8, x1, x2
    sub	x8, x8, #3
    cmp	x8, #1
    b.ls	LBB5_2
; %bb.1:
    mov	x0, #0                          ; =0x0
    ret
LBB5_2:                                 ; %next.100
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
    lsl	x19, x1, #3
    add	x9, x0, x19
    ldur	x10, [x9, #-24]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	LBB5_7
; %bb.3:                                ; %next.111
    ldur	x9, [x9, #-8]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	LBB5_7
; %bb.4:                                ; %next.121
    cbz	x8, LBB5_9
; %bb.5:                                ; %next.123
    mov	x20, x0
    ldr	x0, [x0, x2, lsl #3]
    mov	x21, x3
    mov	x1, x3
    bl	_asmx_literal
    cbz	x0, LBB5_8
; %bb.6:                                ; %next.135
    ldr	x8, [x21]
    mov	x0, x20
    cbz	x8, LBB5_9
LBB5_7:
    mov	x0, #0                          ; =0x0
LBB5_8:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB5_9:                                 ; %bb.known
    add	x8, x0, x19
    ldur	x0, [x8, #-16]
    bl	_asmx_rv_register
    b	LBB5_8
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function reserve_load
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
    .globl	_reserve_load
    .p2align	2
_reserve_load:                          ; @reserve_load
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
    ldr	x8, [x4, #80]
    subs	x22, x3, #6
    ccmp	x8, #0, #4, hs
    b.eq	LBB6_22
; %bb.1:                                ; %next.166
    ldr	x20, [x2]
    ldrb	w24, [x20, #3]
    cmp	w24, #100
    mov	w8, #3                          ; =0x3
    csel	x8, x8, xzr, eq
    cmp	w24, #119
    mov	w9, #2                          ; =0x2
    csel	x19, x9, x8, eq
    cbz	x19, LBB6_22
; %bb.2:                                ; %next.173
    cmp	x5, #11
    b.ne	LBB6_4
; %bb.3:                                ; %next.173
    cmp	w24, #100
    b.eq	LBB6_22
LBB6_4:                                 ; %next.182
    ldrb	w8, [x20, #4]!
    cbz	w8, LBB6_8
; %bb.5:                                ; %next.58.i
    mov	x21, x3
    mov	x25, x2
    mov	x23, x4
    mov	x26, x0
    mov	x27, x5
    mov	x28, x1
Lloh14:
    adrp	x1, _reservation_acquire@PAGE
Lloh15:
    add	x1, x1, _reservation_acquire@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB6_21
; %bb.6:
    mov	w20, #1                         ; =0x1
LBB6_7:                                 ; %next.194
    mov	x1, x28
    mov	x5, x27
    mov	x0, x26
    mov	x4, x23
    mov	x2, x25
    mov	x3, x21
    b	LBB6_9
LBB6_8:
    mov	x20, #0                         ; =0x0
LBB6_9:                                 ; %next.194
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB6_22
; %bb.10:                               ; %next.201
    cmp	x22, #1
    b.hi	LBB6_22
; %bb.11:                               ; %next.100.i
    lsl	x27, x3, #3
    add	x8, x2, x27
    ldur	x9, [x8, #-24]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	LBB6_22
; %bb.12:                               ; %next.111.i
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB6_22
; %bb.13:                               ; %next.121.i
    mov	x23, x4
    mov	x21, x0
    mov	x25, x5
    cbz	x22, LBB6_16
; %bb.14:                               ; %next.123.i
    mov	x22, x2
    ldr	x0, [x2, #24]
    mov	x26, x1
    bl	_asmx_literal
    cbz	x0, LBB6_22
; %bb.15:                               ; %next.135.i
    mov	x1, x26
    ldr	x8, [x26]
    mov	x2, x22
    cbnz	x8, LBB6_22
LBB6_16:                                ; %reserve_address.exit
    mov	x26, x1
    mov	x28, x2
    add	x8, x2, x27
    ldur	x0, [x8, #-16]
    bl	_asmx_rv_register
    cbz	x0, LBB6_22
; %bb.17:                               ; %next.211
    mov	x22, x0
    ldr	x0, [x28, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB6_22
; %bb.18:                               ; %next.218
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB6_22
; %bb.19:                               ; %next.224
    mov	x27, x0
    mov	x1, x22
    bl	_asmx_streq
    cbnz	x0, LBB6_22
; %bb.20:                               ; %next.231
    mov	w8, #1                          ; =0x1
    str	x8, [x23, #88]
    dup.2d	v0, x22
Lloh16:
    adrp	x8, lCPI6_0@PAGE
Lloh17:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh18:
    adrp	x8, lCPI6_1@PAGE
Lloh19:
    ldr	q3, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh20:
    adrp	x8, lCPI6_2@PAGE
Lloh21:
    ldr	q5, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh22:
    adrp	x8, lCPI6_3@PAGE
Lloh23:
    ldr	q7, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x27
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x23, #96]
    movi.2d	v0, #0000000000000000
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], w19
    mov.b	v0[0], w20
    stp	d1, d0, [x23, #112]
    str	xzr, [sp]
Lloh24:
    adrp	x2, _reservation_observed@PAGE
Lloh25:
    add	x2, x2, _reservation_observed@PAGEOFF
Lloh26:
    adrp	x4, _reservation_zero@PAGE
Lloh27:
    add	x4, x4, _reservation_zero@PAGEOFF
Lloh28:
    adrp	x7, _reservation_load@PAGE
Lloh29:
    add	x7, x7, _reservation_load@PAGEOFF
    mov	x0, x21
    mov	x1, x26
    mov	x3, x22
    mov	x5, x19
    mov	x6, x20
    bl	_asmx_native_atomic_emit
Lloh30:
    adrp	x8, _reservation_lr32s@PAGE
Lloh31:
    add	x8, x8, _reservation_lr32s@PAGEOFF
Lloh32:
    adrp	x9, _reservation_lr32@PAGE
Lloh33:
    add	x9, x9, _reservation_lr32@PAGEOFF
    cmp	x25, #11
    csel	x8, x9, x8, eq
Lloh34:
    adrp	x9, _reservation_lr64@PAGE
Lloh35:
    add	x9, x9, _reservation_lr64@PAGEOFF
    cmp	w24, #100
    csel	x1, x9, x8, eq
    mov	x2, x26
    mov	x3, x27
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB6_23
LBB6_21:                                ; %next.66.i
Lloh36:
    adrp	x1, _reservation_release@PAGE
Lloh37:
    add	x1, x1, _reservation_release@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB6_24
LBB6_22:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB6_23:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB6_24:                                ; %next.74.i
Lloh38:
    adrp	x1, _reservation_full@PAGE
Lloh39:
    add	x1, x1, _reservation_full@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB6_22
; %bb.25:
    mov	w20, #3                         ; =0x3
    b	LBB6_7
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh34, Lloh35
    .loh AdrpAdd	Lloh32, Lloh33
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdrp	Lloh16, Lloh18
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpAdd	Lloh38, Lloh39
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function reserve_store
lCPI7_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI7_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI7_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI7_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_reserve_store
    .p2align	2
_reserve_store:                         ; @reserve_store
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
    subs	x22, x3, #8
    b.lo	LBB7_23
; %bb.1:                                ; %next.298
    ldr	x20, [x2]
    ldrb	w8, [x20, #3]
    cmp	w8, #100
    mov	w9, #3                          ; =0x3
    csel	x9, x9, xzr, eq
    cmp	w8, #119
    mov	w8, #2                          ; =0x2
    csel	x19, x8, x9, eq
    ldr	x8, [x4, #112]
    cmp	x19, x8
    b.ne	LBB7_23
; %bb.2:                                ; %next.310
    ldrb	w8, [x20, #4]!
    cbz	w8, LBB7_6
; %bb.3:                                ; %next.58.i
    mov	x21, x3
    mov	x24, x2
    mov	x23, x5
    mov	x25, x4
    mov	x26, x0
    mov	x27, x1
Lloh40:
    adrp	x1, _reservation_acquire@PAGE
Lloh41:
    add	x1, x1, _reservation_acquire@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbnz	x0, LBB7_23
; %bb.4:                                ; %next.66.i
Lloh42:
    adrp	x1, _reservation_release@PAGE
Lloh43:
    add	x1, x1, _reservation_release@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB7_7
; %bb.5:
    mov	w8, #0                          ; =0x0
    mov	w9, #2                          ; =0x2
    b	LBB7_9
LBB7_6:
    mov	x9, #0                          ; =0x0
    b	LBB7_10
LBB7_7:                                 ; %next.74.i
Lloh44:
    adrp	x1, _reservation_full@PAGE
Lloh45:
    add	x1, x1, _reservation_full@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    cbz	x0, LBB7_23
; %bb.8:
    mov	w8, #1                          ; =0x1
    mov	w9, #3                          ; =0x3
LBB7_9:                                 ; %next.322
    mov	x1, x27
    mov	x0, x26
    mov	x4, x25
    mov	x5, x23
    mov	x2, x24
    mov	x3, x21
LBB7_10:                                ; %next.322
    ldr	x10, [x4, #120]
    orr	x9, x10, x9
    cmp	x10, #3
    csinc	w8, w8, wzr, ne
    mov	w10, #4                         ; =0x4
    cmp	x9, #3
    csel	x9, x10, x9, eq
    cmp	w8, #0
    mov	w8, #3                          ; =0x3
    csel	x20, x8, x9, ne
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_23
; %bb.11:                               ; %next.349
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB7_23
; %bb.12:                               ; %next.356
    cmp	x22, #1
    b.hi	LBB7_23
; %bb.13:                               ; %next.100.i
    lsl	x27, x3, #3
    add	x8, x2, x27
    ldur	x9, [x8, #-24]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	LBB7_23
; %bb.14:                               ; %next.111.i
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB7_23
; %bb.15:                               ; %next.121.i
    mov	x24, x5
    mov	x26, x4
    mov	x21, x0
    cbz	x22, LBB7_18
; %bb.16:                               ; %next.123.i
    mov	x22, x2
    ldr	x0, [x2, #40]
    mov	x23, x1
    bl	_asmx_literal
    cbz	x0, LBB7_23
; %bb.17:                               ; %next.135.i
    mov	x1, x23
    ldr	x8, [x23]
    mov	x2, x22
    cbnz	x8, LBB7_23
LBB7_18:                                ; %reserve_address.exit
    mov	x25, x1
    mov	x23, x2
    add	x8, x2, x27
    ldur	x0, [x8, #-16]
    bl	_asmx_rv_register
    cbz	x0, LBB7_23
; %bb.19:                               ; %next.366
    mov	x22, x0
    ldr	x1, [x26, #96]
    bl	_asmx_streq
    cbz	x0, LBB7_23
; %bb.20:                               ; %next.375
    ldr	x0, [x23, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB7_23
; %bb.21:                               ; %next.382
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB7_23
; %bb.22:                               ; %next.388
    mov	x27, x0
    mov	x1, x22
    bl	_asmx_streq
    cbz	x0, LBB7_25
LBB7_23:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB7_24:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB7_25:                                ; %next.395
    ldr	x0, [x23, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB7_23
; %bb.26:                               ; %next.402
    mov	x23, x0
    cbz	x24, LBB7_28
; %bb.27:                               ; %next.404
    ldr	x1, [x26, #128]
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB7_23
LBB7_28:                                ; %bb.emit
    mov	w8, #3                          ; =0x3
    dup.2d	v0, x27
    str	x8, [x26, #88]
Lloh46:
    adrp	x8, lCPI7_0@PAGE
Lloh47:
    ldr	q1, [x8, lCPI7_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh48:
    adrp	x8, lCPI7_1@PAGE
Lloh49:
    ldr	q2, [x8, lCPI7_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh50:
    adrp	x8, lCPI7_2@PAGE
Lloh51:
    ldr	q3, [x8, lCPI7_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh52:
    adrp	x8, lCPI7_3@PAGE
Lloh53:
    ldr	q4, [x8, lCPI7_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #136]
Lloh54:
    adrp	x8, _reservation_observed@PAGE
Lloh55:
    add	x8, x8, _reservation_observed@PAGEOFF
    str	x8, [sp]
Lloh56:
    adrp	x2, _reservation_received@PAGE
Lloh57:
    add	x2, x2, _reservation_received@PAGEOFF
Lloh58:
    adrp	x7, _reservation_cas@PAGE
Lloh59:
    add	x7, x7, _reservation_cas@PAGEOFF
    mov	x0, x21
    mov	x1, x25
    mov	x3, x22
    mov	x4, x23
    mov	x5, x19
    mov	x6, x20
    bl	_asmx_native_atomic_emit
Lloh60:
    adrp	x1, _reservation_status@PAGE
Lloh61:
    add	x1, x1, _reservation_status@PAGEOFF
    mov	x2, x25
    mov	x3, x27
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB7_24
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdrp	Lloh48, Lloh50
    .loh AdrpLdr	Lloh48, Lloh49
    .loh AdrpAdrp	Lloh46, Lloh48
    .loh AdrpLdr	Lloh46, Lloh47
    .cfi_endproc
                                        ; -- End function
    .globl	_reserve_gp                     ; -- Begin function reserve_gp
    .p2align	2
_reserve_gp:                            ; @reserve_gp
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #2
    b.ne	LBB8_3
; %bb.1:                                ; %bb.a64
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.hs	LBB8_4
; %bb.2:                                ; %common.ret
    mov	x0, #0                          ; =0x0
    ret
LBB8_3:                                 ; %next.459
    b	_asmx_rv_register
LBB8_4:                                 ; %next.475
    b	_asmx_arm_register
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function reserve_prepare
lCPI9_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI9_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI9_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI9_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_reserve_prepare
    .p2align	2
_reserve_prepare:                       ; @reserve_prepare
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x1, #6
    b.ne	LBB9_4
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
    mov	x20, x3
    mov	x19, x2
    mov	x22, x0
    mov	x21, x4
    ldr	x23, [x0]
Lloh62:
    adrp	x24, _reservation_alu@PAGE
Lloh63:
    add	x24, x24, _reservation_alu@PAGEOFF
LBB9_2:                                 ; %next.501
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	_asmx_streq
    cbnz	x0, LBB9_5
; %bb.3:                                ; %bb.next
                                        ;   in Loop: Header=BB9_2 Depth=1
    ldrb	w8, [x24, #8]!
    cbnz	w8, LBB9_2
    b	LBB9_10
LBB9_4:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB9_5:                                 ; %bb.registers
    ldr	x0, [x22, #8]
    cmp	x20, #2
    b.ne	LBB9_8
; %bb.6:                                ; %bb.a64.i
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	LBB9_10
; %bb.7:                                ; %next.475.i
    mov	x2, x21
    bl	_asmx_arm_register
    cbnz	x0, LBB9_9
    b	LBB9_10
LBB9_8:                                 ; %next.459.i
    bl	_asmx_rv_register
    cbz	x0, LBB9_10
LBB9_9:                                 ; %next.521
    ldr	x1, [x19, #96]
    mov	x24, x0
    bl	_asmx_streq
    cbz	x0, LBB9_12
LBB9_10:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB9_11:
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB9_12:                                ; %next.530
    ldr	x0, [x22, #24]
    cmp	x20, #2
    b.ne	LBB9_15
; %bb.13:                               ; %bb.a64.i40
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	LBB9_10
; %bb.14:                               ; %next.475.i44
    mov	x2, x21
    bl	_asmx_arm_register
    b	LBB9_16
LBB9_15:                                ; %next.459.i37
    bl	_asmx_rv_register
LBB9_16:                                ; %reserve_gp.exit47
    cbz	x0, LBB9_10
; %bb.17:                               ; %next.541
    ldr	x23, [x19, #104]
    mov	x1, x23
    bl	_asmx_streq
    cbz	x0, LBB9_19
LBB9_18:                                ; %bb.keep
    mov	x0, #0                          ; =0x0
    dup.2d	v0, x24
    mov	w8, #2                          ; =0x2
    str	x8, [x19, #88]
Lloh64:
    adrp	x8, lCPI9_0@PAGE
Lloh65:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh66:
    adrp	x8, lCPI9_1@PAGE
Lloh67:
    ldr	q2, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh68:
    adrp	x8, lCPI9_2@PAGE
Lloh69:
    ldr	q3, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh70:
    adrp	x8, lCPI9_3@PAGE
Lloh71:
    ldr	q4, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #128]
    b	LBB9_11
LBB9_19:                                ; %next.550
    ldr	x0, [x22, #40]
    mov	x1, x20
    mov	x2, x21
    bl	_reserve_gp
    cbz	x0, LBB9_10
; %bb.20:                               ; %next.561
    mov	x1, x23
    bl	_asmx_streq
    cbnz	x0, LBB9_18
    b	LBB9_10
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdrp	Lloh68, Lloh70
    .loh AdrpLdr	Lloh68, Lloh69
    .loh AdrpAdrp	Lloh66, Lloh68
    .loh AdrpLdr	Lloh66, Lloh67
    .loh AdrpAdrp	Lloh64, Lloh66
    .loh AdrpLdr	Lloh64, Lloh65
    .cfi_endproc
                                        ; -- End function
    .globl	_reserve_retry                  ; -- Begin function reserve_retry
    .p2align	2
_reserve_retry:                         ; @reserve_retry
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
    mov	x21, x4
    mov	x22, x3
    mov	x19, x2
    mov	x24, x1
    mov	x20, x0
    ldr	x23, [x0]
Lloh72:
    adrp	x8, _reservation_cbnz@PAGE
Lloh73:
    add	x8, x8, _reservation_cbnz@PAGEOFF
Lloh74:
    adrp	x9, _reservation_bnez@PAGE
Lloh75:
    add	x9, x9, _reservation_bnez@PAGEOFF
    cmp	x3, #2
    csel	x1, x9, x8, ne
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB10_4
; %bb.1:                                ; %next.597
    cmp	x24, #4
    b.ne	LBB10_17
; %bb.2:                                ; %next.601
    ldr	x0, [x20, #8]
    cmp	x22, #2
    b.eq	LBB10_11
; %bb.3:                                ; %next.459.i
    bl	_asmx_rv_register
    cbnz	x0, LBB10_13
    b	LBB10_17
LBB10_4:                                ; %bb.explicit
    cmp	x24, #6
    ccmp	x22, #2, #4, eq
    b.eq	LBB10_17
; %bb.5:                                ; %next.629
Lloh76:
    adrp	x1, _reservation_bne@PAGE
Lloh77:
    add	x1, x1, _reservation_bne@PAGEOFF
    mov	x0, x23
    bl	_asmx_streq
    cbz	x0, LBB10_17
; %bb.6:                                ; %next.637
    ldr	x0, [x20, #8]
    bl	_asmx_rv_register
    cbz	x0, LBB10_17
; %bb.7:                                ; %next.644
    mov	x21, x0
    ldr	x0, [x20, #24]
    bl	_asmx_rv_register
    cbz	x0, LBB10_17
; %bb.8:                                ; %next.651
    ldrb	w8, [x21]
    cmp	w8, #48
    cset	w9, eq
    ldrb	w10, [x0]
    cmp	w10, #48
    cset	w10, ne
    eor	w9, w9, w10
    tbnz	w9, #0, LBB10_17
; %bb.9:                                ; %next.664
    cmp	w8, #48
    csel	x0, x0, x21, eq
    ldr	x1, [x19, #136]
    bl	_asmx_streq
    cbz	x0, LBB10_17
; %bb.10:
    mov	w8, #40                         ; =0x28
    b	LBB10_15
LBB10_11:                               ; %bb.a64.i
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	LBB10_17
; %bb.12:                               ; %next.475.i
    mov	x2, x21
    bl	_asmx_arm_register
    cbz	x0, LBB10_17
LBB10_13:                               ; %next.612
    ldr	x1, [x19, #136]
    bl	_asmx_streq
    cbz	x0, LBB10_17
; %bb.14:
    mov	w8, #24                         ; =0x18
LBB10_15:                               ; %bb.target
    ldr	x0, [x20, x8]
    ldr	x1, [x19, #80]
    bl	_asmx_streq
    cbz	x0, LBB10_17
; %bb.16:                               ; %next.688
    ldr	x0, [x19, #80]
    bl	_free
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	q0, [x19, #80]
    b	LBB10_18
LBB10_17:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB10_18:                               ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh74, Lloh75
    .loh AdrpAdd	Lloh72, Lloh73
    .loh AdrpAdd	Lloh76, Lloh77
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_rv_reservation      ; -- Begin function asmx_lower_rv_reservation
    .p2align	2
_asmx_lower_rv_reservation:             ; @asmx_lower_rv_reservation
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x1
    ldr	x9, [x4, #88]
    cmp	x9, #3
    b.ne	LBB11_2
; %bb.1:                                ; %bb.retry
    mov	x0, x2
    mov	x1, x3
    mov	x2, x4
    mov	x3, x5
    mov	x4, x8
    b	_reserve_retry
LBB11_2:                                ; %next.704
    ldr	x10, [x2]
    ldr	h0, [x10]
    ushll.8h	v0, v0, #0
    ushll.4s	v0, v0, #0
    movi.2d	v1, #0000000000000000
    mov.b	v1[0], v0[0]
    mov.s	w11, v0[1]
    mov.b	v1[1], w11
    fmov	w11, s0
    fmov	x12, d1
    mov	w13, #29292                     ; =0x726c
    cmp	x12, x13
    mov	w13, #25459                     ; =0x6373
    ccmp	w12, w13, #4, ne
    b.ne	LBB11_7
; %bb.3:                                ; %next.717
    ldrb	w10, [x10, #2]
    cmp	w10, #46
    b.ne	LBB11_7
; %bb.4:                                ; %next.723
    mov	w10, #29292                     ; =0x726c
    cmp	x12, x10
    b.ne	LBB11_12
; %bb.5:                                ; %bb.load
    cbnz	x9, LBB11_14
; %bb.6:                                ; %next.746
    mov	x1, x8
    b	_reserve_load
LBB11_7:                                ; %bb.other
    cmp	x9, #1
    b.eq	LBB11_11
; %bb.8:                                ; %bb.other
    cbnz	x9, LBB11_14
; %bb.9:                                ; %next.767
    cmp	w11, #46
    b.ne	LBB11_15
; %bb.10:
    mov	x0, #0                          ; =0x0
    ret
LBB11_11:                               ; %bb.prepare
    mov	x0, x2
    mov	x1, x3
    mov	x2, x4
    mov	x3, x5
    mov	x4, x8
    b	_reserve_prepare
LBB11_12:                               ; %next.725
    cbz	x9, LBB11_14
; %bb.13:                               ; %next.727
    cmp	x9, #2
    cset	w5, eq
    mov	x1, x8
    b	_reserve_store
LBB11_14:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB11_15:                               ; %next.773
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    ldr	x0, [x4, #80]
    mov	x19, x4
    bl	_free
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	q0, [x19, #80]
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function reserve_arm_memory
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
    .globl	_reserve_arm_memory
    .p2align	2
_reserve_arm_memory:                    ; @reserve_arm_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	w8, #6                          ; =0x6
    mov	w9, #8                          ; =0x8
    cmp	x6, #0
    csel	x8, x9, x8, eq
    cmp	x3, x8
    b.ne	LBB12_4
; %bb.1:                                ; %next.818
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
    mov	x8, x2
    ldr	x9, [x8, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB12_32
; %bb.2:                                ; %next.825
    cbz	x6, LBB12_5
; %bb.3:
    mov	w9, #24                         ; =0x18
    b	LBB12_7
LBB12_4:
    mov	x0, #-1                         ; =0xffffffffffffffff
    ret
LBB12_5:                                ; %next.827
    ldr	x9, [x2, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB12_32
; %bb.6:
    mov	w9, #40                         ; =0x28
LBB12_7:                                ; %bb.shape
    ldr	x10, [x9, x2]
    ldrb	w10, [x10]
    cmp	w10, #91
    b.ne	LBB12_32
; %bb.8:                                ; %next.844
    ldr	x8, [x8, x9]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	LBB12_32
; %bb.9:                                ; %next.854
    mov	x22, x5
    mov	x28, x6
    mov	x25, x7
    mov	x26, x4
    mov	x19, x0
    mov	x21, x2
    add	x27, x2, #8
    ldr	x0, [x27, x9]
    mov	x2, x1
    mov	w1, #120                        ; =0x78
    mov	x20, x2
    bl	_asmx_arm_register
    cbz	x0, LBB12_32
; %bb.10:                               ; %next.869
    mov	w8, #8                          ; =0x8
    mov	w9, #24                         ; =0x18
    cmp	x28, #0
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x21]
    ldrb	w24, [x8]
    sub	w9, w24, #121
    cmn	w9, #2
    b.lo	LBB12_32
; %bb.11:                               ; %next.885
    mov	x23, x0
    mov	x0, x8
    mov	x1, x24
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB12_32
; %bb.12:                               ; %next.894
    str	x0, [sp, #8]                    ; 8-byte Spill
    mov	x0, x22
    bl	_strlen
    ldr	x8, [x21]
    add	x10, x8, x0
    ldrb	w11, [x10]
    cmp	w24, #119
    mov	w8, #2                          ; =0x2
    cinc	x22, x8, ne
    cbz	w11, LBB12_17
; %bb.13:                               ; %next.906
    cmp	w24, #119
    b.ne	LBB12_32
; %bb.14:                               ; %next.908
    mov	x8, x26
    mov	x0, x23
    mov	x9, x28
    cmp	w11, #104
    b.eq	LBB12_16
; %bb.15:                               ; %next.908
    cmp	w11, #98
    b.ne	LBB12_32
LBB12_16:                               ; %next.917
    cmp	w11, #104
    cset	w22, eq
    ldrb	w10, [x10, #1]
    cbnz	w10, LBB12_32
    b	LBB12_18
LBB12_17:
    mov	x8, x26
    mov	x0, x23
    mov	x9, x28
LBB12_18:                               ; %bb.apply
    ldr	x28, [x8, #88]
    cbz	x9, LBB12_25
; %bb.19:                               ; %next.929
    cbnz	x28, LBB12_32
; %bb.20:                               ; %next.931
    ldr	x8, [x8, #80]
    cbz	x8, LBB12_32
; %bb.21:                               ; %next.935
    ldr	x21, [sp, #8]                   ; 8-byte Reload
    ldrb	w8, [x21]
    cmp	w8, #48
    b.eq	LBB12_32
; %bb.22:                               ; %next.941
    mov	x1, x0
    mov	x0, x21
    bl	_asmx_streq
    cbnz	x0, LBB12_32
; %bb.23:                               ; %next.948
    mov	w8, #1                          ; =0x1
    str	x8, [x26, #88]
    dup.2d	v0, x23
Lloh78:
    adrp	x8, lCPI12_0@PAGE
Lloh79:
    ldr	q1, [x8, lCPI12_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh80:
    adrp	x8, lCPI12_1@PAGE
Lloh81:
    ldr	q3, [x8, lCPI12_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh82:
    adrp	x8, lCPI12_2@PAGE
Lloh83:
    ldr	q5, [x8, lCPI12_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh84:
    adrp	x8, lCPI12_3@PAGE
Lloh85:
    ldr	q7, [x8, lCPI12_3@PAGEOFF]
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
    stp	d0, d2, [x26, #96]
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w22
    mov	x6, x25
    dup.2d	v2, x25
    ushl.2d	v1, v2, v1
    ushl.2d	v3, v2, v3
    ushl.2d	v4, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v4
    uzp1.4s	v1, v3, v1
    uzp1.8h	v1, v1, v2
    xtn.8b	v1, v1
    stp	d0, d1, [x26, #112]
    str	xzr, [sp]
Lloh86:
    adrp	x2, _reservation_observed@PAGE
Lloh87:
    add	x2, x2, _reservation_observed@PAGEOFF
Lloh88:
    adrp	x4, _reservation_zero@PAGE
Lloh89:
    add	x4, x4, _reservation_zero@PAGEOFF
Lloh90:
    adrp	x7, _reservation_load@PAGE
Lloh91:
    add	x7, x7, _reservation_load@PAGEOFF
    mov	x0, x19
    mov	x1, x20
    mov	x3, x23
    mov	x5, x22
    bl	_asmx_native_atomic_emit
Lloh92:
    adrp	x8, _reservation_lr32@PAGE
Lloh93:
    add	x8, x8, _reservation_lr32@PAGEOFF
Lloh94:
    adrp	x9, _reservation_lr64@PAGE
Lloh95:
    add	x9, x9, _reservation_lr64@PAGEOFF
    cmp	w24, #120
    csel	x1, x9, x8, eq
    mov	x2, x20
    mov	x3, x21
LBB12_24:
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB12_33
LBB12_25:                               ; %bb.store
    cbz	x28, LBB12_32
; %bb.26:                               ; %next.1001
    ldr	x9, [x8, #112]
    cmp	x9, x22
    b.ne	LBB12_32
; %bb.27:                               ; %next.1008
    ldr	x1, [x8, #96]
    bl	_asmx_streq
    cbz	x0, LBB12_32
; %bb.28:                               ; %next.1017
    ldr	x0, [x27]
    mov	w1, #119                        ; =0x77
    mov	x2, x20
    bl	_asmx_arm_register
    cbz	x0, LBB12_32
; %bb.29:                               ; %next.1027
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	LBB12_32
; %bb.30:                               ; %next.1033
    mov	x24, x0
    ldr	x1, [sp, #8]                    ; 8-byte Reload
    bl	_asmx_streq
    cbnz	x0, LBB12_32
; %bb.31:                               ; %next.1040
    mov	x0, x24
    mov	x1, x23
    bl	_asmx_streq
    cbz	x0, LBB12_34
LBB12_32:
    mov	x0, #-1                         ; =0xffffffffffffffff
LBB12_33:
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB12_34:                               ; %next.1047
    cmp	x28, #2
    b.ne	LBB12_36
; %bb.35:                               ; %next.1051
    ldr	x0, [x26, #128]
    ldr	x1, [sp, #8]                    ; 8-byte Reload
    bl	_asmx_streq
    cbz	x0, LBB12_32
LBB12_36:                               ; %bb.exchange
    ldr	x8, [x26, #120]
    orr	x8, x8, x25
    mov	w9, #4                          ; =0x4
    cmp	x8, #3
    csel	x6, x9, x8, eq
    mov	w8, #3                          ; =0x3
    dup.2d	v0, x24
    str	x8, [x26, #88]
Lloh96:
    adrp	x8, lCPI12_0@PAGE
Lloh97:
    ldr	q1, [x8, lCPI12_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh98:
    adrp	x8, lCPI12_1@PAGE
Lloh99:
    ldr	q2, [x8, lCPI12_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh100:
    adrp	x8, lCPI12_2@PAGE
Lloh101:
    ldr	q3, [x8, lCPI12_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh102:
    adrp	x8, lCPI12_3@PAGE
Lloh103:
    ldr	q4, [x8, lCPI12_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x26, #136]
Lloh104:
    adrp	x8, _reservation_observed@PAGE
Lloh105:
    add	x8, x8, _reservation_observed@PAGEOFF
    str	x8, [sp]
Lloh106:
    adrp	x2, _reservation_received@PAGE
Lloh107:
    add	x2, x2, _reservation_received@PAGEOFF
Lloh108:
    adrp	x7, _reservation_cas@PAGE
Lloh109:
    add	x7, x7, _reservation_cas@PAGEOFF
    mov	x0, x19
    mov	x1, x20
    mov	x3, x23
    ldr	x4, [sp, #8]                    ; 8-byte Reload
    mov	x5, x22
    bl	_asmx_native_atomic_emit
Lloh110:
    adrp	x1, _reservation_status@PAGE
Lloh111:
    add	x1, x1, _reservation_status@PAGEOFF
    mov	x2, x20
    mov	x3, x24
    b	LBB12_24
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpLdr	Lloh84, Lloh85
    .loh AdrpAdrp	Lloh82, Lloh84
    .loh AdrpLdr	Lloh82, Lloh83
    .loh AdrpAdrp	Lloh80, Lloh82
    .loh AdrpLdr	Lloh80, Lloh81
    .loh AdrpAdrp	Lloh78, Lloh80
    .loh AdrpLdr	Lloh78, Lloh79
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpAdd	Lloh108, Lloh109
    .loh AdrpAdd	Lloh106, Lloh107
    .loh AdrpAdd	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdrp	Lloh100, Lloh102
    .loh AdrpLdr	Lloh100, Lloh101
    .loh AdrpAdrp	Lloh98, Lloh100
    .loh AdrpLdr	Lloh98, Lloh99
    .loh AdrpAdrp	Lloh96, Lloh98
    .loh AdrpLdr	Lloh96, Lloh97
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_arm_reservation     ; -- Begin function asmx_lower_arm_reservation
    .p2align	2
_asmx_lower_arm_reservation:            ; @asmx_lower_arm_reservation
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
    mov	x19, x1
    ldr	x26, [x4, #88]
    cmp	x26, #3
    b.ne	LBB13_2
; %bb.1:                                ; %bb.retry
    mov	x0, x2
    mov	x1, x3
    mov	x2, x4
    mov	w3, #2                          ; =0x2
    mov	x4, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_reserve_retry
LBB13_2:                                ; %next.1120
    mov	x20, x0
    mov	x24, x3
    mov	x25, x4
    mov	x23, x2
    ldr	x22, [x2]
Lloh112:
    adrp	x21, _reservation_a64_ldxr@PAGE
Lloh113:
    add	x21, x21, _reservation_a64_ldxr@PAGEOFF
    mov	x0, x22
    mov	x1, x21
    mov	w2, #4                          ; =0x4
    bl	_strncmp
    cbz	w0, LBB13_10
; %bb.3:                                ; %next.1131
Lloh114:
    adrp	x21, _reservation_a64_ldaxr@PAGE
Lloh115:
    add	x21, x21, _reservation_a64_ldaxr@PAGEOFF
    mov	x0, x22
    mov	x1, x21
    mov	w2, #5                          ; =0x5
    bl	_strncmp
    cbz	w0, LBB13_11
; %bb.4:                                ; %next.1140
Lloh116:
    adrp	x21, _reservation_a64_stxr@PAGE
Lloh117:
    add	x21, x21, _reservation_a64_stxr@PAGEOFF
    mov	x0, x22
    mov	x1, x21
    mov	w2, #4                          ; =0x4
    bl	_strncmp
    cbz	w0, LBB13_12
; %bb.5:                                ; %next.1149
Lloh118:
    adrp	x21, _reservation_a64_stlxr@PAGE
Lloh119:
    add	x21, x21, _reservation_a64_stlxr@PAGEOFF
    mov	x0, x22
    mov	x1, x21
    mov	w2, #5                          ; =0x5
    bl	_strncmp
    cbz	w0, LBB13_13
; %bb.6:                                ; %next.1158
    cmp	x26, #1
    mov	x2, x25
    b.eq	LBB13_15
; %bb.7:                                ; %next.1158
    cbnz	x26, LBB13_16
; %bb.8:                                ; %next.1164
    ldrb	w8, [x22]
    cmp	w8, #46
    b.ne	LBB13_17
; %bb.9:
    mov	x0, #0                          ; =0x0
    b	LBB13_18
LBB13_10:
    mov	x7, #0                          ; =0x0
    mov	w6, #1                          ; =0x1
    b	LBB13_14
LBB13_11:
    mov	w6, #1                          ; =0x1
    mov	w7, #1                          ; =0x1
    b	LBB13_14
LBB13_12:
    mov	x6, #0                          ; =0x0
    mov	x7, #0                          ; =0x0
    b	LBB13_14
LBB13_13:
    mov	x6, #0                          ; =0x0
    mov	w7, #2                          ; =0x2
LBB13_14:                               ; %bb.emit
    mov	x4, x25
    mov	x3, x24
    mov	x2, x23
    mov	x0, x20
    mov	x1, x19
    mov	x5, x21
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_reserve_arm_memory
LBB13_15:                               ; %bb.alu
    mov	x1, x24
    mov	x0, x23
    mov	w3, #2                          ; =0x2
    mov	x4, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_reserve_prepare
LBB13_16:
    mov	x0, #-1                         ; =0xffffffffffffffff
    b	LBB13_18
LBB13_17:                               ; %next.1170
    ldr	x0, [x2, #80]
    mov	x19, x2
    bl	_free
    mov	x0, #0                          ; =0x0
    movi.2d	v0, #0000000000000000
    str	q0, [x19, #80]
LBB13_18:                               ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh116, Lloh117
    .loh AdrpAdd	Lloh118, Lloh119
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_reservation_alu                ; @reservation_alu
_reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"

    .globl	_reservation_acquire            ; @reservation_acquire
_reservation_acquire:
    .asciz	".aq"

    .globl	_reservation_release            ; @reservation_release
_reservation_release:
    .asciz	".rl"

    .globl	_reservation_full               ; @reservation_full
_reservation_full:
    .asciz	".aqrl"

    .globl	_reservation_bnez               ; @reservation_bnez
_reservation_bnez:
    .asciz	"bnez"

    .globl	_reservation_bne                ; @reservation_bne
_reservation_bne:
    .asciz	"bne"

    .globl	_reservation_cbnz               ; @reservation_cbnz
_reservation_cbnz:
    .asciz	"cbnz"

    .globl	_reservation_a64_ldxr           ; @reservation_a64_ldxr
_reservation_a64_ldxr:
    .asciz	"ldxr"

    .globl	_reservation_a64_ldaxr          ; @reservation_a64_ldaxr
_reservation_a64_ldaxr:
    .asciz	"ldaxr"

    .globl	_reservation_a64_stxr           ; @reservation_a64_stxr
_reservation_a64_stxr:
    .asciz	"stxr"

    .globl	_reservation_a64_stlxr          ; @reservation_a64_stlxr
_reservation_a64_stlxr:
    .asciz	"stlxr"

    .globl	_reservation_load               ; @reservation_load
_reservation_load:
    .asciz	"load"

    .globl	_reservation_cas                ; @reservation_cas
_reservation_cas:
    .asciz	"cas"

    .globl	_reservation_zero               ; @reservation_zero
_reservation_zero:
    .asciz	"0"

    .globl	_reservation_observed           ; @reservation_observed
_reservation_observed:
    .asciz	"__asmx_lr_value"

    .globl	_reservation_received           ; @reservation_received
_reservation_received:
    .asciz	"__asmx_sc_value"

    .globl	_reservation_lr64               ; @reservation_lr64
_reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"

    .globl	_reservation_lr32               ; @reservation_lr32
_reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"

    .globl	_reservation_lr32s              ; @reservation_lr32s
_reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"

    .globl	_reservation_status             ; @reservation_status
_reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"

.subsections_via_symbols
