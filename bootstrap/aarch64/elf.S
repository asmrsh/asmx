    .file	"<stdin>"
    .text
    .globl	asmx_elf_word                   // -- Begin function asmx_elf_word
    .p2align	2
    .type	asmx_elf_word,@function
asmx_elf_word:                          // @asmx_elf_word
// %bb.0:                               // %entry
    sub	x8, x2, #1
    cmp	x3, #0
    add	x10, x1, x0
    csel	x11, x8, xzr, eq
    cmp	x2, #2
    ldrb	w0, [x10, x11]
    b.lo	.LBB0_3
// %bb.1:                               // %next.27.preheader
    cmp	x3, #0
    mov	x9, #-1                         // =0xffffffffffffffff
    cneg	x9, x9, ne
    add	x11, x11, x9
    add	x10, x11, x10
.LBB0_2:                                // %next.27
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10]
    subs	x8, x8, #1
    add	x10, x10, x9
    orr	x0, x11, x0, lsl #8
    b.ne	.LBB0_2
.LBB0_3:                                // %bb.result
    ret
.Lfunc_end0:
    .size	asmx_elf_word, .Lfunc_end0-asmx_elf_word
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_elf_header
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
    .globl	asmx_elf_header
    .p2align	2
    .type	asmx_elf_header,@function
asmx_elf_header:                        // @asmx_elf_header
// %bb.0:                               // %entry
    cmp	x1, #52
    b.lo	.LBB1_16
