    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .globl	_asmx_append_integer            ; -- Begin function asmx_append_integer
    .p2align	2
_asmx_append_integer:                   ; @asmx_append_integer
; %bb.0:                                ; %entry
    mov	x9, #-10                        ; =0xfffffffffffffff6
    mov	w10, #246                       ; =0xf6
    mov	x8, x0
LBB0_1:                                 ; %bb.digit
                                        ; =>This Inner Loop Header: Depth=1
    lsr	x11, x1, #1
    add	x11, x11, x1, lsr #2
    add	x11, x11, x11, lsr #4
    add	x11, x11, x11, lsr #8
    add	x11, x11, x11, lsr #16
    add	x11, x11, x11, lsr #32
    lsr	x11, x11, #3
    madd	x12, x11, x9, x1
    cmp	x12, #9
    cinc	x1, x11, hi
    csel	w11, w10, wzr, hi
    add	w11, w11, w12
    add	w11, w11, #48
    strb	w11, [x8], #1
    cbnz	x1, LBB0_1
; %bb.2:                                ; %bb.reverse.preheader
    sub	x9, x8, #1
    cmp	x0, x9
    b.hs	LBB0_4
LBB0_3:                                 ; %next.63
                                        ; =>This Inner Loop Header: Depth=1
    ldrb	w10, [x0]
    ldrb	w11, [x9]
    strb	w11, [x0], #1
    strb	w10, [x9], #-1
    cmp	x0, x9
    b.lo	LBB0_3
LBB0_4:                                 ; %bb.done
    mov	x0, x8
    ret
                                        ; -- End function
    .globl	_asmx_render                    ; -- Begin function asmx_render
    .p2align	2
_asmx_render:                           ; @asmx_render
; %bb.0:                                ; %entry
    ldrb	w12, [x1]
    cbz	w12, LBB1_18
; %bb.1:                                ; %next.88.preheader
    fmov	s0, w12
    mov	x9, #-10                        ; =0xfffffffffffffff6
    mov	w10, #246                       ; =0xf6
LBB1_2:                                 ; %next.88
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_14 Depth 2
                                        ;     Child Loop BB1_16 Depth 2
                                        ;     Child Loop BB1_8 Depth 2
    add	x11, x1, #1
    and	w8, w12, #0xff
    cmp	w8, #35
    b.ne	LBB1_10
; %bb.3:                                ; %next.94
                                        ;   in Loop: Header=BB1_2 Depth=1
    ldrb	w12, [x11]
    mov	x8, x3
    cmp	x12, #115
    b.eq	LBB1_6
; %bb.4:                                ; %next.100
                                        ;   in Loop: Header=BB1_2 Depth=1
    sub	x8, x12, #97
    cmp	x8, #4
    b.hs	LBB1_9
; %bb.5:                                ; %bb.text_argument
                                        ;   in Loop: Header=BB1_2 Depth=1
    ldr	x8, [x2, x8, lsl #3]
LBB1_6:                                 ; %bb.text_consumed
                                        ;   in Loop: Header=BB1_2 Depth=1
    add	x11, x1, #2
    ldrb	w12, [x8], #1
    cbz	w12, LBB1_11
; %bb.7:                                ; %next.136.preheader
                                        ;   in Loop: Header=BB1_2 Depth=1
    fmov	s0, w12
LBB1_8:                                 ; %next.136
                                        ;   Parent Loop BB1_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v0 }[0], [x0], #1
    ldrb	w12, [x8], #1
    fmov	s0, w12
    cbnz	w12, LBB1_8
    b	LBB1_11
LBB1_9:                                 ; %next.106
                                        ;   in Loop: Header=BB1_2 Depth=1
    sub	x8, x12, #48
    cmp	x8, #3
    b.ls	LBB1_13
LBB1_10:                                ; %bb.emit_byte
                                        ;   in Loop: Header=BB1_2 Depth=1
    st1.b	{ v0 }[0], [x0], #1
LBB1_11:                                ; %bb.next.backedge
                                        ;   in Loop: Header=BB1_2 Depth=1
    mov	x8, x0
LBB1_12:                                ; %bb.next.backedge
                                        ;   in Loop: Header=BB1_2 Depth=1
    ldrb	w12, [x11]
    fmov	s0, w12
    mov	x0, x8
    mov	x1, x11
    cbnz	w12, LBB1_2
    b	LBB1_19
