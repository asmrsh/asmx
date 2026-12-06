    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_graph_facts
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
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
    .globl	asmx_graph_facts
    .p2align	2
    .type	asmx_graph_facts,@function
asmx_graph_facts:                       // @asmx_graph_facts
// %bb.0:                               // %entry
    cbz	x1, .LBB0_3
// %bb.1:                               // %next.3.preheader
    adrp	x8, .LCPI0_0
    adrp	x9, .LCPI0_1
    adrp	x10, .LCPI0_2
    adrp	x11, .LCPI0_3
    ldr	q0, [x8, :lo12:.LCPI0_0]
    ldr	q1, [x9, :lo12:.LCPI0_1]
    ldr	q2, [x10, :lo12:.LCPI0_2]
    ldr	q3, [x11, :lo12:.LCPI0_3]
    mov	w8, #1                          // =0x1
.LBB0_2:                                // %next.3
                                        // =>This Inner Loop Header: Depth=1
    ldr	x9, [x1, #8]
    lsr	x10, x9, #3
    lsl	x9, x8, x9
    and	x10, x10, #0x1ffffffffffffff8
    ldr	x11, [x10, x0]
    orr	x9, x9, x11
    dup	v4.2d, x9
    lsr	x9, x9, #8
    ushl	v5.2d, v4.2d, v0.2d
    ushl	v6.2d, v4.2d, v1.2d
    ushl	v7.2d, v4.2d, v2.2d
    mov	v4.d[1], x9
    tbl	v4.16b, { v4.16b, v5.16b, v6.16b, v7.16b }, v3.16b
    str	d4, [x10, x0]
    ldr	x1, [x1]
    cbnz	x1, .LBB0_2
.LBB0_3:                                // %bb.done
    mov	x0, xzr
    ret
.Lfunc_end0:
    .size	asmx_graph_facts, .Lfunc_end0-asmx_graph_facts
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_graph_effects
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_graph_effects
    .p2align	2
    .type	asmx_graph_effects,@function
asmx_graph_effects:                     // @asmx_graph_effects
// %bb.0:                               // %entry
    cbz	x2, .LBB1_5
// %bb.1:                               // %next.31.preheader
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    adrp	x10, .LCPI1_2
    adrp	x11, .LCPI1_3
    ldr	q0, [x8, :lo12:.LCPI1_0]
    ldr	q1, [x9, :lo12:.LCPI1_1]
    ldr	q2, [x10, :lo12:.LCPI1_2]
    ldr	q3, [x11, :lo12:.LCPI1_3]
    mov	w8, #1                          // =0x1
    b	.LBB1_3
.LBB1_2:                                // %bb.advance
                                        //   in Loop: Header=BB1_3 Depth=1
    ldr	x2, [x2]
    cbz	x2, .LBB1_5
.LBB1_3:                                // %next.31
                                        // =>This Inner Loop Header: Depth=1
    ldr	x11, [x2, #8]
    lsr	x9, x11, #3
    lsl	x11, x8, x11
    and	x10, x9, #0x1ffffffffffffff8
    add	x9, x10, x0
    add	x10, x10, x1
    ldr	x12, [x9]
    ldr	x13, [x10]
    orr	x14, x13, x12
    tst	x14, x11
    b.ne	.LBB1_2
// %bb.4:                               // %next.55
                                        //   in Loop: Header=BB1_3 Depth=1
    ldr	x14, [x2, #16]
    cmp	x14, #0
    csel	x12, x12, x13, eq
    csel	x9, x9, x10, eq
    orr	x11, x11, x12
    dup	v4.2d, x11
    ushl	v5.2d, v4.2d, v0.2d
    ushl	v6.2d, v4.2d, v1.2d
    ushl	v7.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    uzp1	v5.4s, v6.4s, v5.4s
    uzp1	v4.4s, v4.4s, v7.4s
    uzp1	v4.8h, v5.8h, v4.8h
    xtn	v4.8b, v4.8h
    str	d4, [x9]
    b	.LBB1_2
.LBB1_5:                                // %bb.done
    mov	x0, xzr
    ret
.Lfunc_end1:
    .size	asmx_graph_effects, .Lfunc_end1-asmx_graph_effects
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_graph_validate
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
.LCPI2_4:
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
    .globl	asmx_graph_validate
    .p2align	2
    .type	asmx_graph_validate,@function
asmx_graph_validate:                    // @asmx_graph_validate
// %bb.0:                               // %entry
    stp	x22, x21, [sp, #-32]!           // 16-byte Folded Spill
    lsl	x8, x2, #3
    lsl	x9, x2, #5
    adrp	x10, .LCPI2_0
    adrp	x11, .LCPI2_3
    adrp	x12, .LCPI2_2
    adrp	x13, .LCPI2_4
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    cbz	x1, .LBB2_10
// %bb.1:                               // %next.87.lr.ph
    adrp	x14, .LCPI2_1
    ldr	q0, [x10, :lo12:.LCPI2_0]
    ldr	q1, [x11, :lo12:.LCPI2_3]
    ldr	q2, [x12, :lo12:.LCPI2_2]
    ldr	q3, [x13, :lo12:.LCPI2_4]
    mov	w15, #1                         // =0x1
    ldr	q4, [x14, :lo12:.LCPI2_1]
    add	x14, x8, x3
    mov	x16, x1
    b	.LBB2_3
.LBB2_2:                                // %asmx_graph_facts.exit
                                        //   in Loop: Header=BB2_3 Depth=1
    ldr	x16, [x16]
    cbz	x16, .LBB2_10
.LBB2_3:                                // %next.87
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_6 Depth 2
                                        //     Child Loop BB2_9 Depth 2
    ldr	x17, [x16, #8]
    ldr	x4, [x16, #24]
    madd	x18, x17, x9, x14
    add	x17, x18, x8
    cbz	x4, .LBB2_8
// %bb.4:                               // %next.31.i.preheader
                                        //   in Loop: Header=BB2_3 Depth=1
    add	x5, x17, x8
    b	.LBB2_6
.LBB2_5:                                // %bb.advance.i
                                        //   in Loop: Header=BB2_6 Depth=2
    ldr	x4, [x4]
    cbz	x4, .LBB2_8
.LBB2_6:                                // %next.31.i
                                        //   Parent Loop BB2_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x19, [x4, #8]
    lsr	x6, x19, #3
    lsl	x19, x15, x19
    and	x7, x6, #0x1ffffffffffffff8
    add	x6, x7, x18
    add	x7, x5, x7
    ldr	x20, [x6]
    ldr	x21, [x7]
    orr	x22, x21, x20
    tst	x22, x19
    b.ne	.LBB2_5
// %bb.7:                               // %next.55.i
                                        //   in Loop: Header=BB2_6 Depth=2
    ldr	x22, [x4, #16]
    cmp	x22, #0
    csel	x20, x20, x21, eq
    csel	x6, x6, x7, eq
    orr	x19, x20, x19
    dup	v5.2d, x19
    ushl	v6.2d, v5.2d, v0.2d
    ushl	v7.2d, v5.2d, v4.2d
    ushl	v16.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v1.2d
    uzp1	v6.4s, v7.4s, v6.4s
    uzp1	v5.4s, v5.4s, v16.4s
    uzp1	v5.8h, v6.8h, v5.8h
    xtn	v5.8b, v5.8h
    str	d5, [x6]
    b	.LBB2_5
.LBB2_8:                                // %asmx_graph_effects.exit
                                        //   in Loop: Header=BB2_3 Depth=1
    ldr	x18, [x16, #32]
    cbz	x18, .LBB2_2
.LBB2_9:                                // %next.3.i
                                        //   Parent Loop BB2_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x4, [x18, #8]
    lsr	x5, x4, #3
    lsl	x4, x15, x4
    and	x5, x5, #0x1ffffffffffffff8
    ldr	x6, [x5, x17]
    orr	x4, x4, x6
    dup	v16.2d, x4
    lsr	x4, x4, #8
    ushl	v17.2d, v16.2d, v0.2d
    ushl	v18.2d, v16.2d, v1.2d
    ushl	v19.2d, v16.2d, v2.2d
    mov	v16.d[1], x4
    tbl	v5.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v3.16b
    str	d5, [x5, x17]
    ldr	x18, [x18]
    cbnz	x18, .LBB2_9
    b	.LBB2_2
.LBB2_10:                               // %bb.entry_prepare
    mov	w14, #1                         // =0x1
    str	x14, [x0, #40]
    cbz	x8, .LBB2_14
// %bb.11:                              // %next.137.preheader
    ldr	x15, [x0, #8]
    movi	v0.2d, #0xffffffffffffffff
    mov	x14, xzr
    mul	x15, x15, x9
    add	x15, x3, x15
.LBB2_12:                               // %next.137
                                        // =>This Inner Loop Header: Depth=1
    str	d0, [x15, x14]
    add	x14, x14, #8
    cmp	x14, x8
    b.lo	.LBB2_12
    b	.LBB2_14
.LBB2_13:                               // %bb.next_step
                                        //   in Loop: Header=BB2_14 Depth=1
    cbz	x14, .LBB2_24
.LBB2_14:                               // %bb.step
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_17 Depth 2
                                        //       Child Loop BB2_21 Depth 3
                                        //         Child Loop BB2_23 Depth 4
    cbz	x1, .LBB2_32
// %bb.15:                              // %next.145.preheader
                                        //   in Loop: Header=BB2_14 Depth=1
    mov	x14, xzr
    mov	x15, x1
    b	.LBB2_17
.LBB2_16:                               // %bb.advance
                                        //   in Loop: Header=BB2_17 Depth=2
    ldr	x15, [x15]
    cbz	x15, .LBB2_13
.LBB2_17:                               // %next.145
                                        //   Parent Loop BB2_14 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB2_21 Depth 3
                                        //         Child Loop BB2_23 Depth 4
    ldr	x16, [x15, #40]
    cbz	x16, .LBB2_16
// %bb.18:                              // %next.149
                                        //   in Loop: Header=BB2_17 Depth=2
    ldr	x16, [x15, #16]
    cbz	x16, .LBB2_16
// %bb.19:                              // %next.169.preheader
                                        //   in Loop: Header=BB2_17 Depth=2
    ldr	x18, [x15, #8]
    mov	w0, #24                         // =0x18
    madd	x17, x18, x9, x3
    orr	x18, x0, x18, lsl #5
    madd	x18, x2, x18, x3
    add	x0, x17, x8
    b	.LBB2_21
.LBB2_20:                               // %bb.visit_edge.loopexit
                                        //   in Loop: Header=BB2_21 Depth=3
    ldr	x16, [x16]
    cbz	x16, .LBB2_16
.LBB2_21:                               // %next.169
                                        //   Parent Loop BB2_14 Depth=1
                                        //     Parent Loop BB2_17 Depth=2
                                        // =>    This Loop Header: Depth=3
                                        //         Child Loop BB2_23 Depth 4
    ldr	x5, [x16, #8]
    mov	w6, #1                          // =0x1
    ldr	x4, [x5, #40]
    str	x6, [x5, #40]
    cmp	x4, #1
    cset	w4, ne
    orr	x14, x14, x4
    cbz	x8, .LBB2_20
// %bb.22:                              // %next.193.preheader
                                        //   in Loop: Header=BB2_21 Depth=3
    ldr	x5, [x5, #8]
    mov	x4, xzr
    mul	x5, x5, x9
    add	x5, x3, x5
.LBB2_23:                               // %next.193
                                        //   Parent Loop BB2_14 Depth=1
                                        //     Parent Loop BB2_17 Depth=2
                                        //       Parent Loop BB2_21 Depth=3
                                        // =>      This Inner Loop Header: Depth=4
    ldr	x6, [x0, x4]
    ldr	x7, [x17, x4]
    ldr	x19, [x18, x4]
    ldr	x20, [x5, x4]
    ldr	q4, [x10, :lo12:.LCPI2_0]
    bic	x6, x7, x6
    orr	x7, x19, x20
    orr	x6, x6, x7
    dup	v0.2d, x6
    lsr	x7, x6, #8
    cmp	x20, x6
    cset	w6, ne
    orr	x14, x14, x6
    ushl	v1.2d, v0.2d, v4.2d
    ldr	q4, [x11, :lo12:.LCPI2_3]
    ushl	v2.2d, v0.2d, v4.2d
    ldr	q4, [x12, :lo12:.LCPI2_2]
    ushl	v3.2d, v0.2d, v4.2d
    ldr	q4, [x13, :lo12:.LCPI2_4]
    mov	v0.d[1], x7
    tbl	v0.16b, { v0.16b, v1.16b, v2.16b, v3.16b }, v4.16b
    str	d0, [x5, x4]
    add	x4, x4, #8
    cmp	x4, x8
    b.lo	.LBB2_23
    b	.LBB2_20
.LBB2_24:                               // %next.237.preheader
    mov	w10, #16                        // =0x10
    b	.LBB2_26
.LBB2_25:                               // %bb.check_next
                                        //   in Loop: Header=BB2_26 Depth=1
    ldr	x1, [x1]
    cbz	x1, .LBB2_32
.LBB2_26:                               // %next.237
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB2_30 Depth 2
    ldr	x11, [x1, #40]
    cbz	x11, .LBB2_25
// %bb.27:                              // %next.241
                                        //   in Loop: Header=BB2_26 Depth=1
    ldr	x0, [x1, #48]
    cbnz	x0, .LBB2_39
// %bb.28:                              // %next.245
                                        //   in Loop: Header=BB2_26 Depth=1
    cbz	x8, .LBB2_25
// %bb.29:                              // %next.264.preheader
                                        //   in Loop: Header=BB2_26 Depth=1
    ldr	x11, [x1, #8]
    madd	x13, x11, x9, x3
    orr	x11, x10, x11, lsl #5
    madd	x14, x2, x11, x3
    mov	x11, xzr
.LBB2_30:                               // %next.264
                                        //   Parent Loop BB2_26 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x12, [x13, x11]
    ldr	x15, [x14, x11]
    ands	x12, x15, x12
    b.ne	.LBB2_33
// %bb.31:                              // %next.275
                                        //   in Loop: Header=BB2_30 Depth=2
    add	x11, x11, #8
    cmp	x11, x8
    b.lo	.LBB2_30
    b	.LBB2_25
.LBB2_32:
    mov	w0, #1                          // =0x1
    b	.LBB2_39
.LBB2_33:                               // %bb.find_requirement
    ldr	x8, [x1, #32]
    cbnz	x8, .LBB2_36
.LBB2_34:
    mov	x0, xzr
    b	.LBB2_39
.LBB2_35:                               // %bb.next_requirement
                                        //   in Loop: Header=BB2_36 Depth=1
    ldr	x8, [x8]
    cbz	x8, .LBB2_34
.LBB2_36:                               // %next.286
                                        // =>This Inner Loop Header: Depth=1
    ldr	x9, [x8, #8]
    lsr	x10, x9, #3
    and	x10, x10, #0x1ffffffffffffff8
    cmp	x10, x11
    b.ne	.LBB2_35
// %bb.37:                              // %next.297
                                        //   in Loop: Header=BB2_36 Depth=1
    lsr	x9, x12, x9
    tbz	w9, #0, .LBB2_35
// %bb.38:                              // %bb.register_name
    ldr	x0, [x8, #16]
.LBB2_39:                               // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x22, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_graph_validate, .Lfunc_end2-asmx_graph_validate
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
