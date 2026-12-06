    .file	"<stdin>"
    .text
    .globl	asmx_append_integer             // -- Begin function asmx_append_integer
    .p2align	2
    .type	asmx_append_integer,@function
asmx_append_integer:                    // @asmx_append_integer
// %bb.0:                               // %entry
    mov	x9, #-10                        // =0xfffffffffffffff6
    mov	w10, #246                       // =0xf6
    mov	x8, x0
.LBB0_1:                                // %bb.digit
                                        // =>This Inner Loop Header: Depth=1
    lsr	x11, x1, #1
    add	x11, x11, x1, lsr #2
    add	x11, x11, x11, lsr #4
    add	x11, x11, x11, lsr #8
    add	x11, x11, x11, lsr #16
    add	x11, x11, x11, lsr #32
    lsr	x11, x11, #3
    madd	x12, x11, x9, x1
    cmp	x12, #9
    csel	w13, w10, wzr, hi
    cinc	x1, x11, hi
    add	w12, w13, w12
    add	w11, w12, #48
    strb	w11, [x8], #1
    cbnz	x1, .LBB0_1
// %bb.2:                               // %bb.reverse.preheader
    sub	x9, x8, #1
    cmp	x0, x9
    b.hs	.LBB0_4
.LBB0_3:                                // %next.63
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w10, [x9]
    ldrb	w11, [x0]
    strb	w10, [x0], #1
    strb	w11, [x9], #-1
    cmp	x0, x9
    b.lo	.LBB0_3
.LBB0_4:                                // %bb.done
    mov	x0, x8
    ret
.Lfunc_end0:
    .size	asmx_append_integer, .Lfunc_end0-asmx_append_integer
                                        // -- End function
    .globl	asmx_render                     // -- Begin function asmx_render
    .p2align	2
    .type	asmx_render,@function
asmx_render:                            // @asmx_render
// %bb.0:                               // %entry
    ldrb	w12, [x1]
    cbz	w12, .LBB1_18
// %bb.1:                               // %next.88.preheader
    fmov	s0, w12
    mov	x9, #-10                        // =0xfffffffffffffff6
    mov	w10, #246                       // =0xf6
.LBB1_2:                                // %next.88
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_14 Depth 2
                                        //     Child Loop BB1_16 Depth 2
                                        //     Child Loop BB1_8 Depth 2
    and	w8, w12, #0xff
    add	x11, x1, #1
    cmp	w8, #35
    b.ne	.LBB1_10
// %bb.3:                               // %next.94
                                        //   in Loop: Header=BB1_2 Depth=1
    ldrb	w12, [x11]
    mov	x8, x3
    cmp	x12, #115
    b.eq	.LBB1_6
// %bb.4:                               // %next.100
                                        //   in Loop: Header=BB1_2 Depth=1
    sub	x8, x12, #97
    cmp	x8, #4
    b.hs	.LBB1_9
