    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function malloc
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	malloc
    .p2align	2
    .type	malloc,@function
malloc:                                 // @malloc
    .cfi_startproc
// %bb.0:                               // %entry
    cmn	x0, #17
    b.ls	.LBB0_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB0_2:                                // %next.7
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    add	x19, x0, #16
    mov	w0, #4                          // =0x4
    mov	x1, xzr
    mov	x2, x19
    mov	w3, #3                          // =0x3
    mov	w4, #34                         // =0x22
    mov	x5, #-1                         // =0xffffffffffffffff
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x20, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB0_4
// %bb.3:
    mov	x0, xzr
    b	.LBB0_5
.LBB0_4:                                // %next.21
    adrp	x8, .LCPI0_0
    dup	v0.2d, x19
    adrp	x9, .LCPI0_1
    adrp	x10, .LCPI0_2
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_3
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldr	q3, [x10, :lo12:.LCPI0_2]
    ldr	q4, [x8, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x20
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x0], #16
.LBB0_5:
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	malloc, .Lfunc_end0-malloc
    .cfi_endproc
                                        // -- End function
    .globl	free                            // -- Begin function free
    .p2align	2
    .type	free,@function
free:                                   // @free
    .cfi_startproc
// %bb.0:                               // %entry
    cbz	x0, .LBB1_2
// %bb.1:                               // %next.32
    mov	x1, x0
    mov	w0, #5                          // =0x5
    mov	x3, xzr
    ldr	x2, [x1, #-16]!
    mov	x4, xzr
    mov	x5, xzr
    mov	x6, xzr
    b	asmx_linux_call
.LBB1_2:                                // %bb.done
    ret
.Lfunc_end1:
    .size	free, .Lfunc_end1-free
    .cfi_endproc
                                        // -- End function
    .globl	asmx_size_product               // -- Begin function asmx_size_product
    .p2align	2
    .type	asmx_size_product,@function
asmx_size_product:                      // @asmx_size_product
// %bb.0:                               // %entry
    lsr	x9, x0, #32
    lsr	x8, x1, #32
    umull	x10, w8, w9
    cbnz	x10, .LBB2_3
// %bb.1:                               // %next.57
    mov	w10, w1
    mov	w11, w0
    umull	x9, w10, w9
    umull	x8, w8, w11
    orr	x12, x9, x8
    lsr	x12, x12, #32
    cbnz	x12, .LBB2_3
// %bb.2:                               // %next.77
    umull	x10, w10, w11
    add	x8, x9, x8
    mul	x11, x1, x0
    add	x8, x8, x10, lsr #32
    cmp	xzr, x8, lsr #32
    csel	x0, x11, xzr, eq
    ret
.LBB2_3:
    mov	x0, xzr
    ret
.Lfunc_end2:
    .size	asmx_size_product, .Lfunc_end2-asmx_size_product
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function calloc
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
    .text
    .globl	calloc
    .p2align	2
    .type	calloc,@function
calloc:                                 // @calloc
    .cfi_startproc
// %bb.0:                               // %entry
    lsr	x9, x0, #32
    lsr	x8, x1, #32
    umull	x10, w8, w9
    cbnz	x10, .LBB3_3
// %bb.1:                               // %next.57.i
    mov	w10, w1
    mov	w11, w0
    umull	x9, w10, w9
    umull	x8, w8, w11
    orr	x12, x9, x8
    lsr	x12, x12, #32
    cbnz	x12, .LBB3_3
// %bb.2:                               // %next.77.i
    umull	x10, w10, w11
    add	x8, x9, x8
    mul	x11, x1, x0
    add	x8, x8, x10, lsr #32
    cmp	xzr, x8, lsr #32
    csel	x8, x11, xzr, eq
    cbnz	x0, .LBB3_4
    b	.LBB3_6
.LBB3_3:
    mov	x8, xzr
    cbz	x0, .LBB3_6
.LBB3_4:                                // %asmx_size_product.exit
    cbz	x1, .LBB3_6
// %bb.5:                               // %asmx_size_product.exit
    cbz	x8, .LBB3_7
.LBB3_6:                                // %next.116
    cmn	x8, #17
    b.ls	.LBB3_8
.LBB3_7:
    mov	x0, xzr
    ret
.LBB3_8:                                // %next.7.i
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    add	x19, x8, #16
    mov	w0, #4                          // =0x4
    mov	x1, xzr
    mov	x2, x19
    mov	w3, #3                          // =0x3
    mov	w4, #34                         // =0x22
    mov	x5, #-1                         // =0xffffffffffffffff
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x20, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB3_10
// %bb.9:
    mov	x0, xzr
    b	.LBB3_11
.LBB3_10:                               // %next.21.i
    adrp	x8, .LCPI3_0
    dup	v0.2d, x19
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x20
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x0], #16
.LBB3_11:
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end3:
    .size	calloc, .Lfunc_end3-calloc
    .cfi_endproc
                                        // -- End function
    .globl	memcpy                          // -- Begin function memcpy
    .p2align	2
    .type	memcpy,@function
memcpy:                                 // @memcpy
// %bb.0:                               // %entry
    cbz	x2, .LBB4_3
