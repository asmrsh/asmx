    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_native_indirect_name
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_native_indirect_name
    .p2align	2
_asmx_native_indirect_name:             ; @asmx_native_indirect_name
    .cfi_startproc
; %bb.0:                                ; %entry
    mov	x8, x1
    dup.2d	v0, x2
Lloh0:
    adrp	x9, lCPI0_0@PAGE
Lloh1:
    ldr	q1, [x9, lCPI0_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh2:
    adrp	x9, lCPI0_1@PAGE
Lloh3:
    ldr	q2, [x9, lCPI0_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh4:
    adrp	x9, lCPI0_2@PAGE
Lloh5:
    ldr	q3, [x9, lCPI0_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh6:
    adrp	x9, lCPI0_3@PAGE
Lloh7:
    ldr	q4, [x9, lCPI0_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1]
Lloh8:
    adrp	x1, _native_indirect_name@PAGE
Lloh9:
    add	x1, x1, _native_indirect_name@PAGEOFF
    mov	x2, x8
    mov	x3, #0                          ; =0x0
    b	_asmx_render
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_register_native_indirect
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
    .globl	_asmx_register_native_indirect
    .p2align	2
_asmx_register_native_indirect:         ; @asmx_register_native_indirect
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
    mov	x23, x0
    ldrb	w8, [x23]
    cbz	w8, LBB1_6
LBB1_1:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w8, #61
    b.eq	LBB1_3
; %bb.2:                                ; %next.28
                                        ;   in Loop: Header=BB1_1 Depth=1
    add	x23, x23, #1
    ldrb	w8, [x23]
    cbnz	w8, LBB1_1
    b	LBB1_6
LBB1_3:                                 ; %bb.parse
    mov	x19, x1
    add	x20, x2, #1, lsl #12            ; =4096
    strb	wzr, [x23]
    mov	x22, x2
    add	x1, x2, #1, lsl #12             ; =4096
    bl	_asmx_literal
    mov	w8, #61                         ; =0x3d
    strb	w8, [x23]
    cbz	x0, LBB1_6
; %bb.4:                                ; %next.43
    ldr	x24, [x20]
    cmp	x24, #1
    b.lt	LBB1_6
; %bb.5:                                ; %next.49
    add	x0, x23, #1
    bl	_strlen
    cmp	x0, #3999
    b.ls	LBB1_8
LBB1_6:                                 ; %common.ret.loopexit
    mov	w0, #1                          ; =0x1
LBB1_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB1_8:                                 ; %next.58
    mov	x21, x0
    dup.2d	v0, x24
Lloh10:
    adrp	x8, lCPI1_0@PAGE
Lloh11:
    ldr	q1, [x8, lCPI1_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh12:
    adrp	x8, lCPI1_1@PAGE
Lloh13:
    ldr	q2, [x8, lCPI1_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh14:
    adrp	x8, lCPI1_2@PAGE
Lloh15:
    ldr	q3, [x8, lCPI1_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh16:
    adrp	x8, lCPI1_3@PAGE
Lloh17:
    ldr	q4, [x8, lCPI1_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x22, #4096]
Lloh18:
    adrp	x1, _native_indirect_name@PAGE
Lloh19:
    add	x1, x1, _native_indirect_name@PAGEOFF
    add	x2, x22, #1, lsl #12            ; =4096
    mov	x0, x22
    mov	x3, #0                          ; =0x0
    bl	_asmx_render
    mov	w8, #61                         ; =0x3d
    strb	w8, [x0], #1
    add	x1, x23, #1
    add	x2, x21, #1
    bl	_memcpy
    mov	x0, x22
    mov	w1, #1                          ; =0x1
    mov	x2, x19
    mov	x3, x20
    bl	_asmx_register_native_signature
    mov	x8, x0
    mov	w0, #1                          ; =0x1
    cbnz	w8, LBB1_7
; %bb.9:                                ; %next.88
    mov	w0, #0                          ; =0x0
    ldr	x8, [x19, #16]
    mov	w9, #3                          ; =0x3
    str	x9, [x8, #8]
    b	LBB1_7
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_find_native_external_data ; -- Begin function asmx_find_native_external_data
    .p2align	2
_asmx_find_native_external_data:        ; @asmx_find_native_external_data
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
    stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    .cfi_offset w19, -24
    .cfi_offset w20, -32
    mov	x20, x0
    add	x19, x1, #56
LBB2_1:                                 ; %bb.next
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x19, [x19]
    cbz	x19, LBB2_3
; %bb.2:                                ; %next.100
                                        ;   in Loop: Header=BB2_1 Depth=1
    ldr	x0, [x19, #8]
    mov	x1, x20
    bl	_asmx_streq
    cbz	x0, LBB2_1
LBB2_3:                                 ; %common.ret
    mov	x0, x19
    ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_register_native_external_data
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
    .globl	_asmx_register_native_external_data
    .p2align	2
_asmx_register_native_external_data:    ; @asmx_register_native_external_data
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
    mov	x20, x1
    mov	x19, x0
    bl	_asmx_is_identifier
    cbz	x0, LBB3_6
; %bb.1:                                ; %next.121
    add	x20, x20, #56
    mov	x21, x20
LBB3_2:                                 ; %bb.next.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x21, [x21]
    cbz	x21, LBB3_4
; %bb.3:                                ; %next.100.i
                                        ;   in Loop: Header=BB3_2 Depth=1
    ldr	x0, [x21, #8]
    mov	x1, x19
    bl	_asmx_streq
    cbz	x0, LBB3_2
    b	LBB3_6
LBB3_4:                                 ; %next.128
    mov	w0, #24                         ; =0x18
    bl	_malloc
    cbz	x0, LBB3_6
; %bb.5:                                ; %next.132
    mov	x8, x0
    mov	w0, #0                          ; =0x0
Lloh20:
    adrp	x9, lCPI3_0@PAGE
Lloh21:
    ldr	q0, [x9, lCPI3_0@PAGEOFF]
Lloh22:
    adrp	x9, lCPI3_1@PAGE
Lloh23:
    ldr	q1, [x9, lCPI3_1@PAGEOFF]
Lloh24:
    adrp	x9, lCPI3_2@PAGE
Lloh25:
    ldr	q2, [x9, lCPI3_2@PAGEOFF]
Lloh26:
    adrp	x9, lCPI3_3@PAGE
Lloh27:
    ldr	q3, [x9, lCPI3_3@PAGEOFF]
    ld1r.2d	{ v4 }, [x20]
    ushl.2d	v5, v4, v0
    ushl.2d	v6, v4, v1
    ushl.2d	v7, v4, v2
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    dup.2d	v5, x19
    xtn.8b	v4, v4
    ushl.2d	v6, v5, v2
    ushl.2d	v7, v5, v3
    uzp1.4s	v6, v7, v6
    ushl.2d	v7, v5, v0
    ushl.2d	v5, v5, v1
    uzp1.4s	v5, v5, v7
    uzp1.8h	v5, v5, v6
    xtn.8b	v5, v5
    stp	d4, d5, [x8]
    movi.2d	v4, #0000000000000000
    str	d4, [x8, #16]
    dup.2d	v4, x8
    ushl.2d	v0, v4, v0
    ushl.2d	v1, v4, v1
    ushl.2d	v2, v4, v2
    ushl.2d	v3, v4, v3
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x20]
    b	LBB3_7
LBB3_6:
    mov	w0, #1                          ; =0x1
LBB3_7:                                 ; %common.ret
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_get_native_signature      ; -- Begin function asmx_get_native_signature
    .p2align	2
_asmx_get_native_signature:             ; @asmx_get_native_signature
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    bl	_asmx_symbols_find
    cbz	x0, LBB4_2
; %bb.1:                                ; %next.156
    ldr	x8, [x0]
    sub	x0, x8, #40
LBB4_2:                                 ; %common.ret
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_register_native_signature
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
    .globl	_asmx_register_native_signature
    .p2align	2
_asmx_register_native_signature:        ; @asmx_register_native_signature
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
    mov	x21, x0
    mov	x22, #0                         ; =0x0
LBB5_1:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x22]
    cbz	w8, LBB5_15
; %bb.2:                                ; %bb.scan
                                        ;   in Loop: Header=BB5_1 Depth=1
    cmp	w8, #61
    b.eq	LBB5_4
; %bb.3:                                ; %next.176
                                        ;   in Loop: Header=BB5_1 Depth=1
    add	x22, x22, #1
    cmp	x22, #3801
    b.ne	LBB5_1
    b	LBB5_15
LBB5_4:                                 ; %bb.allocate
    mov	x23, x3
    mov	x24, x1
    mov	x20, x2
    add	x1, x22, #41
    mov	w0, #1                          ; =0x1
    bl	_calloc
    cbz	x0, LBB5_15
; %bb.5:                                ; %next.190
    mov	x19, x0
    add	x25, x21, x22
    add	x0, x25, #1
    mov	x1, x19
    bl	_asmx_literal
    cbz	x0, LBB5_7
; %bb.6:                                ; %next.202
    ldr	x8, [x19]
    cmp	x8, #8
    b.ls	LBB5_8
    b	LBB5_14
LBB5_7:                                 ; %bb.typed
    add	x0, x25, #1
    mov	x1, x19
    mov	x2, x23
    bl	_asmx_parse_native_contract
    cbz	x0, LBB5_14
LBB5_8:                                 ; %bb.name
    add	x0, x19, #40
    mov	x1, x21
    mov	x2, x22
    bl	_memcpy
    add	x0, x19, #40
    bl	_asmx_is_identifier
    cbz	x0, LBB5_14
; %bb.9:                                ; %next.231
    add	x0, x19, #40
    mov	x1, x20
    bl	_asmx_symbols_find
    cbz	x0, LBB5_11
; %bb.10:                               ; %asmx_get_native_signature.exit
    ldr	x8, [x0]
    cmp	x8, #40
    b.ne	LBB5_14
LBB5_11:                                ; %next.238
    add	x0, x19, #40
    mov	x1, x20
    bl	_asmx_symbols_insert
    cbz	x0, LBB5_14
; %bb.12:                               ; %next.245
    mov	w0, #0                          ; =0x0
    cbz	w24, LBB5_17
; %bb.13:                               ; %bb.declaration
    mov	w8, #2                          ; =0x2
    str	x8, [x19, #8]
    add	x8, x20, #16
    ld1r.2d	{ v0 }, [x8]
Lloh28:
    adrp	x8, lCPI5_0@PAGE
Lloh29:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
Lloh30:
    adrp	x8, lCPI5_1@PAGE
Lloh31:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
Lloh32:
    adrp	x8, lCPI5_2@PAGE
Lloh33:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
Lloh34:
    adrp	x8, lCPI5_3@PAGE
Lloh35:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v5, v0, v1
    ushl.2d	v6, v0, v2
    ushl.2d	v7, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v0, v5, v0
    xtn.8b	v0, v0
    str	d0, [x19, #32]
    dup.2d	v0, x19
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #16]
    b	LBB5_16
LBB5_14:                                ; %bb.release
    mov	x0, x19
    bl	_free
LBB5_15:                                ; %common.ret
    mov	w0, #1                          ; =0x1
LBB5_16:                                ; %common.ret
                                        ; kill: def $w0 killed $w0 killed $x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB5_17:                                ; %next.247
    ldr	x8, [x20, #8]
    add	x8, x8, #1
    dup.2d	v0, x8
Lloh36:
    adrp	x8, lCPI5_0@PAGE
Lloh37:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
Lloh38:
    adrp	x8, lCPI5_1@PAGE
Lloh39:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
Lloh40:
    adrp	x8, lCPI5_2@PAGE
Lloh41:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
Lloh42:
    adrp	x8, lCPI5_3@PAGE
Lloh43:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #8]
    b	LBB5_16
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpLdr	Lloh42, Lloh43
    .loh AdrpAdrp	Lloh40, Lloh42
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_native_call_symbol        ; -- Begin function asmx_native_call_symbol
    .p2align	2
_asmx_native_call_symbol:               ; @asmx_native_call_symbol
; %bb.0:                                ; %entry
    mov	x8, x0
    ldrb	w9, [x8]
    cbz	w9, LBB6_3
LBB6_1:                                 ; %bb.scan
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w9, #64
    b.eq	LBB6_4
; %bb.2:                                ; %next.279
                                        ;   in Loop: Header=BB6_1 Depth=1
    add	x8, x8, #1
    ldrb	w9, [x8]
    cbnz	w9, LBB6_1
LBB6_3:                                 ; %common.ret
    ret
LBB6_4:                                 ; %bb.check_p
    ldrb	w9, [x8, #1]
    and	w9, w9, #0xffffffdf
    cmp	w9, #80
    b.ne	LBB6_8
; %bb.5:                                ; %next.289
    ldrb	w9, [x8, #2]
    and	w9, w9, #0xffffffdf
    cmp	w9, #76
    b.ne	LBB6_8
; %bb.6:                                ; %next.297
    ldrb	w9, [x8, #3]
    and	w9, w9, #0xffffffdf
    cmp	w9, #84
    b.ne	LBB6_8
; %bb.7:                                ; %next.305
    ldrb	w9, [x8, #4]
    cbz	w9, LBB6_9
LBB6_8:
    mov	x0, #0                          ; =0x0
    ret
LBB6_9:                                 ; %next.309
    strb	wzr, [x8]
    ret
                                        ; -- End function
    .globl	_asmx_get_native_call_signature ; -- Begin function asmx_get_native_call_signature
    .p2align	2
_asmx_get_native_call_signature:        ; @asmx_get_native_call_signature
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    mov	x8, x0
    ldrb	w9, [x8]
    cbz	w9, LBB7_3
LBB7_1:                                 ; %bb.scan.i
                                        ; =>This Inner Loop Header: Depth=1
    cmp	w9, #64
    b.eq	LBB7_7
; %bb.2:                                ; %next.279.i
                                        ;   in Loop: Header=BB7_1 Depth=1
    add	x8, x8, #1
    ldrb	w9, [x8]
    cbnz	w9, LBB7_1
LBB7_3:                                 ; %asmx_native_call_symbol.exit
    cbz	x0, LBB7_6
LBB7_4:                                 ; %next.321
    bl	_asmx_symbols_find
    cbz	x0, LBB7_6
; %bb.5:                                ; %next.156.i
    ldr	x8, [x0]
    sub	x0, x8, #40
LBB7_6:                                 ; %common.ret
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
LBB7_7:                                 ; %bb.check_p.i
    ldrb	w9, [x8, #1]
    and	w9, w9, #0xffffffdf
    cmp	w9, #80
    b.ne	LBB7_11
; %bb.8:                                ; %next.289.i
    ldrb	w9, [x8, #2]
    and	w9, w9, #0xffffffdf
    cmp	w9, #76
    b.ne	LBB7_11
; %bb.9:                                ; %next.297.i
    ldrb	w9, [x8, #3]
    and	w9, w9, #0xffffffdf
    cmp	w9, #84
    b.ne	LBB7_11
; %bb.10:                               ; %next.305.i
    ldrb	w9, [x8, #4]
    cbz	w9, LBB7_12
LBB7_11:
    mov	x0, #0                          ; =0x0
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
LBB7_12:                                ; %next.309.i
    strb	wzr, [x8]
    cbnz	x0, LBB7_4
    b	LBB7_6
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_native_indirect_name           ; @native_indirect_name
_native_indirect_name:
    .asciz	"__asmx_indirect_#0"

.subsections_via_symbols
