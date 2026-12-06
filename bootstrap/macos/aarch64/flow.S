    .build_version macos, 11, 0
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_graph_facts
lCPI0_0:
    .quad	-16                             ; 0xfffffffffffffff0
    .quad	-24                             ; 0xffffffffffffffe8
lCPI0_1:
    .quad	-32                             ; 0xffffffffffffffe0
    .quad	-40                             ; 0xffffffffffffffd8
lCPI0_2:
    .quad	-48                             ; 0xffffffffffffffd0
    .quad	-56                             ; 0xffffffffffffffc8
lCPI0_3:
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
    .globl	_asmx_graph_facts
    .p2align	2
_asmx_graph_facts:                      ; @asmx_graph_facts
; %bb.0:                                ; %entry
    cbz	x1, LBB0_3
; %bb.1:                                ; %next.3.preheader
    mov	w8, #1                          ; =0x1
Lloh0:
    adrp	x9, lCPI0_0@PAGE
Lloh1:
    ldr	q0, [x9, lCPI0_0@PAGEOFF]
Lloh2:
    adrp	x9, lCPI0_1@PAGE
Lloh3:
    ldr	q1, [x9, lCPI0_1@PAGEOFF]
Lloh4:
    adrp	x9, lCPI0_2@PAGE
Lloh5:
    ldr	q2, [x9, lCPI0_2@PAGEOFF]
Lloh6:
    adrp	x9, lCPI0_3@PAGE
Lloh7:
    ldr	q3, [x9, lCPI0_3@PAGEOFF]