LBB1_13:                                ; %next.112
                                        ;   in Loop: Header=BB1_2 Depth=1
    ldr	x12, [x2, x8, lsl #3]
    sub	x13, x0, #1
    mov	x8, x0
LBB1_14:                                ; %bb.digit.i
                                        ;   Parent Loop BB1_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x11, x13
    lsr	x13, x12, #1
    add	x13, x13, x12, lsr #2
    add	x13, x13, x13, lsr #4
    add	x13, x13, x13, lsr #8
    add	x13, x13, x13, lsr #16
    add	x13, x13, x13, lsr #32
    lsr	x13, x13, #3
    madd	x14, x13, x9, x12
    cmp	x14, #9
    cinc	x12, x13, hi
    csel	w13, w10, wzr, hi
    add	w13, w13, w14
    add	w13, w13, #48
    strb	w13, [x8], #1
    add	x13, x11, #1
    cbnz	x12, LBB1_14
; %bb.15:                               ; %bb.reverse.preheader.i
                                        ;   in Loop: Header=BB1_2 Depth=1
    sub	x12, x8, #1
    cmp	x0, x12
    b.hs	LBB1_17
LBB1_16:                                ; %next.63.i
                                        ;   Parent Loop BB1_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w12, [x0]
    ldrb	w13, [x11, #1]
    strb	w13, [x0], #1
    strb	w12, [x11, #1]
    cmp	x0, x11
    sub	x11, x11, #1
    b.lo	LBB1_16
LBB1_17:                                ; %asmx_append_integer.exit
                                        ;   in Loop: Header=BB1_2 Depth=1
    add	x11, x1, #2
    b	LBB1_12
LBB1_18:
    mov	x8, x0
LBB1_19:                                ; %bb.finish
    strb	wzr, [x8]
    mov	x0, x8
    ret
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_render_cast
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
    .globl	_asmx_render_cast
    .p2align	2
_asmx_render_cast:                      ; @asmx_render_cast
; %bb.0:                                ; %entry
    mov	x8, #0                          ; =0x0
    cmp	x2, #2
    cbz	x5, LBB2_6
; %bb.1:                                ; %bb.from_word
    b.le	LBB2_11
; %bb.2:                                ; %bb.from_word
    cmp	x2, #3
    b.eq	LBB2_17
; %bb.3:                                ; %bb.from_word
    cmp	x2, #4
    b.eq	LBB2_18
; %bb.4:                                ; %bb.from_word
    cmp	x2, #5
    b.ne	LBB2_43
; %bb.5:                                ; %bb.out_f64
Lloh0:
    adrp	x9, _cast_out_f64@PAGE
Lloh1:
    add	x9, x9, _cast_out_f64@PAGEOFF
    b	LBB2_23
LBB2_6:                                 ; %next.160
    b.le	LBB2_14
; %bb.7:                                ; %next.160
    cmp	x2, #3
    b.eq	LBB2_20
; %bb.8:                                ; %next.160
    cmp	x2, #4
    b.eq	LBB2_21
; %bb.9:                                ; %next.160
    cmp	x2, #5
    b.ne	LBB2_43
; %bb.10:                               ; %bb.in_f64
Lloh2:
    adrp	x9, _cast_in_f64@PAGE
Lloh3:
    add	x9, x9, _cast_in_f64@PAGEOFF
    b	LBB2_23
LBB2_11:                                ; %bb.from_word
    cmp	x2, #1
    b.eq	LBB2_19
; %bb.12:                               ; %bb.from_word
    cmp	x2, #2
    b.ne	LBB2_43
; %bb.13:                               ; %bb.out_u32
Lloh4:
    adrp	x9, _cast_out_u32@PAGE
Lloh5:
    add	x9, x9, _cast_out_u32@PAGEOFF
    b	LBB2_23
LBB2_14:                                ; %next.160
    cmp	x2, #1
    b.eq	LBB2_22
; %bb.15:                               ; %next.160
    cmp	x2, #2
    b.ne	LBB2_43
; %bb.16:                               ; %bb.in_u32
Lloh6:
    adrp	x9, _cast_in_u32@PAGE
Lloh7:
    add	x9, x9, _cast_in_u32@PAGEOFF
    b	LBB2_23
LBB2_17:                                ; %bb.out_ptr
Lloh8:
    adrp	x9, _cast_out_ptr@PAGE
Lloh9:
    add	x9, x9, _cast_out_ptr@PAGEOFF
    b	LBB2_23
LBB2_18:                                ; %bb.out_f32
Lloh10:
    adrp	x9, _cast_out_f32@PAGE
Lloh11:
    add	x9, x9, _cast_out_f32@PAGEOFF
    b	LBB2_23
LBB2_19:
Lloh12:
    adrp	x9, _cast_out_u64@PAGE
Lloh13:
    add	x9, x9, _cast_out_u64@PAGEOFF
    b	LBB2_23
LBB2_20:                                ; %bb.in_ptr
Lloh14:
    adrp	x9, _cast_in_ptr@PAGE
Lloh15:
    add	x9, x9, _cast_in_ptr@PAGEOFF
    b	LBB2_23
LBB2_21:                                ; %bb.in_f32
Lloh16:
    adrp	x9, _cast_in_f32@PAGE
Lloh17:
    add	x9, x9, _cast_in_f32@PAGEOFF
    b	LBB2_23
LBB2_22:
Lloh18:
    adrp	x9, _cast_in_u64@PAGE
Lloh19:
    add	x9, x9, _cast_in_u64@PAGEOFF
LBB2_23:                                ; %bb.emit
    dup.2d	v0, x4
Lloh20:
    adrp	x8, lCPI2_0@PAGE
Lloh21:
    ldr	q1, [x8, lCPI2_0@PAGEOFF]
    ushl.2d	v1, v0, v1
Lloh22:
    adrp	x8, lCPI2_1@PAGE
Lloh23:
    ldr	q2, [x8, lCPI2_1@PAGEOFF]
    ushl.2d	v2, v0, v2
Lloh24:
    adrp	x8, lCPI2_2@PAGE
Lloh25:
    ldr	q3, [x8, lCPI2_2@PAGEOFF]
    ushl.2d	v3, v0, v3
Lloh26:
    adrp	x8, lCPI2_3@PAGE
Lloh27:
    ldr	q4, [x8, lCPI2_3@PAGEOFF]
    ushl.2d	v0, v0, v4
    uzp1.4s	v0, v0, v3
    uzp1.4s	v1, v2, v1
    uzp1.8h	v0, v1, v0
    xtn.8b	v0, v0
    str	d0, [x1]
    ldrb	w13, [x9]
    cbz	w13, LBB2_41
; %bb.24:                               ; %next.88.i.preheader
    fmov	s0, w13
    mov	x10, #-10                       ; =0xfffffffffffffff6
    mov	w11, #246                       ; =0xf6
LBB2_25:                                ; %next.88.i
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_37 Depth 2
                                        ;     Child Loop BB2_39 Depth 2
                                        ;     Child Loop BB2_31 Depth 2
    add	x12, x9, #1
    and	w8, w13, #0xff
    cmp	w8, #35
    b.ne	LBB2_33
; %bb.26:                               ; %next.94.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    ldrb	w13, [x12]
    mov	x8, x3
    cmp	x13, #115
    b.eq	LBB2_29
; %bb.27:                               ; %next.100.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    sub	x8, x13, #97
    cmp	x8, #4
    b.hs	LBB2_32
; %bb.28:                               ; %bb.text_argument.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    ldr	x8, [x1, x8, lsl #3]
LBB2_29:                                ; %bb.text_consumed.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    add	x12, x9, #2
    ldrb	w9, [x8], #1
    cbz	w9, LBB2_34
; %bb.30:                               ; %next.136.i.preheader
                                        ;   in Loop: Header=BB2_25 Depth=1
    fmov	s0, w9
LBB2_31:                                ; %next.136.i
                                        ;   Parent Loop BB2_25 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v0 }[0], [x0], #1
    ldrb	w9, [x8], #1
    fmov	s0, w9
    cbnz	w9, LBB2_31
    b	LBB2_34
LBB2_32:                                ; %next.106.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    sub	x8, x13, #48
    cmp	x8, #3
    b.ls	LBB2_36
LBB2_33:                                ; %bb.emit_byte.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    st1.b	{ v0 }[0], [x0], #1
LBB2_34:                                ; %bb.next.backedge.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    mov	x8, x0
LBB2_35:                                ; %bb.next.backedge.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    ldrb	w13, [x12]
    fmov	s0, w13
    mov	x0, x8
    mov	x9, x12
    cbnz	w13, LBB2_25
    b	LBB2_42
LBB2_36:                                ; %next.112.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x14, x0, #1
    mov	x8, x0
LBB2_37:                                ; %bb.digit.i.i
                                        ;   Parent Loop BB2_25 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x12, x14
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x14, x14, #3
    madd	x15, x14, x10, x13
    cmp	x15, #9
    cinc	x13, x14, hi
    csel	w14, w11, wzr, hi
    add	w14, w14, w15
    add	w14, w14, #48
    strb	w14, [x8], #1
    add	x14, x12, #1
    cbnz	x13, LBB2_37
; %bb.38:                               ; %bb.reverse.preheader.i.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    sub	x13, x8, #1
    cmp	x0, x13
    b.hs	LBB2_40
LBB2_39:                                ; %next.63.i.i
                                        ;   Parent Loop BB2_25 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w13, [x0]
    ldrb	w14, [x12, #1]
    strb	w14, [x0], #1
    strb	w13, [x12, #1]
    cmp	x0, x12
    sub	x12, x12, #1
    b.lo	LBB2_39
LBB2_40:                                ; %asmx_append_integer.exit.i
                                        ;   in Loop: Header=BB2_25 Depth=1
    add	x12, x9, #2
    b	LBB2_35
LBB2_41:
    mov	x8, x0
LBB2_42:                                ; %asmx_render.exit
    strb	wzr, [x8]
LBB2_43:                                ; %common.ret
    mov	x0, x8
    ret
    .loh AdrpAdd	Lloh0, Lloh1
    .loh AdrpAdd	Lloh2, Lloh3
    .loh AdrpAdd	Lloh4, Lloh5
    .loh AdrpAdd	Lloh6, Lloh7
    .loh AdrpAdd	Lloh8, Lloh9
    .loh AdrpAdd	Lloh10, Lloh11
    .loh AdrpAdd	Lloh12, Lloh13
    .loh AdrpAdd	Lloh14, Lloh15
    .loh AdrpAdd	Lloh16, Lloh17
    .loh AdrpAdd	Lloh18, Lloh19
    .loh AdrpLdr	Lloh26, Lloh27
    .loh AdrpAdrp	Lloh24, Lloh26
    .loh AdrpLdr	Lloh24, Lloh25
    .loh AdrpAdrp	Lloh22, Lloh24
    .loh AdrpLdr	Lloh22, Lloh23
    .loh AdrpAdrp	Lloh20, Lloh22
    .loh AdrpLdr	Lloh20, Lloh21
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_render_load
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
lCPI3_4:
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
    .globl	_asmx_render_load
    .p2align	2
_asmx_render_load:                      ; @asmx_render_load
; %bb.0:                                ; %entry
Lloh28:
    adrp	x8, lCPI3_0@PAGE
Lloh29:
    ldr	q0, [x8, lCPI3_0@PAGEOFF]
    dup.2d	v4, x4
    ushl.2d	v5, v4, v0
Lloh30:
    adrp	x8, lCPI3_1@PAGE
Lloh31:
    ldr	q1, [x8, lCPI3_1@PAGEOFF]
    ushl.2d	v6, v4, v1
Lloh32:
    adrp	x8, lCPI3_2@PAGE
Lloh33:
    ldr	q2, [x8, lCPI3_2@PAGEOFF]
    ushl.2d	v7, v4, v2
Lloh34:
    adrp	x8, lCPI3_3@PAGE
Lloh35:
    ldr	q3, [x8, lCPI3_3@PAGEOFF]
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    str	d4, [x1]
    dup.2d	v4, x2
    ushl.2d	v5, v4, v0
    ushl.2d	v6, v4, v1
    ushl.2d	v7, v4, v2
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    str	d4, [x1, #16]
Lloh36:
    adrp	x10, _load_vector@PAGE
Lloh37:
    add	x10, x10, _load_vector@PAGEOFF
    movi.8b	v5, #32
    mov	w12, #32                        ; =0x20
    mov	x8, #-10                        ; =0xfffffffffffffff6
    mov	w9, #246                        ; =0xf6
    b	LBB3_3
LBB3_1:                                 ; %bb.emit_byte.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    st1.b	{ v5 }[0], [x0], #1
LBB3_2:                                 ; %bb.next.backedge.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    ldrb	w12, [x11]
    fmov	s5, w12
    mov	x10, x11
    cbz	w12, LBB3_17
LBB3_3:                                 ; %next.88.i
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_13 Depth 2
                                        ;     Child Loop BB3_15 Depth 2
                                        ;     Child Loop BB3_10 Depth 2
    add	x11, x10, #1
    and	w12, w12, #0xff
    cmp	w12, #35
    b.ne	LBB3_1
; %bb.4:                                ; %next.94.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    ldrb	w12, [x11]
    cmp	x12, #115
    b.ne	LBB3_6
; %bb.5:                                ;   in Loop: Header=BB3_3 Depth=1
    mov	x12, #0                         ; =0x0
    b	LBB3_8
LBB3_6:                                 ; %next.100.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    sub	x13, x12, #97
    cmp	x13, #4
    b.hs	LBB3_11
; %bb.7:                                ; %bb.text_argument.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    ldr	x12, [x1, x13, lsl #3]
LBB3_8:                                 ; %bb.text_consumed.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    add	x11, x10, #2
    ldrb	w10, [x12]
    cbz	w10, LBB3_2
; %bb.9:                                ; %next.136.i.preheader
                                        ;   in Loop: Header=BB3_3 Depth=1
    fmov	s5, w10
    add	x10, x12, #1
LBB3_10:                                ; %next.136.i
                                        ;   Parent Loop BB3_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v5 }[0], [x0], #1
    ldrb	w12, [x10], #1
    fmov	s5, w12
    cbnz	w12, LBB3_10
    b	LBB3_2
LBB3_11:                                ; %next.106.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    sub	x12, x12, #48
    cmp	x12, #3
    b.hi	LBB3_1
; %bb.12:                               ; %next.112.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    ldr	x13, [x1, x12, lsl #3]
    sub	x14, x0, #1
    mov	x12, x0
LBB3_13:                                ; %bb.digit.i.i
                                        ;   Parent Loop BB3_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x11, x14
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x14, x14, #3
    madd	x15, x14, x8, x13
    cmp	x15, #9
    cinc	x13, x14, hi
    csel	w14, w9, wzr, hi
    add	w14, w14, w15
    add	w14, w14, #48
    strb	w14, [x12], #1
    add	x14, x11, #1
    cbnz	x13, LBB3_13
; %bb.14:                               ; %bb.reverse.preheader.i.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    sub	x13, x12, #1
    cmp	x0, x13
    b.hs	LBB3_16
LBB3_15:                                ; %next.63.i.i
                                        ;   Parent Loop BB3_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w13, [x0]
    ldrb	w14, [x11, #1]
    strb	w14, [x0], #1
    strb	w13, [x11, #1]
    cmp	x0, x11
    sub	x11, x11, #1
    b.lo	LBB3_15
LBB3_16:                                ; %asmx_append_integer.exit.i
                                        ;   in Loop: Header=BB3_3 Depth=1
    add	x11, x10, #2
    mov	x0, x12
    b	LBB3_2
LBB3_17:                                ; %asmx_render.exit
    mov	x8, #0                          ; =0x0
    strb	wzr, [x0]
    cmp	x2, #1
    csinc	x9, x2, xzr, hi
Lloh38:
    adrp	x10, lCPI3_4@PAGE
Lloh39:
    ldr	q5, [x10, lCPI3_4@PAGEOFF]
Lloh40:
    adrp	x10, _load_piece@PAGE
Lloh41:
    add	x10, x10, _load_piece@PAGEOFF
    mov	x11, #-10                       ; =0xfffffffffffffff6
    mov	w12, #246                       ; =0xf6
Lloh42:
    adrp	x13, _load_low@PAGE
Lloh43:
    add	x13, x13, _load_low@PAGEOFF
Lloh44:
    adrp	x14, _load_combine@PAGE
Lloh45:
    add	x14, x14, _load_combine@PAGEOFF
    b	LBB3_19
LBB3_18:                                ; %bb.advance
                                        ;   in Loop: Header=BB3_19 Depth=1
    strb	wzr, [x0]
    add	x8, x8, #1
    cmp	x8, x9
    b.eq	LBB3_73
LBB3_19:                                ; %bb.lanes
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_22 Depth 2
                                        ;       Child Loop BB3_32 Depth 3
                                        ;       Child Loop BB3_34 Depth 3
                                        ;       Child Loop BB3_29 Depth 3
                                        ;     Child Loop BB3_38 Depth 2
                                        ;       Child Loop BB3_51 Depth 3
                                        ;       Child Loop BB3_53 Depth 3
                                        ;       Child Loop BB3_45 Depth 3
                                        ;     Child Loop BB3_56 Depth 2
                                        ;       Child Loop BB3_69 Depth 3
                                        ;       Child Loop BB3_71 Depth 3
                                        ;       Child Loop BB3_63 Depth 3
    dup.2d	v6, x8
    ushl.2d	v19, v6, v2
    ushl.2d	v18, v6, v3
    ushl.2d	v17, v6, v0
    ushl.2d	v16, v6, v1
    tbl.16b	v6, { v16, v17, v18, v19 }, v5
    stp	d6, d4, [x1, #8]
    movi.8b	v6, #32
    mov	w4, #32                         ; =0x20
    mov	x15, x0
    mov	x16, x10
    b	LBB3_22
LBB3_20:                                ; %bb.emit_byte.i42
                                        ;   in Loop: Header=BB3_22 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB3_21:                                ; %bb.next.backedge.i45
                                        ;   in Loop: Header=BB3_22 Depth=2
    ldrb	w4, [x17]
    fmov	s6, w4
    mov	x16, x17
    cbz	w4, LBB3_36
LBB3_22:                                ; %next.88.i35
                                        ;   Parent Loop BB3_19 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB3_32 Depth 3
                                        ;       Child Loop BB3_34 Depth 3
                                        ;       Child Loop BB3_29 Depth 3
    add	x17, x16, #1
    and	w0, w4, #0xff
    cmp	w0, #35
    b.ne	LBB3_20
; %bb.23:                               ; %next.94.i53
                                        ;   in Loop: Header=BB3_22 Depth=2
    ldrb	w0, [x17]
    cmp	x0, #115
    b.ne	LBB3_25
; %bb.24:                               ;   in Loop: Header=BB3_22 Depth=2
    mov	x0, #0                          ; =0x0
    b	LBB3_27
LBB3_25:                                ; %next.100.i58
                                        ;   in Loop: Header=BB3_22 Depth=2
    sub	x4, x0, #97
    cmp	x4, #4
    b.hs	LBB3_30
; %bb.26:                               ; %bb.text_argument.i110
                                        ;   in Loop: Header=BB3_22 Depth=2
    ldr	x0, [x1, x4, lsl #3]
LBB3_27:                                ; %bb.text_consumed.i115
                                        ;   in Loop: Header=BB3_22 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB3_21
; %bb.28:                               ; %next.136.i122.preheader
                                        ;   in Loop: Header=BB3_22 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB3_29:                                ; %next.136.i122
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_22 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB3_29
    b	LBB3_21
LBB3_30:                                ; %next.106.i61
                                        ;   in Loop: Header=BB3_22 Depth=2
    sub	x0, x0, #48
    cmp	x0, #3
    b.hi	LBB3_20
; %bb.31:                               ; %next.112.i64
                                        ;   in Loop: Header=BB3_22 Depth=2
    ldr	x4, [x1, x0, lsl #3]
    sub	x5, x15, #1
    mov	x0, x15
LBB3_32:                                ; %bb.digit.i.i69
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_22 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x5
    lsr	x5, x4, #1
    add	x5, x5, x4, lsr #2
    add	x5, x5, x5, lsr #4
    add	x5, x5, x5, lsr #8
    add	x5, x5, x5, lsr #16
    add	x5, x5, x5, lsr #32
    lsr	x5, x5, #3
    madd	x6, x5, x11, x4
    cmp	x6, #9
    cinc	x4, x5, hi
    csel	w5, w12, wzr, hi
    add	w5, w5, w6
    add	w5, w5, #48
    strb	w5, [x0], #1
    add	x5, x17, #1
    cbnz	x4, LBB3_32
; %bb.33:                               ; %bb.reverse.preheader.i.i96
                                        ;   in Loop: Header=BB3_22 Depth=2
    sub	x4, x0, #1
    cmp	x15, x4
    b.hs	LBB3_35
LBB3_34:                                ; %next.63.i.i100
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_22 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w4, [x15]
    ldrb	w5, [x17, #1]
    strb	w5, [x15], #1
    strb	w4, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB3_34
LBB3_35:                                ; %asmx_append_integer.exit.i98
                                        ;   in Loop: Header=BB3_22 Depth=2
    add	x17, x16, #2
    mov	x15, x0
    b	LBB3_21
LBB3_36:                                ; %asmx_render.exit133
                                        ;   in Loop: Header=BB3_19 Depth=1
    strb	wzr, [x15]
    cbz	x8, LBB3_55
; %bb.37:                               ; %bb.merge
                                        ;   in Loop: Header=BB3_19 Depth=1
    lsl	x16, x8, #3
    dup.2d	v6, x16
    ushl.2d	v7, v6, v0
    ushl.2d	v16, v6, v1
    ushl.2d	v17, v6, v2
    ushl.2d	v6, v6, v3
    uzp1.4s	v6, v6, v17
    uzp1.4s	v7, v16, v7
    uzp1.8h	v6, v7, v6
    xtn.8b	v6, v6
    sub	x16, x8, #1
    dup.2d	v7, x16
    ushl.2d	v16, v7, v2
    ushl.2d	v17, v7, v3
    uzp1.4s	v16, v17, v16
    ushl.2d	v17, v7, v0
    ushl.2d	v7, v7, v1
    uzp1.4s	v7, v7, v17
    uzp1.8h	v7, v7, v16
    xtn.8b	v7, v7
    stp	d6, d7, [x1, #16]
    movi.8b	v6, #32
    mov	w4, #32                         ; =0x20
    mov	x16, x14
LBB3_38:                                ; %next.88.i233
                                        ;   Parent Loop BB3_19 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB3_51 Depth 3
                                        ;       Child Loop BB3_53 Depth 3
                                        ;       Child Loop BB3_45 Depth 3
    add	x17, x16, #1
    and	w0, w4, #0xff
    cmp	w0, #35
    b.ne	LBB3_47
; %bb.39:                               ; %next.94.i251
                                        ;   in Loop: Header=BB3_38 Depth=2
    ldrb	w0, [x17]
    cmp	x0, #115
    b.ne	LBB3_41
; %bb.40:                               ;   in Loop: Header=BB3_38 Depth=2
    mov	x0, #0                          ; =0x0
    b	LBB3_43
LBB3_41:                                ; %next.100.i256
                                        ;   in Loop: Header=BB3_38 Depth=2
    sub	x4, x0, #97
    cmp	x4, #4
    b.hs	LBB3_46
; %bb.42:                               ; %bb.text_argument.i308
                                        ;   in Loop: Header=BB3_38 Depth=2
    ldr	x0, [x1, x4, lsl #3]
LBB3_43:                                ; %bb.text_consumed.i313
                                        ;   in Loop: Header=BB3_38 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB3_48
; %bb.44:                               ; %next.136.i320.preheader
                                        ;   in Loop: Header=BB3_38 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB3_45:                                ; %next.136.i320
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB3_45
    b	LBB3_48
LBB3_46:                                ; %next.106.i259
                                        ;   in Loop: Header=BB3_38 Depth=2
    sub	x0, x0, #48
    cmp	x0, #3
    b.ls	LBB3_50
LBB3_47:                                ; %bb.emit_byte.i240
                                        ;   in Loop: Header=BB3_38 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB3_48:                                ; %bb.next.backedge.i243
                                        ;   in Loop: Header=BB3_38 Depth=2
    mov	x0, x15
LBB3_49:                                ; %bb.next.backedge.i243
                                        ;   in Loop: Header=BB3_38 Depth=2
    ldrb	w4, [x17]
    fmov	s6, w4
    mov	x15, x0
    mov	x16, x17
    cbnz	w4, LBB3_38
    b	LBB3_18
LBB3_50:                                ; %next.112.i262
                                        ;   in Loop: Header=BB3_38 Depth=2
    ldr	x4, [x1, x0, lsl #3]
    sub	x5, x15, #1
    mov	x0, x15
LBB3_51:                                ; %bb.digit.i.i267
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x5
    lsr	x5, x4, #1
    add	x5, x5, x4, lsr #2
    add	x5, x5, x5, lsr #4
    add	x5, x5, x5, lsr #8
    add	x5, x5, x5, lsr #16
    add	x5, x5, x5, lsr #32
    lsr	x5, x5, #3
    madd	x6, x5, x11, x4
    cmp	x6, #9
    cinc	x4, x5, hi
    csel	w5, w12, wzr, hi
    add	w5, w5, w6
    add	w5, w5, #48
    strb	w5, [x0], #1
    add	x5, x17, #1
    cbnz	x4, LBB3_51
; %bb.52:                               ; %bb.reverse.preheader.i.i294
                                        ;   in Loop: Header=BB3_38 Depth=2
    sub	x4, x0, #1
    cmp	x15, x4
    b.hs	LBB3_54
LBB3_53:                                ; %next.63.i.i298
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w4, [x15]
    ldrb	w5, [x17, #1]
    strb	w5, [x15], #1
    strb	w4, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB3_53
LBB3_54:                                ; %asmx_append_integer.exit.i296
                                        ;   in Loop: Header=BB3_38 Depth=2
    add	x17, x16, #2
    b	LBB3_49
LBB3_55:                                ; %next.88.i134.preheader
                                        ;   in Loop: Header=BB3_19 Depth=1
    movi.8b	v6, #32
    mov	w4, #32                         ; =0x20
    mov	x16, x13
LBB3_56:                                ; %next.88.i134
                                        ;   Parent Loop BB3_19 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB3_69 Depth 3
                                        ;       Child Loop BB3_71 Depth 3
                                        ;       Child Loop BB3_63 Depth 3
    add	x17, x16, #1
    and	w0, w4, #0xff
    cmp	w0, #35
    b.ne	LBB3_65
; %bb.57:                               ; %next.94.i152
                                        ;   in Loop: Header=BB3_56 Depth=2
    ldrb	w0, [x17]
    cmp	x0, #115
    b.ne	LBB3_59
; %bb.58:                               ;   in Loop: Header=BB3_56 Depth=2
    mov	x0, #0                          ; =0x0
    b	LBB3_61
LBB3_59:                                ; %next.100.i157
                                        ;   in Loop: Header=BB3_56 Depth=2
    sub	x4, x0, #97
    cmp	x4, #4
    b.hs	LBB3_64
; %bb.60:                               ; %bb.text_argument.i209
                                        ;   in Loop: Header=BB3_56 Depth=2
    ldr	x0, [x1, x4, lsl #3]
LBB3_61:                                ; %bb.text_consumed.i214
                                        ;   in Loop: Header=BB3_56 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB3_66
; %bb.62:                               ; %next.136.i221.preheader
                                        ;   in Loop: Header=BB3_56 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB3_63:                                ; %next.136.i221
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_56 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB3_63
    b	LBB3_66
LBB3_64:                                ; %next.106.i160
                                        ;   in Loop: Header=BB3_56 Depth=2
    sub	x0, x0, #48
    cmp	x0, #3
    b.ls	LBB3_68
LBB3_65:                                ; %bb.emit_byte.i141
                                        ;   in Loop: Header=BB3_56 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB3_66:                                ; %bb.next.backedge.i144
                                        ;   in Loop: Header=BB3_56 Depth=2
    mov	x0, x15
LBB3_67:                                ; %bb.next.backedge.i144
                                        ;   in Loop: Header=BB3_56 Depth=2
    ldrb	w4, [x17]
    fmov	s6, w4
    mov	x15, x0
    mov	x16, x17
    cbnz	w4, LBB3_56
    b	LBB3_18
LBB3_68:                                ; %next.112.i163
                                        ;   in Loop: Header=BB3_56 Depth=2
    ldr	x4, [x1, x0, lsl #3]
    sub	x5, x15, #1
    mov	x0, x15
LBB3_69:                                ; %bb.digit.i.i168
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_56 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x5
    lsr	x5, x4, #1
    add	x5, x5, x4, lsr #2
    add	x5, x5, x5, lsr #4
    add	x5, x5, x5, lsr #8
    add	x5, x5, x5, lsr #16
    add	x5, x5, x5, lsr #32
    lsr	x5, x5, #3
    madd	x6, x5, x11, x4
    cmp	x6, #9
    cinc	x4, x5, hi
    csel	w5, w12, wzr, hi
    add	w5, w5, w6
    add	w5, w5, #48
    strb	w5, [x0], #1
    add	x5, x17, #1
    cbnz	x4, LBB3_69
; %bb.70:                               ; %bb.reverse.preheader.i.i195
                                        ;   in Loop: Header=BB3_56 Depth=2
    sub	x4, x0, #1
    cmp	x15, x4
    b.hs	LBB3_72
LBB3_71:                                ; %next.63.i.i199
                                        ;   Parent Loop BB3_19 Depth=1
                                        ;     Parent Loop BB3_56 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w4, [x15]
    ldrb	w5, [x17, #1]
    strb	w5, [x15], #1
    strb	w4, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB3_71
LBB3_72:                                ; %asmx_append_integer.exit.i197
                                        ;   in Loop: Header=BB3_56 Depth=2
    add	x17, x16, #2
    b	LBB3_67
LBB3_73:                                ; %next.259
    cbz	x3, LBB3_92
; %bb.74:                               ; %bb.sign_extend
    mov	w8, #64                         ; =0x40
    sub	x8, x8, x2, lsl #3
    dup.2d	v4, x8
    ushl.2d	v0, v4, v0
    ushl.2d	v1, v4, v1
    ushl.2d	v2, v4, v2
    ushl.2d	v3, v4, v3
    uzp1.4s	v2, v3, v2
    uzp1.4s	v0, v1, v0
    uzp1.8h	v0, v0, v2
    xtn.8b	v0, v0
    str	d0, [x1, #16]
Lloh46:
    adrp	x11, _load_signed@PAGE
Lloh47:
    add	x11, x11, _load_signed@PAGEOFF
    movi.8b	v0, #32
    mov	w13, #32                        ; =0x20
    mov	x9, #-10                        ; =0xfffffffffffffff6
    mov	w10, #246                       ; =0xf6
LBB3_75:                                ; %next.88.i431
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_88 Depth 2
                                        ;     Child Loop BB3_90 Depth 2
                                        ;     Child Loop BB3_82 Depth 2
    add	x12, x11, #1
    and	w8, w13, #0xff
    cmp	w8, #35
    b.ne	LBB3_84
; %bb.76:                               ; %next.94.i449
                                        ;   in Loop: Header=BB3_75 Depth=1
    ldrb	w8, [x12]
    cmp	x8, #115
    b.ne	LBB3_78
; %bb.77:                               ;   in Loop: Header=BB3_75 Depth=1
    mov	x8, #0                          ; =0x0
    b	LBB3_80
LBB3_78:                                ; %next.100.i454
                                        ;   in Loop: Header=BB3_75 Depth=1
    sub	x13, x8, #97
    cmp	x13, #4
    b.hs	LBB3_83
; %bb.79:                               ; %bb.text_argument.i506
                                        ;   in Loop: Header=BB3_75 Depth=1
    ldr	x8, [x1, x13, lsl #3]
LBB3_80:                                ; %bb.text_consumed.i511
                                        ;   in Loop: Header=BB3_75 Depth=1
    add	x12, x11, #2
    ldrb	w11, [x8], #1
    cbz	w11, LBB3_85
; %bb.81:                               ; %next.136.i518.preheader
                                        ;   in Loop: Header=BB3_75 Depth=1
    fmov	s0, w11
LBB3_82:                                ; %next.136.i518
                                        ;   Parent Loop BB3_75 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v0 }[0], [x0], #1
    ldrb	w11, [x8], #1
    fmov	s0, w11
    cbnz	w11, LBB3_82
    b	LBB3_85
LBB3_83:                                ; %next.106.i457
                                        ;   in Loop: Header=BB3_75 Depth=1
    sub	x8, x8, #48
    cmp	x8, #3
    b.ls	LBB3_87
LBB3_84:                                ; %bb.emit_byte.i438
                                        ;   in Loop: Header=BB3_75 Depth=1
    st1.b	{ v0 }[0], [x0], #1
LBB3_85:                                ; %bb.next.backedge.i441
                                        ;   in Loop: Header=BB3_75 Depth=1
    mov	x8, x0
LBB3_86:                                ; %bb.next.backedge.i441
                                        ;   in Loop: Header=BB3_75 Depth=1
    ldrb	w13, [x12]
    fmov	s0, w13
    mov	x0, x8
    mov	x11, x12
    cbnz	w13, LBB3_75
    b	LBB3_110
LBB3_87:                                ; %next.112.i460
                                        ;   in Loop: Header=BB3_75 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x14, x0, #1
    mov	x8, x0
LBB3_88:                                ; %bb.digit.i.i465
                                        ;   Parent Loop BB3_75 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x12, x14
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x14, x14, #3
    madd	x15, x14, x9, x13
    cmp	x15, #9
    cinc	x13, x14, hi
    csel	w14, w10, wzr, hi
    add	w14, w14, w15
    add	w14, w14, #48
    strb	w14, [x8], #1
    add	x14, x12, #1
    cbnz	x13, LBB3_88
; %bb.89:                               ; %bb.reverse.preheader.i.i492
                                        ;   in Loop: Header=BB3_75 Depth=1
    sub	x13, x8, #1
    cmp	x0, x13
    b.hs	LBB3_91
LBB3_90:                                ; %next.63.i.i496
                                        ;   Parent Loop BB3_75 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w13, [x0]
    ldrb	w14, [x12, #1]
    strb	w14, [x0], #1
    strb	w13, [x12, #1]
    cmp	x0, x12
    sub	x12, x12, #1
    b.lo	LBB3_90
LBB3_91:                                ; %asmx_append_integer.exit.i494
                                        ;   in Loop: Header=BB3_75 Depth=1
    add	x12, x11, #2
    b	LBB3_86
LBB3_92:                                ; %next.88.i332.preheader
    movi.8b	v0, #32
    mov	w13, #32                        ; =0x20
    mov	x9, #-10                        ; =0xfffffffffffffff6
    mov	w10, #246                       ; =0xf6
Lloh48:
    adrp	x11, _load_result@PAGE
Lloh49:
    add	x11, x11, _load_result@PAGEOFF
LBB3_93:                                ; %next.88.i332
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_106 Depth 2
                                        ;     Child Loop BB3_108 Depth 2
                                        ;     Child Loop BB3_100 Depth 2
    add	x12, x11, #1
    and	w8, w13, #0xff
    cmp	w8, #35
    b.ne	LBB3_102
; %bb.94:                               ; %next.94.i350
                                        ;   in Loop: Header=BB3_93 Depth=1
    ldrb	w8, [x12]
    cmp	x8, #115
    b.ne	LBB3_96
; %bb.95:                               ;   in Loop: Header=BB3_93 Depth=1
    mov	x8, #0                          ; =0x0
    b	LBB3_98
LBB3_96:                                ; %next.100.i355
                                        ;   in Loop: Header=BB3_93 Depth=1
    sub	x13, x8, #97
    cmp	x13, #4
    b.hs	LBB3_101
; %bb.97:                               ; %bb.text_argument.i407
                                        ;   in Loop: Header=BB3_93 Depth=1
    ldr	x8, [x1, x13, lsl #3]
LBB3_98:                                ; %bb.text_consumed.i412
                                        ;   in Loop: Header=BB3_93 Depth=1
    add	x12, x11, #2
    ldrb	w11, [x8], #1
    cbz	w11, LBB3_103
; %bb.99:                               ; %next.136.i419.preheader
                                        ;   in Loop: Header=BB3_93 Depth=1
    fmov	s0, w11
LBB3_100:                               ; %next.136.i419
                                        ;   Parent Loop BB3_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v0 }[0], [x0], #1
    ldrb	w11, [x8], #1
    fmov	s0, w11
    cbnz	w11, LBB3_100
    b	LBB3_103
LBB3_101:                               ; %next.106.i358
                                        ;   in Loop: Header=BB3_93 Depth=1
    sub	x8, x8, #48
    cmp	x8, #3
    b.ls	LBB3_105
LBB3_102:                               ; %bb.emit_byte.i339
                                        ;   in Loop: Header=BB3_93 Depth=1
    st1.b	{ v0 }[0], [x0], #1
LBB3_103:                               ; %bb.next.backedge.i342
                                        ;   in Loop: Header=BB3_93 Depth=1
    mov	x8, x0
LBB3_104:                               ; %bb.next.backedge.i342
                                        ;   in Loop: Header=BB3_93 Depth=1
    ldrb	w13, [x12]
    fmov	s0, w13
    mov	x0, x8
    mov	x11, x12
    cbnz	w13, LBB3_93
    b	LBB3_110
LBB3_105:                               ; %next.112.i361
                                        ;   in Loop: Header=BB3_93 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x14, x0, #1
    mov	x8, x0
LBB3_106:                               ; %bb.digit.i.i366
                                        ;   Parent Loop BB3_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x12, x14
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x14, x14, #3
    madd	x15, x14, x9, x13
    cmp	x15, #9
    cinc	x13, x14, hi
    csel	w14, w10, wzr, hi
    add	w14, w14, w15
    add	w14, w14, #48
    strb	w14, [x8], #1
    add	x14, x12, #1
    cbnz	x13, LBB3_106
; %bb.107:                              ; %bb.reverse.preheader.i.i393
                                        ;   in Loop: Header=BB3_93 Depth=1
    sub	x13, x8, #1
    cmp	x0, x13
    b.hs	LBB3_109
LBB3_108:                               ; %next.63.i.i397
                                        ;   Parent Loop BB3_93 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w13, [x0]
    ldrb	w14, [x12, #1]
    strb	w14, [x0], #1
    strb	w13, [x12, #1]
    cmp	x0, x12
    sub	x12, x12, #1
    b.lo	LBB3_108
LBB3_109:                               ; %asmx_append_integer.exit.i395
                                        ;   in Loop: Header=BB3_93 Depth=1
    add	x12, x11, #2
    b	LBB3_104
LBB3_110:                               ; %common.ret
    strb	wzr, [x8]
    mov	x0, x8
    ret
    .loh AdrpAdd	Lloh36, Lloh37
    .loh AdrpLdr	Lloh34, Lloh35
    .loh AdrpAdrp	Lloh32, Lloh34
    .loh AdrpLdr	Lloh32, Lloh33
    .loh AdrpAdrp	Lloh30, Lloh32
    .loh AdrpLdr	Lloh30, Lloh31
    .loh AdrpAdrp	Lloh28, Lloh30
    .loh AdrpLdr	Lloh28, Lloh29
    .loh AdrpAdd	Lloh44, Lloh45
    .loh AdrpAdd	Lloh42, Lloh43
    .loh AdrpAdd	Lloh40, Lloh41
    .loh AdrpAdrp	Lloh38, Lloh40
    .loh AdrpLdr	Lloh38, Lloh39
    .loh AdrpAdd	Lloh46, Lloh47
    .loh AdrpAdd	Lloh48, Lloh49
                                        ; -- End function
    .section	__TEXT,__literal16,16byte_literals
    .p2align	4, 0x0                          ; -- Begin function asmx_render_store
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
lCPI4_4:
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
    .globl	_asmx_render_store
    .p2align	2
_asmx_render_store:                     ; @asmx_render_store
; %bb.0:                                ; %entry
    mov	x8, #0                          ; =0x0
    dup.2d	v4, x3
Lloh50:
    adrp	x9, lCPI4_0@PAGE
Lloh51:
    ldr	q0, [x9, lCPI4_0@PAGEOFF]
    ushl.2d	v5, v4, v0
Lloh52:
    adrp	x9, lCPI4_1@PAGE
Lloh53:
    ldr	q1, [x9, lCPI4_1@PAGEOFF]
    ushl.2d	v6, v4, v1
Lloh54:
    adrp	x9, lCPI4_2@PAGE
Lloh55:
    ldr	q2, [x9, lCPI4_2@PAGEOFF]
    ushl.2d	v7, v4, v2
Lloh56:
    adrp	x9, lCPI4_3@PAGE
Lloh57:
    ldr	q3, [x9, lCPI4_3@PAGEOFF]
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    str	d4, [x1]
    dup.2d	v4, x2
    ushl.2d	v5, v4, v0
    ushl.2d	v6, v4, v1
    ushl.2d	v7, v4, v2
    ushl.2d	v4, v4, v3
    uzp1.4s	v4, v4, v7
    uzp1.4s	v5, v6, v5
    uzp1.8h	v4, v5, v4
    xtn.8b	v4, v4
    cmp	x2, #1
    csinc	x9, x2, xzr, hi
Lloh58:
    adrp	x10, lCPI4_4@PAGE
Lloh59:
    ldr	q5, [x10, lCPI4_4@PAGEOFF]
Lloh60:
    adrp	x10, _store_piece@PAGE
Lloh61:
    add	x10, x10, _store_piece@PAGEOFF
    mov	x11, #-10                       ; =0xfffffffffffffff6
    mov	w12, #246                       ; =0xf6
Lloh62:
    adrp	x13, _store_low@PAGE
Lloh63:
    add	x13, x13, _store_low@PAGEOFF
Lloh64:
    adrp	x14, _store_insert@PAGE
Lloh65:
    add	x14, x14, _store_insert@PAGEOFF
    b	LBB4_2
LBB4_1:                                 ; %bb.advance
                                        ;   in Loop: Header=BB4_2 Depth=1
    strb	wzr, [x0]
    add	x8, x8, #1
    cmp	x8, x9
    b.eq	LBB4_55
LBB4_2:                                 ; %bb.lanes
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_5 Depth 2
                                        ;       Child Loop BB4_14 Depth 3
                                        ;       Child Loop BB4_16 Depth 3
                                        ;       Child Loop BB4_11 Depth 3
                                        ;     Child Loop BB4_20 Depth 2
                                        ;       Child Loop BB4_33 Depth 3
                                        ;       Child Loop BB4_35 Depth 3
                                        ;       Child Loop BB4_27 Depth 3
                                        ;     Child Loop BB4_38 Depth 2
                                        ;       Child Loop BB4_51 Depth 3
                                        ;       Child Loop BB4_53 Depth 3
                                        ;       Child Loop BB4_45 Depth 3
    dup.2d	v6, x8
    ushl.2d	v19, v6, v2
    ushl.2d	v18, v6, v3
    ushl.2d	v17, v6, v0
    ushl.2d	v16, v6, v1
    tbl.16b	v6, { v16, v17, v18, v19 }, v5
    lsl	x15, x8, #3
    dup.2d	v7, x15
    ushl.2d	v19, v7, v2
    ushl.2d	v18, v7, v3
    ushl.2d	v17, v7, v0
    ushl.2d	v16, v7, v1
    tbl.16b	v7, { v16, v17, v18, v19 }, v5
    mov.d	v6[1], v7[0]
    stur	q6, [x1, #8]
    movi.8b	v6, #32
    mov	w2, #32                         ; =0x20
    mov	x15, x0
    mov	x16, x10
    b	LBB4_5
LBB4_3:                                 ; %bb.emit_byte.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB4_4:                                 ; %bb.next.backedge.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    ldrb	w2, [x17]
    fmov	s6, w2
    mov	x16, x17
    cbz	w2, LBB4_18
LBB4_5:                                 ; %next.88.i
                                        ;   Parent Loop BB4_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB4_14 Depth 3
                                        ;       Child Loop BB4_16 Depth 3
                                        ;       Child Loop BB4_11 Depth 3
    add	x17, x16, #1
    and	w0, w2, #0xff
    cmp	w0, #35
    b.ne	LBB4_3
; %bb.6:                                ; %next.94.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    ldrb	w2, [x17]
    mov	x0, x4
    cmp	x2, #115
    b.eq	LBB4_9
; %bb.7:                                ; %next.100.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    sub	x0, x2, #97
    cmp	x0, #4
    b.hs	LBB4_12
; %bb.8:                                ; %bb.text_argument.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    ldr	x0, [x1, x0, lsl #3]
LBB4_9:                                 ; %bb.text_consumed.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB4_4
; %bb.10:                               ; %next.136.i.preheader
                                        ;   in Loop: Header=BB4_5 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB4_11:                                ; %next.136.i
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_5 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB4_11
    b	LBB4_4
LBB4_12:                                ; %next.106.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    sub	x0, x2, #48
    cmp	x0, #3
    b.hi	LBB4_3
; %bb.13:                               ; %next.112.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    ldr	x2, [x1, x0, lsl #3]
    sub	x3, x15, #1
    mov	x0, x15
LBB4_14:                                ; %bb.digit.i.i
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_5 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x3
    lsr	x3, x2, #1
    add	x3, x3, x2, lsr #2
    add	x3, x3, x3, lsr #4
    add	x3, x3, x3, lsr #8
    add	x3, x3, x3, lsr #16
    add	x3, x3, x3, lsr #32
    lsr	x3, x3, #3
    madd	x5, x3, x11, x2
    cmp	x5, #9
    cinc	x2, x3, hi
    csel	w3, w12, wzr, hi
    add	w3, w3, w5
    add	w3, w3, #48
    strb	w3, [x0], #1
    add	x3, x17, #1
    cbnz	x2, LBB4_14
; %bb.15:                               ; %bb.reverse.preheader.i.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    sub	x2, x0, #1
    cmp	x15, x2
    b.hs	LBB4_17
LBB4_16:                                ; %next.63.i.i
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_5 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w2, [x15]
    ldrb	w3, [x17, #1]
    strb	w3, [x15], #1
    strb	w2, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB4_16
LBB4_17:                                ; %asmx_append_integer.exit.i
                                        ;   in Loop: Header=BB4_5 Depth=2
    add	x17, x16, #2
    mov	x15, x0
    b	LBB4_4
LBB4_18:                                ; %asmx_render.exit
                                        ;   in Loop: Header=BB4_2 Depth=1
    strb	wzr, [x15]
    str	d4, [x1, #16]
    cbz	x8, LBB4_37
; %bb.19:                               ; %bb.append
                                        ;   in Loop: Header=BB4_2 Depth=1
    sub	x16, x8, #1
    dup.2d	v6, x16
    ushl.2d	v7, v6, v0
    ushl.2d	v16, v6, v1
    ushl.2d	v17, v6, v2
    ushl.2d	v6, v6, v3
    uzp1.4s	v6, v6, v17
    uzp1.4s	v7, v16, v7
    uzp1.8h	v6, v7, v6
    xtn.8b	v6, v6
    str	d6, [x1, #24]
    movi.8b	v6, #32
    mov	w2, #32                         ; =0x20
    mov	x16, x14
LBB4_20:                                ; %next.88.i121
                                        ;   Parent Loop BB4_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB4_33 Depth 3
                                        ;       Child Loop BB4_35 Depth 3
                                        ;       Child Loop BB4_27 Depth 3
    add	x17, x16, #1
    and	w0, w2, #0xff
    cmp	w0, #35
    b.ne	LBB4_29
; %bb.21:                               ; %next.94.i139
                                        ;   in Loop: Header=BB4_20 Depth=2
    ldrb	w0, [x17]
    cmp	x0, #115
    b.ne	LBB4_23
; %bb.22:                               ;   in Loop: Header=BB4_20 Depth=2
    mov	x0, #0                          ; =0x0
    b	LBB4_25
LBB4_23:                                ; %next.100.i144
                                        ;   in Loop: Header=BB4_20 Depth=2
    sub	x2, x0, #97
    cmp	x2, #4
    b.hs	LBB4_28
; %bb.24:                               ; %bb.text_argument.i196
                                        ;   in Loop: Header=BB4_20 Depth=2
    ldr	x0, [x1, x2, lsl #3]
LBB4_25:                                ; %bb.text_consumed.i201
                                        ;   in Loop: Header=BB4_20 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB4_30
; %bb.26:                               ; %next.136.i208.preheader
                                        ;   in Loop: Header=BB4_20 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB4_27:                                ; %next.136.i208
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_20 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB4_27
    b	LBB4_30
LBB4_28:                                ; %next.106.i147
                                        ;   in Loop: Header=BB4_20 Depth=2
    sub	x0, x0, #48
    cmp	x0, #3
    b.ls	LBB4_32
LBB4_29:                                ; %bb.emit_byte.i128
                                        ;   in Loop: Header=BB4_20 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB4_30:                                ; %bb.next.backedge.i131
                                        ;   in Loop: Header=BB4_20 Depth=2
    mov	x0, x15
LBB4_31:                                ; %bb.next.backedge.i131
                                        ;   in Loop: Header=BB4_20 Depth=2
    ldrb	w2, [x17]
    fmov	s6, w2
    mov	x15, x0
    mov	x16, x17
    cbnz	w2, LBB4_20
    b	LBB4_1
LBB4_32:                                ; %next.112.i150
                                        ;   in Loop: Header=BB4_20 Depth=2
    ldr	x2, [x1, x0, lsl #3]
    sub	x3, x15, #1
    mov	x0, x15
LBB4_33:                                ; %bb.digit.i.i155
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_20 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x3
    lsr	x3, x2, #1
    add	x3, x3, x2, lsr #2
    add	x3, x3, x3, lsr #4
    add	x3, x3, x3, lsr #8
    add	x3, x3, x3, lsr #16
    add	x3, x3, x3, lsr #32
    lsr	x3, x3, #3
    madd	x5, x3, x11, x2
    cmp	x5, #9
    cinc	x2, x3, hi
    csel	w3, w12, wzr, hi
    add	w3, w3, w5
    add	w3, w3, #48
    strb	w3, [x0], #1
    add	x3, x17, #1
    cbnz	x2, LBB4_33
; %bb.34:                               ; %bb.reverse.preheader.i.i182
                                        ;   in Loop: Header=BB4_20 Depth=2
    sub	x2, x0, #1
    cmp	x15, x2
    b.hs	LBB4_36
LBB4_35:                                ; %next.63.i.i186
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_20 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w2, [x15]
    ldrb	w3, [x17, #1]
    strb	w3, [x15], #1
    strb	w2, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB4_35
LBB4_36:                                ; %asmx_append_integer.exit.i184
                                        ;   in Loop: Header=BB4_20 Depth=2
    add	x17, x16, #2
    b	LBB4_31
LBB4_37:                                ; %next.88.i22.preheader
                                        ;   in Loop: Header=BB4_2 Depth=1
    movi.8b	v6, #32
    mov	w2, #32                         ; =0x20
    mov	x16, x13
LBB4_38:                                ; %next.88.i22
                                        ;   Parent Loop BB4_2 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB4_51 Depth 3
                                        ;       Child Loop BB4_53 Depth 3
                                        ;       Child Loop BB4_45 Depth 3
    add	x17, x16, #1
    and	w0, w2, #0xff
    cmp	w0, #35
    b.ne	LBB4_47
; %bb.39:                               ; %next.94.i40
                                        ;   in Loop: Header=BB4_38 Depth=2
    ldrb	w0, [x17]
    cmp	x0, #115
    b.ne	LBB4_41
; %bb.40:                               ;   in Loop: Header=BB4_38 Depth=2
    mov	x0, #0                          ; =0x0
    b	LBB4_43
LBB4_41:                                ; %next.100.i45
                                        ;   in Loop: Header=BB4_38 Depth=2
    sub	x2, x0, #97
    cmp	x2, #4
    b.hs	LBB4_46
; %bb.42:                               ; %bb.text_argument.i97
                                        ;   in Loop: Header=BB4_38 Depth=2
    ldr	x0, [x1, x2, lsl #3]
LBB4_43:                                ; %bb.text_consumed.i102
                                        ;   in Loop: Header=BB4_38 Depth=2
    add	x17, x16, #2
    ldrb	w16, [x0]
    cbz	w16, LBB4_48
; %bb.44:                               ; %next.136.i109.preheader
                                        ;   in Loop: Header=BB4_38 Depth=2
    fmov	s6, w16
    add	x16, x0, #1
LBB4_45:                                ; %next.136.i109
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    st1.b	{ v6 }[0], [x15], #1
    ldrb	w0, [x16], #1
    fmov	s6, w0
    cbnz	w0, LBB4_45
    b	LBB4_48
LBB4_46:                                ; %next.106.i48
                                        ;   in Loop: Header=BB4_38 Depth=2
    sub	x0, x0, #48
    cmp	x0, #3
    b.ls	LBB4_50
LBB4_47:                                ; %bb.emit_byte.i29
                                        ;   in Loop: Header=BB4_38 Depth=2
    st1.b	{ v6 }[0], [x15], #1
LBB4_48:                                ; %bb.next.backedge.i32
                                        ;   in Loop: Header=BB4_38 Depth=2
    mov	x0, x15
LBB4_49:                                ; %bb.next.backedge.i32
                                        ;   in Loop: Header=BB4_38 Depth=2
    ldrb	w2, [x17]
    fmov	s6, w2
    mov	x15, x0
    mov	x16, x17
    cbnz	w2, LBB4_38
    b	LBB4_1
LBB4_50:                                ; %next.112.i51
                                        ;   in Loop: Header=BB4_38 Depth=2
    ldr	x2, [x1, x0, lsl #3]
    sub	x3, x15, #1
    mov	x0, x15
LBB4_51:                                ; %bb.digit.i.i56
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    mov	x17, x3
    lsr	x3, x2, #1
    add	x3, x3, x2, lsr #2
    add	x3, x3, x3, lsr #4
    add	x3, x3, x3, lsr #8
    add	x3, x3, x3, lsr #16
    add	x3, x3, x3, lsr #32
    lsr	x3, x3, #3
    madd	x5, x3, x11, x2
    cmp	x5, #9
    cinc	x2, x3, hi
    csel	w3, w12, wzr, hi
    add	w3, w3, w5
    add	w3, w3, #48
    strb	w3, [x0], #1
    add	x3, x17, #1
    cbnz	x2, LBB4_51
; %bb.52:                               ; %bb.reverse.preheader.i.i83
                                        ;   in Loop: Header=BB4_38 Depth=2
    sub	x2, x0, #1
    cmp	x15, x2
    b.hs	LBB4_54
LBB4_53:                                ; %next.63.i.i87
                                        ;   Parent Loop BB4_2 Depth=1
                                        ;     Parent Loop BB4_38 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
    ldrb	w2, [x15]
    ldrb	w3, [x17, #1]
    strb	w3, [x15], #1
    strb	w2, [x17, #1]
    cmp	x15, x17
    sub	x17, x17, #1
    b.lo	LBB4_53
LBB4_54:                                ; %asmx_append_integer.exit.i85
                                        ;   in Loop: Header=BB4_38 Depth=2
    add	x17, x16, #2
    b	LBB4_49
LBB4_55:                                ; %next.88.i220.preheader
    movi.8b	v0, #32
    mov	w12, #32                        ; =0x20
    mov	x8, #-10                        ; =0xfffffffffffffff6
    mov	w9, #246                        ; =0xf6
Lloh66:
    adrp	x10, _store_vector@PAGE
Lloh67:
    add	x10, x10, _store_vector@PAGEOFF
    b	LBB4_58
LBB4_56:                                ; %bb.emit_byte.i227
                                        ;   in Loop: Header=BB4_58 Depth=1
    st1.b	{ v0 }[0], [x0], #1
LBB4_57:                                ; %bb.next.backedge.i230
                                        ;   in Loop: Header=BB4_58 Depth=1
    ldrb	w12, [x11]
    fmov	s0, w12
    mov	x10, x11
    cbz	w12, LBB4_72
LBB4_58:                                ; %next.88.i220
                                        ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB4_68 Depth 2
                                        ;     Child Loop BB4_70 Depth 2
                                        ;     Child Loop BB4_65 Depth 2
    add	x11, x10, #1
    and	w12, w12, #0xff
    cmp	w12, #35
    b.ne	LBB4_56
; %bb.59:                               ; %next.94.i238
                                        ;   in Loop: Header=BB4_58 Depth=1
    ldrb	w12, [x11]
    cmp	x12, #115
    b.ne	LBB4_61
; %bb.60:                               ;   in Loop: Header=BB4_58 Depth=1
    mov	x12, #0                         ; =0x0
    b	LBB4_63
LBB4_61:                                ; %next.100.i243
                                        ;   in Loop: Header=BB4_58 Depth=1
    sub	x13, x12, #97
    cmp	x13, #4
    b.hs	LBB4_66
; %bb.62:                               ; %bb.text_argument.i295
                                        ;   in Loop: Header=BB4_58 Depth=1
    ldr	x12, [x1, x13, lsl #3]
LBB4_63:                                ; %bb.text_consumed.i300
                                        ;   in Loop: Header=BB4_58 Depth=1
    add	x11, x10, #2
    ldrb	w10, [x12]
    cbz	w10, LBB4_57
; %bb.64:                               ; %next.136.i307.preheader
                                        ;   in Loop: Header=BB4_58 Depth=1
    fmov	s0, w10
    add	x10, x12, #1
LBB4_65:                                ; %next.136.i307
                                        ;   Parent Loop BB4_58 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    st1.b	{ v0 }[0], [x0], #1
    ldrb	w12, [x10], #1
    fmov	s0, w12
    cbnz	w12, LBB4_65
    b	LBB4_57
LBB4_66:                                ; %next.106.i246
                                        ;   in Loop: Header=BB4_58 Depth=1
    sub	x12, x12, #48
    cmp	x12, #3
    b.hi	LBB4_56
; %bb.67:                               ; %next.112.i249
                                        ;   in Loop: Header=BB4_58 Depth=1
    ldr	x13, [x1, x12, lsl #3]
    sub	x14, x0, #1
    mov	x12, x0
LBB4_68:                                ; %bb.digit.i.i254
                                        ;   Parent Loop BB4_58 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    mov	x11, x14
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x14, x14, #3
    madd	x15, x14, x8, x13
    cmp	x15, #9
    cinc	x13, x14, hi
    csel	w14, w9, wzr, hi
    add	w14, w14, w15
    add	w14, w14, #48
    strb	w14, [x12], #1
    add	x14, x11, #1
    cbnz	x13, LBB4_68
; %bb.69:                               ; %bb.reverse.preheader.i.i281
                                        ;   in Loop: Header=BB4_58 Depth=1
    sub	x13, x12, #1
    cmp	x0, x13
    b.hs	LBB4_71
LBB4_70:                                ; %next.63.i.i285
                                        ;   Parent Loop BB4_58 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
    ldrb	w13, [x0]
    ldrb	w14, [x11, #1]
    strb	w14, [x0], #1
    strb	w13, [x11, #1]
    cmp	x0, x11
    sub	x11, x11, #1
    b.lo	LBB4_70
LBB4_71:                                ; %asmx_append_integer.exit.i283
                                        ;   in Loop: Header=BB4_58 Depth=1
    add	x11, x10, #2
    mov	x0, x12
    b	LBB4_57
LBB4_72:                                ; %asmx_render.exit318
    strb	wzr, [x0]
    ret
    .loh AdrpAdd	Lloh64, Lloh65
    .loh AdrpAdd	Lloh62, Lloh63
    .loh AdrpAdd	Lloh60, Lloh61
    .loh AdrpAdrp	Lloh58, Lloh60
    .loh AdrpLdr	Lloh58, Lloh59
    .loh AdrpLdr	Lloh56, Lloh57
    .loh AdrpAdrp	Lloh54, Lloh56
    .loh AdrpLdr	Lloh54, Lloh55
    .loh AdrpAdrp	Lloh52, Lloh54
    .loh AdrpLdr	Lloh52, Lloh53
    .loh AdrpAdrp	Lloh50, Lloh52
    .loh AdrpLdr	Lloh50, Lloh51
    .loh AdrpAdd	Lloh66, Lloh67
                                        ; -- End function
    .section	__TEXT,__const
    .globl	_load_vector                    ; @load_vector
_load_vector:
    .asciz	"  %bytes.#0 = load <#2 x i8>, ptr %ptr.#0, align 1\n"

    .globl	_load_piece                     ; @load_piece
_load_piece:
    .asciz	"  %piece.#0.#1 = extractelement <#2 x i8> %bytes.#0, i32 #1\n"

    .globl	_load_low                       ; @load_low
_load_low:
    .asciz	"  %acc.#0.0 = zext i8 %piece.#0.0 to i64\n"

    .globl	_load_combine                   ; @load_combine
_load_combine:
    .asciz	"  %part.#0.#1 = zext i8 %piece.#0.#1 to i64\n  %shift.#0.#1 = shl i64 %part.#0.#1, #2\n  %acc.#0.#1 = or i64 %acc.#0.#3, %shift.#0.#1\n"

    .globl	_load_result                    ; @load_result
_load_result:
    .asciz	"  %r.#0 = add i64 %acc.#0.#1, 0\n"

    .globl	_load_signed                    ; @load_signed
_load_signed:
    .asciz	"  %sign.#0 = shl i64 %acc.#0.#1, #2\n  %r.#0 = ashr i64 %sign.#0, #2\n"

    .globl	_store_piece                    ; @store_piece
_store_piece:
    .asciz	"  %shift.#0.#1 = lshr i64 #s, #2\n  %piece.#0.#1 = trunc i64 %shift.#0.#1 to i8\n"

    .globl	_store_low                      ; @store_low
_store_low:
    .asciz	"  %vec.#0.0 = insertelement <#2 x i8> poison, i8 %piece.#0.0, i32 0\n"

    .globl	_store_insert                   ; @store_insert
_store_insert:
    .asciz	"  %vec.#0.#1 = insertelement <#2 x i8> %vec.#0.#3, i8 %piece.#0.#1, i32 #1\n"

    .globl	_store_vector                   ; @store_vector
_store_vector:
    .asciz	"  store <#2 x i8> %vec.#0.#1, ptr %ptr.#0, align 1\n"

    .globl	_cast_in_u64                    ; @cast_in_u64
_cast_in_u64:
    .asciz	"  %r.#0 = add i64 #s, 0\n"

    .globl	_cast_in_u32                    ; @cast_in_u32
_cast_in_u32:
    .asciz	"  %r.#0 = zext i32 #s to i64\n"

    .globl	_cast_in_ptr                    ; @cast_in_ptr
_cast_in_ptr:
    .asciz	"  %r.#0 = ptrtoint ptr #s to i64\n"

    .globl	_cast_in_f32                    ; @cast_in_f32
_cast_in_f32:
    .asciz	"  %bits.#0 = bitcast float #s to i32\n  %r.#0 = zext i32 %bits.#0 to i64\n"

    .globl	_cast_in_f64                    ; @cast_in_f64
_cast_in_f64:
    .asciz	"  %r.#0 = bitcast double #s to i64\n"

    .globl	_cast_out_u64                   ; @cast_out_u64
_cast_out_u64:
    .asciz	"  %out.#0 = add i64 #s, 0\n"

    .globl	_cast_out_u32                   ; @cast_out_u32
_cast_out_u32:
    .asciz	"  %out.#0 = trunc i64 #s to i32\n"

    .globl	_cast_out_ptr                   ; @cast_out_ptr
_cast_out_ptr:
    .asciz	"  %out.#0 = inttoptr i64 #s to ptr\n"

    .globl	_cast_out_f32                   ; @cast_out_f32
_cast_out_f32:
    .asciz	"  %outbits.#0 = trunc i64 #s to i32\n  %out.#0 = bitcast i32 %outbits.#0 to float\n"

    .globl	_cast_out_f64                   ; @cast_out_f64
_cast_out_f64:
    .asciz	"  %out.#0 = bitcast i64 #s to double\n"

.subsections_via_symbols