// %bb.5:                               // %bb.text_argument
                                        //   in Loop: Header=BB1_2 Depth=1
    ldr	x8, [x2, x8, lsl #3]
.LBB1_6:                                // %bb.text_consumed
                                        //   in Loop: Header=BB1_2 Depth=1
    ldrb	w12, [x8], #1
    add	x11, x1, #2
    cbz	w12, .LBB1_11
// %bb.7:                               // %next.136.preheader
                                        //   in Loop: Header=BB1_2 Depth=1
    fmov	s0, w12
.LBB1_8:                                // %next.136
                                        //   Parent Loop BB1_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v0.b }[0], [x0], #1
    ldrb	w12, [x8], #1
    fmov	s0, w12
    cbnz	w12, .LBB1_8
    b	.LBB1_11
.LBB1_9:                                // %next.106
                                        //   in Loop: Header=BB1_2 Depth=1
    sub	x8, x12, #48
    cmp	x8, #3
    b.ls	.LBB1_13
.LBB1_10:                               // %bb.emit_byte
                                        //   in Loop: Header=BB1_2 Depth=1
    st1	{ v0.b }[0], [x0], #1
.LBB1_11:                               // %bb.next.backedge
                                        //   in Loop: Header=BB1_2 Depth=1
    mov	x8, x0
.LBB1_12:                               // %bb.next.backedge
                                        //   in Loop: Header=BB1_2 Depth=1
    ldrb	w12, [x11]
    mov	x0, x8
    mov	x1, x11
    fmov	s0, w12
    cbnz	w12, .LBB1_2
    b	.LBB1_19
.LBB1_13:                               // %next.112
                                        //   in Loop: Header=BB1_2 Depth=1
    ldr	x12, [x2, x8, lsl #3]
    sub	x11, x0, #1
    mov	x8, x0
.LBB1_14:                               // %bb.digit.i
                                        //   Parent Loop BB1_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x13, x12, #1
    add	x13, x13, x12, lsr #2
    add	x13, x13, x13, lsr #4
    add	x13, x13, x13, lsr #8
    add	x13, x13, x13, lsr #16
    add	x13, x13, x13, lsr #32
    lsr	x14, x13, #3
    madd	x12, x14, x9, x12
    cmp	x12, #9
    csel	w13, w10, wzr, hi
    add	w15, w13, w12
    mov	x13, x11
    cinc	x12, x14, hi
    add	w11, w15, #48
    strb	w11, [x8], #1
    add	x11, x13, #1
    cbnz	x12, .LBB1_14
// %bb.15:                              // %bb.reverse.preheader.i
                                        //   in Loop: Header=BB1_2 Depth=1
    sub	x11, x8, #1
    cmp	x0, x11
    b.hs	.LBB1_17
.LBB1_16:                               // %next.63.i
                                        //   Parent Loop BB1_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w11, [x13, #1]
    ldrb	w12, [x0]
    strb	w11, [x0], #1
    cmp	x0, x13
    strb	w12, [x13, #1]
    sub	x13, x13, #1
    b.lo	.LBB1_16
.LBB1_17:                               // %asmx_append_integer.exit
                                        //   in Loop: Header=BB1_2 Depth=1
    add	x11, x1, #2
    b	.LBB1_12
.LBB1_18:
    mov	x8, x0
.LBB1_19:                               // %bb.finish
    mov	x0, x8
    strb	wzr, [x8]
    ret
.Lfunc_end1:
    .size	asmx_render, .Lfunc_end1-asmx_render
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_render_cast
.LCPI2_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI2_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI2_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI2_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_render_cast
    .p2align	2
    .type	asmx_render_cast,@function
asmx_render_cast:                       // @asmx_render_cast
// %bb.0:                               // %entry
    cmp	x2, #2
    mov	x8, xzr
    cbz	x5, .LBB2_6
// %bb.1:                               // %bb.from_word
    b.le	.LBB2_11
// %bb.2:                               // %bb.from_word
    cmp	x2, #3
    b.eq	.LBB2_17
// %bb.3:                               // %bb.from_word
    cmp	x2, #4
    b.eq	.LBB2_18
// %bb.4:                               // %bb.from_word
    cmp	x2, #5
    b.ne	.LBB2_43
// %bb.5:                               // %bb.out_f64
    adrp	x9, :got:cast_out_f64
    ldr	x9, [x9, :got_lo12:cast_out_f64]
    b	.LBB2_23
.LBB2_6:                                // %next.160
    b.le	.LBB2_14
// %bb.7:                               // %next.160
    cmp	x2, #3
    b.eq	.LBB2_20
// %bb.8:                               // %next.160
    cmp	x2, #4
    b.eq	.LBB2_21
// %bb.9:                               // %next.160
    cmp	x2, #5
    b.ne	.LBB2_43
// %bb.10:                              // %bb.in_f64
    adrp	x9, :got:cast_in_f64
    ldr	x9, [x9, :got_lo12:cast_in_f64]
    b	.LBB2_23
.LBB2_11:                               // %bb.from_word
    cmp	x2, #1
    b.eq	.LBB2_19
// %bb.12:                              // %bb.from_word
    cmp	x2, #2
    b.ne	.LBB2_43
// %bb.13:                              // %bb.out_u32
    adrp	x9, :got:cast_out_u32
    ldr	x9, [x9, :got_lo12:cast_out_u32]
    b	.LBB2_23
.LBB2_14:                               // %next.160
    cmp	x2, #1
    b.eq	.LBB2_22
// %bb.15:                              // %next.160
    cmp	x2, #2
    b.ne	.LBB2_43
// %bb.16:                              // %bb.in_u32
    adrp	x9, :got:cast_in_u32
    ldr	x9, [x9, :got_lo12:cast_in_u32]
    b	.LBB2_23
.LBB2_17:                               // %bb.out_ptr
    adrp	x9, :got:cast_out_ptr
    ldr	x9, [x9, :got_lo12:cast_out_ptr]
    b	.LBB2_23
.LBB2_18:                               // %bb.out_f32
    adrp	x9, :got:cast_out_f32
    ldr	x9, [x9, :got_lo12:cast_out_f32]
    b	.LBB2_23
.LBB2_19:
    adrp	x9, :got:cast_out_u64
    ldr	x9, [x9, :got_lo12:cast_out_u64]
    b	.LBB2_23
.LBB2_20:                               // %bb.in_ptr
    adrp	x9, :got:cast_in_ptr
    ldr	x9, [x9, :got_lo12:cast_in_ptr]
    b	.LBB2_23
.LBB2_21:                               // %bb.in_f32
    adrp	x9, :got:cast_in_f32
    ldr	x9, [x9, :got_lo12:cast_in_f32]
    b	.LBB2_23
.LBB2_22:
    adrp	x9, :got:cast_in_u64
    ldr	x9, [x9, :got_lo12:cast_in_u64]
.LBB2_23:                               // %bb.emit
    adrp	x8, .LCPI2_0
    dup	v0.2d, x4
    adrp	x10, .LCPI2_1
    adrp	x11, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x1]
    ldrb	w13, [x9]
    cbz	w13, .LBB2_41
// %bb.24:                              // %next.88.i.preheader
    fmov	s0, w13
    mov	x10, #-10                       // =0xfffffffffffffff6
    mov	w11, #246                       // =0xf6
.LBB2_25:                               // %next.88.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_37 Depth 2
                                        //     Child Loop BB2_39 Depth 2
                                        //     Child Loop BB2_31 Depth 2
    and	w8, w13, #0xff
    add	x12, x9, #1
    cmp	w8, #35
    b.ne	.LBB2_33
// %bb.26:                              // %next.94.i
                                        //   in Loop: Header=BB2_25 Depth=1
    ldrb	w13, [x12]
    mov	x8, x3
    cmp	x13, #115
    b.eq	.LBB2_29
// %bb.27:                              // %next.100.i
                                        //   in Loop: Header=BB2_25 Depth=1
    sub	x8, x13, #97
    cmp	x8, #4
    b.hs	.LBB2_32
// %bb.28:                              // %bb.text_argument.i
                                        //   in Loop: Header=BB2_25 Depth=1
    ldr	x8, [x1, x8, lsl #3]
.LBB2_29:                               // %bb.text_consumed.i
                                        //   in Loop: Header=BB2_25 Depth=1
    ldrb	w13, [x8], #1
    add	x12, x9, #2
    cbz	w13, .LBB2_34
// %bb.30:                              // %next.136.i.preheader
                                        //   in Loop: Header=BB2_25 Depth=1
    fmov	s0, w13
.LBB2_31:                               // %next.136.i
                                        //   Parent Loop BB2_25 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v0.b }[0], [x0], #1
    ldrb	w9, [x8], #1
    fmov	s0, w9
    cbnz	w9, .LBB2_31
    b	.LBB2_34
.LBB2_32:                               // %next.106.i
                                        //   in Loop: Header=BB2_25 Depth=1
    sub	x8, x13, #48
    cmp	x8, #3
    b.ls	.LBB2_36
.LBB2_33:                               // %bb.emit_byte.i
                                        //   in Loop: Header=BB2_25 Depth=1
    st1	{ v0.b }[0], [x0], #1
.LBB2_34:                               // %bb.next.backedge.i
                                        //   in Loop: Header=BB2_25 Depth=1
    mov	x8, x0
.LBB2_35:                               // %bb.next.backedge.i
                                        //   in Loop: Header=BB2_25 Depth=1
    ldrb	w13, [x12]
    mov	x0, x8
    mov	x9, x12
    fmov	s0, w13
    cbnz	w13, .LBB2_25
    b	.LBB2_42
.LBB2_36:                               // %next.112.i
                                        //   in Loop: Header=BB2_25 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x12, x0, #1
    mov	x8, x0
.LBB2_37:                               // %bb.digit.i.i
                                        //   Parent Loop BB2_25 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x15, x14, #3
    madd	x13, x15, x10, x13
    cmp	x13, #9
    csel	w14, w11, wzr, hi
    add	w16, w14, w13
    mov	x14, x12
    cinc	x13, x15, hi
    add	w12, w16, #48
    strb	w12, [x8], #1
    add	x12, x14, #1
    cbnz	x13, .LBB2_37
// %bb.38:                              // %bb.reverse.preheader.i.i
                                        //   in Loop: Header=BB2_25 Depth=1
    sub	x12, x8, #1
    cmp	x0, x12
    b.hs	.LBB2_40
.LBB2_39:                               // %next.63.i.i
                                        //   Parent Loop BB2_25 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w12, [x14, #1]
    ldrb	w13, [x0]
    strb	w12, [x0], #1
    cmp	x0, x14
    strb	w13, [x14, #1]
    sub	x14, x14, #1
    b.lo	.LBB2_39
.LBB2_40:                               // %asmx_append_integer.exit.i
                                        //   in Loop: Header=BB2_25 Depth=1
    add	x12, x9, #2
    b	.LBB2_35
.LBB2_41:
    mov	x8, x0
.LBB2_42:                               // %asmx_render.exit
    strb	wzr, [x8]
.LBB2_43:                               // %common.ret
    mov	x0, x8
    ret
.Lfunc_end2:
    .size	asmx_render_cast, .Lfunc_end2-asmx_render_cast
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_render_load
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI3_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	asmx_render_load
    .p2align	2
    .type	asmx_render_load,@function
asmx_render_load:                       // @asmx_render_load
// %bb.0:                               // %entry
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    dup	v4.2d, x4
    ldr	q0, [x8, :lo12:.LCPI3_0]
    ldr	q1, [x9, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    adrp	x9, .LCPI3_3
    ldr	q2, [x8, :lo12:.LCPI3_2]
    dup	v5.2d, x2
    ldr	q3, [x9, :lo12:.LCPI3_3]
    ushl	v6.2d, v4.2d, v0.2d
    ushl	v7.2d, v4.2d, v1.2d
    ushl	v16.2d, v4.2d, v2.2d
    adrp	x10, :got:load_vector
    mov	w12, #32                        // =0x20
    ushl	v4.2d, v4.2d, v3.2d
    ushl	v17.2d, v5.2d, v0.2d
    ushl	v18.2d, v5.2d, v1.2d
    ushl	v19.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v3.2d
    uzp1	v6.4s, v7.4s, v6.4s
    mov	x8, #-10                        // =0xfffffffffffffff6
    mov	w9, #246                        // =0xf6
    uzp1	v4.4s, v4.4s, v16.4s
    uzp1	v7.4s, v18.4s, v17.4s
    uzp1	v5.4s, v5.4s, v19.4s
    uzp1	v4.8h, v6.8h, v4.8h
    uzp1	v5.8h, v7.8h, v5.8h
    xtn	v6.8b, v4.8h
    xtn	v4.8b, v5.8h
    movi	v5.8b, #32
    str	d6, [x1]
    ldr	x10, [x10, :got_lo12:load_vector]
    str	d4, [x1, #16]
    b	.LBB3_3
.LBB3_1:                                // %bb.emit_byte.i
                                        //   in Loop: Header=BB3_3 Depth=1
    st1	{ v5.b }[0], [x0], #1
.LBB3_2:                                // %bb.next.backedge.i
                                        //   in Loop: Header=BB3_3 Depth=1
    ldrb	w12, [x11]
    mov	x10, x11
    fmov	s5, w12
    cbz	w12, .LBB3_17
.LBB3_3:                                // %next.88.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_13 Depth 2
                                        //     Child Loop BB3_15 Depth 2
                                        //     Child Loop BB3_10 Depth 2
    and	w11, w12, #0xff
    cmp	w11, #35
    add	x11, x10, #1
    b.ne	.LBB3_1
// %bb.4:                               // %next.94.i
                                        //   in Loop: Header=BB3_3 Depth=1
    ldrb	w12, [x11]
    cmp	x12, #115
    b.ne	.LBB3_6
// %bb.5:                               //   in Loop: Header=BB3_3 Depth=1
    mov	x12, xzr
    b	.LBB3_8
.LBB3_6:                                // %next.100.i
                                        //   in Loop: Header=BB3_3 Depth=1
    sub	x13, x12, #97
    cmp	x13, #4
    b.hs	.LBB3_11
// %bb.7:                               // %bb.text_argument.i
                                        //   in Loop: Header=BB3_3 Depth=1
    ldr	x12, [x1, x13, lsl #3]
.LBB3_8:                                // %bb.text_consumed.i
                                        //   in Loop: Header=BB3_3 Depth=1
    ldrb	w13, [x12]
    add	x11, x10, #2
    cbz	w13, .LBB3_2
// %bb.9:                               // %next.136.i.preheader
                                        //   in Loop: Header=BB3_3 Depth=1
    fmov	s5, w13
    add	x10, x12, #1
.LBB3_10:                               // %next.136.i
                                        //   Parent Loop BB3_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v5.b }[0], [x0], #1
    ldrb	w12, [x10], #1
    fmov	s5, w12
    cbnz	w12, .LBB3_10
    b	.LBB3_2
.LBB3_11:                               // %next.106.i
                                        //   in Loop: Header=BB3_3 Depth=1
    sub	x12, x12, #48
    cmp	x12, #3
    b.hi	.LBB3_1
// %bb.12:                              // %next.112.i
                                        //   in Loop: Header=BB3_3 Depth=1
    ldr	x13, [x1, x12, lsl #3]
    sub	x11, x0, #1
    mov	x12, x0
.LBB3_13:                               // %bb.digit.i.i
                                        //   Parent Loop BB3_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x15, x14, #3
    madd	x13, x15, x8, x13
    cmp	x13, #9
    csel	w14, w9, wzr, hi
    add	w16, w14, w13
    mov	x14, x11
    cinc	x13, x15, hi
    add	w11, w16, #48
    strb	w11, [x12], #1
    add	x11, x14, #1
    cbnz	x13, .LBB3_13
// %bb.14:                              // %bb.reverse.preheader.i.i
                                        //   in Loop: Header=BB3_3 Depth=1
    sub	x11, x12, #1
    cmp	x0, x11
    b.hs	.LBB3_16
.LBB3_15:                               // %next.63.i.i
                                        //   Parent Loop BB3_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w11, [x14, #1]
    ldrb	w13, [x0]
    strb	w11, [x0], #1
    cmp	x0, x14
    strb	w13, [x14, #1]
    sub	x14, x14, #1
    b.lo	.LBB3_15
.LBB3_16:                               // %asmx_append_integer.exit.i
                                        //   in Loop: Header=BB3_3 Depth=1
    add	x11, x10, #2
    mov	x0, x12
    b	.LBB3_2
.LBB3_17:                               // %asmx_render.exit
    adrp	x11, .LCPI3_4
    strb	wzr, [x0]
    adrp	x9, :got:load_piece
    adrp	x10, :got:load_low
    ldr	q5, [x11, :lo12:.LCPI3_4]
    adrp	x11, :got:load_combine
    cmp	x2, #1
    ldr	x9, [x9, :got_lo12:load_piece]
    ldr	x10, [x10, :got_lo12:load_low]
    ldr	x11, [x11, :got_lo12:load_combine]
    mov	x8, xzr
    csinc	x12, x2, xzr, hi
    mov	x13, #-10                       // =0xfffffffffffffff6
    mov	w14, #246                       // =0xf6
    b	.LBB3_19
.LBB3_18:                               // %bb.advance
                                        //   in Loop: Header=BB3_19 Depth=1
    add	x8, x8, #1
    strb	wzr, [x0]
    cmp	x8, x12
    b.eq	.LBB3_73
.LBB3_19:                               // %bb.lanes
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_22 Depth 2
                                        //       Child Loop BB3_32 Depth 3
                                        //       Child Loop BB3_34 Depth 3
                                        //       Child Loop BB3_29 Depth 3
                                        //     Child Loop BB3_38 Depth 2
                                        //       Child Loop BB3_51 Depth 3
                                        //       Child Loop BB3_53 Depth 3
                                        //       Child Loop BB3_45 Depth 3
                                        //     Child Loop BB3_56 Depth 2
                                        //       Child Loop BB3_69 Depth 3
                                        //       Child Loop BB3_71 Depth 3
                                        //       Child Loop BB3_63 Depth 3
    dup	v6.2d, x8
    mov	w18, #32                        // =0x20
    mov	x15, x0
    mov	x16, x9
    ushl	v19.2d, v6.2d, v2.2d
    ushl	v18.2d, v6.2d, v3.2d
    ushl	v17.2d, v6.2d, v0.2d
    ushl	v16.2d, v6.2d, v1.2d
    movi	v6.8b, #32
    tbl	v7.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v5.16b
    stp	d7, d4, [x1, #8]
    b	.LBB3_22
.LBB3_20:                               // %bb.emit_byte.i42
                                        //   in Loop: Header=BB3_22 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB3_21:                               // %bb.next.backedge.i45
                                        //   in Loop: Header=BB3_22 Depth=2
    ldrb	w18, [x17]
    mov	x16, x17
    fmov	s6, w18
    cbz	w18, .LBB3_36
.LBB3_22:                               // %next.88.i35
                                        //   Parent Loop BB3_19 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB3_32 Depth 3
                                        //       Child Loop BB3_34 Depth 3
                                        //       Child Loop BB3_29 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB3_20
// %bb.23:                              // %next.94.i53
                                        //   in Loop: Header=BB3_22 Depth=2
    ldrb	w18, [x17]
    cmp	x18, #115
    b.ne	.LBB3_25
// %bb.24:                              //   in Loop: Header=BB3_22 Depth=2
    mov	x18, xzr
    b	.LBB3_27
.LBB3_25:                               // %next.100.i58
                                        //   in Loop: Header=BB3_22 Depth=2
    sub	x0, x18, #97
    cmp	x0, #4
    b.hs	.LBB3_30
// %bb.26:                              // %bb.text_argument.i110
                                        //   in Loop: Header=BB3_22 Depth=2
    ldr	x18, [x1, x0, lsl #3]
.LBB3_27:                               // %bb.text_consumed.i115
                                        //   in Loop: Header=BB3_22 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB3_21
// %bb.28:                              // %next.136.i122.preheader
                                        //   in Loop: Header=BB3_22 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB3_29:                               // %next.136.i122
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_22 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB3_29
    b	.LBB3_21
.LBB3_30:                               // %next.106.i61
                                        //   in Loop: Header=BB3_22 Depth=2
    sub	x18, x18, #48
    cmp	x18, #3
    b.hi	.LBB3_20
// %bb.31:                              // %next.112.i64
                                        //   in Loop: Header=BB3_22 Depth=2
    ldr	x0, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x18, x15
.LBB3_32:                               // %bb.digit.i.i69
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_22 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x4, x0, #1
    add	x4, x4, x0, lsr #2
    add	x4, x4, x4, lsr #4
    add	x4, x4, x4, lsr #8
    add	x4, x4, x4, lsr #16
    add	x4, x4, x4, lsr #32
    lsr	x5, x4, #3
    madd	x0, x5, x13, x0
    cmp	x0, #9
    csel	w4, w14, wzr, hi
    add	w6, w4, w0
    mov	x4, x17
    cinc	x0, x5, hi
    add	w17, w6, #48
    strb	w17, [x18], #1
    add	x17, x4, #1
    cbnz	x0, .LBB3_32
// %bb.33:                              // %bb.reverse.preheader.i.i96
                                        //   in Loop: Header=BB3_22 Depth=2
    sub	x17, x18, #1
    cmp	x15, x17
    b.hs	.LBB3_35
.LBB3_34:                               // %next.63.i.i100
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_22 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x4, #1]
    ldrb	w0, [x15]
    strb	w17, [x15], #1
    cmp	x15, x4
    strb	w0, [x4, #1]
    sub	x4, x4, #1
    b.lo	.LBB3_34
.LBB3_35:                               // %asmx_append_integer.exit.i98
                                        //   in Loop: Header=BB3_22 Depth=2
    add	x17, x16, #2
    mov	x15, x18
    b	.LBB3_21
.LBB3_36:                               // %asmx_render.exit133
                                        //   in Loop: Header=BB3_19 Depth=1
    strb	wzr, [x15]
    cbz	x8, .LBB3_55
// %bb.37:                              // %bb.merge
                                        //   in Loop: Header=BB3_19 Depth=1
    lsl	x16, x8, #3
    sub	x17, x8, #1
    mov	w18, #32                        // =0x20
    dup	v6.2d, x17
    dup	v7.2d, x16
    mov	x16, x11
    ushl	v16.2d, v6.2d, v0.2d
    ushl	v20.2d, v6.2d, v1.2d
    ushl	v21.2d, v6.2d, v2.2d
    ushl	v17.2d, v7.2d, v0.2d
    ushl	v18.2d, v7.2d, v1.2d
    ushl	v19.2d, v7.2d, v2.2d
    ushl	v7.2d, v7.2d, v3.2d
    ushl	v6.2d, v6.2d, v3.2d
    uzp1	v16.4s, v20.4s, v16.4s
    uzp1	v17.4s, v18.4s, v17.4s
    uzp1	v7.4s, v7.4s, v19.4s
    uzp1	v6.4s, v6.4s, v21.4s
    uzp1	v7.8h, v17.8h, v7.8h
    uzp1	v6.8h, v16.8h, v6.8h
    xtn	v7.8b, v7.8h
    xtn	v16.8b, v6.8h
    movi	v6.8b, #32
    stp	d7, d16, [x1, #16]
.LBB3_38:                               // %next.88.i233
                                        //   Parent Loop BB3_19 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB3_51 Depth 3
                                        //       Child Loop BB3_53 Depth 3
                                        //       Child Loop BB3_45 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB3_47
// %bb.39:                              // %next.94.i251
                                        //   in Loop: Header=BB3_38 Depth=2
    ldrb	w18, [x17]
    cmp	x18, #115
    b.ne	.LBB3_41
// %bb.40:                              //   in Loop: Header=BB3_38 Depth=2
    mov	x18, xzr
    b	.LBB3_43
.LBB3_41:                               // %next.100.i256
                                        //   in Loop: Header=BB3_38 Depth=2
    sub	x0, x18, #97
    cmp	x0, #4
    b.hs	.LBB3_46
// %bb.42:                              // %bb.text_argument.i308
                                        //   in Loop: Header=BB3_38 Depth=2
    ldr	x18, [x1, x0, lsl #3]
.LBB3_43:                               // %bb.text_consumed.i313
                                        //   in Loop: Header=BB3_38 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB3_48
// %bb.44:                              // %next.136.i320.preheader
                                        //   in Loop: Header=BB3_38 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB3_45:                               // %next.136.i320
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB3_45
    b	.LBB3_48
.LBB3_46:                               // %next.106.i259
                                        //   in Loop: Header=BB3_38 Depth=2
    sub	x18, x18, #48
    cmp	x18, #3
    b.ls	.LBB3_50
.LBB3_47:                               // %bb.emit_byte.i240
                                        //   in Loop: Header=BB3_38 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB3_48:                               // %bb.next.backedge.i243
                                        //   in Loop: Header=BB3_38 Depth=2
    mov	x0, x15
.LBB3_49:                               // %bb.next.backedge.i243
                                        //   in Loop: Header=BB3_38 Depth=2
    ldrb	w18, [x17]
    mov	x15, x0
    mov	x16, x17
    fmov	s6, w18
    cbnz	w18, .LBB3_38
    b	.LBB3_18
.LBB3_50:                               // %next.112.i262
                                        //   in Loop: Header=BB3_38 Depth=2
    ldr	x18, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x0, x15
.LBB3_51:                               // %bb.digit.i.i267
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x4, x18, #1
    add	x4, x4, x18, lsr #2
    add	x4, x4, x4, lsr #4
    add	x4, x4, x4, lsr #8
    add	x4, x4, x4, lsr #16
    add	x4, x4, x4, lsr #32
    lsr	x5, x4, #3
    madd	x18, x5, x13, x18
    cmp	x18, #9
    csel	w4, w14, wzr, hi
    add	w6, w4, w18
    mov	x4, x17
    cinc	x18, x5, hi
    add	w17, w6, #48
    strb	w17, [x0], #1
    add	x17, x4, #1
    cbnz	x18, .LBB3_51
// %bb.52:                              // %bb.reverse.preheader.i.i294
                                        //   in Loop: Header=BB3_38 Depth=2
    sub	x17, x0, #1
    cmp	x15, x17
    b.hs	.LBB3_54
.LBB3_53:                               // %next.63.i.i298
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x4, #1]
    ldrb	w18, [x15]
    strb	w17, [x15], #1
    cmp	x15, x4
    strb	w18, [x4, #1]
    sub	x4, x4, #1
    b.lo	.LBB3_53
.LBB3_54:                               // %asmx_append_integer.exit.i296
                                        //   in Loop: Header=BB3_38 Depth=2
    add	x17, x16, #2
    b	.LBB3_49
.LBB3_55:                               // %next.88.i134.preheader
                                        //   in Loop: Header=BB3_19 Depth=1
    movi	v6.8b, #32
    mov	w18, #32                        // =0x20
    mov	x16, x10
.LBB3_56:                               // %next.88.i134
                                        //   Parent Loop BB3_19 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB3_69 Depth 3
                                        //       Child Loop BB3_71 Depth 3
                                        //       Child Loop BB3_63 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB3_65
// %bb.57:                              // %next.94.i152
                                        //   in Loop: Header=BB3_56 Depth=2
    ldrb	w18, [x17]
    cmp	x18, #115
    b.ne	.LBB3_59
// %bb.58:                              //   in Loop: Header=BB3_56 Depth=2
    mov	x18, xzr
    b	.LBB3_61
.LBB3_59:                               // %next.100.i157
                                        //   in Loop: Header=BB3_56 Depth=2
    sub	x0, x18, #97
    cmp	x0, #4
    b.hs	.LBB3_64
// %bb.60:                              // %bb.text_argument.i209
                                        //   in Loop: Header=BB3_56 Depth=2
    ldr	x18, [x1, x0, lsl #3]
.LBB3_61:                               // %bb.text_consumed.i214
                                        //   in Loop: Header=BB3_56 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB3_66
// %bb.62:                              // %next.136.i221.preheader
                                        //   in Loop: Header=BB3_56 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB3_63:                               // %next.136.i221
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_56 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB3_63
    b	.LBB3_66
.LBB3_64:                               // %next.106.i160
                                        //   in Loop: Header=BB3_56 Depth=2
    sub	x18, x18, #48
    cmp	x18, #3
    b.ls	.LBB3_68
.LBB3_65:                               // %bb.emit_byte.i141
                                        //   in Loop: Header=BB3_56 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB3_66:                               // %bb.next.backedge.i144
                                        //   in Loop: Header=BB3_56 Depth=2
    mov	x0, x15
.LBB3_67:                               // %bb.next.backedge.i144
                                        //   in Loop: Header=BB3_56 Depth=2
    ldrb	w18, [x17]
    mov	x15, x0
    mov	x16, x17
    fmov	s6, w18
    cbnz	w18, .LBB3_56
    b	.LBB3_18
.LBB3_68:                               // %next.112.i163
                                        //   in Loop: Header=BB3_56 Depth=2
    ldr	x18, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x0, x15
.LBB3_69:                               // %bb.digit.i.i168
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_56 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x4, x18, #1
    add	x4, x4, x18, lsr #2
    add	x4, x4, x4, lsr #4
    add	x4, x4, x4, lsr #8
    add	x4, x4, x4, lsr #16
    add	x4, x4, x4, lsr #32
    lsr	x5, x4, #3
    madd	x18, x5, x13, x18
    cmp	x18, #9
    csel	w4, w14, wzr, hi
    add	w6, w4, w18
    mov	x4, x17
    cinc	x18, x5, hi
    add	w17, w6, #48
    strb	w17, [x0], #1
    add	x17, x4, #1
    cbnz	x18, .LBB3_69
// %bb.70:                              // %bb.reverse.preheader.i.i195
                                        //   in Loop: Header=BB3_56 Depth=2
    sub	x17, x0, #1
    cmp	x15, x17
    b.hs	.LBB3_72
.LBB3_71:                               // %next.63.i.i199
                                        //   Parent Loop BB3_19 Depth=1
                                        //     Parent Loop BB3_56 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x4, #1]
    ldrb	w18, [x15]
    strb	w17, [x15], #1
    cmp	x15, x4
    strb	w18, [x4, #1]
    sub	x4, x4, #1
    b.lo	.LBB3_71
.LBB3_72:                               // %asmx_append_integer.exit.i197
                                        //   in Loop: Header=BB3_56 Depth=2
    add	x17, x16, #2
    b	.LBB3_67
.LBB3_73:                               // %next.259
    cbz	x3, .LBB3_92
// %bb.74:                              // %bb.sign_extend
    mov	w8, #64                         // =0x40
    adrp	x11, :got:load_signed
    mov	w13, #32                        // =0x20
    sub	x8, x8, x2, lsl #3
    ldr	x11, [x11, :got_lo12:load_signed]
    mov	x9, #-10                        // =0xfffffffffffffff6
    mov	w10, #246                       // =0xf6
    dup	v4.2d, x8
    ushl	v0.2d, v4.2d, v0.2d
    ushl	v1.2d, v4.2d, v1.2d
    ushl	v2.2d, v4.2d, v2.2d
    ushl	v3.2d, v4.2d, v3.2d
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v1.8b, v0.8h
    movi	v0.8b, #32
    str	d1, [x1, #16]
.LBB3_75:                               // %next.88.i431
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_88 Depth 2
                                        //     Child Loop BB3_90 Depth 2
                                        //     Child Loop BB3_82 Depth 2
    and	w8, w13, #0xff
    add	x12, x11, #1
    cmp	w8, #35
    b.ne	.LBB3_84
// %bb.76:                              // %next.94.i449
                                        //   in Loop: Header=BB3_75 Depth=1
    ldrb	w8, [x12]
    cmp	x8, #115
    b.ne	.LBB3_78
// %bb.77:                              //   in Loop: Header=BB3_75 Depth=1
    mov	x8, xzr
    b	.LBB3_80
.LBB3_78:                               // %next.100.i454
                                        //   in Loop: Header=BB3_75 Depth=1
    sub	x13, x8, #97
    cmp	x13, #4
    b.hs	.LBB3_83
// %bb.79:                              // %bb.text_argument.i506
                                        //   in Loop: Header=BB3_75 Depth=1
    ldr	x8, [x1, x13, lsl #3]
.LBB3_80:                               // %bb.text_consumed.i511
                                        //   in Loop: Header=BB3_75 Depth=1
    ldrb	w13, [x8], #1
    add	x12, x11, #2
    cbz	w13, .LBB3_85
// %bb.81:                              // %next.136.i518.preheader
                                        //   in Loop: Header=BB3_75 Depth=1
    fmov	s0, w13
.LBB3_82:                               // %next.136.i518
                                        //   Parent Loop BB3_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v0.b }[0], [x0], #1
    ldrb	w11, [x8], #1
    fmov	s0, w11
    cbnz	w11, .LBB3_82
    b	.LBB3_85
.LBB3_83:                               // %next.106.i457
                                        //   in Loop: Header=BB3_75 Depth=1
    sub	x8, x8, #48
    cmp	x8, #3
    b.ls	.LBB3_87
.LBB3_84:                               // %bb.emit_byte.i438
                                        //   in Loop: Header=BB3_75 Depth=1
    st1	{ v0.b }[0], [x0], #1
.LBB3_85:                               // %bb.next.backedge.i441
                                        //   in Loop: Header=BB3_75 Depth=1
    mov	x8, x0
.LBB3_86:                               // %bb.next.backedge.i441
                                        //   in Loop: Header=BB3_75 Depth=1
    ldrb	w13, [x12]
    mov	x0, x8
    mov	x11, x12
    fmov	s0, w13
    cbnz	w13, .LBB3_75
    b	.LBB3_110
.LBB3_87:                               // %next.112.i460
                                        //   in Loop: Header=BB3_75 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x12, x0, #1
    mov	x8, x0
.LBB3_88:                               // %bb.digit.i.i465
                                        //   Parent Loop BB3_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x15, x14, #3
    madd	x13, x15, x9, x13
    cmp	x13, #9
    csel	w14, w10, wzr, hi
    add	w16, w14, w13
    mov	x14, x12
    cinc	x13, x15, hi
    add	w12, w16, #48
    strb	w12, [x8], #1
    add	x12, x14, #1
    cbnz	x13, .LBB3_88
// %bb.89:                              // %bb.reverse.preheader.i.i492
                                        //   in Loop: Header=BB3_75 Depth=1
    sub	x12, x8, #1
    cmp	x0, x12
    b.hs	.LBB3_91
.LBB3_90:                               // %next.63.i.i496
                                        //   Parent Loop BB3_75 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w12, [x14, #1]
    ldrb	w13, [x0]
    strb	w12, [x0], #1
    cmp	x0, x14
    strb	w13, [x14, #1]
    sub	x14, x14, #1
    b.lo	.LBB3_90
.LBB3_91:                               // %asmx_append_integer.exit.i494
                                        //   in Loop: Header=BB3_75 Depth=1
    add	x12, x11, #2
    b	.LBB3_86
.LBB3_92:                               // %next.88.i332.preheader
    movi	v0.8b, #32
    adrp	x11, :got:load_result
    mov	w13, #32                        // =0x20
    ldr	x11, [x11, :got_lo12:load_result]
    mov	x9, #-10                        // =0xfffffffffffffff6
    mov	w10, #246                       // =0xf6
.LBB3_93:                               // %next.88.i332
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_106 Depth 2
                                        //     Child Loop BB3_108 Depth 2
                                        //     Child Loop BB3_100 Depth 2
    and	w8, w13, #0xff
    add	x12, x11, #1
    cmp	w8, #35
    b.ne	.LBB3_102
// %bb.94:                              // %next.94.i350
                                        //   in Loop: Header=BB3_93 Depth=1
    ldrb	w8, [x12]
    cmp	x8, #115
    b.ne	.LBB3_96
// %bb.95:                              //   in Loop: Header=BB3_93 Depth=1
    mov	x8, xzr
    b	.LBB3_98
.LBB3_96:                               // %next.100.i355
                                        //   in Loop: Header=BB3_93 Depth=1
    sub	x13, x8, #97
    cmp	x13, #4
    b.hs	.LBB3_101
// %bb.97:                              // %bb.text_argument.i407
                                        //   in Loop: Header=BB3_93 Depth=1
    ldr	x8, [x1, x13, lsl #3]
.LBB3_98:                               // %bb.text_consumed.i412
                                        //   in Loop: Header=BB3_93 Depth=1
    ldrb	w13, [x8], #1
    add	x12, x11, #2
    cbz	w13, .LBB3_103
// %bb.99:                              // %next.136.i419.preheader
                                        //   in Loop: Header=BB3_93 Depth=1
    fmov	s0, w13
.LBB3_100:                              // %next.136.i419
                                        //   Parent Loop BB3_93 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v0.b }[0], [x0], #1
    ldrb	w11, [x8], #1
    fmov	s0, w11
    cbnz	w11, .LBB3_100
    b	.LBB3_103
.LBB3_101:                              // %next.106.i358
                                        //   in Loop: Header=BB3_93 Depth=1
    sub	x8, x8, #48
    cmp	x8, #3
    b.ls	.LBB3_105
.LBB3_102:                              // %bb.emit_byte.i339
                                        //   in Loop: Header=BB3_93 Depth=1
    st1	{ v0.b }[0], [x0], #1
.LBB3_103:                              // %bb.next.backedge.i342
                                        //   in Loop: Header=BB3_93 Depth=1
    mov	x8, x0
.LBB3_104:                              // %bb.next.backedge.i342
                                        //   in Loop: Header=BB3_93 Depth=1
    ldrb	w13, [x12]
    mov	x0, x8
    mov	x11, x12
    fmov	s0, w13
    cbnz	w13, .LBB3_93
    b	.LBB3_110
.LBB3_105:                              // %next.112.i361
                                        //   in Loop: Header=BB3_93 Depth=1
    ldr	x13, [x1, x8, lsl #3]
    sub	x12, x0, #1
    mov	x8, x0
.LBB3_106:                              // %bb.digit.i.i366
                                        //   Parent Loop BB3_93 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x15, x14, #3
    madd	x13, x15, x9, x13
    cmp	x13, #9
    csel	w14, w10, wzr, hi
    add	w16, w14, w13
    mov	x14, x12
    cinc	x13, x15, hi
    add	w12, w16, #48
    strb	w12, [x8], #1
    add	x12, x14, #1
    cbnz	x13, .LBB3_106
// %bb.107:                             // %bb.reverse.preheader.i.i393
                                        //   in Loop: Header=BB3_93 Depth=1
    sub	x12, x8, #1
    cmp	x0, x12
    b.hs	.LBB3_109
.LBB3_108:                              // %next.63.i.i397
                                        //   Parent Loop BB3_93 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w12, [x14, #1]
    ldrb	w13, [x0]
    strb	w12, [x0], #1
    cmp	x0, x14
    strb	w13, [x14, #1]
    sub	x14, x14, #1
    b.lo	.LBB3_108
.LBB3_109:                              // %asmx_append_integer.exit.i395
                                        //   in Loop: Header=BB3_93 Depth=1
    add	x12, x11, #2
    b	.LBB3_104
.LBB3_110:                              // %common.ret
    mov	x0, x8
    strb	wzr, [x8]
    ret
.Lfunc_end3:
    .size	asmx_render_load, .Lfunc_end3-asmx_render_load
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_render_store
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI4_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	asmx_render_store
    .p2align	2
    .type	asmx_render_store,@function
asmx_render_store:                      // @asmx_render_store
// %bb.0:                               // %entry
    adrp	x9, .LCPI4_0
    dup	v4.2d, x3
    adrp	x10, .LCPI4_3
    ldr	q0, [x9, :lo12:.LCPI4_0]
    adrp	x9, .LCPI4_1
    dup	v5.2d, x2
    ldr	q1, [x9, :lo12:.LCPI4_1]
    adrp	x9, .LCPI4_2
    ldr	q3, [x10, :lo12:.LCPI4_3]
    ldr	q2, [x9, :lo12:.LCPI4_2]
    ushl	v6.2d, v4.2d, v0.2d
    adrp	x9, :got:store_piece
    ushl	v7.2d, v4.2d, v1.2d
    ushl	v17.2d, v5.2d, v0.2d
    ushl	v18.2d, v5.2d, v1.2d
    ushl	v16.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    ushl	v19.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v3.2d
    adrp	x10, :got:store_low
    adrp	x12, .LCPI4_4
    uzp1	v6.4s, v7.4s, v6.4s
    uzp1	v7.4s, v18.4s, v17.4s
    adrp	x11, :got:store_insert
    uzp1	v4.4s, v4.4s, v16.4s
    ldr	x9, [x9, :got_lo12:store_piece]
    ldr	x10, [x10, :got_lo12:store_low]
    uzp1	v5.4s, v5.4s, v19.4s
    ldr	x11, [x11, :got_lo12:store_insert]
    cmp	x2, #1
    mov	x8, xzr
    mov	x13, #-10                       // =0xfffffffffffffff6
    mov	w14, #246                       // =0xf6
    uzp1	v4.8h, v6.8h, v4.8h
    uzp1	v5.8h, v7.8h, v5.8h
    xtn	v6.8b, v4.8h
    xtn	v4.8b, v5.8h
    ldr	q5, [x12, :lo12:.LCPI4_4]
    csinc	x12, x2, xzr, hi
    str	d6, [x1]
    b	.LBB4_2
.LBB4_1:                                // %bb.advance
                                        //   in Loop: Header=BB4_2 Depth=1
    add	x8, x8, #1
    strb	wzr, [x0]
    cmp	x8, x12
    b.eq	.LBB4_55
.LBB4_2:                                // %bb.lanes
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB4_5 Depth 2
                                        //       Child Loop BB4_14 Depth 3
                                        //       Child Loop BB4_16 Depth 3
                                        //       Child Loop BB4_11 Depth 3
                                        //     Child Loop BB4_20 Depth 2
                                        //       Child Loop BB4_33 Depth 3
                                        //       Child Loop BB4_35 Depth 3
                                        //       Child Loop BB4_27 Depth 3
                                        //     Child Loop BB4_38 Depth 2
                                        //       Child Loop BB4_51 Depth 3
                                        //       Child Loop BB4_53 Depth 3
                                        //       Child Loop BB4_45 Depth 3
    lsl	x15, x8, #3
    dup	v6.2d, x8
    mov	w18, #32                        // =0x20
    mov	x16, x9
    dup	v7.2d, x15
    mov	x15, x0
    ushl	v19.2d, v6.2d, v2.2d
    ushl	v18.2d, v6.2d, v3.2d
    ushl	v23.2d, v7.2d, v2.2d
    ushl	v17.2d, v6.2d, v0.2d
    ushl	v22.2d, v7.2d, v3.2d
    ushl	v16.2d, v6.2d, v1.2d
    ushl	v21.2d, v7.2d, v0.2d
    ushl	v20.2d, v7.2d, v1.2d
    tbl	v7.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v5.16b
    tbl	v6.16b, { v20.16b, v21.16b, v22.16b, v23.16b }, v5.16b
    mov	v7.d[1], v6.d[0]
    movi	v6.8b, #32
    stur	q7, [x1, #8]
    b	.LBB4_5
.LBB4_3:                                // %bb.emit_byte.i
                                        //   in Loop: Header=BB4_5 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB4_4:                                // %bb.next.backedge.i
                                        //   in Loop: Header=BB4_5 Depth=2
    ldrb	w18, [x17]
    mov	x16, x17
    fmov	s6, w18
    cbz	w18, .LBB4_18
.LBB4_5:                                // %next.88.i
                                        //   Parent Loop BB4_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB4_14 Depth 3
                                        //       Child Loop BB4_16 Depth 3
                                        //       Child Loop BB4_11 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB4_3
// %bb.6:                               // %next.94.i
                                        //   in Loop: Header=BB4_5 Depth=2
    ldrb	w0, [x17]
    mov	x18, x4
    cmp	x0, #115
    b.eq	.LBB4_9
// %bb.7:                               // %next.100.i
                                        //   in Loop: Header=BB4_5 Depth=2
    sub	x18, x0, #97
    cmp	x18, #4
    b.hs	.LBB4_12
// %bb.8:                               // %bb.text_argument.i
                                        //   in Loop: Header=BB4_5 Depth=2
    ldr	x18, [x1, x18, lsl #3]
.LBB4_9:                                // %bb.text_consumed.i
                                        //   in Loop: Header=BB4_5 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB4_4
// %bb.10:                              // %next.136.i.preheader
                                        //   in Loop: Header=BB4_5 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB4_11:                               // %next.136.i
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_5 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB4_11
    b	.LBB4_4
.LBB4_12:                               // %next.106.i
                                        //   in Loop: Header=BB4_5 Depth=2
    sub	x18, x0, #48
    cmp	x18, #3
    b.hi	.LBB4_3
// %bb.13:                              // %next.112.i
                                        //   in Loop: Header=BB4_5 Depth=2
    ldr	x0, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x18, x15
.LBB4_14:                               // %bb.digit.i.i
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_5 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x2, x0, #1
    add	x2, x2, x0, lsr #2
    add	x2, x2, x2, lsr #4
    add	x2, x2, x2, lsr #8
    add	x2, x2, x2, lsr #16
    add	x2, x2, x2, lsr #32
    lsr	x3, x2, #3
    madd	x0, x3, x13, x0
    cmp	x0, #9
    csel	w2, w14, wzr, hi
    add	w5, w2, w0
    mov	x2, x17
    cinc	x0, x3, hi
    add	w17, w5, #48
    strb	w17, [x18], #1
    add	x17, x2, #1
    cbnz	x0, .LBB4_14
// %bb.15:                              // %bb.reverse.preheader.i.i
                                        //   in Loop: Header=BB4_5 Depth=2
    sub	x17, x18, #1
    cmp	x15, x17
    b.hs	.LBB4_17
.LBB4_16:                               // %next.63.i.i
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_5 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x2, #1]
    ldrb	w0, [x15]
    strb	w17, [x15], #1
    cmp	x15, x2
    strb	w0, [x2, #1]
    sub	x2, x2, #1
    b.lo	.LBB4_16
.LBB4_17:                               // %asmx_append_integer.exit.i
                                        //   in Loop: Header=BB4_5 Depth=2
    add	x17, x16, #2
    mov	x15, x18
    b	.LBB4_4
.LBB4_18:                               // %asmx_render.exit
                                        //   in Loop: Header=BB4_2 Depth=1
    strb	wzr, [x15]
    str	d4, [x1, #16]
    cbz	x8, .LBB4_37
// %bb.19:                              // %bb.append
                                        //   in Loop: Header=BB4_2 Depth=1
    sub	x16, x8, #1
    mov	w18, #32                        // =0x20
    dup	v6.2d, x16
    mov	x16, x11
    ushl	v7.2d, v6.2d, v0.2d
    ushl	v16.2d, v6.2d, v1.2d
    ushl	v17.2d, v6.2d, v2.2d
    ushl	v6.2d, v6.2d, v3.2d
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v6.8h, v7.8h, v6.8h
    xtn	v7.8b, v6.8h
    movi	v6.8b, #32
    str	d7, [x1, #24]
.LBB4_20:                               // %next.88.i121
                                        //   Parent Loop BB4_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB4_33 Depth 3
                                        //       Child Loop BB4_35 Depth 3
                                        //       Child Loop BB4_27 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB4_29
// %bb.21:                              // %next.94.i139
                                        //   in Loop: Header=BB4_20 Depth=2
    ldrb	w18, [x17]
    cmp	x18, #115
    b.ne	.LBB4_23
// %bb.22:                              //   in Loop: Header=BB4_20 Depth=2
    mov	x18, xzr
    b	.LBB4_25
.LBB4_23:                               // %next.100.i144
                                        //   in Loop: Header=BB4_20 Depth=2
    sub	x0, x18, #97
    cmp	x0, #4
    b.hs	.LBB4_28
// %bb.24:                              // %bb.text_argument.i196
                                        //   in Loop: Header=BB4_20 Depth=2
    ldr	x18, [x1, x0, lsl #3]
.LBB4_25:                               // %bb.text_consumed.i201
                                        //   in Loop: Header=BB4_20 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB4_30
// %bb.26:                              // %next.136.i208.preheader
                                        //   in Loop: Header=BB4_20 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB4_27:                               // %next.136.i208
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_20 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB4_27
    b	.LBB4_30
.LBB4_28:                               // %next.106.i147
                                        //   in Loop: Header=BB4_20 Depth=2
    sub	x18, x18, #48
    cmp	x18, #3
    b.ls	.LBB4_32
.LBB4_29:                               // %bb.emit_byte.i128
                                        //   in Loop: Header=BB4_20 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB4_30:                               // %bb.next.backedge.i131
                                        //   in Loop: Header=BB4_20 Depth=2
    mov	x0, x15
.LBB4_31:                               // %bb.next.backedge.i131
                                        //   in Loop: Header=BB4_20 Depth=2
    ldrb	w18, [x17]
    mov	x15, x0
    mov	x16, x17
    fmov	s6, w18
    cbnz	w18, .LBB4_20
    b	.LBB4_1
.LBB4_32:                               // %next.112.i150
                                        //   in Loop: Header=BB4_20 Depth=2
    ldr	x18, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x0, x15
.LBB4_33:                               // %bb.digit.i.i155
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_20 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x2, x18, #1
    add	x2, x2, x18, lsr #2
    add	x2, x2, x2, lsr #4
    add	x2, x2, x2, lsr #8
    add	x2, x2, x2, lsr #16
    add	x2, x2, x2, lsr #32
    lsr	x3, x2, #3
    madd	x18, x3, x13, x18
    cmp	x18, #9
    csel	w2, w14, wzr, hi
    add	w5, w2, w18
    mov	x2, x17
    cinc	x18, x3, hi
    add	w17, w5, #48
    strb	w17, [x0], #1
    add	x17, x2, #1
    cbnz	x18, .LBB4_33
// %bb.34:                              // %bb.reverse.preheader.i.i182
                                        //   in Loop: Header=BB4_20 Depth=2
    sub	x17, x0, #1
    cmp	x15, x17
    b.hs	.LBB4_36
.LBB4_35:                               // %next.63.i.i186
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_20 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x2, #1]
    ldrb	w18, [x15]
    strb	w17, [x15], #1
    cmp	x15, x2
    strb	w18, [x2, #1]
    sub	x2, x2, #1
    b.lo	.LBB4_35
.LBB4_36:                               // %asmx_append_integer.exit.i184
                                        //   in Loop: Header=BB4_20 Depth=2
    add	x17, x16, #2
    b	.LBB4_31
.LBB4_37:                               // %next.88.i22.preheader
                                        //   in Loop: Header=BB4_2 Depth=1
    movi	v6.8b, #32
    mov	w18, #32                        // =0x20
    mov	x16, x10
.LBB4_38:                               // %next.88.i22
                                        //   Parent Loop BB4_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB4_51 Depth 3
                                        //       Child Loop BB4_53 Depth 3
                                        //       Child Loop BB4_45 Depth 3
    and	w17, w18, #0xff
    cmp	w17, #35
    add	x17, x16, #1
    b.ne	.LBB4_47
// %bb.39:                              // %next.94.i40
                                        //   in Loop: Header=BB4_38 Depth=2
    ldrb	w18, [x17]
    cmp	x18, #115
    b.ne	.LBB4_41
// %bb.40:                              //   in Loop: Header=BB4_38 Depth=2
    mov	x18, xzr
    b	.LBB4_43
.LBB4_41:                               // %next.100.i45
                                        //   in Loop: Header=BB4_38 Depth=2
    sub	x0, x18, #97
    cmp	x0, #4
    b.hs	.LBB4_46
// %bb.42:                              // %bb.text_argument.i97
                                        //   in Loop: Header=BB4_38 Depth=2
    ldr	x18, [x1, x0, lsl #3]
.LBB4_43:                               // %bb.text_consumed.i102
                                        //   in Loop: Header=BB4_38 Depth=2
    ldrb	w0, [x18]
    add	x17, x16, #2
    cbz	w0, .LBB4_48
// %bb.44:                              // %next.136.i109.preheader
                                        //   in Loop: Header=BB4_38 Depth=2
    fmov	s6, w0
    add	x16, x18, #1
.LBB4_45:                               // %next.136.i109
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    st1	{ v6.b }[0], [x15], #1
    ldrb	w18, [x16], #1
    fmov	s6, w18
    cbnz	w18, .LBB4_45
    b	.LBB4_48
.LBB4_46:                               // %next.106.i48
                                        //   in Loop: Header=BB4_38 Depth=2
    sub	x18, x18, #48
    cmp	x18, #3
    b.ls	.LBB4_50
.LBB4_47:                               // %bb.emit_byte.i29
                                        //   in Loop: Header=BB4_38 Depth=2
    st1	{ v6.b }[0], [x15], #1
.LBB4_48:                               // %bb.next.backedge.i32
                                        //   in Loop: Header=BB4_38 Depth=2
    mov	x0, x15
.LBB4_49:                               // %bb.next.backedge.i32
                                        //   in Loop: Header=BB4_38 Depth=2
    ldrb	w18, [x17]
    mov	x15, x0
    mov	x16, x17
    fmov	s6, w18
    cbnz	w18, .LBB4_38
    b	.LBB4_1
.LBB4_50:                               // %next.112.i51
                                        //   in Loop: Header=BB4_38 Depth=2
    ldr	x18, [x1, x18, lsl #3]
    sub	x17, x15, #1
    mov	x0, x15
.LBB4_51:                               // %bb.digit.i.i56
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    lsr	x2, x18, #1
    add	x2, x2, x18, lsr #2
    add	x2, x2, x2, lsr #4
    add	x2, x2, x2, lsr #8
    add	x2, x2, x2, lsr #16
    add	x2, x2, x2, lsr #32
    lsr	x3, x2, #3
    madd	x18, x3, x13, x18
    cmp	x18, #9
    csel	w2, w14, wzr, hi
    add	w5, w2, w18
    mov	x2, x17
    cinc	x18, x3, hi
    add	w17, w5, #48
    strb	w17, [x0], #1
    add	x17, x2, #1
    cbnz	x18, .LBB4_51
// %bb.52:                              // %bb.reverse.preheader.i.i83
                                        //   in Loop: Header=BB4_38 Depth=2
    sub	x17, x0, #1
    cmp	x15, x17
    b.hs	.LBB4_54
.LBB4_53:                               // %next.63.i.i87
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_38 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    ldrb	w17, [x2, #1]
    ldrb	w18, [x15]
    strb	w17, [x15], #1
    cmp	x15, x2
    strb	w18, [x2, #1]
    sub	x2, x2, #1
    b.lo	.LBB4_53
.LBB4_54:                               // %asmx_append_integer.exit.i85
                                        //   in Loop: Header=BB4_38 Depth=2
    add	x17, x16, #2
    b	.LBB4_49
.LBB4_55:                               // %next.88.i220.preheader
    movi	v0.8b, #32
    adrp	x10, :got:store_vector
    mov	w12, #32                        // =0x20
    ldr	x10, [x10, :got_lo12:store_vector]
    mov	x8, #-10                        // =0xfffffffffffffff6
    mov	w9, #246                        // =0xf6
    b	.LBB4_58
.LBB4_56:                               // %bb.emit_byte.i227
                                        //   in Loop: Header=BB4_58 Depth=1
    st1	{ v0.b }[0], [x0], #1
.LBB4_57:                               // %bb.next.backedge.i230
                                        //   in Loop: Header=BB4_58 Depth=1
    ldrb	w12, [x11]
    mov	x10, x11
    fmov	s0, w12
    cbz	w12, .LBB4_72
.LBB4_58:                               // %next.88.i220
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB4_68 Depth 2
                                        //     Child Loop BB4_70 Depth 2
                                        //     Child Loop BB4_65 Depth 2
    and	w11, w12, #0xff
    cmp	w11, #35
    add	x11, x10, #1
    b.ne	.LBB4_56
// %bb.59:                              // %next.94.i238
                                        //   in Loop: Header=BB4_58 Depth=1
    ldrb	w12, [x11]
    cmp	x12, #115
    b.ne	.LBB4_61
// %bb.60:                              //   in Loop: Header=BB4_58 Depth=1
    mov	x12, xzr
    b	.LBB4_63
.LBB4_61:                               // %next.100.i243
                                        //   in Loop: Header=BB4_58 Depth=1
    sub	x13, x12, #97
    cmp	x13, #4
    b.hs	.LBB4_66
// %bb.62:                              // %bb.text_argument.i295
                                        //   in Loop: Header=BB4_58 Depth=1
    ldr	x12, [x1, x13, lsl #3]
.LBB4_63:                               // %bb.text_consumed.i300
                                        //   in Loop: Header=BB4_58 Depth=1
    ldrb	w13, [x12]
    add	x11, x10, #2
    cbz	w13, .LBB4_57
// %bb.64:                              // %next.136.i307.preheader
                                        //   in Loop: Header=BB4_58 Depth=1
    fmov	s0, w13
    add	x10, x12, #1
.LBB4_65:                               // %next.136.i307
                                        //   Parent Loop BB4_58 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    st1	{ v0.b }[0], [x0], #1
    ldrb	w12, [x10], #1
    fmov	s0, w12
    cbnz	w12, .LBB4_65
    b	.LBB4_57
.LBB4_66:                               // %next.106.i246
                                        //   in Loop: Header=BB4_58 Depth=1
    sub	x12, x12, #48
    cmp	x12, #3
    b.hi	.LBB4_56
// %bb.67:                              // %next.112.i249
                                        //   in Loop: Header=BB4_58 Depth=1
    ldr	x13, [x1, x12, lsl #3]
    sub	x11, x0, #1
    mov	x12, x0
.LBB4_68:                               // %bb.digit.i.i254
                                        //   Parent Loop BB4_58 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    lsr	x14, x13, #1
    add	x14, x14, x13, lsr #2
    add	x14, x14, x14, lsr #4
    add	x14, x14, x14, lsr #8
    add	x14, x14, x14, lsr #16
    add	x14, x14, x14, lsr #32
    lsr	x15, x14, #3
    madd	x13, x15, x8, x13
    cmp	x13, #9
    csel	w14, w9, wzr, hi
    add	w16, w14, w13
    mov	x14, x11
    cinc	x13, x15, hi
    add	w11, w16, #48
    strb	w11, [x12], #1
    add	x11, x14, #1
    cbnz	x13, .LBB4_68
// %bb.69:                              // %bb.reverse.preheader.i.i281
                                        //   in Loop: Header=BB4_58 Depth=1
    sub	x11, x12, #1
    cmp	x0, x11
    b.hs	.LBB4_71
.LBB4_70:                               // %next.63.i.i285
                                        //   Parent Loop BB4_58 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w11, [x14, #1]
    ldrb	w13, [x0]
    strb	w11, [x0], #1
    cmp	x0, x14
    strb	w13, [x14, #1]
    sub	x14, x14, #1
    b.lo	.LBB4_70
.LBB4_71:                               // %asmx_append_integer.exit.i283
                                        //   in Loop: Header=BB4_58 Depth=1
    add	x11, x10, #2
    mov	x0, x12
    b	.LBB4_57
.LBB4_72:                               // %asmx_render.exit318
    strb	wzr, [x0]
    ret
.Lfunc_end4:
    .size	asmx_render_store, .Lfunc_end4-asmx_render_store
                                        // -- End function
    .type	load_vector,@object             // @load_vector
    .section	.rodata,"a",@progbits
    .globl	load_vector
load_vector:
    .asciz	"  %bytes.#0 = load <#2 x i8>, ptr %ptr.#0, align 1\n"
    .size	load_vector, 52

    .type	load_piece,@object              // @load_piece
    .globl	load_piece
load_piece:
    .asciz	"  %piece.#0.#1 = extractelement <#2 x i8> %bytes.#0, i32 #1\n"
    .size	load_piece, 61

    .type	load_low,@object                // @load_low
    .globl	load_low
load_low:
    .asciz	"  %acc.#0.0 = zext i8 %piece.#0.0 to i64\n"
    .size	load_low, 42

    .type	load_combine,@object            // @load_combine
    .globl	load_combine
load_combine:
    .asciz	"  %part.#0.#1 = zext i8 %piece.#0.#1 to i64\n  %shift.#0.#1 = shl i64 %part.#0.#1, #2\n  %acc.#0.#1 = or i64 %acc.#0.#3, %shift.#0.#1\n"
    .size	load_combine, 133

    .type	load_result,@object             // @load_result
    .globl	load_result
load_result:
    .asciz	"  %r.#0 = add i64 %acc.#0.#1, 0\n"
    .size	load_result, 33

    .type	load_signed,@object             // @load_signed
    .globl	load_signed
load_signed:
    .asciz	"  %sign.#0 = shl i64 %acc.#0.#1, #2\n  %r.#0 = ashr i64 %sign.#0, #2\n"
    .size	load_signed, 69

    .type	store_piece,@object             // @store_piece
    .globl	store_piece
store_piece:
    .asciz	"  %shift.#0.#1 = lshr i64 #s, #2\n  %piece.#0.#1 = trunc i64 %shift.#0.#1 to i8\n"
    .size	store_piece, 80

    .type	store_low,@object               // @store_low
    .globl	store_low
store_low:
    .asciz	"  %vec.#0.0 = insertelement <#2 x i8> poison, i8 %piece.#0.0, i32 0\n"
    .size	store_low, 69

    .type	store_insert,@object            // @store_insert
    .globl	store_insert
store_insert:
    .asciz	"  %vec.#0.#1 = insertelement <#2 x i8> %vec.#0.#3, i8 %piece.#0.#1, i32 #1\n"
    .size	store_insert, 76

    .type	store_vector,@object            // @store_vector
    .globl	store_vector
store_vector:
    .asciz	"  store <#2 x i8> %vec.#0.#1, ptr %ptr.#0, align 1\n"
    .size	store_vector, 52

    .type	cast_in_u64,@object             // @cast_in_u64
    .globl	cast_in_u64
cast_in_u64:
    .asciz	"  %r.#0 = add i64 #s, 0\n"
    .size	cast_in_u64, 25

    .type	cast_in_u32,@object             // @cast_in_u32
    .globl	cast_in_u32
cast_in_u32:
    .asciz	"  %r.#0 = zext i32 #s to i64\n"
    .size	cast_in_u32, 30

    .type	cast_in_ptr,@object             // @cast_in_ptr
    .globl	cast_in_ptr
cast_in_ptr:
    .asciz	"  %r.#0 = ptrtoint ptr #s to i64\n"
    .size	cast_in_ptr, 34

    .type	cast_in_f32,@object             // @cast_in_f32
    .globl	cast_in_f32
cast_in_f32:
    .asciz	"  %bits.#0 = bitcast float #s to i32\n  %r.#0 = zext i32 %bits.#0 to i64\n"
    .size	cast_in_f32, 73

    .type	cast_in_f64,@object             // @cast_in_f64
    .globl	cast_in_f64
cast_in_f64:
    .asciz	"  %r.#0 = bitcast double #s to i64\n"
    .size	cast_in_f64, 36

    .type	cast_out_u64,@object            // @cast_out_u64
    .globl	cast_out_u64
cast_out_u64:
    .asciz	"  %out.#0 = add i64 #s, 0\n"
    .size	cast_out_u64, 27

    .type	cast_out_u32,@object            // @cast_out_u32
    .globl	cast_out_u32
cast_out_u32:
    .asciz	"  %out.#0 = trunc i64 #s to i32\n"
    .size	cast_out_u32, 33

    .type	cast_out_ptr,@object            // @cast_out_ptr
    .globl	cast_out_ptr
cast_out_ptr:
    .asciz	"  %out.#0 = inttoptr i64 #s to ptr\n"
    .size	cast_out_ptr, 36

    .type	cast_out_f32,@object            // @cast_out_f32
    .globl	cast_out_f32
cast_out_f32:
    .asciz	"  %outbits.#0 = trunc i64 #s to i32\n  %out.#0 = bitcast i32 %outbits.#0 to float\n"
    .size	cast_out_f32, 82

    .type	cast_out_f64,@object            // @cast_out_f64
    .globl	cast_out_f64
cast_out_f64:
    .asciz	"  %out.#0 = bitcast i64 #s to double\n"
    .size	cast_out_f64, 38

    .section	".note.GNU-stack","",@progbits