LBB0_2:                                 ; %next.3
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x9, [x1, #8]
    lsr	x10, x9, #3
    and	x10, x10, #0x1ffffffffffffff8
    lsl	x9, x8, x9
    ldr	x11, [x10, x0]
    orr	x9, x9, x11
    lsr	x11, x9, #8
    dup.2d	v4, x9
    ushl.2d	v5, v4, v0
    ushl.2d	v6, v4, v1
    ushl.2d	v7, v4, v2
    mov.d	v4[1], x11
    tbl.16b	v4, { v4, v5, v6, v7 }, v3
    str	d4, [x10, x0]
    ldr	x1, [x1]
    cbnz	x1, LBB0_2
LBB0_3:                                 ; %bb.done
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpLdr	Lloh6, Lloh7
    .loh AdrpAdrp	Lloh4, Lloh6
    .loh AdrpLdr	Lloh4, Lloh5
    .loh AdrpAdrp	Lloh2, Lloh4
    .loh AdrpLdr	Lloh2, Lloh3
    .loh AdrpAdrp	Lloh0, Lloh2
    .loh AdrpLdr	Lloh0, Lloh1
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_graph_effects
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
    .globl	_asmx_graph_effects
    .p2align	2
_asmx_graph_effects:                    ; @asmx_graph_effects
; %bb.0:                                ; %entry
    cbz	x2, LBB1_5
; %bb.1:                                ; %next.31.preheader
    mov	w8, #1                          ; =0x1
Lloh8:
    adrp	x9, lCPI1_0@PAGE
Lloh9:
    ldr	q0, [x9, lCPI1_0@PAGEOFF]
Lloh10:
    adrp	x9, lCPI1_1@PAGE
Lloh11:
    ldr	q1, [x9, lCPI1_1@PAGEOFF]
Lloh12:
    adrp	x9, lCPI1_2@PAGE
Lloh13:
    ldr	q2, [x9, lCPI1_2@PAGEOFF]
Lloh14:
    adrp	x9, lCPI1_3@PAGE
Lloh15:
    ldr	q3, [x9, lCPI1_3@PAGEOFF]
    b	LBB1_3
LBB1_2:                                 ; %bb.advance
                                        ;   in Loop: Header=BB1_3 Depth=1
    ldr	x2, [x2]
    cbz	x2, LBB1_5
LBB1_3:                                 ; %next.31
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x9, [x2, #8]
    lsr	x10, x9, #3
    and	x12, x10, #0x1ffffffffffffff8
    lsl	x9, x8, x9
    add	x10, x12, x0
    ldr	x11, [x10]
    add	x12, x12, x1
    ldr	x13, [x12]
    orr	x14, x13, x11
    tst	x14, x9
    b.ne	LBB1_2
; %bb.4:                                ; %next.55
                                        ;   in Loop: Header=BB1_3 Depth=1
    ldr	x14, [x2, #16]
    cmp	x14, #0
    csel	x11, x11, x13, eq
    csel	x10, x10, x12, eq
    orr	x9, x9, x11
    dup.2d	v4, x9
    ushl.2d	v5, v4, v0
    ushl.2d	v6, v4, v1
    ushl.2d	v7, v4, v2
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    str	d4, [x10]
    b	LBB1_2
LBB1_5:                                 ; %bb.done
    mov	x0, #0                          ; =0x0
    ret
    .loh AdrpLdr	Lloh14, Lloh15
    .loh AdrpAdrp	Lloh12, Lloh14
    .loh AdrpLdr	Lloh12, Lloh13
    .loh AdrpAdrp	Lloh10, Lloh12
    .loh AdrpLdr	Lloh10, Lloh11
    .loh AdrpAdrp	Lloh8, Lloh10
    .loh AdrpLdr	Lloh8, Lloh9
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_graph_validate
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
    .globl	_asmx_graph_validate
    .p2align	2
_asmx_graph_validate:                   ; @asmx_graph_validate
; %bb.0:                                ; %entry
    stp	x24, x23, [sp, #-48]!           ; 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
    lsl	x8, x2, #3
    lsl	x9, x2, #5
    adrp	x10, lCPI2_0@PAGE
    adrp	x11, lCPI2_3@PAGE
    adrp	x12, lCPI2_2@PAGE
    adrp	x13, lCPI2_4@PAGE
    cbz	x1, LBB2_10
; %bb.1:                                ; %next.87.lr.ph
    add	x14, x8, x3
    mov	w15, #1                         ; =0x1
    ldr	q0, [x10, lCPI2_0@PAGEOFF]
    ldr	q1, [x11, lCPI2_3@PAGEOFF]
    ldr	q2, [x12, lCPI2_2@PAGEOFF]
    ldr	q3, [x13, lCPI2_4@PAGEOFF]
    mov	x16, x1
Lloh16:
    adrp	x17, lCPI2_1@PAGE
Lloh17:
    ldr	q4, [x17, lCPI2_1@PAGEOFF]
    b	LBB2_3
LBB2_2:                                 ; %asmx_graph_facts.exit
                                        ;   in Loop: Header=BB2_3 Depth=1
    ldr	x16, [x16]
    cbz	x16, LBB2_10
LBB2_3:                                 ; %next.87
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_6 Depth 2
                                        ;     Child Loop BB2_9 Depth 2
    ldr	x17, [x16, #8]
    madd	x4, x17, x9, x14
    add	x17, x4, x8
    ldr	x5, [x16, #24]
    cbz	x5, LBB2_8
; %bb.4:                                ; %next.31.i.preheader
                                        ;   in Loop: Header=BB2_3 Depth=1
    add	x6, x17, x8
    b	LBB2_6
LBB2_5:                                 ; %bb.advance.i
                                        ;   in Loop: Header=BB2_6 Depth=2
    ldr	x5, [x5]
    cbz	x5, LBB2_8
LBB2_6:                                 ; %next.31.i
                                        ;   Parent Loop BB2_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x7, [x5, #8]
    lsr	x19, x7, #3
    and	x21, x19, #0x1ffffffffffffff8
    lsl	x7, x15, x7
    add	x19, x21, x4
    ldr	x20, [x19]
    add	x21, x6, x21
    ldr	x22, [x21]
    orr	x23, x22, x20
    tst	x23, x7
    b.ne	LBB2_5
; %bb.7:                                ; %next.55.i
                                        ;   in Loop: Header=BB2_6 Depth=2
    ldr	x23, [x5, #16]
    cmp	x23, #0
    csel	x20, x20, x22, eq
    csel	x19, x19, x21, eq
    orr	x7, x20, x7
    dup.2d	v5, x7
    ushl.2d	v6, v5, v0
    ushl.2d	v7, v5, v4
    ushl.2d	v16, v5, v2
    ushl.2d	v5, v5, v1
    uzp1.4s	v5, v5, v16
    uzp1.4s	v6, v7, v6
    uzp1.8h	v5, v6, v5
    xtn.8b	v5, v5
    str	d5, [x19]
    b	LBB2_5
LBB2_8:                                 ; %asmx_graph_effects.exit
                                        ;   in Loop: Header=BB2_3 Depth=1
    ldr	x4, [x16, #32]
    cbz	x4, LBB2_2
LBB2_9:                                 ; %next.3.i
                                        ;   Parent Loop BB2_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x5, [x4, #8]
    lsr	x6, x5, #3
    and	x6, x6, #0x1ffffffffffffff8
    lsl	x5, x15, x5
    ldr	x7, [x6, x17]
    orr	x5, x5, x7
    lsr	x7, x5, #8
    dup.2d	v16, x5
    ushl.2d	v17, v16, v0
    ushl.2d	v18, v16, v1
    ushl.2d	v19, v16, v2
    mov.d	v16[1], x7
    tbl.16b	v5, { v16, v17, v18, v19 }, v3
    str	d5, [x6, x17]
    ldr	x4, [x4]
    cbnz	x4, LBB2_9
    b	LBB2_2
LBB2_10:                                ; %bb.entry_prepare
    mov	w14, #1                         ; =0x1
    str	x14, [x0, #40]
    cbz	x8, LBB2_14
; %bb.11:                               ; %next.137.preheader
    mov	x14, #0                         ; =0x0
    ldr	x15, [x0, #8]
    mul	x15, x15, x9
    add	x15, x3, x15
    movi.2d	v0, #0xffffffffffffffff
LBB2_12:                                ; %next.137
                                        ; =>This Inner Loop Header: Depth=1
    str	d0, [x15, x14]
    add	x14, x14, #8
    cmp	x14, x8
    b.lo	LBB2_12
    b	LBB2_14
LBB2_13:                                ; %bb.next_step
                                        ;   in Loop: Header=BB2_14 Depth=1
    cbz	x14, LBB2_24
LBB2_14:                                ; %bb.step
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_17 Depth 2
                                        ;       Child Loop BB2_21 Depth 3
                                        ;         Child Loop BB2_23 Depth 4
    cbz	x1, LBB2_32
; %bb.15:                               ; %next.145.preheader
                                        ;   in Loop: Header=BB2_14 Depth=1
    mov	x14, #0                         ; =0x0
    mov	x15, x1
    b	LBB2_17
LBB2_16:                                ; %bb.advance
                                        ;   in Loop: Header=BB2_17 Depth=2
    ldr	x15, [x15]
    cbz	x15, LBB2_13
LBB2_17:                                ; %next.145
                                        ;   Parent Loop BB2_14 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_21 Depth 3
                                        ;         Child Loop BB2_23 Depth 4
    ldr	x16, [x15, #40]
    cbz	x16, LBB2_16
; %bb.18:                               ; %next.149
                                        ;   in Loop: Header=BB2_17 Depth=2
    ldr	x16, [x15, #16]
    cbz	x16, LBB2_16
; %bb.19:                               ; %next.169.preheader
                                        ;   in Loop: Header=BB2_17 Depth=2
    ldr	x4, [x15, #8]
    madd	x17, x4, x9, x3
    add	x0, x17, x8
    mov	w5, #24                         ; =0x18
    orr	x4, x5, x4, lsl #5
    madd	x4, x2, x4, x3
    b	LBB2_21
LBB2_20:                                ; %bb.visit_edge.loopexit
                                        ;   in Loop: Header=BB2_21 Depth=3
    ldr	x16, [x16]
    cbz	x16, LBB2_16
LBB2_21:                                ; %next.169
                                        ;   Parent Loop BB2_14 Depth=1
                                        ;     Parent Loop BB2_17 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB2_23 Depth 4
    ldr	x6, [x16, #8]
    ldr	x5, [x6, #40]
    cmp	x5, #1
    cset	w5, ne
    orr	x14, x14, x5
    mov	w5, #1                          ; =0x1
    str	x5, [x6, #40]
    cbz	x8, LBB2_20
; %bb.22:                               ; %next.193.preheader
                                        ;   in Loop: Header=BB2_21 Depth=3
    mov	x5, #0                          ; =0x0
    ldr	x6, [x6, #8]
    mul	x6, x6, x9
    add	x6, x3, x6
LBB2_23:                                ; %next.193
                                        ;   Parent Loop BB2_14 Depth=1
                                        ;     Parent Loop BB2_17 Depth=2
                                        ;       Parent Loop BB2_21 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
    ldr	x7, [x0, x5]
    ldr	x19, [x17, x5]
    bic	x7, x19, x7
    ldr	x19, [x4, x5]
    ldr	x20, [x6, x5]
    orr	x19, x19, x20
    orr	x7, x7, x19
    cmp	x20, x7
    cset	w19, ne
    orr	x14, x14, x19
    lsr	x19, x7, #8
    dup.2d	v0, x7
    ldr	q4, [x10, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v4
    ldr	q4, [x11, lCPI2_3@PAGEOFF]
    ushl.2d	v2, v0, v4
    ldr	q4, [x12, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v4
    mov.d	v0[1], x19
    ldr	q4, [x13, lCPI2_4@PAGEOFF]
    tbl.16b	v0, { v0, v1, v2, v3 }, v4
    str	d0, [x6, x5]
    add	x5, x5, #8
    cmp	x5, x8
    b.lo	LBB2_23
    b	LBB2_20
LBB2_24:                                ; %next.237.preheader
    mov	w11, #16                        ; =0x10
    b	LBB2_26
LBB2_25:                                ; %bb.check_next
                                        ;   in Loop: Header=BB2_26 Depth=1
    ldr	x1, [x1]
    cbz	x1, LBB2_32
LBB2_26:                                ; %next.237
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_30 Depth 2
    ldr	x10, [x1, #40]
    cbz	x10, LBB2_25
; %bb.27:                               ; %next.241
                                        ;   in Loop: Header=BB2_26 Depth=1
    ldr	x0, [x1, #48]
    cbnz	x0, LBB2_39
; %bb.28:                               ; %next.245
                                        ;   in Loop: Header=BB2_26 Depth=1
    cbz	x8, LBB2_25
; %bb.29:                               ; %next.264.preheader
                                        ;   in Loop: Header=BB2_26 Depth=1
    mov	x10, #0                         ; =0x0
    ldr	x12, [x1, #8]
    madd	x13, x12, x9, x3
    orr	x12, x11, x12, lsl #5
    madd	x14, x2, x12, x3
LBB2_30:                                ; %next.264
                                        ;   Parent Loop BB2_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldr	x12, [x13, x10]
    ldr	x15, [x14, x10]
    ands	x12, x15, x12
    b.ne	LBB2_33
; %bb.31:                               ; %next.275
                                        ;   in Loop: Header=BB2_30 Depth=2
    add	x10, x10, #8
    cmp	x10, x8
    b.lo	LBB2_30
    b	LBB2_25
LBB2_32:
    mov	w0, #1                          ; =0x1
    b	LBB2_39
LBB2_33:                                ; %bb.find_requirement
    ldr	x8, [x1, #32]
    cbnz	x8, LBB2_36
LBB2_34:
    mov	x0, #0                          ; =0x0
    b	LBB2_39
LBB2_35:                                ; %bb.next_requirement
                                        ;   in Loop: Header=BB2_36 Depth=1
    ldr	x8, [x8]
    cbz	x8, LBB2_34
LBB2_36:                                ; %next.286
                                        ; =>This Inner Loop Header: Depth=1
    ldr	x9, [x8, #8]
    lsr	x11, x9, #3
    and	x11, x11, #0x1ffffffffffffff8
    cmp	x11, x10
    b.ne	LBB2_35
; %bb.37:                               ; %next.297
                                        ;   in Loop: Header=BB2_36 Depth=1
    lsr	x9, x12, x9
    tbz	w9, #0, LBB2_35
; %bb.38:                               ; %bb.register_name
    ldr	x0, [x8, #16]
LBB2_39:                                ; %common.ret
    ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
    ldp	x24, x23, [sp], #48             ; 16-byte Folded Reload
    ret
    .loh AdrpLdr	Lloh16, Lloh17
                                        ; -- End function
.subsections_via_symbols
