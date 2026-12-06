    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_find_contract             ; -- Begin function asmx_find_contract
    .p2align	2
_asmx_find_contract:                    ; @asmx_find_contract
    .cfi_startproc
; %bb.0:                                ; %entry
    stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -8
    .cfi_offset w29, -16
    bl	_asmx_symbols_find
    cbz	x0, LBB0_2
; %bb.1:                                ; %next.8
    ldr	x8, [x0]
    ldur	x0, [x8, #-8]
LBB0_2:                                 ; %common.ret
    ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_compiler_note_type             ; -- Begin function compiler_note_type
    .p2align	2
_compiler_note_type:                    ; @compiler_note_type
; %bb.0:                                ; %entry
    cmp	x0, #7
    b.lo	LBB1_3
; %bb.1:                                ; %next.23
    mov	w8, #1                          ; =0x1
    strb	w8, [x1]
    cmp	x0, #13
    b.lo	LBB1_3
; %bb.2:                                ; %next.29
    strb	w8, [x1, #1]
LBB1_3:                                 ; %bb.done
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function compiler_remember_contract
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
lCPI2_4:
    .byte	0                               ; 0x0
    .byte	8                               ; 0x8
    .byte	16                              ; 0x10
    .byte	24                              ; 0x18
    .byte	32                              ; 0x20
    .byte	40                              ; 0x28
    .byte	48                              ; 0x30
    .byte	56                              ; 0x38
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .byte	255                             ; 0xff
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_compiler_remember_contract
    .p2align	2
_compiler_remember_contract:            ; @compiler_remember_contract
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
    mov	x21, x2
    mov	x19, x1
    mov	x23, x0
    ldr	x20, [x0, #16]
    mov	x0, x20
    bl	_asmx_symbols_find
    cbz	x0, LBB2_2
; %bb.1:                                ; %asmx_find_contract.exit
    ldr	x8, [x0]
    ldur	x8, [x8, #-8]
    cbnz	x8, LBB2_32
LBB2_2:                                 ; %next.43
    ldr	x25, [x23]
    lsl	x24, x25, #3
    mov	x0, x20
    bl	_strlen
    add	x22, x0, #1
    add	x24, x24, #24
    add	x0, x22, x24
    bl	_malloc
    cbz	x0, LBB2_32
; %bb.3:                                ; %next.62
    ldr	x8, [x23, #8]
    dup.2d	v4, x8
Lloh0:
    adrp	x9, lCPI2_0@PAGE
Lloh1:
    ldr	q0, [x9, lCPI2_0@PAGEOFF]
    ushl.2d	v5, v4, v0
Lloh2:
    adrp	x9, lCPI2_1@PAGE
Lloh3:
    ldr	q1, [x9, lCPI2_1@PAGEOFF]
    ushl.2d	v6, v4, v1
Lloh4:
    adrp	x9, lCPI2_2@PAGE
Lloh5:
    ldr	q2, [x9, lCPI2_2@PAGEOFF]
    ushl.2d	v7, v4, v2
Lloh6:
    adrp	x9, lCPI2_3@PAGE
Lloh7:
    ldr	q3, [x9, lCPI2_3@PAGEOFF]
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    dup.2d	v5, x25
    xtn.8b	v4, v4
    ushl.2d	v6, v5, v2
    ushl.2d	v7, v5, v3
    uzp1.4s	v6, v7, v6
    ushl.2d	v7, v5, v0
    ushl.2d	v5, v5, v1
    uzp1.4s	v5, v5, v7
    uzp1.8h	v5, v5, v6
    xtn.8b	v5, v5
    stp	d4, d5, [x0]
    cmp	x8, #7
    b.lo	LBB2_6
; %bb.4:                                ; %next.23.i
    mov	w9, #1                          ; =0x1
    strb	w9, [x21]
    cmp	x8, #13
    b.lo	LBB2_6
; %bb.5:                                ; %next.29.i
    strb	w9, [x21, #1]
LBB2_6:                                 ; %compiler_note_type.exit
    cbz	x25, LBB2_29
; %bb.7:                                ; %next.79.lr.ph
    and	x8, x25, #0x3
    adrp	x9, lCPI2_4@PAGE
    cmp	x25, #4
    b.hs	LBB2_9
; %bb.8:
    mov	x10, #0                         ; =0x0
    b	LBB2_24
LBB2_9:                                 ; %next.79.lr.ph.new
    mov	x10, #0                         ; =0x0
    and	x11, x25, #0xfffffffffffffffc
    add	x12, x23, #80
    add	x13, x0, #40
    ldr	q4, [x9, lCPI2_4@PAGEOFF]
    mov	w14, #1                         ; =0x1
    b	LBB2_11
LBB2_10:                                ; %compiler_note_type.exit44.3
                                        ;   in Loop: Header=BB2_11 Depth=1
    add	x10, x10, #4
    add	x12, x12, #64
    add	x13, x13, #32
    cmp	x11, x10
    b.eq	LBB2_23
LBB2_11:                                ; %next.79
                                        ; =>This Inner Loop Header: Depth=1
    ldur	x15, [x12, #-48]
    dup.2d	v5, x15
    ushl.2d	v19, v5, v2
    ushl.2d	v18, v5, v3
    ushl.2d	v17, v5, v0
    ushl.2d	v16, v5, v1
    tbl.16b	v5, { v16, v17, v18, v19 }, v4
    stur	d5, [x13, #-24]
    cmp	x15, #7
    b.lo	LBB2_14
; %bb.12:                               ; %next.23.i38
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21]
    cmp	x15, #13
    b.lo	LBB2_14
; %bb.13:                               ; %next.29.i41
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21, #1]
LBB2_14:                                ; %compiler_note_type.exit44
                                        ;   in Loop: Header=BB2_11 Depth=1
    ldur	x15, [x12, #-32]
    dup.2d	v5, x15
    ushl.2d	v6, v5, v0
    ushl.2d	v7, v5, v1
    ushl.2d	v16, v5, v2
    ushl.2d	v5, v5, v3
    uzp1.4s	v5, v5, v16
    uzp1.4s	v6, v7, v6
    uzp1.8h	v5, v6, v5
    xtn.8b	v5, v5
    stur	d5, [x13, #-16]
    cmp	x15, #7
    b.lo	LBB2_17
; %bb.15:                               ; %next.23.i38.1
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21]
    cmp	x15, #13
    b.lo	LBB2_17
; %bb.16:                               ; %next.29.i41.1
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21, #1]
LBB2_17:                                ; %compiler_note_type.exit44.1
                                        ;   in Loop: Header=BB2_11 Depth=1
    ldur	x15, [x12, #-16]
    dup.2d	v5, x15
    ushl.2d	v6, v5, v0
    ushl.2d	v7, v5, v1
    ushl.2d	v16, v5, v2
    ushl.2d	v5, v5, v3
    uzp1.4s	v5, v5, v16
    uzp1.4s	v6, v7, v6
    uzp1.8h	v5, v6, v5
    xtn.8b	v5, v5
    stur	d5, [x13, #-8]
    cmp	x15, #7
    b.lo	LBB2_20
; %bb.18:                               ; %next.23.i38.2
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21]
    cmp	x15, #13
    b.lo	LBB2_20
; %bb.19:                               ; %next.29.i41.2
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21, #1]
LBB2_20:                                ; %compiler_note_type.exit44.2
                                        ;   in Loop: Header=BB2_11 Depth=1
    ldr	x15, [x12]
    dup.2d	v5, x15
    ushl.2d	v6, v5, v0
    ushl.2d	v7, v5, v1
    ushl.2d	v16, v5, v2
    ushl.2d	v5, v5, v3
    uzp1.4s	v5, v5, v16
    uzp1.4s	v6, v7, v6
    uzp1.8h	v5, v6, v5
    xtn.8b	v5, v5
    str	d5, [x13]
    cmp	x15, #7
    b.lo	LBB2_10
; %bb.21:                               ; %next.23.i38.3
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21]
    cmp	x15, #13
    b.lo	LBB2_10
; %bb.22:                               ; %next.29.i41.3
                                        ;   in Loop: Header=BB2_11 Depth=1
    strb	w14, [x21, #1]
    b	LBB2_10
LBB2_23:                                ; %bb.insert.loopexit.unr-lcssa
    cbz	x8, LBB2_29
LBB2_24:                                ; %next.79.epil.preheader
    add	x11, x0, x10, lsl #3
    add	x11, x11, #16
    add	x10, x23, x10, lsl #4
    add	x10, x10, #32
    ldr	q4, [x9, lCPI2_4@PAGEOFF]
    mov	w9, #1                          ; =0x1
    b	LBB2_26
LBB2_25:                                ; %compiler_note_type.exit44.epil
                                        ;   in Loop: Header=BB2_26 Depth=1
    add	x11, x11, #8
    add	x10, x10, #16
    subs	x8, x8, #1
    b.eq	LBB2_29
LBB2_26:                                ; %next.79.epil
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x12, [x10]
    dup.2d	v5, x12
    ushl.2d	v19, v5, v2
    ushl.2d	v18, v5, v3
    ushl.2d	v17, v5, v0
    ushl.2d	v16, v5, v1
    tbl.16b	v5, { v16, v17, v18, v19 }, v4
    str	d5, [x11]
    cmp	x12, #7
    b.lo	LBB2_25
; %bb.27:                               ; %next.23.i38.epil
                                        ;   in Loop: Header=BB2_26 Depth=1
    strb	w9, [x21]
    cmp	x12, #13
    b.lo	LBB2_25
; %bb.28:                               ; %next.29.i41.epil
                                        ;   in Loop: Header=BB2_26 Depth=1
    strb	w9, [x21, #1]
    b	LBB2_25
LBB2_29:                                ; %bb.insert
    add	x23, x24, x0
    mov	x21, x0
    dup.2d	v4, x0
    ushl.2d	v0, v4, v0
    ushl.2d	v1, v4, v1
    ushl.2d	v2, v4, v2
    ushl.2d	v3, v4, v3
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    stur	d0, [x23, #-8]
    mov	x0, x23
    mov	x1, x20
    mov	x2, x22
    bl	_memcpy
    mov	x0, x23
    mov	x1, x19
    bl	_asmx_symbols_insert
    cbz	x0, LBB2_31
; %bb.30:
    mov	w0, #0                          ; =0x0
    b	LBB2_33
LBB2_31:                                ; %next.122
    mov	x0, x21
    bl	_free
LBB2_32:                                ; %common.ret
    mov	w0, #1                          ; =0x1
LBB2_33:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_collect_contracts         ; -- Begin function asmx_collect_contracts
    .p2align	2
_asmx_collect_contracts:                ; @asmx_collect_contracts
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
    mov	x19, x6
    mov	x20, x5
    mov	x21, x4
    mov	x23, x3
    mov	x24, x2
    mov	x25, x1
    mov	x22, x0
LBB3_1:                                 ; %bb.next_line
                                        ; =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x25
    mov	x2, #0                          ; =0x0
    mov	x3, x20
    mov	x4, x19
    bl	_asmx_host_tokenize
    cmn	x0, #1
    b.eq	LBB3_6
; %bb.2:                                ; %bb.next_line
                                        ;   in Loop: Header=BB3_1 Depth=1
    cbz	x0, LBB3_7
; %bb.3:                                ; %next.151
                                        ;   in Loop: Header=BB3_1 Depth=1
    ldur	x0, [x25, #24]
    bl	_asmx_directive_kind
    sub	x8, x0, #3
    cmn	x8, #2
    b.lo	LBB3_1
; %bb.4:                                ; %bb.parse
                                        ;   in Loop: Header=BB3_1 Depth=1
    ldr	x1, [x25, #792]
    add	x0, x25, #24
    mov	x2, x24
    bl	_asmx_signature
    cbz	x0, LBB3_6
; %bb.5:                                ; %next.173
                                        ;   in Loop: Header=BB3_1 Depth=1
    mov	x0, x24
    mov	x1, x23
    mov	x2, x21
    bl	_compiler_remember_contract
    cbz	w0, LBB3_1
LBB3_6:                                 ; %common.ret
    mov	w0, #1                          ; =0x1
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB3_7:                                 ; %bb.rewind
    mov	x0, x22
    mov	x1, #0                          ; =0x0
    mov	w2, #0                          ; =0x0
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_fseek
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_reference_label
lCPI4_0:
    .long	0                               ; 0x0
    .long	4294967288                      ; 0xfffffff8
    .long	4294967280                      ; 0xfffffff0
    .long	4294967272                      ; 0xffffffe8
lCPI4_1:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI4_2:
    .quad	0                               ; 0x0
    .quad	-8                              ; 0xfffffffffffffff8
lCPI4_3:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI4_4:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_reference_label
    .p2align	2
_asmx_reference_label:                  ; @asmx_reference_label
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
    mov	x23, x4
    mov	x19, x3
    mov	x21, x2
    mov	x20, x1
    mov	x22, x0
    bl	_asmx_is_identifier
    cbz	x0, LBB4_12
; %bb.1:                                ; %next.200
    mov	x0, x22
    mov	x1, x21
    bl	_asmx_symbols_find
    cbz	x0, LBB4_5
; %bb.2:                                ; %bb.found
    ldr	x8, [x0]
    ldur	x0, [x8, #-8]
    cbz	w20, LBB4_12
; %bb.3:                                ; %next.263
    ldur	x9, [x8, #-16]
    cbz	x9, LBB4_10
LBB4_4:
    mov	x0, #0                          ; =0x0
    b	LBB4_12
LBB4_5:                                 ; %next.207
    mov	x0, x23
    bl	_asmx_host_graph_block
    cbz	x0, LBB4_12
; %bb.6:                                ; %next.212
    mov	x25, x0
    mov	x0, x22
    bl	_strlen
    mov	x24, x0
    add	x0, x0, #17
    bl	_malloc
    cbz	x0, LBB4_12
; %bb.7:                                ; %next.224
    mov	x23, x0
    dup.4s	v0, w20
Lloh8:
    adrp	x8, lCPI4_0@PAGE
Lloh9:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.4s	v0, v0, v1
    xtn.4h	v0, v0
    umov.h	w8, v0[3]
    umov.h	w9, v0[2]
    umov.h	w10, v0[1]
Lloh10:
    adrp	x11, lCPI4_1@PAGE
Lloh11:
    ldr	q1, [x11, lCPI4_1@PAGEOFF]
Lloh12:
    adrp	x11, lCPI4_2@PAGE
Lloh13:
    ldr	q2, [x11, lCPI4_2@PAGEOFF]
Lloh14:
    adrp	x11, lCPI4_3@PAGE
Lloh15:
    ldr	q3, [x11, lCPI4_3@PAGEOFF]
Lloh16:
    adrp	x11, lCPI4_4@PAGE
Lloh17:
    ldr	q4, [x11, lCPI4_4@PAGEOFF]
    umov.h	w11, v0[0]
    dup.2d	v0, x25
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v2
    ushl.2d	v3, v0, v3
    ushl.2d	v0, v0, v4
    movi.2d	v4, #0000000000000000
    mov.b	v4[0], w11
    mov.b	v4[1], w10
    mov.b	v4[2], w9
    mov.b	v4[3], w8
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    stp	d4, d0, [x0], #16
    add	x2, x24, #1
    mov	x1, x22
    bl	_memcpy
    add	x0, x23, #16
    mov	x1, x21
    bl	_asmx_symbols_insert
    cbz	x0, LBB4_13
; %bb.8:                                ; %next.246
    cbz	w20, LBB4_14
; %bb.9:
    mov	x0, x25
    b	LBB4_12
LBB4_10:                                ; %next.267
    mov	w9, #1                          ; =0x1
    stur	x9, [x8, #-16]
    mov	x8, #-1                         ; =0xffffffffffffffff
LBB4_11:                                ; %bb.success.sink.split
    ldr	x9, [x19]
    add	x8, x9, x8
    dup.2d	v0, x8
Lloh18:
    adrp	x8, lCPI4_1@PAGE
Lloh19:
    ldr	q1, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh20:
    adrp	x8, lCPI4_2@PAGE
Lloh21:
    ldr	q2, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh22:
    adrp	x8, lCPI4_3@PAGE
Lloh23:
    ldr	q3, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh24:
    adrp	x8, lCPI4_4@PAGE
Lloh25:
    ldr	q4, [x8, lCPI4_4@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
LBB4_12:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
LBB4_13:                                ; %bb.release
    mov	x0, x23
    bl	_free
    b	LBB4_4
LBB4_14:
    mov	w8, #1                          ; =0x1
    mov	x0, x25
    b	LBB4_11
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpAdrp	Lloh14, Lloh16
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpLdr	Lloh8, Lloh9
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_reference_function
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
lCPI5_4:
    .long	0                               ; 0x0
    .long	4294967288                      ; 0xfffffff8
    .long	4294967280                      ; 0xfffffff0
    .long	4294967272                      ; 0xffffffe8
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_reference_function
    .p2align	2
_asmx_reference_function:               ; @asmx_reference_function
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
    mov	x21, x3
    mov	x20, x2
    mov	x23, x1
    mov	x22, x0
    cmn	w1, #3
    b.ls	LBB5_2
; %bb.1:                                ; %bb.data_symbol
    bl	_asmx_is_data_name
    cbnz	x0, LBB5_3
    b	LBB5_16
LBB5_2:                                 ; %next.290
    bl	_asmx_is_identifier
    cbz	x0, LBB5_16
LBB5_3:                                 ; %next.298
    mov	x0, x22
    mov	x1, x21
    bl	_asmx_symbols_find
    cbz	x0, LBB5_8
; %bb.4:                                ; %bb.found
    mov	w9, w23
    ldr	x8, [x0]
    ldur	s0, [x8, #-8]
    movi	d1, #0x000000ffffffff
    and.8b	v0, v0, v1
    fmov	x10, d0
    cmp	x9, x10
    b.ne	LBB5_7
; %bb.5:                                ; %next.359
    cbz	w20, LBB5_15
; %bb.6:                                ; %next.361
    ldur	s0, [x8, #-4]
    and.8b	v0, v0, v1
    fmov	x9, d0
    cbz	x9, LBB5_13
LBB5_7:
    mov	w0, #0                          ; =0x0
    b	LBB5_16
LBB5_8:                                 ; %next.305
    mov	x0, x22
    bl	_strlen
    mov	x24, x0
    add	x0, x0, #9
    bl	_malloc
    cbz	x0, LBB5_16
; %bb.9:                                ; %next.317
    dup.4s	v0, w23
Lloh26:
    adrp	x8, lCPI5_4@PAGE
Lloh27:
    ldr	q1, [x8, lCPI5_4@PAGEOFF]
    ushl.4s	v0, v0, v1
    xtn.4h	v0, v0
    uzp1.8b	v0, v0, v0
    dup.4s	v2, w20
    ushl.4s	v1, v2, v1
    xtn.4h	v1, v1
    uzp1.8b	v1, v1, v0
    mov.s	v0[1], v1[0]
    mov	x23, x0
    mov	x25, x0
    str	d0, [x25], #8
    add	x2, x24, #1
    mov	x0, x25
    mov	x1, x22
    bl	_memcpy
    mov	x0, x25
    mov	x1, x21
    bl	_asmx_symbols_insert
    cbz	x0, LBB5_12
; %bb.10:                               ; %next.339
    cbnz	w20, LBB5_15
; %bb.11:                               ; %next.341
    ldr	x8, [x19]
    add	x8, x8, #1
    b	LBB5_14
LBB5_12:                                ; %bb.release
    mov	x0, x23
    bl	_free
    mov	w0, #0                          ; =0x0
    b	LBB5_16
LBB5_13:                                ; %next.365
    movi.2s	v0, #1
    stur	s0, [x8, #-4]
    ldr	x8, [x19]
    sub	x8, x8, #1
LBB5_14:                                ; %common.ret
    dup.2d	v0, x8
Lloh28:
    adrp	x8, lCPI5_0@PAGE
Lloh29:
    ldr	q1, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh30:
    adrp	x8, lCPI5_1@PAGE
Lloh31:
    ldr	q2, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh32:
    adrp	x8, lCPI5_2@PAGE
Lloh33:
    ldr	q3, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh34:
    adrp	x8, lCPI5_3@PAGE
Lloh35:
    ldr	q4, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
LBB5_15:                                ; %common.ret
    mov	w0, #1                          ; =0x1
LBB5_16:                                ; %common.ret
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .cfi_endproc
                                        ; -- End function
.subsections_via_symbols
