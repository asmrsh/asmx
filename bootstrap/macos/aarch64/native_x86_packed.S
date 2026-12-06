    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_packed_operand                 ; -- Begin function packed_operand
    .p2align	2
_packed_operand:                        ; @packed_operand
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
    cmp	w8, #37
    b.ne	LBB0_4
; %bb.1:                                ; %next.7
    ldrb	w8, [x0, #1]
    sub	x19, x8, #120
    cmp	x19, #1
    b.hi	LBB0_4
; %bb.2:                                ; %next.15
    ldr	h0, [x0, #2]
    movi	d1, #0x0000000000ffff
    and.8b	v0, v0, v1
    fmov	x8, d0
    mov	w9, #28013                      ; =0x6d6d
    cmp	x8, x9
    b.ne	LBB0_4
; %bb.3:                                ; %next.21
    ldrb	w8, [x0, #4]!
    sub	w8, w8, #58
    cmn	w8, #10
    b.hs	LBB0_6
LBB0_4:
    mov	x0, #0                          ; =0x0
LBB0_5:                                 ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB0_6:                                 ; %next.31
    mov	x20, x1
    bl	_asmx_literal
    cbz	x0, LBB0_5
; %bb.7:                                ; %next.38
    ldr	x0, [x20]
    strb	w19, [x20, #64]
    bl	_asmx_x86_packed_name
    b	LBB0_5
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function packed_copy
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
    .globl	_packed_copy
    .p2align	2
_packed_copy:                           ; @packed_copy
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	d9, d8, [sp, #-80]!             ; 16-byte Folded Spill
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
    .cfi_offset b8, -72
    .cfi_offset b9, -80
    mov	x19, x2
    mov	x20, x1
    mov	x22, #0                         ; =0x0
    mov	w8, #4                          ; =0x4
    mov	w9, #2                          ; =0x2
    cmp	x4, #0
    csel	x23, x9, x8, eq
    dup.2d	v0, x2
Lloh0:
    adrp	x8, lCPI1_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh2:
    adrp	x8, lCPI1_1@PAGE
Lloh3:
    ldr	q3, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh4:
    adrp	x8, lCPI1_2@PAGE
Lloh5:
    ldr	q5, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh6:
    adrp	x8, lCPI1_3@PAGE
Lloh7:
    ldr	q7, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v8, v0
    dup.2d	v0, x3
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v9, v0
Lloh8:
    adrp	x8, _packed_copy_word@PAGE
Lloh9:
    add	x8, x8, _packed_copy_word@PAGEOFF
Lloh10:
    adrp	x9, _packed_zero_word@PAGE
Lloh11:
    add	x9, x9, _packed_zero_word@PAGEOFF
    cmp	x3, #0
    csel	x21, x9, x8, eq
LBB1_1:                                 ; %next.61
                                        ; =>This Inner Loop Header: Depth=1
    movi.2d	v0, #0000000000000000
    mov.b	v0[0], w22
    stp	d0, d8, [x20]
    str	d9, [x20, #16]
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
    add	x22, x22, #1
    cmp	x23, x22
    b.ne	LBB1_1
; %bb.2:                                ; %bb.complete
    mov	w0, #1                          ; =0x1
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
    ret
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
    .cfi_endproc
                                        ; -- End function
    .globl	_packed_access                  ; -- Begin function packed_access
    .p2align	2
_packed_access:                         ; @packed_access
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
    mov	x21, x6
    mov	x22, x5
    mov	x20, x4
    mov	x19, x1
    mov	x1, x2
    mov	x2, x3
    mov	x3, x19
    bl	_asmx_x86_address
    cbz	x0, LBB2_2
; %bb.1:                                ; %next.104
    ldp	x8, x9, [x19, #16]
Lloh12:
    adrp	x10, _packed_shapes@PAGE
Lloh13:
    add	x10, x10, _packed_shapes@PAGEOFF
    add	x10, x10, x22, lsl #3
Lloh14:
    adrp	x11, _packed_vstore@PAGE
Lloh15:
    add	x11, x11, _packed_vstore@PAGEOFF
Lloh16:
    adrp	x12, _packed_vload@PAGE
Lloh17:
    add	x12, x12, _packed_vload@PAGEOFF
    cmp	x21, #0
    csel	x2, x12, x11, eq
    csel	x4, x20, x8, eq
    csel	x5, x8, x9, eq
    csel	x6, x9, x20, eq
    add	x3, x10, #48
    mov	x1, x19
    mov	x7, #0                          ; =0x0
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_asmx_expand_native_vector
LBB2_2:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_lower_x86_packed          ; -- Begin function asmx_lower_x86_packed
    .p2align	2
_asmx_lower_x86_packed:                 ; @asmx_lower_x86_packed
    .cfi_startproc
; %bb.0:                                ; %entry
    sub	sp, sp, #128
    stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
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
    .cfi_offset w27, -88
    .cfi_offset w28, -96
    mov	x22, x3
    mov	x24, x2
    mov	x19, x1
    mov	x20, x0
    ldr	x21, [x2]
Lloh18:
    adrp	x1, _packed_vzero@PAGE
Lloh19:
    add	x1, x1, _packed_vzero@PAGEOFF
    mov	x0, x21
    bl	_asmx_streq
    cbz	x0, LBB3_4
; %bb.1:                                ; %bb.zero_all_upper
    cmp	x22, #1
    b.ne	LBB3_5
; %bb.2:                                ; %next.635.preheader
    mov	x0, #0                          ; =0x0
    bl	_asmx_x86_packed_name
    mov	x3, x0
Lloh20:
    adrp	x21, _packed_zero_upper@PAGE
Lloh21:
    add	x21, x21, _packed_zero_upper@PAGEOFF
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #1                          ; =0x1
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #2                          ; =0x2
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #3                          ; =0x3
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #4                          ; =0x4
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #5                          ; =0x5
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #6                          ; =0x6
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #7                          ; =0x7
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #8                          ; =0x8
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #9                          ; =0x9
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #10                         ; =0xa
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #11                         ; =0xb
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #12                         ; =0xc
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #13                         ; =0xd
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #14                         ; =0xe
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	_asmx_render
    mov	x20, x0
    mov	w0, #15                         ; =0xf
    bl	_asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
LBB3_3:                                 ; %common.ret
    bl	_asmx_render
    mov	w0, #1                          ; =0x1
    b	LBB3_6
LBB3_4:                                 ; %next.167
    cmp	x22, #4
    b.hs	LBB3_7
LBB3_5:
    mov	x0, #0                          ; =0x0
LBB3_6:                                 ; %common.ret
    ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
    add	sp, sp, #128
    ret
LBB3_7:                                 ; %next.171
    mov	x8, x21
    ldrb	w28, [x8], #1
    cmp	w28, #118
    csel	x0, x21, x8, ne
Lloh22:
    adrp	x1, _packed_operations@PAGE
Lloh23:
    add	x1, x1, _packed_operations@PAGEOFF
    mov	w2, #10                         ; =0xa
    bl	_asmx_x86_find
    cbz	x0, LBB3_6
; %bb.8:                                ; %next.187
    ldrb	w25, [x0, #8]
    cbz	w25, LBB3_23
; %bb.9:                                ; %next.193
    cmp	w28, #118
    cset	w8, eq
    cmp	w25, #9
    cset	w9, ne
    cset	w10, eq
    ands	w23, w8, w9
    mov	x8, #-4                         ; =0xfffffffffffffffc
    mov	x9, #-6                         ; =0xfffffffffffffffa
    csel	x8, x9, x8, ne
    add	x21, x8, x22
    cmp	x21, #7
    b.hi	LBB3_5
; %bb.10:                               ; %next.209
    add	x26, x21, #1
    add	x27, x24, #8
    ldr	x8, [x27, x26, lsl #3]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_5
; %bb.11:                               ; %next.226
    ldrb	w8, [x0, #9]
    stp	x8, x10, [sp, #8]               ; 16-byte Folded Spill
    lsl	x22, x22, #3
    add	x8, x24, x22
    ldur	x0, [x8, #-8]
    mov	x1, x19
    bl	_packed_operand
    str	x0, [sp, #24]                   ; 8-byte Spill
    cbz	x0, LBB3_6
; %bb.12:                               ; %next.240
    ldrb	w8, [x19, #64]
    cmp	w28, #118
    b.eq	LBB3_14
; %bb.13:                               ; %next.240
    tbnz	w8, #0, LBB3_5
LBB3_14:                                ; %next.249
    str	x8, [sp]                        ; 8-byte Spill
    cbz	x21, LBB3_42
; %bb.15:
Lloh24:
    adrp	x4, _packed_memory_input@PAGE
Lloh25:
    add	x4, x4, _packed_memory_input@PAGEOFF
LBB3_16:                                ; %bb.second_operand
    cmp	w25, #9
    ldr	x8, [sp, #24]                   ; 8-byte Reload
    csel	x0, x4, x8, eq
    tbz	w23, #0, LBB3_20
; %bb.17:                               ; %next.274
    add	x8, x24, x22
    ldur	x9, [x8, #-16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB3_5
; %bb.18:                               ; %next.287
    mov	x22, x4
    ldur	x0, [x8, #-24]
    mov	x1, x19
    bl	_packed_operand
    cbz	x0, LBB3_6
; %bb.19:                               ; %next.299
    ldrb	w8, [x19, #64]
    ldr	x9, [sp]                        ; 8-byte Reload
    cmp	w8, w9
    mov	x4, x22
    b.ne	LBB3_5
LBB3_20:                                ; %bb.arithmetic
    cmp	w25, #5
    b.ne	LBB3_44
; %bb.21:                               ; %bb.arithmetic
    cmp	x0, x4
    b.ne	LBB3_44
; %bb.22:                               ; %bb.zero_vector
    mov	x0, x20
    mov	x1, x19
    ldr	x22, [sp, #24]                  ; 8-byte Reload
    mov	x2, x22
    mov	x3, #0                          ; =0x0
    ldr	x21, [sp]                       ; 8-byte Reload
    b	LBB3_29
LBB3_23:                                ; %bb.move
    cmp	x22, #4
    b.ne	LBB3_30
; %bb.24:                               ; %bb.move_register
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_5
; %bb.25:                               ; %next.544
    ldr	x0, [x24, #8]
    mov	x1, x19
    bl	_packed_operand
    cbz	x0, LBB3_6
; %bb.26:                               ; %next.553
    mov	x23, x0
    ldrb	w21, [x19, #64]
    ldr	x0, [x24, #24]
    mov	x1, x19
    bl	_packed_operand
    cbz	x0, LBB3_6
; %bb.27:                               ; %next.564
    ldrb	w8, [x19, #64]
    and	x9, x21, #0x1
    cmp	w28, #118
    csel	x9, xzr, x9, eq
    cmp	w8, w21
    csinc	x8, x9, xzr, eq
    cbnz	x8, LBB3_5
; %bb.28:                               ; %next.579
    mov	x22, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          ; =0x2
    bl	_asmx_x86_sync_low
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
LBB3_29:                                ; %bb.updated
    mov	x4, x21
    bl	_packed_copy
    b	LBB3_54
LBB3_30:                                ; %next.438
    sub	x8, x22, #12
    cmn	x8, #6
    b.lo	LBB3_5
; %bb.31:                               ; %next.444
    mov	x25, x24
    ldr	x0, [x25, #8]!
    mov	x1, x19
    bl	_packed_operand
    mov	x23, x0
    cbz	x0, LBB3_38
; %bb.32:                               ; %bb.store
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB3_5
; %bb.33:                               ; %bb.memory.thread
    ldrb	w21, [x19, #64]
    cmp	w28, #118
    b.eq	LBB3_35
; %bb.34:                               ; %bb.memory.thread
    tbnz	w21, #0, LBB3_5
LBB3_35:                                ; %next.509
    add	x25, x24, #24
    sub	x26, x22, #3
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          ; =0x2
    bl	_asmx_x86_sync_low
    mov	x1, x0
    mov	w0, #1                          ; =0x1
    mov	x22, x23
LBB3_36:                                ; %bb.transferred
    mov	x6, x0
    mov	x0, x1
    mov	x1, x19
    mov	x2, x25
    mov	x3, x26
    mov	x4, x22
    mov	x5, x21
    bl	_packed_access
    mov	x8, x0
    cmp	x0, #0
    cset	w0, ne
    cbnz	x23, LBB3_6
; %bb.37:                               ; %bb.transferred
    cbnz	x8, LBB3_54
    b	LBB3_6
LBB3_38:                                ; %next.453
    sub	x26, x22, #3
    lsl	x8, x26, #3
    ldr	x9, [x25, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB3_5
; %bb.39:                               ; %next.468
    add	x8, x24, x8
    ldr	x0, [x8, #16]
    mov	x1, x19
    bl	_packed_operand
    cbz	x0, LBB3_6
; %bb.40:                               ; %bb.memory
    mov	x22, x0
    mov	x0, #0                          ; =0x0
    ldrb	w21, [x19, #64]
    mov	x1, x20
    cmp	w28, #118
    b.eq	LBB3_36
; %bb.41:                               ; %bb.memory
    tbnz	w21, #0, LBB3_6
    b	LBB3_36
LBB3_42:                                ; %next.252
    ldr	x0, [x27]
    mov	x1, x19
    bl	_packed_operand
    cbz	x0, LBB3_6
; %bb.43:                               ; %next.261
    mov	x4, x0
    ldrb	w8, [x19, #64]
    ldr	x9, [sp]                        ; 8-byte Reload
    cmp	w8, w9
    b.ne	LBB3_5
    b	LBB3_16
LBB3_44:                                ; %next.316
    cmp	w25, #6
    ccmp	w25, #15, #4, ne
    csel	x22, x4, x0, eq
    csel	x24, x0, x4, eq
    cbz	x21, LBB3_48
; %bb.45:                               ; %next.351
    mov	x0, x20
    mov	x1, x19
    mov	x2, x27
    mov	x3, x26
    ldr	x21, [sp]                       ; 8-byte Reload
    mov	x5, x21
    mov	x6, #0                          ; =0x0
    bl	_packed_access
    cbz	x0, LBB3_6
; %bb.46:                               ; %next.369
    mov	x27, x22
    mov	x0, x20
    bl	_strlen
    add	x0, x20, x0
    cmp	w25, #9
    ldr	x23, [sp, #8]                   ; 8-byte Reload
    b.ne	LBB3_49
; %bb.47:
    ldr	x22, [sp, #24]                  ; 8-byte Reload
    b	LBB3_53
LBB3_48:                                ; %bb.join_first
    mov	x23, x0
    mov	x0, x20
    mov	x1, x19
    mov	x27, x22
    mov	x2, x22
    mov	w3, #2                          ; =0x2
    mov	x21, x4
    bl	_asmx_x86_sync_low
    cmp	x23, x21
    ldp	x21, x23, [sp]                  ; 16-byte Folded Reload
    ldr	x22, [sp, #24]                  ; 8-byte Reload
    b.ne	LBB3_51
    b	LBB3_53
LBB3_49:                                ; %next.377
    cmp	w25, #6
    ldr	x22, [sp, #24]                  ; 8-byte Reload
    b.eq	LBB3_51
; %bb.50:                               ; %next.377
    cmp	w25, #15
    b.ne	LBB3_57
LBB3_51:                                ; %bb.join_second
    mov	x1, x19
    mov	x2, x24
LBB3_52:                                ; %bb.expanded
    mov	w3, #2                          ; =0x2
    bl	_asmx_x86_sync_low
LBB3_53:                                ; %bb.expanded
Lloh26:
    adrp	x8, _packed_portable@PAGE
Lloh27:
    add	x8, x8, _packed_portable@PAGEOFF
    mov	w9, #12                         ; =0xc
    umaddl	x2, w25, w9, x8
Lloh28:
    adrp	x8, _packed_shapes@PAGE
Lloh29:
    add	x8, x8, _packed_shapes@PAGEOFF
    add	x8, x8, x23, lsl #4
    add	x3, x8, x21, lsl #3
    mov	x1, x19
    mov	x4, x22
    mov	x5, x27
    mov	x6, x24
    ldr	x7, [sp, #16]                   ; 8-byte Reload
    bl	_asmx_expand_native_vector
    cbz	x0, LBB3_6
LBB3_54:                                ; %bb.updated
    mov	x0, x20
    bl	_strlen
    add	x0, x20, x0
    mov	x1, x19
    mov	x2, x22
    mov	w3, #3                          ; =0x3
    bl	_asmx_x86_sync_low
    mov	x2, x0
    mov	w0, #1                          ; =0x1
    cmp	w28, #118
    b.ne	LBB3_6
; %bb.55:                               ; %bb.updated
    cbnz	x21, LBB3_6
; %bb.56:                               ; %next.616
Lloh30:
    adrp	x1, _packed_zero_upper@PAGE
Lloh31:
    add	x1, x1, _packed_zero_upper@PAGEOFF
    mov	x0, x2
    mov	x2, x19
    mov	x3, x22
    b	LBB3_3
LBB3_57:                                ; %next.379
    mov	x1, x19
    mov	x2, x27
    b	LBB3_52
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpAdd	Lloh20, Lloh21
    .loh AdrpAdd	Lloh22, Lloh23
    .loh AdrpAdd	Lloh24, Lloh25
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdd	Lloh30, Lloh31
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_packed_operations              ; @packed_operations
_packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"

    .globl	_packed_portable                ; @packed_portable
_packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"

    .globl	_packed_shapes                  ; @packed_shapes
_packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"

    .globl	_packed_vzero                   ; @packed_vzero
_packed_vzero:
    .asciz	"vzeroupper"

    .globl	_packed_vload                   ; @packed_vload
_packed_vload:
    .asciz	"vload"

    .globl	_packed_vstore                  ; @packed_vstore
_packed_vstore:
    .asciz	"vstore"

    .globl	_packed_memory_input            ; @packed_memory_input
_packed_memory_input:
    .asciz	"sse_packed_mem"

    .globl	_packed_copy_word               ; @packed_copy_word
_packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"

    .globl	_packed_zero_word               ; @packed_zero_word
_packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"

    .globl	_packed_zero_upper              ; @packed_zero_upper
_packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"

.subsections_via_symbols
