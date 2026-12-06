    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_symbol_hash                    ; -- Begin function symbol_hash
    .p2align	2
_symbol_hash:                           ; @symbol_hash
; %bb.0:                                ; %entry
    mov	x8, x0
    mov	x0, #8997                       ; =0x2325
    movk	x0, #33826, lsl #16
    movk	x0, #40164, lsl #32
    movk	x0, #52210, lsl #48
    ldrb	w10, [x8], #1
    cbz	w10, LBB0_3
; %bb.1:                                ; %next.4.preheader
    mov	x9, #435                        ; =0x1b3
    movk	x9, #256, lsl #32
LBB0_2:                                 ; %next.4
                                        ; =>This Inner Loop Header: Depth=1
    mov	w10, w10
    eor	x10, x0, x10
    mul	x0, x10, x9
    ldrb	w10, [x8], #1
    cbnz	w10, LBB0_2
LBB0_3:                                 ; %bb.done
    ret
                                        ; -- End function
    .globl	_symbol_bucket                  ; -- Begin function symbol_bucket
    .p2align	2
_symbol_bucket:                         ; @symbol_bucket
; %bb.0:                                ; %entry
    ldp	x9, x8, [x0]
    and	x8, x8, x1
    add	x0, x9, x8, lsl #3
    ret
                                        ; -- End function
    .globl	_symbol_link                    ; -- Begin function symbol_link
    .p2align	2
_symbol_link:                           ; @symbol_link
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
    ldp	x9, x8, [x1]
    and	x8, x8, x2
    add	x21, x9, x8, lsl #3
    ldr	x22, [x21]
    cbz	x22, LBB2_5
; %bb.1:                                ; %next.41.preheader
    mov	x19, x2
    mov	x20, x0
    b	LBB2_3