// %bb.1:                               // %next.42
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    mov	w9, #17791                      // =0x457f
    movk	w9, #17996, lsl #16
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB1_16
// %bb.2:                               // %next.48
    ldrb	w8, [x0, #5]
    sub	w9, w8, #3
    and	w9, w9, #0xff
    cmp	w9, #254
    b.lo	.LBB1_16
// %bb.3:                               // %next.58
    ldrb	w9, [x0, #6]
    cmp	w9, #1
    b.ne	.LBB1_16
// %bb.4:                               // %next.66
    cmp	w8, #2
    mov	x9, #-1                         // =0xffffffffffffffff
    cinc	x10, x0, ne
    cneg	x12, x9, eq
    cset	w14, ne
    ldrb	w9, [x10, #16]!
    ldrb	w10, [x10, x12]
    orr	x9, x10, x9, lsl #8
    cmp	x9, #1
    b.ne	.LBB1_16
// %bb.5:                               // %next.77
    add	x11, x0, x14
    ldrb	w10, [x0, #4]
    ldrb	w9, [x11, #18]!
    ldrb	w11, [x11, x12]
    cmp	w10, #2
    b.eq	.LBB1_9
// %bb.6:                               // %next.77
    cmp	w10, #1
    b.ne	.LBB1_16
// %bb.7:                               // %next.92
    add	x13, x0, x14
    ldrb	w15, [x13, #46]!
    ldrb	w13, [x13, x12]
    orr	x13, x13, x15, lsl #8
    cmp	x13, #40
    b.ne	.LBB1_16
// %bb.8:                               // %next.117
    cmp	w8, #2
    mov	w13, #3                         // =0x3
    mov	w18, #48                        // =0x30
    csel	x13, x13, xzr, ne
    add	x13, x0, x13
    ldrb	w15, [x13, #32]!
    add	x16, x13, x12
    ldrb	w17, [x16]
    add	x16, x16, x12
    lsl	x17, x17, #8
    orr	x15, x17, x15, lsl #16
    ldrb	w17, [x16]
    ldrb	w16, [x16, x12]
    orr	x15, x15, x17
    orr	x3, x16, x15, lsl #8
    add	x15, x13, #4
    mov	w13, #40                        // =0x28
    mov	w16, #50                        // =0x32
    b	.LBB1_12
.LBB1_9:                                // %bb.elf64
    cmp	x1, #64
    b.lo	.LBB1_16
// %bb.10:                              // %next.135
    add	x13, x0, x14
    ldrb	w15, [x13, #58]!
    ldrb	w13, [x13, x12]
    orr	x13, x13, x15, lsl #8
    cmp	x13, #64
    b.ne	.LBB1_16
// %bb.11:                              // %next.160
    cmp	w8, #2
    mov	w13, #7                         // =0x7
    csel	x13, x13, xzr, ne
    add	x13, x0, x13
    ldrb	w15, [x13, #40]!
    add	x13, x13, x12
    ldrb	w16, [x13]
    add	x13, x13, x12
    lsl	w16, w16, #8
    orr	w15, w16, w15, lsl #16
    ldrb	w16, [x13]
    add	x13, x13, x12
    orr	w15, w15, w16
    add	x16, x13, x12
    ldrb	w13, [x13]
    lsl	x15, x15, #16
    add	x17, x16, x12
    ldrb	w18, [x17]
    orr	x13, x15, x13, lsl #8
    ldrb	w15, [x16]
    lsl	x16, x18, #8
    mov	w18, #60                        // =0x3c
    orr	x13, x13, x15
    add	x15, x17, x12
    mov	w17, #3                         // =0x3
    orr	x13, x16, x13, lsl #16
    ldrb	w16, [x15]
    ldrb	w15, [x15, x12]
    csel	x17, x17, xzr, ne
    orr	x13, x13, x16
    add	x16, x0, x17
    orr	x3, x15, x13, lsl #8
    add	x15, x16, #48
    mov	w13, #64                        // =0x40
    mov	w16, #62                        // =0x3e
.LBB1_12:                               // %bb.validate
    add	x16, x0, x16
    mov	x4, xzr
    add	x17, x16, x14
    ldrb	w16, [x17]
    ldrb	w17, [x17, x12]
    orr	x5, x17, x16, lsl #8
    cbz	x5, .LBB1_19
// %bb.13:                              // %bb.validate
    add	x18, x0, x18
    add	x18, x18, x14
    ldrb	w14, [x18]
    ldrb	w18, [x18, x12]
    orr	x6, x18, x14, lsl #8
    cmp	x5, x6
    b.hs	.LBB1_19
// %bb.14:                              // %bb.validate
    subs	x1, x1, x3
    mov	x0, x4
    b.lo	.LBB1_17
// %bb.15:                              // %next.186
    umull	x0, w13, w6
    cmp	x0, x1
    b.ls	.LBB1_18
.LBB1_16:
    mov	x0, xzr
.LBB1_17:                               // %common.ret
    ret
.LBB1_18:                               // %next.197
    add	x0, x15, x12
    movi	v0.2d, #0000000000000000
    dup	v1.2d, x3
    adrp	x1, .LCPI1_0
    adrp	x3, .LCPI1_1
    add	x4, x0, x12
    ldr	q2, [x1, :lo12:.LCPI1_0]
    ldr	q3, [x3, :lo12:.LCPI1_1]
    adrp	x1, .LCPI1_2
    adrp	x3, .LCPI1_3
    ldrb	w12, [x4, x12]
    ldr	q4, [x1, :lo12:.LCPI1_2]
    ldr	q5, [x3, :lo12:.LCPI1_3]
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v3.2d, v1.2d, v3.2d
    mov	v0.b[0], w12
    ushl	v4.2d, v1.2d, v4.2d
    ldrb	w12, [x4]
    ushl	v1.2d, v1.2d, v5.2d
    movi	v5.2d, #0000000000000000
    movi	v7.2d, #0000000000000000
    uzp1	v2.4s, v3.4s, v2.4s
    movi	v3.2d, #0000000000000000
    movi	v6.2d, #0000000000000000
    uzp1	v1.4s, v1.4s, v4.4s
    mov	v0.b[1], w12
    movi	v4.2d, #0000000000000000
    ldrb	w12, [x0]
    mov	v5.b[0], w11
    mov	v7.b[0], w17
    mov	v3.b[0], w8
    ldrb	w8, [x15]
    mov	v6.b[0], w10
    mov	w0, #1                          // =0x1
    uzp1	v1.8h, v2.8h, v1.8h
    mov	v0.b[2], w12
    movi	v2.2d, #0000000000000000
    mov	v4.b[0], w18
    mov	v5.b[1], w9
    mov	v7.b[1], w16
    stp	d6, d3, [x2]
    str	x0, [x2, #16]
    xtn	v1.8b, v1.8h
    mov	v0.b[3], w8
    mov	v2.b[0], w13
    mov	v4.b[1], w14
    stp	d5, d1, [x2, #24]
    stp	d0, d2, [x2, #40]
    stp	d4, d7, [x2, #56]
    ret
.LBB1_19:
    mov	x0, x4
    ret
.Lfunc_end1:
    .size	asmx_elf_header, .Lfunc_end1-asmx_elf_header
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_elf_section
.LCPI2_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI2_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_elf_section
    .p2align	2
    .type	asmx_elf_section,@function
asmx_elf_section:                       // @asmx_elf_section
// %bb.0:                               // %entry
    sub	sp, sp, #144
    ldr	x8, [x2, #56]
    stp	x29, x30, [sp, #48]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #64]             // 16-byte Folded Spill
    cmp	x3, x8
    stp	x26, x25, [sp, #80]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #96]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #112]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #128]            // 16-byte Folded Spill
    b.hs	.LBB2_17
// %bb.1:                               // %next.238
    ldr	x8, [x2, #48]
    ldr	x14, [x2, #32]
    mov	w9, #4                          // =0x4
    mov	w11, #8                         // =0x8
    mov	w13, #3                         // =0x3
    str	x1, [sp, #8]                    // 8-byte Spill
    mul	x10, x8, x3
    ldp	x12, x8, [x2]
    cmp	x12, #2
    str	x12, [sp, #40]                  // 8-byte Spill
    mov	w12, #1                         // =0x1
    csel	x15, x11, x9, eq
    cmp	x8, #2
    add	x8, x0, x14
    cneg	x12, x12, ne
    csel	x9, xzr, x13, eq
    add	x18, x10, x8
    add	x13, x12, x14
    add	x3, x9, x18
    sub	x11, x15, #1
    add	x8, x13, x0
    add	x13, x3, x12
    ldrb	w5, [x3]
    add	x17, x13, x12
    ldrb	w13, [x13]
    mov	x2, x3
    csel	x16, xzr, x11, eq
    ldrb	w6, [x2, #4]!
    stp	w13, w5, [sp, #24]              // 8-byte Folded Spill
    ldrb	w13, [x17]
    add	x1, x2, x12
    add	x8, x16, x8
    add	x9, x18, x16
    ldrb	w23, [x17, x12]
    str	w13, [sp, #20]                  // 4-byte Spill
    add	x13, x1, x12
    ldrb	w17, [x1]
    ldrb	w7, [x13]
    ldrb	w5, [x13, x12]
    ldrb	w9, [x9, #8]
    add	x8, x8, x10
    sub	x13, x15, #1
    str	x17, [sp, #32]                  // 8-byte Spill
    add	x8, x8, #8
.LBB2_2:                                // %next.27.i96
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w22, [x8]
    mov	x19, x9
    subs	x13, x13, #1
    add	x8, x8, x12
    mov	x9, x22
    bfi	x9, x19, #8, #56
    b.ne	.LBB2_2
// %bb.3:                               // %asmx_elf_word.exit108
    add	x8, x16, x15
    lsl	x26, x19, #8
    sub	x20, x15, #1
    add	x9, x8, x12
    add	x8, x15, #8
    add	x9, x9, x14
    add	x13, x8, x18
    add	x9, x9, x0
    ldrb	w13, [x13, x16]
    add	x9, x9, x10
    add	x9, x9, #8
.LBB2_4:                                // %next.27.i118
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w21, [x9]
    mov	x1, x13
    subs	x20, x20, #1
    add	x9, x9, x12
    mov	x13, x21
    bfi	x13, x1, #8, #56
    b.ne	.LBB2_4
// %bb.5:                               // %asmx_elf_word.exit130
    add	x9, x16, x12
    add	x8, x8, x15
    lsl	x24, x1, #8
    add	x9, x9, x14
    add	x13, x8, x18
    sub	x20, x15, #1
    add	x9, x9, x0
    add	x9, x9, x10
    add	x17, x9, x15, lsl #1
    ldrb	w9, [x13, x16]
    add	x13, x17, #8
.LBB2_6:                                // %next.27.i140
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w30, [x13]
    mov	x28, x9
    subs	x20, x20, #1
    add	x13, x13, x12
    mov	x9, x30
    bfi	x9, x28, #8, #56
    b.ne	.LBB2_6
// %bb.7:                               // %asmx_elf_word.exit152
    add	x13, x16, x12
    add	x20, x15, x18
    add	x17, x15, x15, lsl #1
    add	x13, x13, x14
    add	x8, x20, x8
    lsl	x25, x28, #8
    add	x13, x13, x0
    ldrb	w29, [x8, x16]
    add	x13, x13, x10
    add	x8, x13, x17
    sub	x17, x15, #1
    add	x27, x8, #8
.LBB2_8:                                // %next.27.i162
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w13, [x27]
    mov	x8, x29
    subs	x17, x17, #1
    add	x27, x27, x12
    mov	x29, x13
    bfi	x29, x8, #8, #56
    b.ne	.LBB2_8
// %bb.9:                               // %asmx_elf_word.exit174
    fmov	s4, w22
    dup	v6.2d, x26
    adrp	x17, .LCPI2_0
    adrp	x22, .LCPI2_1
    ldr	q1, [x17, :lo12:.LCPI2_0]
    fmov	s5, w21
    ldr	q0, [x22, :lo12:.LCPI2_1]
    fmov	s17, w13
    movi	v3.2d, #0000000000000000
    mov	v4.b[1], w19
    ushl	v19.2d, v6.2d, v1.2d
    lsr	x17, x26, #16
    ushl	v7.2d, v6.2d, v0.2d
    fmov	s6, w30
    mov	v5.b[1], w1
    lsl	x27, x8, #8
    mov	v17.b[1], w8
    dup	v16.2d, x24
    lsr	x1, x26, #24
    mov	v3.b[0], w23
    lsr	x8, x25, #16
    mov	v4.b[2], w17
    lsr	x17, x24, #16
    mov	v6.b[1], w28
    dup	v20.2d, x25
    dup	v21.2d, x27
    xtn	v19.2s, v19.2d
    mov	v5.b[2], w17
    lsr	x17, x27, #16
    lsr	x13, x24, #24
    ushl	v18.2d, v16.2d, v1.2d
    movi	v2.2d, #0000000000000000
    ushl	v24.2d, v16.2d, v0.2d
    mov	v4.b[3], w1
    ldr	w1, [sp, #20]                   // 4-byte Reload
    mov	v6.b[2], w8
    mov	v17.b[2], w17
    ushl	v22.2d, v20.2d, v1.2d
    mov	x26, x5
    ushl	v23.2d, v21.2d, v1.2d
    mov	v3.b[1], w1
    lsr	x1, x27, #24
    mov	v5.b[3], w13
    lsr	x13, x25, #24
    xtn	v18.2s, v18.2d
    mov	w8, v19.s[1]
    mov	v4.b[4], v19.b[0]
    ldr	x5, [sp, #32]                   // 8-byte Reload
    xtn	v22.2s, v22.2d
    mov	v6.b[3], w13
    ldr	w13, [sp, #24]                  // 4-byte Reload
    xtn	v16.2s, v23.2d
    mov	v17.b[3], w1
    add	x23, x14, x0
    mov	v2.b[0], w26
    mov	w17, v18.s[1]
    sub	x25, x15, #1
    mov	v5.b[4], v18.b[0]
    mov	v3.b[2], w13
    mov	v4.b[5], w8
    mov	w8, v22.s[1]
    mov	v6.b[4], v22.b[0]
    ushl	v20.2d, v20.2d, v0.2d
    mov	w13, v16.s[1]
    mov	v17.b[4], v16.b[0]
    ushl	v21.2d, v21.2d, v0.2d
    mov	v2.b[1], w7
    xtn	v7.2s, v7.2d
    xtn	v23.2s, v24.2d
    mov	v5.b[5], w17
    xtn	v20.2s, v20.2d
    mov	v6.b[5], w8
    ldr	w8, [sp, #28]                   // 4-byte Reload
    xtn	v21.2s, v21.2d
    mov	v17.b[5], w13
    mov	v2.b[2], w5
    mov	w17, v7.s[1]
    mov	v4.b[6], v7.b[0]
    mov	w1, v23.s[1]
    mov	v5.b[6], v23.b[0]
    mov	v3.b[3], w8
    mov	w8, v20.s[1]
    mov	v6.b[6], v20.b[0]
    mov	w13, v21.s[1]
    mov	v17.b[6], v21.b[0]
    mov	v2.b[3], w6
    mov	v4.b[7], w17
    mov	w17, #40                        // =0x28
    mov	v5.b[7], w1
    mov	v6.b[7], w8
    lsl	x8, x7, #8
    mov	v17.b[7], w13
    ldr	x13, [sp, #40]                  // 8-byte Reload
    stp	d3, d2, [x4]
    orr	x8, x8, x6, lsl #24
    cmp	x13, #2
    mov	w13, #24                        // =0x18
    stp	d4, d5, [x4, #16]
    csel	x21, x17, x13, eq
    orr	x17, x8, x5, lsl #16
    stp	d6, d17, [x4, #32]
    add	x1, x2, x21
    add	x13, x3, x21
    ldrb	w2, [x1]
    add	x1, x1, x12
    add	x8, x13, x12
    ldrb	w6, [x1]
    add	x7, x1, x12
    add	x1, x16, x21
    add	x22, x21, #8
    add	x19, x1, x12
    ldrb	w3, [x13]
    add	x13, x8, x12
    add	x24, x22, x18
    add	x19, x19, x23
    ldrb	w5, [x8]
    ldrb	w8, [x13]
    ldrb	w13, [x13, x12]
    ldrb	w1, [x7]
    ldrb	w18, [x7, x12]
    ldrb	w23, [x24, x16]
    add	x7, x19, x10
    add	x24, x7, #8
.LBB2_10:                               // %next.27.i226
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w19, [x24]
    mov	x7, x23
    subs	x25, x25, #1
    add	x24, x24, x12
    mov	x23, x19
    bfi	x23, x7, #8, #56
    b.ne	.LBB2_10
// %bb.11:                              // %asmx_elf_word.exit238
    add	x21, x16, x21
    add	x14, x14, x0
    add	x0, x20, x22
    add	x15, x21, x15
    ldrb	w0, [x0, x16]
    add	x15, x15, x12
    add	x15, x15, x14
    lsl	x14, x7, #8
    add	x10, x15, x10
    add	x16, x10, #8
.LBB2_12:                               // %next.27.i248
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w15, [x16]
    mov	x10, x0
    subs	x11, x11, #1
    add	x16, x16, x12
    mov	x0, x15
    bfi	x0, x10, #8, #56
    b.ne	.LBB2_12
// %bb.13:                              // %asmx_elf_word.exit260
    fmov	s2, w19
    fmov	s3, w15
    lsl	x11, x10, #8
    dup	v4.2d, x14
    movi	v7.2d, #0000000000000000
    movi	v16.2d, #0000000000000000
    lsr	x12, x11, #16
    dup	v5.2d, x11
    lsr	x11, x11, #24
    mov	v2.b[1], w7
    mov	v3.b[1], w10
    lsr	x10, x14, #16
    ushl	v6.2d, v4.2d, v1.2d
    ushl	v4.2d, v4.2d, v0.2d
    ushl	v1.2d, v5.2d, v1.2d
    mov	v7.b[0], w13
    mov	v16.b[0], w18
    ushl	v0.2d, v5.2d, v0.2d
    mov	v2.b[2], w10
    mov	v3.b[2], w12
    lsr	x10, x14, #24
    xtn	v6.2s, v6.2d
    xtn	v1.2s, v1.2d
    xtn	v4.2s, v4.2d
    mov	v7.b[1], w8
    mov	v16.b[1], w1
    xtn	v0.2s, v0.2d
    mov	v2.b[3], w10
    mov	v3.b[3], w11
    mov	w10, v6.s[1]
    mov	w11, v1.s[1]
    mov	w8, v4.s[1]
    mov	v7.b[2], w5
    mov	v16.b[2], w6
    mov	v2.b[4], v6.b[0]
    mov	v3.b[4], v1.b[0]
    mov	v7.b[3], w3
    mov	v16.b[3], w2
    mov	v2.b[5], w10
    mov	v3.b[5], w11
    mov	w10, v0.s[1]
    stp	d7, d16, [x4, #48]
    mov	v2.b[6], v4.b[0]
    mov	v3.b[6], v0.b[0]
    mov	v2.b[7], w8
    mov	v3.b[7], w10
    orr	x8, x17, x26
    cmp	x8, #8
    stp	d2, d3, [x4, #64]
    b.eq	.LBB2_16
// %bb.14:                              // %next.393
    ldr	x8, [sp, #8]                    // 8-byte Reload
    subs	x8, x8, x9
    b.lo	.LBB2_17
// %bb.15:                              // %next.393
    cmp	x29, x8
    b.hi	.LBB2_17
.LBB2_16:
    mov	w0, #1                          // =0x1
    b	.LBB2_18
.LBB2_17:                               // %bb.invalid
    mov	x0, xzr
.LBB2_18:                               // %common.ret
    ldp	x20, x19, [sp, #128]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #112]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #96]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #80]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #64]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #48]             // 16-byte Folded Reload
    add	sp, sp, #144
    ret
.Lfunc_end2:
    .size	asmx_elf_section, .Lfunc_end2-asmx_elf_section
                                        // -- End function
    .globl	asmx_elf_string                 // -- Begin function asmx_elf_string
    .p2align	2
    .type	asmx_elf_string,@function
asmx_elf_string:                        // @asmx_elf_string
// %bb.0:                               // %entry
    subs	x8, x1, x2
    b.ls	.LBB3_4
// %bb.1:                               // %next.417.preheader
    add	x9, x2, x0
.LBB3_2:                                // %next.417
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w10, [x9], #1
    cbz	w10, .LBB3_5
// %bb.3:                               // %bb.scan
                                        //   in Loop: Header=BB3_2 Depth=1
    subs	x8, x8, #1
    b.ne	.LBB3_2
.LBB3_4:
    mov	x0, xzr
    ret
.LBB3_5:                                // %bb.valid
    add	x0, x2, x0
    ret
.Lfunc_end3:
    .size	asmx_elf_string, .Lfunc_end3-asmx_elf_string
                                        // -- End function
    .globl	asmx_validate_native_elf        // -- Begin function asmx_validate_native_elf
    .p2align	2
    .type	asmx_validate_native_elf,@function
asmx_validate_native_elf:               // @asmx_validate_native_elf
// %bb.0:                               // %entry
    str	x30, [sp, #-64]!                // 8-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    sub	x24, x2, #1
    cmp	x24, #15
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    b.hi	.LBB4_9
// %bb.1:                               // %next.441
    mov	x23, x2
    mov	x2, x3
    mov	x19, x3
    mov	x20, x4
    mov	x22, x0
    mov	x21, x1
    bl	asmx_elf_header
    cbz	x0, .LBB4_10
// %bb.2:                               // %next.450
    adrp	x8, :got:native_elf_machine
    movi	d0, #0x0000000000ffff
    ldr	x8, [x8, :got_lo12:native_elf_machine]
    ldr	h1, [x8, x24, lsl #1]
    ldr	x8, [x19, #24]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x8, x9
    b.ne	.LBB4_9
// %bb.3:                               // %next.463
    adrp	x9, :got:native_elf_layout
    lsl	x8, x24, #2
    ldr	x9, [x9, :got_lo12:native_elf_layout]
    ldr	x11, [x19]
    ldrb	w10, [x8, x9]
    cmp	x11, x10
    b.ne	.LBB4_9
// %bb.4:                               // %next.478
    add	x8, x9, x8
    ldr	x10, [x19, #8]
    ldrb	w9, [x8, #1]
    cmp	x10, x9
    b.ne	.LBB4_9
// %bb.5:                               // %next.487
    ldrb	w10, [x8, #2]
    ldr	x9, [x19, #40]
    ldrb	w8, [x8, #3]
    and	x10, x9, x10
    cmp	x10, x8
    b.ne	.LBB4_9
// %bb.6:                               // %next.501
    and	x8, x9, #0xf000
    and	x9, x23, #0x1e
    cmp	x8, #1, lsl #12                 // =4096
    ccmp	x9, #14, #0, ne
    b.eq	.LBB4_9
// %bb.7:                               // %bb.section_names
    ldr	x3, [x19, #64]
    mov	x0, x22
    mov	x1, x21
    mov	x2, x19
    mov	x4, x20
    bl	asmx_elf_section
    cbz	x0, .LBB4_10
// %bb.8:                               // %next.530
    ldr	x8, [x20, #8]
    cmp	x8, #3
    cset	w0, eq
    b	.LBB4_10
.LBB4_9:
    mov	x0, xzr
.LBB4_10:                               // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end4:
    .size	asmx_validate_native_elf, .Lfunc_end4-asmx_validate_native_elf
                                        // -- End function
    .type	native_elf_machine,@object      // @native_elf_machine
    .section	.rodata,"a",@progbits
    .globl	native_elf_machine
native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"
    .size	native_elf_machine, 32

    .type	native_elf_layout,@object       // @native_elf_layout
    .globl	native_elf_layout
native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"
    .size	native_elf_layout, 64

    .section	".note.GNU-stack","",@progbits
