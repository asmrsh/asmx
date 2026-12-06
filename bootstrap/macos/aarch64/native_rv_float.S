    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_rv_fp_name                ; -- Begin function asmx_rv_fp_name
    .p2align	2
_asmx_rv_fp_name:                       ; @asmx_rv_fp_name
; %bb.0:                                ; %entry
Lloh0:
    adrp	x8, _rv_fp_names@PAGE
Lloh1:
    add	x8, x8, _rv_fp_names@PAGEOFF
    sub	x8, x8, x0
    add	x8, x8, x0, lsl #3
    cmp	x0, #31
    csel	x0, xzr, x8, hi
    ret
    .loh AdrpAdd	Lloh0, Lloh1
                                        ; -- End function
    .globl	_asmx_rv_fp_register            ; -- Begin function asmx_rv_fp_register
    .p2align	2
_asmx_rv_fp_register:                   ; @asmx_rv_fp_register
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
    cmp	w8, #102
    b.ne	LBB1_12
; %bb.1:                                ; %next.21
    mov	x19, x1
    mov	x8, x0
    ldrb	w9, [x8, #1]!
    cmp	w9, #116
    b.eq	LBB1_10
; %bb.2:                                ; %next.21
    cmp	w9, #115
    b.eq	LBB1_7
; %bb.3:                                ; %next.21
    cmp	w9, #97
    b.ne	LBB1_13
; %bb.4:                                ; %bb.argument
    add	x0, x0, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_17
; %bb.5:                                ; %next.35
    ldr	x8, [x19]
    cmp	x8, #7
    b.hi	LBB1_12
; %bb.6:                                ; %next.41
    add	x8, x8, #10
    b	LBB1_16
LBB1_7:                                 ; %bb.saved
    add	x0, x0, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_17
; %bb.8:                                ; %next.52
    ldr	x8, [x19]
    cmp	x8, #11
    b.hi	LBB1_12
; %bb.9:                                ; %next.58
    mov	w9, #16                         ; =0x10
    mov	w10, #8                         ; =0x8
    cmp	x8, #2
    csel	x9, x10, x9, lo
    add	x8, x9, x8
    b	LBB1_16
LBB1_10:                                ; %bb.temporary
    add	x0, x0, #2
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_17
; %bb.11:                               ; %next.74
    ldr	x8, [x19]
    cmp	x8, #11
    b.ls	LBB1_15
LBB1_12:
    mov	x0, #0                          ; =0x0
    b	LBB1_17
LBB1_13:                                ; %bb.raw
    mov	x0, x8
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB1_17
; %bb.14:                               ; %next.94
    ldr	x8, [x19]
    b	LBB1_16
LBB1_15:                                ; %next.80
    mov	w9, #20                         ; =0x14
    cmp	x8, #8
    csel	x9, xzr, x9, lo
    add	x8, x9, x8
LBB1_16:                                ; %bb.name
Lloh2:
    adrp	x9, _rv_fp_names@PAGE
Lloh3:
    add	x9, x9, _rv_fp_names@PAGEOFF
    sub	x9, x9, x8
    add	x9, x9, x8, lsl #3
    cmp	x8, #31
    csel	x0, xzr, x9, hi
LBB1_17:                                ; %common.ret
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh2, Lloh3
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_rv_box_float              ; -- Begin function asmx_rv_box_float
    .p2align	2
_asmx_rv_box_float:                     ; @asmx_rv_box_float
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x3, x2
    mov	x2, x1
Lloh4:
    adrp	x1, _rv_fp_box@PAGE
Lloh5:
    add	x1, x1, _rv_fp_box@PAGEOFF
    b	_asmx_render
    .loh AdrpAdd	Lloh4, Lloh5
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_rv_return_float           ; -- Begin function asmx_rv_return_float
    .p2align	2
_asmx_rv_return_float:                  ; @asmx_rv_return_float
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x3, x2
    mov	x19, x1
Lloh6:
    adrp	x1, _rv_fp_unbox0@PAGE
Lloh7:
    add	x1, x1, _rv_fp_unbox0@PAGEOFF
    mov	x2, x19
    bl	_asmx_render
Lloh8:
    adrp	x1, _rv_fp_return@PAGE
Lloh9:
    add	x1, x1, _rv_fp_return@PAGEOFF
    mov	x2, x19
    mov	x3, #0                          ; =0x0
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_render
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh6, Lloh7
    .cfi_endproc
                                        ; -- End function
    .globl	_rv_fp_rounding                 ; -- Begin function rv_fp_rounding
    .p2align	2
_rv_fp_rounding:                        ; @rv_fp_rounding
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
Lloh10:
    adrp	x1, _rv_fp_rne@PAGE
Lloh11:
    add	x1, x1, _rv_fp_rne@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB4_2
; %bb.1:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
LBB4_2:                                 ; %next.150
Lloh12:
    adrp	x1, _rv_fp_dyn@PAGE
Lloh13:
    add	x1, x1, _rv_fp_dyn@PAGEOFF
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    b	_asmx_streq
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function rv_fp_canonicalize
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
    .globl	_rv_fp_canonicalize
    .p2align	2
_rv_fp_canonicalize:                    ; @rv_fp_canonicalize
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x1
Lloh14:
    adrp	x9, _rv_fp_f32@PAGE
Lloh15:
    add	x9, x9, _rv_fp_f32@PAGEOFF
Lloh16:
    adrp	x10, _rv_fp_f64@PAGE
Lloh17:
    add	x10, x10, _rv_fp_f64@PAGEOFF
    cmp	x3, #0
    csel	x3, x10, x9, eq
    dup.2d	v0, x2
Lloh18:
    adrp	x9, lCPI5_0@PAGE
Lloh19:
    ldr	q1, [x9, lCPI5_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh20:
    adrp	x9, lCPI5_1@PAGE
Lloh21:
    ldr	q3, [x9, lCPI5_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh22:
    adrp	x9, lCPI5_2@PAGE
Lloh23:
    ldr	q5, [x9, lCPI5_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh24:
    adrp	x9, lCPI5_3@PAGE
Lloh25:
    ldr	q7, [x9, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x1, #8]
Lloh26:
    adrp	x9, _rv_fp_nan32@PAGE
Lloh27:
    add	x9, x9, _rv_fp_nan32@PAGEOFF
Lloh28:
    adrp	x10, _rv_fp_nan64@PAGE
Lloh29:
    add	x10, x10, _rv_fp_nan64@PAGEOFF
    csel	x9, x10, x9, eq
    dup.2d	v0, x9
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1, #16]
Lloh30:
    adrp	x1, _rv_fp_canonical@PAGE
Lloh31:
    add	x1, x1, _rv_fp_canonical@PAGEOFF
    mov	x2, x8
    b	_asmx_render
    .loh AdrpAdd	Lloh30, Lloh31
    .loh AdrpAdd	Lloh28, Lloh29
    .loh AdrpAdd	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh14, Lloh15
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function rv_fp_memory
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
    .globl	_rv_fp_memory
    .p2align	2
_rv_fp_memory:                          ; @rv_fp_memory
    .cfi_startproc
; %bb.0:                                ; %entry
    cmp	x3, #7
    b.ne	LBB6_9
; %bb.1:                                ; %next.203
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
    mov	x23, x2
    mov	x19, x1
    mov	x21, x0
    mov	x25, x4
    mov	x24, x5
    ldr	x0, [x2, #8]
    bl	_asmx_rv_fp_register
    cbz	x0, LBB6_11
; %bb.2:                                ; %next.212
    mov	x20, x0
    ldr	x22, [x23, #24]
    mov	x0, x22
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB6_11
; %bb.3:                                ; %next.221
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	LBB6_10
; %bb.4:                                ; %next.229
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	LBB6_10
; %bb.5:                                ; %next.237
    ldr	x0, [x23, #40]
    bl	_asmx_rv_register
    cbz	x0, LBB6_11
; %bb.6:                                ; %next.244
    dup.2d	v0, x20
Lloh32:
    adrp	x8, lCPI6_0@PAGE
Lloh33:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh34:
    adrp	x8, lCPI6_1@PAGE
Lloh35:
    ldr	q3, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh36:
    adrp	x8, lCPI6_2@PAGE
Lloh37:
    ldr	q5, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh38:
    adrp	x8, lCPI6_3@PAGE
Lloh39:
    ldr	q7, [x8, lCPI6_3@PAGEOFF]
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
Lloh40:
    adrp	x8, _rv_fp_load32@PAGE
Lloh41:
    add	x8, x8, _rv_fp_load32@PAGEOFF
    stp	d0, d1, [x19, #8]
Lloh42:
    adrp	x9, _rv_fp_load64@PAGE
Lloh43:
    add	x9, x9, _rv_fp_load64@PAGEOFF
Lloh44:
    adrp	x10, _rv_fp_store32@PAGE
Lloh45:
    add	x10, x10, _rv_fp_store32@PAGEOFF
    cmp	x25, #0
    csel	x8, x9, x8, eq
Lloh46:
    adrp	x9, _rv_fp_store64@PAGE
Lloh47:
    add	x9, x9, _rv_fp_store64@PAGEOFF
    csel	x9, x9, x10, eq
    cmp	x24, #0
    csel	x1, x9, x8, eq
    mov	x0, x21
    mov	x2, x19
    mov	x3, x22
    bl	_asmx_render
    tst	x24, x25
    b.eq	LBB6_8
; %bb.7:                                ; %next.280
Lloh48:
    adrp	x1, _rv_fp_box@PAGE
Lloh49:
    add	x1, x1, _rv_fp_box@PAGEOFF
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_render
LBB6_8:
    mov	w0, #1                          ; =0x1
    b	LBB6_11
LBB6_9:
    mov	x0, #0                          ; =0x0
    ret
LBB6_10:
    mov	x0, #0                          ; =0x0
LBB6_11:
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdd	Lloh48, Lloh49
    .cfi_endproc
                                        ; -- End function
    .globl	_rv_fp_integer_type             ; -- Begin function rv_fp_integer_type
    .p2align	2
_rv_fp_integer_type:                    ; @rv_fp_integer_type
; %bb.0:                                ; %entry
    ldrb	w8, [x0]
    cmp	w8, #108
    b.eq	LBB7_2
; %bb.1:                                ; %entry
    cmp	w8, #119
    b.ne	LBB7_3
LBB7_2:                                 ; %next.301
    ldrb	w9, [x0, #1]
    cmp	w9, #117
    cset	w9, eq
    mov	w10, #4                         ; =0x4
    mov	w11, #3                         ; =0x3
    csel	x10, x11, x10, ne
    cmp	w8, #119
    csinc	x0, x10, x9, ne
    ret
LBB7_3:
    mov	x0, #0                          ; =0x0
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function rv_fp_integer_convert
lCPI8_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI8_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI8_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI8_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_rv_fp_integer_convert
    .p2align	2
_rv_fp_integer_convert:                 ; @rv_fp_integer_convert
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
    mov	x8, #0                          ; =0x0
    ldrb	w21, [x4, #5]
    cmp	w21, #114
    b.gt	LBB8_3
; %bb.1:                                ; %entry
    cmp	w21, #100
    b.eq	LBB8_7
; %bb.2:                                ; %entry
    cmp	w21, #108
    b.eq	LBB8_5
    b	LBB8_32
LBB8_3:                                 ; %entry
    cmp	w21, #115
    b.eq	LBB8_7
; %bb.4:                                ; %entry
    cmp	w21, #119
    b.ne	LBB8_32
LBB8_5:                                 ; %rv_fp_integer_type.exit
    ldrb	w8, [x4, #6]
    cmp	w8, #117
    cset	w8, eq
    mov	w9, #4                          ; =0x4
    mov	w10, #3                         ; =0x3
    csel	x9, x10, x9, ne
    cmp	w21, #119
    csinc	x24, x9, x8, ne
    and	x8, x24, #0x1
    eor	x9, x8, #0x7
    ldrb	w9, [x9, x4]
    cmp	w9, #46
    b.ne	LBB8_31
; %bb.6:                                ; %next.349
    sub	x8, x4, x8
    ldrb	w25, [x8, #8]
    cmp	w25, #115
    b.ne	LBB8_10
    b	LBB8_11
LBB8_7:                                 ; %bb.decode_integer_source
    ldrb	w8, [x4, #7]
    cmp	w8, #119
    b.eq	LBB8_9
; %bb.8:                                ; %bb.decode_integer_source
    cmp	w8, #108
    b.ne	LBB8_31
LBB8_9:                                 ; %rv_fp_integer_type.exit112
    ldrb	w9, [x4, #8]
    cmp	w9, #117
    cset	w9, eq
    mov	w10, #4                         ; =0x4
    mov	w11, #3                         ; =0x3
    csel	x10, x11, x10, ne
    cmp	w8, #119
    csinc	x24, x10, x9, ne
    mov	x25, x21
    cmp	w25, #115
    b.eq	LBB8_11
LBB8_10:                                ; %bb.precision_kind
    cmp	w25, #100
    b.ne	LBB8_31
LBB8_11:                                ; %next.371
Lloh50:
    adrp	x8, _rv_fp_f64@PAGE
Lloh51:
    add	x8, x8, _rv_fp_f64@PAGEOFF
Lloh52:
    adrp	x9, _rv_fp_f32@PAGE
Lloh53:
    add	x9, x9, _rv_fp_f32@PAGEOFF
    cmp	w25, #115
    csel	x19, x9, x8, eq
    cmp	x3, #6
    b.ne	LBB8_17
; %bb.12:                               ; %bb.rounding
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB8_31
; %bb.13:                               ; %next.399
    mov	x22, x0
    mov	x23, x1
    mov	x26, x2
    ldr	x20, [x2, #40]
    cmp	w21, #100
    b.eq	LBB8_15
; %bb.14:                               ; %next.399
    cmp	w21, #115
    b.ne	LBB8_20
LBB8_15:                                ; %bb.nearest
Lloh54:
    adrp	x1, _rv_fp_rne@PAGE
Lloh55:
    add	x1, x1, _rv_fp_rne@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    mov	x1, x23
    mov	x2, x26
    cbnz	x0, LBB8_21
; %bb.16:                               ; %rv_fp_rounding.exit
Lloh56:
    adrp	x1, _rv_fp_dyn@PAGE
Lloh57:
    add	x1, x1, _rv_fp_dyn@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    mov	x2, x26
    mov	x1, x23
    cbnz	x0, LBB8_21
    b	LBB8_31
LBB8_17:                                ; %next.385
    cmp	w21, #115
    b.eq	LBB8_19
; %bb.18:                               ; %next.385
    cmp	w21, #100
    b.ne	LBB8_31
LBB8_19:                                ; %next.387
    mov	x22, x0
    cmp	x3, #4
    b.ne	LBB8_31
    b	LBB8_21
LBB8_20:                                ; %next.403
Lloh58:
    adrp	x1, _rv_fp_rtz@PAGE
Lloh59:
    add	x1, x1, _rv_fp_rtz@PAGEOFF
    mov	x0, x20
    bl	_asmx_streq
    mov	x1, x23
    mov	x2, x26
    cbz	x0, LBB8_31
LBB8_21:                                ; %bb.operands
    ldr	x0, [x2, #8]
    ldr	x23, [x2, #24]
    cmp	w21, #100
    b.eq	LBB8_23
; %bb.22:                               ; %bb.operands
    cmp	w21, #115
    b.ne	LBB8_27
LBB8_23:                                ; %bb.from_integer
    mov	x20, x1
    bl	_asmx_rv_fp_register
    cbz	x0, LBB8_31
; %bb.24:                               ; %next.543
    mov	x21, x0
    mov	x0, x23
    bl	_asmx_rv_register
    cbz	x0, LBB8_31
; %bb.25:                               ; %next.548
    mov	x3, x0
    cmp	x24, #2
    b.ls	LBB8_33
; %bb.26:
    mov	x0, x22
    b	LBB8_34
LBB8_27:                                ; %next.422
    mov	x20, x1
    bl	_asmx_rv_register
    cbz	x0, LBB8_31
; %bb.28:                               ; %next.427
    mov	x21, x0
    mov	x0, x23
    mov	x1, x20
    bl	_asmx_rv_fp_register
    cbz	x0, LBB8_31
; %bb.29:                               ; %next.434
    ldrb	w8, [x21]
    cmp	w8, #48
    b.ne	LBB8_38
; %bb.30:                               ; %bb.nop_result
    strb	wzr, [x22]
    b	LBB8_37
LBB8_31:
    mov	x8, #0                          ; =0x0
LBB8_32:                                ; %common.ret
    mov	x0, x8
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB8_33:                                ; %next.550
Lloh60:
    adrp	x8, _rv_fp_sign_integer@PAGE
Lloh61:
    add	x8, x8, _rv_fp_sign_integer@PAGEOFF
Lloh62:
    adrp	x9, _rv_fp_zero_integer@PAGE
Lloh63:
    add	x9, x9, _rv_fp_zero_integer@PAGEOFF
    tst	x24, #0x1
    csel	x1, x9, x8, eq
    mov	x0, x22
    mov	x2, x20
    bl	_asmx_render
Lloh64:
    adrp	x3, _rv_fp_integer@PAGE
Lloh65:
    add	x3, x3, _rv_fp_integer@PAGEOFF
LBB8_34:                                ; %bb.to_float
Lloh66:
    adrp	x8, _rv_fp_signed@PAGE
Lloh67:
    add	x8, x8, _rv_fp_signed@PAGEOFF
Lloh68:
    adrp	x9, _rv_fp_unsigned@PAGE
Lloh69:
    add	x9, x9, _rv_fp_unsigned@PAGEOFF
    tst	x24, #0x1
    csel	x8, x9, x8, eq
    dup.2d	v0, x8
Lloh70:
    adrp	x8, lCPI8_0@PAGE
Lloh71:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh72:
    adrp	x8, lCPI8_1@PAGE
Lloh73:
    ldr	q3, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh74:
    adrp	x8, lCPI8_2@PAGE
Lloh75:
    ldr	q5, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh76:
    adrp	x8, lCPI8_3@PAGE
Lloh77:
    ldr	q7, [x8, lCPI8_3@PAGEOFF]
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
    mov	x2, x20
    stp	d0, d2, [x20]
    dup.2d	v0, x3
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #16]
Lloh78:
    adrp	x1, _rv_fp_arithmetic0@PAGE
Lloh79:
    add	x1, x1, _rv_fp_arithmetic0@PAGEOFF
    mov	x3, x19
    bl	_asmx_render
    cmp	w25, #115
    b.ne	LBB8_37
; %bb.35:                               ; %next.593
Lloh80:
    adrp	x1, _rv_fp_box@PAGE
Lloh81:
    add	x1, x1, _rv_fp_box@PAGEOFF
LBB8_36:                                ; %common.ret
    mov	x2, x20
    mov	x3, x21
    bl	_asmx_render
LBB8_37:                                ; %common.ret
    mov	w8, #1                          ; =0x1
    b	LBB8_32
LBB8_38:                                ; %next.440
    mov	x3, x0
    cmp	w25, #115
    mov	x0, x22
    b.ne	LBB8_40
; %bb.39:                               ; %next.442
Lloh82:
    adrp	x1, _rv_fp_unbox0@PAGE
Lloh83:
    add	x1, x1, _rv_fp_unbox0@PAGEOFF
    mov	x2, x20
    bl	_asmx_render
Lloh84:
    adrp	x3, _rv_fp_value0@PAGE
Lloh85:
    add	x3, x3, _rv_fp_value0@PAGEOFF
LBB8_40:                                ; %bb.to_integer
Lloh86:
    adrp	x8, _rv_fp_sat_signed32@PAGE
Lloh87:
    add	x8, x8, _rv_fp_sat_signed32@PAGEOFF
Lloh88:
    adrp	x9, _rv_fp_sat_unsigned32@PAGE
Lloh89:
    add	x9, x9, _rv_fp_sat_unsigned32@PAGEOFF
    tst	x24, #0x1
    csel	x8, x9, x8, eq
Lloh90:
    adrp	x9, _rv_fp_sat_signed64@PAGE
Lloh91:
    add	x9, x9, _rv_fp_sat_signed64@PAGEOFF
Lloh92:
    adrp	x10, _rv_fp_sat_unsigned64@PAGE
Lloh93:
    add	x10, x10, _rv_fp_sat_unsigned64@PAGEOFF
    csel	x9, x10, x9, eq
Lloh94:
    adrp	x10, _rv_fp_signed_max32@PAGE
Lloh95:
    add	x10, x10, _rv_fp_signed_max32@PAGEOFF
Lloh96:
    adrp	x11, _rv_fp_unsigned_max32@PAGE
Lloh97:
    add	x11, x11, _rv_fp_unsigned_max32@PAGEOFF
    csel	x10, x11, x10, eq
Lloh98:
    adrp	x11, _rv_fp_signed_max64@PAGE
Lloh99:
    add	x11, x11, _rv_fp_signed_max64@PAGEOFF
Lloh100:
    adrp	x12, _rv_fp_unsigned_max64@PAGE
Lloh101:
    add	x12, x12, _rv_fp_unsigned_max64@PAGEOFF
    csel	x11, x12, x11, eq
    cmp	x24, #2
    csel	x8, x9, x8, hi
    dup.2d	v0, x8
Lloh102:
    adrp	x8, lCPI8_0@PAGE
Lloh103:
    ldr	q1, [x8, lCPI8_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh104:
    adrp	x8, lCPI8_1@PAGE
Lloh105:
    ldr	q3, [x8, lCPI8_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh106:
    adrp	x8, lCPI8_2@PAGE
Lloh107:
    ldr	q5, [x8, lCPI8_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh108:
    adrp	x8, lCPI8_3@PAGE
Lloh109:
    ldr	q7, [x8, lCPI8_3@PAGEOFF]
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
    stp	d0, d2, [x20]
    dup.2d	v0, x3
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #16]
Lloh110:
    adrp	x1, _rv_fp_check_nan@PAGE
Lloh111:
    add	x1, x1, _rv_fp_check_nan@PAGEOFF
    csel	x23, x11, x10, hi
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
Lloh112:
    adrp	x1, _rv_fp_arithmetic0@PAGE
Lloh113:
    add	x1, x1, _rv_fp_arithmetic0@PAGEOFF
    mov	x2, x20
    mov	x3, x19
    bl	_asmx_render
Lloh114:
    adrp	x1, _rv_fp_saturate_nan@PAGE
Lloh115:
    add	x1, x1, _rv_fp_saturate_nan@PAGEOFF
    mov	x2, x20
    mov	x3, x23
    bl	_asmx_render
    cmp	x24, #2
    b.hi	LBB8_37
; %bb.41:                               ; %next.526
Lloh116:
    adrp	x1, _rv_fp_sign_result@PAGE
Lloh117:
    add	x1, x1, _rv_fp_sign_result@PAGEOFF
    b	LBB8_36
    .loh AdrpAdd	Lloh52, Lloh53
    .loh AdrpAdd	Lloh50, Lloh51
    .loh AdrpAdd	Lloh54, Lloh55
    .loh AdrpAdd	Lloh56, Lloh57
    .loh AdrpAdd	Lloh58, Lloh59
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdd	Lloh78, Lloh79
    .loh AdrpLdr	Lloh76, Lloh77
    .loh AdrpAdrp	Lloh74, Lloh76
    .loh AdrpLdr	Lloh74, Lloh75
    .loh AdrpAdrp	Lloh72, Lloh74
    .loh AdrpLdr	Lloh72, Lloh73
    .loh AdrpAdrp	Lloh70, Lloh72
    .loh AdrpLdr	Lloh70, Lloh71
    .loh AdrpAdd	Lloh68, Lloh69
    .loh AdrpAdd	Lloh66, Lloh67
    .loh AdrpAdd	Lloh80, Lloh81
    .loh AdrpAdd	Lloh84, Lloh85
    .loh AdrpAdd	Lloh82, Lloh83
    .loh AdrpAdd	Lloh114, Lloh115
    .loh AdrpAdd	Lloh112, Lloh113
    .loh AdrpAdd	Lloh110, Lloh111
    .loh AdrpLdr	Lloh108, Lloh109
    .loh AdrpAdrp	Lloh106, Lloh108
    .loh AdrpLdr	Lloh106, Lloh107
    .loh AdrpAdrp	Lloh104, Lloh106
    .loh AdrpLdr	Lloh104, Lloh105
    .loh AdrpAdrp	Lloh102, Lloh104
    .loh AdrpLdr	Lloh102, Lloh103
    .loh AdrpAdd	Lloh100, Lloh101
    .loh AdrpAdd	Lloh98, Lloh99
    .loh AdrpAdd	Lloh96, Lloh97
    .loh AdrpAdd	Lloh94, Lloh95
    .loh AdrpAdd	Lloh92, Lloh93
    .loh AdrpAdd	Lloh90, Lloh91
    .loh AdrpAdd	Lloh88, Lloh89
    .loh AdrpAdd	Lloh86, Lloh87
    .loh AdrpAdd	Lloh116, Lloh117
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_lower_rv_float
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
    .globl	_asmx_lower_rv_float
    .p2align	2
_asmx_lower_rv_float:                   ; @asmx_lower_rv_float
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
    b.lo	LBB9_81
; %bb.1:                                ; %next.613
    ldr	x26, [x2]
    ldrb	w8, [x26]
    cmp	w8, #102
    b.ne	LBB9_81
; %bb.2:                                ; %next.621
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_81
; %bb.3:                                ; %next.629
    mov	x25, x3
    mov	x20, x0
    mov	x19, x1
    mov	x23, x2
    mov	x28, x2
    ldr	x22, [x28, #8]!
    ldr	x24, [x28, #16]
Lloh118:
    adrp	x1, _rv_fp_to_d@PAGE
Lloh119:
    add	x1, x1, _rv_fp_to_d@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_5
; %bb.4:
    mov	x21, #0                         ; =0x0
    cmp	x25, #4
    b.ne	LBB9_81
    b	LBB9_7
LBB9_5:                                 ; %next.642
Lloh120:
    adrp	x1, _rv_fp_to_s@PAGE
Lloh121:
    add	x1, x1, _rv_fp_to_s@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_11
; %bb.6:
    mov	w21, #1                         ; =0x1
    cmp	x25, #4
    b.ne	LBB9_81
LBB9_7:                                 ; %next.1070
    mov	x1, x19
    mov	x0, x22
    bl	_asmx_rv_fp_register
    mov	x22, x0
    mov	x0, x24
    bl	_asmx_rv_register
    mov	x3, x0
    mov	w27, #1                         ; =0x1
    mov	x0, #0                          ; =0x0
    cbz	x22, LBB9_82
LBB9_8:                                 ; %bb.bit_move
    cbz	x3, LBB9_82
; %bb.9:                                ; %next.1094
    mov	x8, x20
    ldrb	w9, [x22]
    cmp	w9, #48
    b.ne	LBB9_15
LBB9_10:                                ; %bb.nop_result
    strb	wzr, [x8]
    b	LBB9_18
LBB9_11:                                ; %next.650
Lloh122:
    adrp	x1, _rv_fp_from_d@PAGE
Lloh123:
    add	x1, x1, _rv_fp_from_d@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cmp	x0, #0
    cset	w27, ne
    cbnz	x0, LBB9_13
; %bb.12:                               ; %next.658
Lloh124:
    adrp	x1, _rv_fp_from_s@PAGE
Lloh125:
    add	x1, x1, _rv_fp_from_s@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_19
LBB9_13:                                ; %bb.bits_to_integer
    cmp	x25, #4
    b.ne	LBB9_81
; %bb.14:                               ; %next.1082
    mov	x0, x22
    bl	_asmx_rv_register
    mov	x22, x0
    mov	x0, x24
    mov	x1, x19
    bl	_asmx_rv_fp_register
    mov	x3, x0
    mov	x21, #0                         ; =0x0
    mov	x0, #0                          ; =0x0
    cbnz	x22, LBB9_8
    b	LBB9_82
LBB9_15:                                ; %next.1100
Lloh126:
    adrp	x9, _rv_fp_mov32@PAGE
Lloh127:
    add	x9, x9, _rv_fp_mov32@PAGEOFF
Lloh128:
    adrp	x10, _rv_fp_mov@PAGE
Lloh129:
    add	x10, x10, _rv_fp_mov@PAGEOFF
    cmp	w27, #0
    dup.2d	v0, x22
    csel	x1, x10, x9, ne
Lloh130:
    adrp	x9, lCPI9_0@PAGE
Lloh131:
    ldr	q1, [x9, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh132:
    adrp	x9, lCPI9_1@PAGE
Lloh133:
    ldr	q2, [x9, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh134:
    adrp	x9, lCPI9_2@PAGE
Lloh135:
    ldr	q3, [x9, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh136:
    adrp	x9, lCPI9_3@PAGE
Lloh137:
    ldr	q4, [x9, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    mov	x2, x19
    str	d0, [x19, #8]
    mov	x0, x8
    bl	_asmx_render
LBB9_16:                                ; %bb.box
    cbz	x21, LBB9_18
; %bb.17:                               ; %next.993
Lloh138:
    adrp	x1, _rv_fp_box@PAGE
Lloh139:
    add	x1, x1, _rv_fp_box@PAGEOFF
    mov	x2, x19
    mov	x3, x22
    bl	_asmx_render
LBB9_18:                                ; %common.ret
    mov	w0, #1                          ; =0x1
    b	LBB9_82
LBB9_19:                                ; %next.666
Lloh140:
    adrp	x1, _rv_fp_ext@PAGE
Lloh141:
    add	x1, x1, _rv_fp_ext@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    mov	x27, x0
    cbz	x0, LBB9_21
; %bb.20:
    mov	x21, #0                         ; =0x0
    b	LBB9_23
LBB9_21:                                ; %next.674
Lloh142:
    adrp	x1, _rv_fp_trunc@PAGE
Lloh143:
    add	x1, x1, _rv_fp_trunc@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_31
; %bb.22:
    mov	w21, #1                         ; =0x1
LBB9_23:                                ; %bb.extend
    cmp	x25, #4
    mov	x1, x19
    b.eq	LBB9_27
; %bb.24:                               ; %bb.extend
    cmp	x25, #6
    b.ne	LBB9_81
; %bb.25:                               ; %next.1126
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_81
; %bb.26:                               ; %next.1134
    ldr	x0, [x23, #40]
    bl	_rv_fp_rounding
    mov	x1, x19
    cbz	x0, LBB9_82
LBB9_27:                                ; %bb.cast
    mov	x0, x22
    bl	_asmx_rv_fp_register
    cbz	x0, LBB9_82
; %bb.28:                               ; %next.1148
    mov	x22, x0
    mov	x0, x24
    mov	x1, x19
    bl	_asmx_rv_fp_register
    cbz	x0, LBB9_82
; %bb.29:                               ; %next.1155
    mov	x3, x0
    cbz	x27, LBB9_34
; %bb.30:                               ; %next.1157
Lloh144:
    adrp	x1, _rv_fp_unbox0@PAGE
Lloh145:
    add	x1, x1, _rv_fp_unbox0@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
Lloh146:
    adrp	x3, _rv_fp_value0@PAGE
Lloh147:
    add	x3, x3, _rv_fp_value0@PAGEOFF
Lloh148:
    adrp	x1, _rv_fp_extend@PAGE
Lloh149:
    add	x1, x1, _rv_fp_extend@PAGEOFF
    b	LBB9_35
LBB9_31:                                ; %next.682
Lloh150:
    adrp	x1, _rv_fp_convert@PAGE
Lloh151:
    add	x1, x1, _rv_fp_convert@PAGEOFF
    mov	x0, x26
    mov	w2, #5                          ; =0x5
    bl	_strncmp
    cbz	w0, LBB9_37
; %bb.32:                               ; %next.691
Lloh152:
    adrp	x1, _rv_fp_flw@PAGE
Lloh153:
    add	x1, x1, _rv_fp_flw@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_38
; %bb.33:                               ; %bb.load_single
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	w4, #1                          ; =0x1
    b	LBB9_40
LBB9_34:
Lloh154:
    adrp	x1, _rv_fp_narrow@PAGE
Lloh155:
    add	x1, x1, _rv_fp_narrow@PAGEOFF
    mov	x0, x20
LBB9_35:                                ; %bb.cast_conversion
    dup.2d	v0, x22
Lloh156:
    adrp	x8, lCPI9_0@PAGE
Lloh157:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh158:
    adrp	x8, lCPI9_1@PAGE
Lloh159:
    ldr	q2, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh160:
    adrp	x8, lCPI9_2@PAGE
Lloh161:
    ldr	q3, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh162:
    adrp	x8, lCPI9_3@PAGE
Lloh163:
    ldr	q4, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #8]
    mov	x2, x19
    bl	_asmx_render
LBB9_36:                                ; %next.982
    mov	x1, x19
    mov	x2, x22
    mov	x3, x21
    bl	_rv_fp_canonicalize
    b	LBB9_16
LBB9_37:                                ; %bb.conversion
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, x26
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_rv_fp_integer_convert
LBB9_38:                                ; %next.699
Lloh164:
    adrp	x1, _rv_fp_fld@PAGE
Lloh165:
    add	x1, x1, _rv_fp_fld@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_42
; %bb.39:                               ; %bb.load_double
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, #0                          ; =0x0
LBB9_40:                                ; %bb.load_single
    mov	w5, #1                          ; =0x1
LBB9_41:                                ; %bb.load_single
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    b	_rv_fp_memory
LBB9_42:                                ; %next.707
Lloh166:
    adrp	x1, _rv_fp_fsw@PAGE
Lloh167:
    add	x1, x1, _rv_fp_fsw@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_44
; %bb.43:                               ; %bb.store_single
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	w4, #1                          ; =0x1
    mov	x5, #0                          ; =0x0
    b	LBB9_41
LBB9_44:                                ; %next.715
Lloh168:
    adrp	x1, _rv_fp_fsd@PAGE
Lloh169:
    add	x1, x1, _rv_fp_fsd@PAGEOFF
    mov	x0, x26
    bl	_asmx_streq
    cbz	x0, LBB9_46
; %bb.45:                               ; %bb.store_double
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x25
    mov	x4, #0                          ; =0x0
    mov	x5, #0                          ; =0x0
    b	LBB9_41
LBB9_46:                                ; %next.728.preheader
Lloh170:
    adrp	x21, _rv_fp_operations@PAGE
Lloh171:
    add	x21, x21, _rv_fp_operations@PAGEOFF
    add	x8, x21, #18
    str	x8, [sp, #8]                    ; 8-byte Spill
    b	LBB9_48
LBB9_47:                                ; %bb.advance
                                        ;   in Loop: Header=BB9_48 Depth=1
    mov	x0, #0                          ; =0x0
    ldr	x9, [sp, #8]                    ; 8-byte Reload
    mov	x21, x9
    ldrb	w8, [x9], #18
    str	x9, [sp, #8]                    ; 8-byte Spill
    cbz	w8, LBB9_82
LBB9_48:                                ; %next.728
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	_strlen
    mov	x27, x0
    mov	x0, x26
    mov	x1, x21
    mov	x2, x27
    bl	_strncmp
    cbnz	w0, LBB9_47
; %bb.49:                               ; %next.740
                                        ;   in Loop: Header=BB9_48 Depth=1
    add	x0, x26, x27
Lloh172:
    adrp	x1, _rv_fp_s@PAGE
Lloh173:
    add	x1, x1, _rv_fp_s@PAGEOFF
    bl	_asmx_streq
    mov	x21, x0
    cbnz	x0, LBB9_51
; %bb.50:                               ; %next.751
                                        ;   in Loop: Header=BB9_48 Depth=1
    add	x0, x26, x27
Lloh174:
    adrp	x1, _rv_fp_d@PAGE
Lloh175:
    add	x1, x1, _rv_fp_d@PAGEOFF
    bl	_asmx_streq
    cbz	x0, LBB9_47
LBB9_51:                                ; %bb.prepare
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    ldurb	w27, [x8, #-2]
    ldurb	w26, [x8, #-1]
    ubfiz	x9, x27, #1, #32
    add	x8, x9, #2
    cmp	x25, x8
    b.ne	LBB9_54
LBB9_52:                                ; %bb.destination
    mov	x0, x22
    tbnz	w26, #3, LBB9_57
; %bb.53:                               ; %next.812
    mov	x1, x19
    bl	_asmx_rv_fp_register
    b	LBB9_58
LBB9_54:                                ; %next.776
    add	x9, x9, #4
    and	x10, x26, #0x2
    cmp	x25, x9
    ccmp	x10, #0, #4, eq
    b.eq	LBB9_81
; %bb.55:                               ; %next.787
    lsl	x8, x8, #3
    ldr	x9, [x8, x23]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	LBB9_81
; %bb.56:                               ; %next.798
    ldr	x0, [x28, x8]
    bl	_rv_fp_rounding
    cbnz	x0, LBB9_52
    b	LBB9_82
LBB9_57:                                ; %bb.integer_result
    bl	_asmx_rv_register
LBB9_58:                                ; %bb.first_operand
    mov	x22, x0
    cbz	x0, LBB9_81
; %bb.59:                               ; %next.822
    ldrb	w8, [x22]
    cmp	w8, #48
    mov	x8, x20
    b.eq	LBB9_10
; %bb.60:                               ; %next.828
    mov	x0, x24
    mov	x1, x19
    bl	_asmx_rv_fp_register
    cbz	x0, LBB9_82
; %bb.61:                               ; %next.835
    mov	x24, x0
    cmp	w27, #1
    b.ne	LBB9_64
; %bb.62:                               ; %bb.normalize.thread
    cbz	x21, LBB9_68
; %bb.63:                               ; %next.879.thread
Lloh176:
    adrp	x1, _rv_fp_unbox0@PAGE
Lloh177:
    add	x1, x1, _rv_fp_unbox0@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x24
    bl	_asmx_render
    mov	x20, x0
    mov	x23, #0                         ; =0x0
    mov	x25, #0                         ; =0x0
Lloh178:
    adrp	x24, _rv_fp_value0@PAGE
Lloh179:
    add	x24, x24, _rv_fp_value0@PAGEOFF
    b	LBB9_69
LBB9_64:                                ; %next.839
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_81
; %bb.65:                               ; %next.847
    ldr	x0, [x23, #40]
    mov	x1, x19
    bl	_asmx_rv_fp_register
    cbz	x0, LBB9_82
; %bb.66:                               ; %next.856
    mov	x25, x0
    cmp	w27, #2
    b.ne	LBB9_76
; %bb.67:
    mov	x23, #0                         ; =0x0
    b	LBB9_78
LBB9_68:
    mov	x23, #0                         ; =0x0
    mov	x25, #0                         ; =0x0
LBB9_69:                                ; %bb.arithmetic
    ldr	x8, [sp, #8]                    ; 8-byte Reload
    sub	x8, x8, #10
    dup.2d	v0, x8
Lloh180:
    adrp	x8, lCPI9_0@PAGE
Lloh181:
    ldr	q1, [x8, lCPI9_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh182:
    adrp	x8, lCPI9_1@PAGE
Lloh183:
    ldr	q3, [x8, lCPI9_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh184:
    adrp	x8, lCPI9_2@PAGE
Lloh185:
    ldr	q5, [x8, lCPI9_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh186:
    adrp	x8, lCPI9_3@PAGE
Lloh187:
    ldr	q7, [x8, lCPI9_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    dup.2d	v2, x22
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
    stp	d0, d1, [x19, #16]
    tbnz	w26, #2, LBB9_72
; %bb.70:                               ; %next.938
Lloh188:
    adrp	x8, _rv_fp_f32@PAGE
Lloh189:
    add	x8, x8, _rv_fp_f32@PAGEOFF
Lloh190:
    adrp	x9, _rv_fp_f64@PAGE
Lloh191:
    add	x9, x9, _rv_fp_f64@PAGEOFF
    cmp	x21, #0
    csel	x3, x9, x8, eq
Lloh192:
    adrp	x8, _rv_fp_arithmetic2@PAGE
Lloh193:
    add	x8, x8, _rv_fp_arithmetic2@PAGEOFF
Lloh194:
    adrp	x9, _rv_fp_arithmetic1@PAGE
Lloh195:
    add	x9, x9, _rv_fp_arithmetic1@PAGEOFF
    cmp	x23, #0
    csel	x8, x9, x8, eq
Lloh196:
    adrp	x9, _rv_fp_arithmetic0@PAGE
Lloh197:
    add	x9, x9, _rv_fp_arithmetic0@PAGEOFF
    cmp	x25, #0
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    bl	_asmx_render
    cbz	x23, LBB9_74
; %bb.71:                               ; %next.956
Lloh198:
    adrp	x1, _rv_fp_arithmetic3@PAGE
Lloh199:
    add	x1, x1, _rv_fp_arithmetic3@PAGEOFF
    mov	x2, x19
    mov	x3, x23
    b	LBB9_73
LBB9_72:                                ; %bb.same_precision_move
Lloh200:
    adrp	x1, _rv_fp_mov@PAGE
Lloh201:
    add	x1, x1, _rv_fp_mov@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x24
LBB9_73:                                ; %bb.finalize
    bl	_asmx_render
LBB9_74:                                ; %bb.finalize
    tbnz	w26, #3, LBB9_18
; %bb.75:                               ; %next.978
    tbz	w26, #0, LBB9_16
    b	LBB9_36
LBB9_76:                                ; %next.860
    ldr	x8, [x23, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	LBB9_81
; %bb.77:                               ; %next.868
    ldr	x0, [x23, #56]
    mov	x1, x19
    bl	_asmx_rv_fp_register
    mov	x23, x0
    cbz	x0, LBB9_82
LBB9_78:                                ; %bb.normalize
    cbz	x21, LBB9_69
; %bb.79:                               ; %next.879
Lloh202:
    adrp	x1, _rv_fp_unbox0@PAGE
Lloh203:
    add	x1, x1, _rv_fp_unbox0@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x24
    bl	_asmx_render
Lloh204:
    adrp	x1, _rv_fp_unbox1@PAGE
Lloh205:
    add	x1, x1, _rv_fp_unbox1@PAGEOFF
    mov	x2, x19
    mov	x3, x25
    bl	_asmx_render
    mov	x20, x0
    cbz	x23, LBB9_83
; %bb.80:                               ; %next.905
Lloh206:
    adrp	x1, _rv_fp_unbox2@PAGE
Lloh207:
    add	x1, x1, _rv_fp_unbox2@PAGEOFF
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    bl	_asmx_render
    mov	x20, x0
Lloh208:
    adrp	x24, _rv_fp_value0@PAGE
Lloh209:
    add	x24, x24, _rv_fp_value0@PAGEOFF
Lloh210:
    adrp	x25, _rv_fp_value1@PAGE
Lloh211:
    add	x25, x25, _rv_fp_value1@PAGEOFF
Lloh212:
    adrp	x23, _rv_fp_value2@PAGE
Lloh213:
    add	x23, x23, _rv_fp_value2@PAGEOFF
    b	LBB9_69
LBB9_81:
    mov	x0, #0                          ; =0x0
LBB9_82:                                ; %common.ret
    ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
    add	sp, sp, #112
    ret
LBB9_83:
Lloh214:
    adrp	x24, _rv_fp_value0@PAGE
Lloh215:
    add	x24, x24, _rv_fp_value0@PAGEOFF
Lloh216:
    adrp	x25, _rv_fp_value1@PAGE
Lloh217:
    add	x25, x25, _rv_fp_value1@PAGEOFF
    b	LBB9_69
    .loh AdrpAdd	Lloh118, Lloh119
    .loh AdrpAdd	Lloh120, Lloh121
    .loh AdrpAdd	Lloh122, Lloh123
    .loh AdrpAdd	Lloh124, Lloh125
    .loh AdrpLdr	Lloh136, Lloh137
    .loh AdrpAdrp	Lloh134, Lloh136
    .loh AdrpLdr	Lloh134, Lloh135
    .loh AdrpAdrp	Lloh132, Lloh134
    .loh AdrpLdr	Lloh132, Lloh133
    .loh AdrpAdrp	Lloh130, Lloh132
    .loh AdrpLdr	Lloh130, Lloh131
    .loh AdrpAdd	Lloh128, Lloh129
    .loh AdrpAdd	Lloh126, Lloh127
    .loh AdrpAdd	Lloh138, Lloh139
    .loh AdrpAdd	Lloh140, Lloh141
    .loh AdrpAdd	Lloh142, Lloh143
    .loh AdrpAdd	Lloh148, Lloh149
    .loh AdrpAdd	Lloh146, Lloh147
    .loh AdrpAdd	Lloh144, Lloh145
    .loh AdrpAdd	Lloh150, Lloh151
    .loh AdrpAdd	Lloh152, Lloh153
    .loh AdrpAdd	Lloh154, Lloh155
    .loh AdrpLdr	Lloh162, Lloh163
    .loh AdrpAdrp	Lloh160, Lloh162
    .loh AdrpLdr	Lloh160, Lloh161
    .loh AdrpAdrp	Lloh158, Lloh160
    .loh AdrpLdr	Lloh158, Lloh159
    .loh AdrpAdrp	Lloh156, Lloh158
    .loh AdrpLdr	Lloh156, Lloh157
    .loh AdrpAdd	Lloh164, Lloh165
    .loh AdrpAdd	Lloh166, Lloh167
    .loh AdrpAdd	Lloh168, Lloh169
    .loh AdrpAdd	Lloh170, Lloh171
    .loh AdrpAdd	Lloh172, Lloh173
    .loh AdrpAdd	Lloh174, Lloh175
    .loh AdrpAdd	Lloh178, Lloh179
    .loh AdrpAdd	Lloh176, Lloh177
    .loh AdrpLdr	Lloh186, Lloh187
    .loh AdrpAdrp	Lloh184, Lloh186
    .loh AdrpLdr	Lloh184, Lloh185
    .loh AdrpAdrp	Lloh182, Lloh184
    .loh AdrpLdr	Lloh182, Lloh183
    .loh AdrpAdrp	Lloh180, Lloh182
    .loh AdrpLdr	Lloh180, Lloh181
    .loh AdrpAdd	Lloh196, Lloh197
    .loh AdrpAdd	Lloh194, Lloh195
    .loh AdrpAdd	Lloh192, Lloh193
    .loh AdrpAdd	Lloh190, Lloh191
    .loh AdrpAdd	Lloh188, Lloh189
    .loh AdrpAdd	Lloh198, Lloh199
    .loh AdrpAdd	Lloh200, Lloh201
    .loh AdrpAdd	Lloh204, Lloh205
    .loh AdrpAdd	Lloh202, Lloh203
    .loh AdrpAdd	Lloh212, Lloh213
    .loh AdrpAdd	Lloh210, Lloh211
    .loh AdrpAdd	Lloh208, Lloh209
    .loh AdrpAdd	Lloh206, Lloh207
    .loh AdrpAdd	Lloh216, Lloh217
    .loh AdrpAdd	Lloh214, Lloh215
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_rv_fp_operations               ; @rv_fp_operations
_rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"

    .globl	_rv_fp_names                    ; @rv_fp_names
_rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"

    .globl	_rv_fp_rne                      ; @rv_fp_rne
_rv_fp_rne:
    .asciz	"rne"

    .globl	_rv_fp_dyn                      ; @rv_fp_dyn
_rv_fp_dyn:
    .asciz	"dyn"

    .globl	_rv_fp_f32                      ; @rv_fp_f32
_rv_fp_f32:
    .asciz	".f32"

    .globl	_rv_fp_f64                      ; @rv_fp_f64
_rv_fp_f64:
    .asciz	".f64"

    .globl	_rv_fp_s                        ; @rv_fp_s
_rv_fp_s:
    .asciz	".s"

    .globl	_rv_fp_d                        ; @rv_fp_d
_rv_fp_d:
    .asciz	".d"

    .globl	_rv_fp_box                      ; @rv_fp_box
_rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"

    .globl	_rv_fp_unbox0                   ; @rv_fp_unbox0
_rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_unbox1                   ; @rv_fp_unbox1
_rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_unbox2                   ; @rv_fp_unbox2
_rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_value0                   ; @rv_fp_value0
_rv_fp_value0:
    .asciz	"__asmx_rv_fp0"

    .globl	_rv_fp_value1                   ; @rv_fp_value1
_rv_fp_value1:
    .asciz	"__asmx_rv_fp1"

    .globl	_rv_fp_value2                   ; @rv_fp_value2
_rv_fp_value2:
    .asciz	"__asmx_rv_fp2"

    .globl	_rv_fp_arithmetic0              ; @rv_fp_arithmetic0
_rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"

    .globl	_rv_fp_arithmetic1              ; @rv_fp_arithmetic1
_rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	_rv_fp_arithmetic2              ; @rv_fp_arithmetic2
_rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	_rv_fp_arithmetic3              ; @rv_fp_arithmetic3
_rv_fp_arithmetic3:
    .asciz	"#s\n"

    .globl	_rv_fp_canonical                ; @rv_fp_canonical
_rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"

    .globl	_rv_fp_nan32                    ; @rv_fp_nan32
_rv_fp_nan32:
    .asciz	"0x7fc00000"

    .globl	_rv_fp_nan64                    ; @rv_fp_nan64
_rv_fp_nan64:
    .asciz	"0x7ff8000000000000"

    .globl	_rv_fp_mov                      ; @rv_fp_mov
_rv_fp_mov:
    .asciz	"    mov #b, #s\n"

    .globl	_rv_fp_mov32                    ; @rv_fp_mov32
_rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"

    .globl	_rv_fp_to_d                     ; @rv_fp_to_d
_rv_fp_to_d:
    .asciz	"fmv.d.x"

    .globl	_rv_fp_to_s                     ; @rv_fp_to_s
_rv_fp_to_s:
    .asciz	"fmv.w.x"

    .globl	_rv_fp_from_d                   ; @rv_fp_from_d
_rv_fp_from_d:
    .asciz	"fmv.x.d"

    .globl	_rv_fp_from_s                   ; @rv_fp_from_s
_rv_fp_from_s:
    .asciz	"fmv.x.w"

    .globl	_rv_fp_ext                      ; @rv_fp_ext
_rv_fp_ext:
    .asciz	"fcvt.d.s"

    .globl	_rv_fp_trunc                    ; @rv_fp_trunc
_rv_fp_trunc:
    .asciz	"fcvt.s.d"

    .globl	_rv_fp_extend                   ; @rv_fp_extend
_rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"

    .globl	_rv_fp_narrow                   ; @rv_fp_narrow
_rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"

    .globl	_rv_fp_return                   ; @rv_fp_return
_rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"

    .globl	_rv_fp_flw                      ; @rv_fp_flw
_rv_fp_flw:
    .asciz	"flw"

    .globl	_rv_fp_fld                      ; @rv_fp_fld
_rv_fp_fld:
    .asciz	"fld"

    .globl	_rv_fp_fsw                      ; @rv_fp_fsw
_rv_fp_fsw:
    .asciz	"fsw"

    .globl	_rv_fp_fsd                      ; @rv_fp_fsd
_rv_fp_fsd:
    .asciz	"fsd"

    .globl	_rv_fp_load32                   ; @rv_fp_load32
_rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"

    .globl	_rv_fp_load64                   ; @rv_fp_load64
_rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"

    .globl	_rv_fp_store32                  ; @rv_fp_store32
_rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"

    .globl	_rv_fp_store64                  ; @rv_fp_store64
_rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"

    .globl	_rv_fp_convert                  ; @rv_fp_convert
_rv_fp_convert:
    .asciz	"fcvt."

    .globl	_rv_fp_rtz                      ; @rv_fp_rtz
_rv_fp_rtz:
    .asciz	"rtz"

    .globl	_rv_fp_signed                   ; @rv_fp_signed
_rv_fp_signed:
    .asciz	"sitofp"

    .globl	_rv_fp_unsigned                 ; @rv_fp_unsigned
_rv_fp_unsigned:
    .asciz	"uitofp"

    .globl	_rv_fp_sat_signed32             ; @rv_fp_sat_signed32
_rv_fp_sat_signed32:
    .asciz	"fptosi32"

    .globl	_rv_fp_sat_unsigned32           ; @rv_fp_sat_unsigned32
_rv_fp_sat_unsigned32:
    .asciz	"fptoui32"

    .globl	_rv_fp_sat_signed64             ; @rv_fp_sat_signed64
_rv_fp_sat_signed64:
    .asciz	"fptosi"

    .globl	_rv_fp_sat_unsigned64           ; @rv_fp_sat_unsigned64
_rv_fp_sat_unsigned64:
    .asciz	"fptoui"

    .globl	_rv_fp_signed_max32             ; @rv_fp_signed_max32
_rv_fp_signed_max32:
    .asciz	"0x7fffffff"

    .globl	_rv_fp_unsigned_max32           ; @rv_fp_unsigned_max32
_rv_fp_unsigned_max32:
    .asciz	"0xffffffff"

    .globl	_rv_fp_signed_max64             ; @rv_fp_signed_max64
_rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"

    .globl	_rv_fp_unsigned_max64           ; @rv_fp_unsigned_max64
_rv_fp_unsigned_max64:
    .asciz	"-1"

    .globl	_rv_fp_zero_integer             ; @rv_fp_zero_integer
_rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"

    .globl	_rv_fp_sign_integer             ; @rv_fp_sign_integer
_rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"

    .globl	_rv_fp_integer                  ; @rv_fp_integer
_rv_fp_integer:
    .asciz	"__asmx_rv_int"

    .globl	_rv_fp_check_nan                ; @rv_fp_check_nan
_rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"

    .globl	_rv_fp_saturate_nan             ; @rv_fp_saturate_nan
_rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"

    .globl	_rv_fp_sign_result              ; @rv_fp_sign_result
_rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"

.subsections_via_symbols