LBB2_2:                                 ; %bb.advance
                                        ;   in Loop: Header=BB2_3 Depth=1
    ldr	x8, [x22, #8]!
    mov	x21, x22
    mov	x22, x8
    cbz	x8, LBB2_5
LBB2_3:                                 ; %next.41
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x22, #16]
    cmp	x8, x19
    b.ne	LBB2_2
; %bb.4:                                ; %next.48
                                        ;   in Loop: Header=BB2_3 Depth=1
    ldr	x0, [x22]
    mov	x1, x20
    bl	_asmx_streq
    cbz	x0, LBB2_2
LBB2_5:                                 ; %bb.found
    mov	x0, x21
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_symbols_find              ; -- Begin function asmx_symbols_find
    .p2align	2
_asmx_symbols_find:                     ; @asmx_symbols_find
    .cfi_startproc
; %bb.0:                                ; %entry
    ldr	x8, [x1]
    cbz	x8, LBB3_11
; %bb.1:                                ; %next.67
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
    mov	x19, x0
    mov	x20, #8997                      ; =0x2325
    movk	x20, #33826, lsl #16
    movk	x20, #40164, lsl #32
    movk	x20, #52210, lsl #48
    ldrb	w11, [x0]
    cbz	w11, LBB3_4
; %bb.2:                                ; %next.4.i.preheader
    add	x9, x19, #1
    mov	x10, #435                       ; =0x1b3
    movk	x10, #256, lsl #32
LBB3_3:                                 ; %next.4.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	w11, w11
    eor	x11, x20, x11
    mul	x20, x11, x10
    ldrb	w11, [x9], #1
    cbnz	w11, LBB3_3
LBB3_4:                                 ; %symbol_hash.exit
    ldp	x8, x9, [x8]
    and	x9, x9, x20
    add	x21, x8, x9, lsl #3
    ldr	x22, [x21]
    cbnz	x22, LBB3_7
LBB3_5:
    mov	x0, #0                          ; =0x0
    b	LBB3_10
LBB3_6:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB3_7 Depth=1
    ldr	x8, [x22, #8]!
    mov	x21, x22
    mov	x22, x8
    cbz	x8, LBB3_5
LBB3_7:                                 ; %next.41.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x22, #16]
    cmp	x8, x20
    b.ne	LBB3_6
; %bb.8:                                ; %next.48.i
                                        ;   in Loop: Header=BB3_7 Depth=1
    ldr	x0, [x22]
    mov	x1, x19
    bl	_asmx_streq
    cbz	x0, LBB3_6
; %bb.9:                                ; %next.48.i.symbol_link.exit.loopexit_crit_edge
    ldr	x0, [x21]
LBB3_10:
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB3_11:
    mov	x0, #0                          ; =0x0
    ret
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function symbol_table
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
    .globl	_symbol_table
    .p2align	2
_symbol_table:                          ; @symbol_table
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
    mov	w0, #1                          ; =0x1
    mov	w1, #24                         ; =0x18
    bl	_calloc
    cbz	x0, LBB4_4
; %bb.1:                                ; %next.88
    mov	x20, x0
    mov	w0, #8                          ; =0x8
    mov	w1, #8                          ; =0x8
    bl	_calloc
    cbz	x0, LBB4_3
; %bb.2:                                ; %next.93
    dup.2d	v0, x0
Lloh0:
    adrp	x8, lCPI4_0@PAGE
Lloh1:
    ldr	q1, [x8, lCPI4_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh2:
    adrp	x8, lCPI4_1@PAGE
Lloh3:
    ldr	q3, [x8, lCPI4_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh4:
    adrp	x8, lCPI4_2@PAGE
Lloh5:
    ldr	q5, [x8, lCPI4_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh6:
    adrp	x8, lCPI4_3@PAGE
Lloh7:
    ldr	q7, [x8, lCPI4_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    mov	x0, x20
    str	d0, [x20]
    mov	w8, #7                          ; =0x7
    str	x8, [x20, #8]
    dup.2d	v0, x20
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    b	LBB4_4
LBB4_3:                                 ; %bb.release
    mov	x0, x20
    bl	_free
    mov	x0, #0                          ; =0x0
LBB4_4:                                 ; %common.ret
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
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function symbol_grow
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
    .globl	_symbol_grow
    .p2align	2
_symbol_grow:                           ; @symbol_grow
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
    mov	w8, #536870910                  ; =0x1ffffffe
    cmp	x1, x8
    b.hi	LBB5_6
; %bb.1:                                ; %next.112
    mov	x19, x1
    mov	x20, x0
    lsl	x21, x1, #1
    add	x0, x21, #2
    mov	w1, #8                          ; =0x8
    bl	_calloc
    cbz	x0, LBB5_6
; %bb.2:                                ; %next.122
    mov	x8, x0
    mov	x9, #0                          ; =0x0
    ldr	x0, [x20]
    dup.2d	v4, x8
Lloh8:
    adrp	x8, lCPI5_0@PAGE
Lloh9:
    ldr	q0, [x8, lCPI5_0@PAGEOFF]
    ushl.2d	v5, v4, v0
Lloh10:
    adrp	x8, lCPI5_1@PAGE
Lloh11:
    ldr	q1, [x8, lCPI5_1@PAGEOFF]
    ushl.2d	v6, v4, v1
Lloh12:
    adrp	x8, lCPI5_2@PAGE
Lloh13:
    ldr	q2, [x8, lCPI5_2@PAGEOFF]
    ushl.2d	v7, v4, v2
Lloh14:
    adrp	x8, lCPI5_3@PAGE
Lloh15:
    ldr	q3, [x8, lCPI5_3@PAGEOFF]
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    orr	w8, w21, #0x1
    lsr	x10, x19, #7
    movi.2d	v5, #0000000000000000
    mov.b	v5[0], w8
    lsr	x8, x19, #15
    lsr	x11, x19, #23
    mov.b	v5[1], w10
    mov.b	v5[2], w8
    mov.b	v5[3], w11
    stp	d4, d5, [x20]
Lloh16:
    adrp	x8, lCPI5_4@PAGE
Lloh17:
    ldr	q4, [x8, lCPI5_4@PAGEOFF]
    b	LBB5_4
LBB5_3:                                 ; %bb.advance
                                        ;   in Loop: Header=BB5_4 Depth=1
    cmp	x9, x19
    add	x9, x9, #1
    b.eq	LBB5_7
LBB5_4:                                 ; %next.137
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_5 Depth 2
    ldr	x8, [x0, x9, lsl #3]
    cbz	x8, LBB5_3
LBB5_5:                                 ; %next.144
                                        ;   Parent Loop BB5_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x10, x8
    ldr	x8, [x8, #8]
    ldr	x11, [x10, #16]
    ldp	x13, x12, [x20]
    and	x11, x12, x11
    add	x12, x13, x11, lsl #3
    ld1r.2d	{ v5 }, [x12]
    ushl.2d	v19, v5, v2
    ushl.2d	v18, v5, v3
    ushl.2d	v17, v5, v0
    ushl.2d	v16, v5, v1
    tbl.16b	v5, { v16, v17, v18, v19 }, v4
    str	d5, [x10, #8]
    dup.2d	v5, x10
    ushl.2d	v19, v5, v2
    ushl.2d	v18, v5, v3
    ushl.2d	v17, v5, v0
    ushl.2d	v16, v5, v1
    tbl.16b	v5, { v16, v17, v18, v19 }, v4
    str	d5, [x13, x11, lsl #3]
    cbnz	x8, LBB5_5
    b	LBB5_3
LBB5_6:                                 ; %bb.done
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    ret
LBB5_7:                                 ; %bb.release
    ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
    b	_free
    .loh AdrpLdr	Lloh16, Lloh17
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_symbols_insert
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
    .globl	_asmx_symbols_insert
    .p2align	2
_asmx_symbols_insert:                   ; @asmx_symbols_insert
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
    mov	x20, x0
    ldr	x19, [x1]
    cbz	x19, LBB6_13
LBB6_1:                                 ; %bb.search
    mov	x21, #8997                      ; =0x2325
    movk	x21, #33826, lsl #16
    movk	x21, #40164, lsl #32
    movk	x21, #52210, lsl #48
    ldrb	w10, [x20]
    cbz	w10, LBB6_4
; %bb.2:                                ; %next.4.i.preheader
    add	x8, x20, #1
    mov	x9, #435                        ; =0x1b3
    movk	x9, #256, lsl #32
LBB6_3:                                 ; %next.4.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	w10, w10
    eor	x10, x21, x10
    mul	x21, x10, x9
    ldrb	w10, [x8], #1
    cbnz	w10, LBB6_3
LBB6_4:                                 ; %symbol_hash.exit
    ldp	x9, x8, [x19]
    and	x8, x8, x21
    add	x22, x9, x8, lsl #3
    ldr	x23, [x22]
    cbnz	x23, LBB6_10
LBB6_5:                                 ; %next.191
    mov	w0, #24                         ; =0x18
    bl	_malloc
    cbz	x0, LBB6_17
; %bb.6:                                ; %next.195
    ldp	x1, x22, [x19, #8]
    cmp	x22, x1
    b.ls	LBB6_8
; %bb.7:                                ; %next.204
    mov	x23, x0
    mov	x0, x19
    bl	_symbol_grow
    mov	x0, x23
    ldr	x1, [x19, #8]
LBB6_8:                                 ; %bb.place
    ldr	x8, [x19]
    and	x9, x1, x21
    add	x10, x8, x9, lsl #3
    dup.2d	v0, x20
Lloh18:
    adrp	x11, lCPI6_0@PAGE
Lloh19:
    ldr	q1, [x11, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh20:
    adrp	x11, lCPI6_1@PAGE
Lloh21:
    ldr	q3, [x11, lCPI6_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh22:
    adrp	x11, lCPI6_2@PAGE
Lloh23:
    ldr	q5, [x11, lCPI6_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh24:
    adrp	x11, lCPI6_3@PAGE
Lloh25:
    ldr	q7, [x11, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    ld1r.2d	{ v2 }, [x10]
    str	d0, [x0]
    ushl.2d	v0, v2, v1
    ushl.2d	v4, v2, v3
    ushl.2d	v6, v2, v5
    ushl.2d	v2, v2, v7
    uzp1.4s	v2, v2, v6
    uzp1.4s	v0, v4, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x0, #8]
    dup.2d	v0, x21
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x0, #16]
    dup.2d	v0, x0
    ushl.2d	v2, v0, v1
    ushl.2d	v4, v0, v3
    ushl.2d	v6, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x8, x9, lsl #3]
    add	x8, x22, #1
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x19, #16]
    b	LBB6_17
LBB6_9:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB6_10 Depth=1
    ldr	x8, [x23, #8]!
    mov	x22, x23
    mov	x23, x8
    cbz	x8, LBB6_5
LBB6_10:                                ; %next.41.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x23, #16]
    cmp	x8, x21
    b.ne	LBB6_9
; %bb.11:                               ; %next.48.i
                                        ;   in Loop: Header=BB6_10 Depth=1
    ldr	x0, [x23]
    mov	x1, x20
    bl	_asmx_streq
    cbz	x0, LBB6_9
; %bb.12:                               ; %symbol_link.exit
    ldr	x0, [x22]
    cbnz	x0, LBB6_17
    b	LBB6_5
LBB6_13:                                ; %next.172
    mov	x21, x1
    mov	w0, #1                          ; =0x1
    mov	w1, #24                         ; =0x18
    bl	_calloc
    cbz	x0, LBB6_17
; %bb.14:                               ; %next.88.i
    mov	x19, x0
    mov	w0, #8                          ; =0x8
    mov	w1, #8                          ; =0x8
    bl	_calloc
    cbz	x0, LBB6_16
; %bb.15:                               ; %symbol_table.exit
    dup.2d	v0, x0
Lloh26:
    adrp	x8, lCPI6_0@PAGE
Lloh27:
    ldr	q1, [x8, lCPI6_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh28:
    adrp	x8, lCPI6_1@PAGE
Lloh29:
    ldr	q3, [x8, lCPI6_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh30:
    adrp	x8, lCPI6_2@PAGE
Lloh31:
    ldr	q5, [x8, lCPI6_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh32:
    adrp	x8, lCPI6_3@PAGE
Lloh33:
    ldr	q7, [x8, lCPI6_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x19]
    mov	w8, #7                          ; =0x7
    str	x8, [x19, #8]
    dup.2d	v0, x19
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x21]
    b	LBB6_1
LBB6_16:                                ; %bb.release.i
    mov	x0, x19
    bl	_free
    mov	x0, #0                          ; =0x0
LBB6_17:                                ; %common.ret
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
    .loh AdrpAdrp	Lloh18, Lloh20
    .loh AdrpLdr	Lloh18, Lloh19
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdrp	Lloh26, Lloh28
    .loh AdrpLdr	Lloh26, Lloh27
    .cfi_endproc
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_symbols_remove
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
    .globl	_asmx_symbols_remove
    .p2align	2
_asmx_symbols_remove:                   ; @asmx_symbols_remove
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
    ldr	x20, [x1]
    cbz	x20, LBB7_5
; %bb.1:                                ; %next.241
    mov	x19, x0
    mov	x21, #8997                      ; =0x2325
    movk	x21, #33826, lsl #16
    movk	x21, #40164, lsl #32
    movk	x21, #52210, lsl #48
    ldrb	w10, [x0]
    cbz	w10, LBB7_4
; %bb.2:                                ; %next.4.i.preheader
    add	x8, x19, #1
    mov	x9, #435                        ; =0x1b3
    movk	x9, #256, lsl #32
LBB7_3:                                 ; %next.4.i
                                        ; =>This Inner Loop Header: Depth=1
    mov	w10, w10
    eor	x10, x21, x10
    mul	x21, x10, x9
    ldrb	w10, [x8], #1
    cbnz	w10, LBB7_3
LBB7_4:                                 ; %symbol_hash.exit
    ldp	x9, x8, [x20]
    and	x8, x8, x21
    add	x22, x9, x8, lsl #3
    ldr	x23, [x22]
    cbnz	x23, LBB7_7
LBB7_5:                                 ; %bb.done
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    ret
LBB7_6:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB7_7 Depth=1
    ldr	x8, [x23, #8]!
    mov	x22, x23
    mov	x23, x8
    cbz	x8, LBB7_5
LBB7_7:                                 ; %next.41.i
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x8, [x23, #16]
    cmp	x8, x21
    b.ne	LBB7_6
; %bb.8:                                ; %next.48.i
                                        ;   in Loop: Header=BB7_7 Depth=1
    ldr	x0, [x23]
    mov	x1, x19
    bl	_asmx_streq
    cbz	x0, LBB7_6
; %bb.9:                                ; %symbol_link.exit
    ldr	x0, [x22]
    cbz	x0, LBB7_5
; %bb.10:                               ; %next.255
    add	x8, x0, #8
    ld1r.2d	{ v0 }, [x8]
Lloh34:
    adrp	x8, lCPI7_0@PAGE
Lloh35:
    ldr	q1, [x8, lCPI7_0@PAGEOFF]
    ushl.2d	v2, v0, v1
Lloh36:
    adrp	x8, lCPI7_1@PAGE
Lloh37:
    ldr	q3, [x8, lCPI7_1@PAGEOFF]
    ushl.2d	v4, v0, v3
Lloh38:
    adrp	x8, lCPI7_2@PAGE
Lloh39:
    ldr	q5, [x8, lCPI7_2@PAGEOFF]
    ushl.2d	v6, v0, v5
Lloh40:
    adrp	x8, lCPI7_3@PAGE
Lloh41:
    ldr	q7, [x8, lCPI7_3@PAGEOFF]
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v6
    uzp1.4s	v2, v4, v2
    uzp1.8h	v0, v2, v0
    xtn.8b	v0, v0
    str	d0, [x22]
    ldr	x8, [x20, #16]
    sub	x8, x8, #1
    dup.2d	v0, x8
    ushl.2d	v1, v0, v1
    ushl.2d	v2, v0, v3
    ushl.2d	v3, v0, v5
    ushl.2d	v0, v0, v7
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x20, #16]
    ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
    b	_free
    .loh AdrpLdr	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdrp	Lloh36, Lloh38
    .loh AdrpLdr	Lloh36, Lloh37
    .loh AdrpAdrp	Lloh34, Lloh36
    .loh AdrpLdr	Lloh34, Lloh35
    .cfi_endproc
                                        ; -- End function
    .globl	_asmx_symbols_discard           ; -- Begin function asmx_symbols_discard
    .p2align	2
_asmx_symbols_discard:                  ; @asmx_symbols_discard
; %bb.0:                                ; %entry
    stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
    stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
    stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
    ldr	x19, [x0]
    cbz	x19, LBB8_8
; %bb.1:                                ; %next.275
    mov	x20, x1
    mov	x23, #0                         ; =0x0
    movi.2d	v0, #0000000000000000
    str	d0, [x0]
    ldp	x21, x24, [x19]
    b	LBB8_3
LBB8_2:                                 ; %bb.advance
                                        ;   in Loop: Header=BB8_3 Depth=1
    add	x23, x23, #1
    cmp	x23, x24
    b.hi	LBB8_7
LBB8_3:                                 ; %next.288
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_5 Depth 2
    ldr	x22, [x21, x23, lsl #3]
    cbnz	x22, LBB8_5
    b	LBB8_2
LBB8_4:                                 ; %bb.release_entry
                                        ;   in Loop: Header=BB8_5 Depth=2
    mov	x0, x22
    bl	_free
    mov	x22, x25
    cbz	x25, LBB8_2
LBB8_5:                                 ; %next.295
                                        ;   Parent Loop BB8_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x25, [x22, #8]
    cmn	x20, #1
    b.eq	LBB8_4
; %bb.6:                                ; %next.299
                                        ;   in Loop: Header=BB8_5 Depth=2
    ldr	x8, [x22]
    sub	x0, x8, x20
    bl	_free
    b	LBB8_4
LBB8_7:                                 ; %bb.release
    mov	x0, x21
    bl	_free
    mov	x0, x19
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    b	_free
LBB8_8:                                 ; %bb.done
    ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
    ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
    ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
    ret
                                        ; -- End function
.subsections_via_symbols