// %bb.1:                               // %next.130.preheader
    mov	x8, x0
.LBB4_2:                                // %next.130
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x1], #1
    subs	x2, x2, #1
    strb	w9, [x8], #1
    b.ne	.LBB4_2
.LBB4_3:                                // %bb.done
    ret
.Lfunc_end4:
    .size	memcpy, .Lfunc_end4-memcpy
                                        // -- End function
    .globl	memset                          // -- Begin function memset
    .p2align	2
    .type	memset,@function
memset:                                 // @memset
// %bb.0:                               // %entry
    cbz	x2, .LBB5_3
// %bb.1:                               // %next.149.lr.ph
    fmov	s0, w1
    mov	x8, x0
.LBB5_2:                                // %next.149
                                        // =>This Inner Loop Header: Depth=1
    subs	x2, x2, #1
    st1	{ v0.b }[0], [x8], #1
    b.ne	.LBB5_2
.LBB5_3:                                // %bb.done
    ret
.Lfunc_end5:
    .size	memset, .Lfunc_end5-memset
                                        // -- End function
    .globl	strlen                          // -- Begin function strlen
    .p2align	2
    .type	strlen,@function
strlen:                                 // @strlen
// %bb.0:                               // %entry
    mov	x8, x0
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_1:                                // %bb.loop
                                        // =>This Inner Loop Header: Depth=1
    add	x9, x8, x0
    add	x0, x0, #1
    ldrb	w9, [x9, #1]
    cbnz	w9, .LBB6_1
// %bb.2:                               // %bb.done
    ret
.Lfunc_end6:
    .size	strlen, .Lfunc_end6-strlen
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function strdup
.LCPI7_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI7_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	strdup
    .p2align	2
    .type	strdup,@function
strdup:                                 // @strdup
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x23, [sp, #-48]!           // 16-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    mov	x21, xzr
    mov	x8, x0
.LBB7_1:                                // %bb.loop.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x8], #1
    sub	x21, x21, #1
    cbnz	w9, .LBB7_1
// %bb.2:                               // %strlen.exit
    neg	x20, x21
    cmn	x20, #17
    b.hi	.LBB7_4
// %bb.3:                               // %next.7.i
    mov	w8, #16                         // =0x10
    mov	x22, x0
    mov	w0, #4                          // =0x4
    sub	x19, x8, x21
    mov	x1, xzr
    mov	w3, #3                          // =0x3
    mov	x2, x19
    mov	w4, #34                         // =0x22
    mov	x5, #-1                         // =0xffffffffffffffff
    mov	x6, xzr
    bl	asmx_linux_call
    mov	x23, x0
    bl	asmx_linux_errno
    cbz	w0, .LBB7_6
.LBB7_4:
    mov	x0, xzr
.LBB7_5:                                // %bb.done
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB7_6:                                // %malloc.exit
    adrp	x8, .LCPI7_0
    dup	v0.2d, x19
    adrp	x9, .LCPI7_1
    adrp	x10, .LCPI7_2
    ldr	q1, [x8, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_3
    ldr	q2, [x9, :lo12:.LCPI7_1]
    ldr	q3, [x10, :lo12:.LCPI7_2]
    ldr	q4, [x8, :lo12:.LCPI7_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, x23
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x0], #16
    cbz	x0, .LBB7_5
// %bb.7:                               // %next.178
    cbz	x21, .LBB7_5
// %bb.8:                               // %next.130.i.preheader
    mov	x8, x0
.LBB7_9:                                // %next.130.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w9, [x22], #1
    subs	x20, x20, #1
    strb	w9, [x8], #1
    b.ne	.LBB7_9
    b	.LBB7_5
.Lfunc_end7:
    .size	strdup, .Lfunc_end7-strdup
    .cfi_endproc
                                        // -- End function
    .globl	strncmp                         // -- Begin function strncmp
    .p2align	2
    .type	strncmp,@function
strncmp:                                // @strncmp
// %bb.0:                               // %entry
    cbz	x2, .LBB8_6
// %bb.1:                               // %next.195.preheader
    sub	x9, x2, #1
.LBB8_2:                                // %next.195
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x0], #1
    ldrb	w8, [x1], #1
    subs	w8, w11, w8
    b.ne	.LBB8_5
// %bb.3:                               // %next.206
                                        //   in Loop: Header=BB8_2 Depth=1
    cbz	w11, .LBB8_5
// %bb.4:                               // %next.206
                                        //   in Loop: Header=BB8_2 Depth=1
    mov	x10, x9
    sub	x9, x9, #1
    cbnz	x10, .LBB8_2
.LBB8_5:                                // %common.ret
    mov	w0, w8
    ret
.LBB8_6:
    mov	w8, wzr
    mov	w0, w8
    ret
.Lfunc_end8:
    .size	strncmp, .Lfunc_end8-strncmp
                                        // -- End function
    .globl	strchr                          // -- Begin function strchr
    .p2align	2
    .type	strchr,@function
strchr:                                 // @strchr
// %bb.0:                               // %entry
    ldrb	w9, [x0]
    and	w8, w1, #0xff
    cmp	w9, w8
    b.eq	.LBB9_4
// %bb.1:                               // %next.224.preheader
    add	x10, x0, #1
.LBB9_2:                                // %next.224
                                        // =>This Inner Loop Header: Depth=1
    cbz	w9, .LBB9_5
// %bb.3:                               // %bb.loop
                                        //   in Loop: Header=BB9_2 Depth=1
    mov	x0, x10
    ldrb	w9, [x10], #1
    cmp	w9, w8
    b.ne	.LBB9_2
.LBB9_4:                                // %common.ret
    ret
.LBB9_5:
    mov	x0, xzr
    ret
.Lfunc_end9:
    .size	strchr, .Lfunc_end9-strchr
                                        // -- End function
    .globl	strcspn                         // -- Begin function strcspn
    .p2align	2
    .type	strcspn,@function
strcspn:                                // @strcspn
// %bb.0:                               // %entry
    ldrb	w9, [x0]
    cbz	w9, .LBB10_6
// %bb.1:                               // %next.238.lr.ph
    ldrb	w10, [x1], #1
    mov	x8, xzr
.LBB10_2:                               // %next.238
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB10_3 Depth 2
    cmp	w10, w9
    mov	x11, x1
    mov	w12, w10
    b.eq	.LBB10_7
.LBB10_3:                               // %next.224.i
                                        //   Parent Loop BB10_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cbz	w12, .LBB10_5
// %bb.4:                               // %bb.loop.i
                                        //   in Loop: Header=BB10_3 Depth=2
    ldrb	w12, [x11], #1
    cmp	w12, w9
    b.ne	.LBB10_3
    b	.LBB10_7
.LBB10_5:                               // %next.245
                                        //   in Loop: Header=BB10_2 Depth=1
    add	x8, x8, #1
    ldrb	w9, [x8, x0]
    cbnz	w9, .LBB10_2
    b	.LBB10_7
.LBB10_6:
    mov	x8, xzr
.LBB10_7:                               // %bb.done
    mov	x0, x8
    ret
.Lfunc_end10:
    .size	strcspn, .Lfunc_end10-strcspn
                                        // -- End function
    .globl	strstr                          // -- Begin function strstr
    .p2align	2
    .type	strstr,@function
strstr:                                 // @strstr
// %bb.0:                               // %entry
    mov	w8, #2                          // =0x2
    mov	x9, x1
.LBB11_1:                               // %bb.loop.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w10, [x9], #1
    sub	x8, x8, #1
    cbnz	w10, .LBB11_1
// %bb.2:                               // %strlen.exit
    cmp	x8, #1
    b.ne	.LBB11_4
.LBB11_3:                               // %common.ret
    ret
.LBB11_4:                               // %bb.loop.preheader
    ldrb	w9, [x0]
    cbz	w9, .LBB11_12
// %bb.5:                               // %next.195.i.preheader.preheader
    neg	x9, x8
    mov	x8, x0
.LBB11_6:                               // %next.195.i.preheader
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB11_7 Depth 2
    mov	x10, xzr
.LBB11_7:                               // %next.195.i
                                        //   Parent Loop BB11_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldrb	w11, [x8, x10]
    ldrb	w12, [x1, x10]
    cmp	w11, w12
    b.ne	.LBB11_10
// %bb.8:                               // %next.206.i
                                        //   in Loop: Header=BB11_7 Depth=2
    cbz	w11, .LBB11_11
// %bb.9:                               // %next.206.i
                                        //   in Loop: Header=BB11_7 Depth=2
    cmp	x9, x10
    add	x10, x10, #1
    b.ne	.LBB11_7
    b	.LBB11_11
.LBB11_10:                              // %next.269
                                        //   in Loop: Header=BB11_6 Depth=1
    ldrb	w10, [x8, #1]!
    mov	x0, xzr
    cbnz	w10, .LBB11_6
    b	.LBB11_3
.LBB11_11:                              // %bb.done.loopexit
    mov	x0, x8
    ret
.LBB11_12:
    mov	x0, xzr
    ret
.Lfunc_end11:
    .size	strstr, .Lfunc_end11-strstr
                                        // -- End function
    .globl	asmx_host_big_endian            // -- Begin function asmx_host_big_endian
    .p2align	2
    .type	asmx_host_big_endian,@function
asmx_host_big_endian:                   // @asmx_host_big_endian
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    bl	asmx_host_assets
    ldrb	w0, [x0, #36]
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    ret
.Lfunc_end12:
    .size	asmx_host_big_endian, .Lfunc_end12-asmx_host_big_endian
    .cfi_endproc
                                        // -- End function
    .globl	htonl                           // -- Begin function htonl
    .p2align	2
    .type	htonl,@function
htonl:                                  // @htonl
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	w19, w0
    bl	asmx_host_assets
    ldrb	w9, [x0, #36]
    rev	w8, w19
    cmp	w9, #0
    csel	w0, w8, w19, eq
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end13:
    .size	htonl, .Lfunc_end13-htonl
    .cfi_endproc
                                        // -- End function
    .section	".note.GNU-stack","",@progbits
