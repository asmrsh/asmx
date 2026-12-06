    .file	"<stdin>"
    .text
    .globl	asmx_clear_reservation          // -- Begin function asmx_clear_reservation
    .p2align	2
    .type	asmx_clear_reservation,@function
asmx_clear_reservation:                 // @asmx_clear_reservation
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #80]
    bl	free
    movi	v0.2d, #0000000000000000
    str	q0, [x19, #80]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_clear_reservation, .Lfunc_end0-asmx_clear_reservation
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_reservation_label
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
    .globl	asmx_reservation_label
    .p2align	2
    .type	asmx_reservation_label,@function
asmx_reservation_label:                 // @asmx_reservation_label
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #80]
    mov	x20, x1
    bl	free
    movi	v0.2d, #0000000000000000
    mov	x0, x20
    str	q0, [x19, #80]
    bl	strdup
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x0
    adrp	x10, .LCPI1_2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x8, :lo12:.LCPI1_3]
    ushl	v1.2d, v0.2d, v1.2d
    cmp	x0, #0
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    cset	w0, ne
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #80]
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_reservation_label, .Lfunc_end1-asmx_reservation_label
                                        // -- End function
    .globl	reserve_punct                   // -- Begin function reserve_punct
    .p2align	2
    .type	reserve_punct,@function
reserve_punct:                          // @reserve_punct
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
.Lfunc_end2:
    .size	reserve_punct, .Lfunc_end2-reserve_punct
                                        // -- End function
    .globl	reserve_width                   // -- Begin function reserve_width
    .p2align	2
    .type	reserve_width,@function
reserve_width:                          // @reserve_width
// %bb.0:                               // %entry
    ldrb	w9, [x0, #3]
    mov	w8, #3                          // =0x3
    cmp	w9, #100
    csel	x8, x8, xzr, eq
    cmp	w9, #119
    mov	w9, #2                          // =0x2
    csel	x0, x9, x8, eq
    ret
.Lfunc_end3:
    .size	reserve_width, .Lfunc_end3-reserve_width
                                        // -- End function
    .globl	reserve_order                   // -- Begin function reserve_order
    .p2align	2
    .type	reserve_order,@function
reserve_order:                          // @reserve_order
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov	x19, x0
    ldrb	w8, [x19, #4]!
    cbz	w8, .LBB4_3
// %bb.1:                               // %next.58
    adrp	x1, :got:reservation_acquire
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:reservation_acquire]
    bl	asmx_streq
    cbz	x0, .LBB4_4
// %bb.2:
    mov	w0, #1                          // =0x1
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB4_3:
    mov	x0, xzr
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB4_4:                                // %next.66
    adrp	x1, :got:reservation_release
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:reservation_release]
    bl	asmx_streq
    cbz	x0, .LBB4_6
// %bb.5:
    mov	w0, #2                          // =0x2
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.LBB4_6:                                // %next.74
    adrp	x1, :got:reservation_full
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:reservation_full]
    bl	asmx_streq
    mov	w8, #3                          // =0x3
    cmp	x0, #0
    csinv	x0, x8, xzr, ne
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end4:
    .size	reserve_order, .Lfunc_end4-reserve_order
    .cfi_endproc
                                        // -- End function
    .globl	reserve_address                 // -- Begin function reserve_address
    .p2align	2
    .type	reserve_address,@function
reserve_address:                        // @reserve_address
    .cfi_startproc
// %bb.0:                               // %entry
    sub	x8, x1, x2
    sub	x8, x8, #3
    cmp	x8, #1
    b.ls	.LBB5_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB5_2:                                // %next.100
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    lsl	x19, x1, #3
    add	x9, x0, x19
    ldur	x10, [x9, #-24]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	.LBB5_7
// %bb.3:                               // %next.111
    ldur	x9, [x9, #-8]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB5_7
// %bb.4:                               // %next.121
    cbz	x8, .LBB5_9
// %bb.5:                               // %next.123
    mov	x20, x0
    ldr	x0, [x0, x2, lsl #3]
    mov	x1, x3
    mov	x21, x3
    bl	asmx_literal
    cbz	x0, .LBB5_8
// %bb.6:                               // %next.135
    ldr	x8, [x21]
    mov	x0, x20
    cbz	x8, .LBB5_9
.LBB5_7:
    mov	x0, xzr
.LBB5_8:
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.LBB5_9:                                // %bb.known
    add	x8, x0, x19
    ldur	x0, [x8, #-16]
    bl	asmx_rv_register
    b	.LBB5_8
.Lfunc_end5:
    .size	reserve_address, .Lfunc_end5-reserve_address
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function reserve_load
.LCPI6_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI6_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI6_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	reserve_load
    .p2align	2
    .type	reserve_load,@function
reserve_load:                           // @reserve_load
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #112
    str	x30, [sp, #16]                  // 8-byte Spill
    stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 112
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -96
    ldr	x8, [x4, #80]
    subs	x22, x3, #6
    ccmp	x8, #0, #4, hs
    b.eq	.LBB6_22
// %bb.1:                               // %next.166
    ldr	x20, [x2]
    mov	w8, #3                          // =0x3
    mov	w9, #2                          // =0x2
    ldrb	w24, [x20, #3]
    cmp	w24, #100
    csel	x8, x8, xzr, eq
    cmp	w24, #119
    csel	x19, x9, x8, eq
    cbz	x19, .LBB6_22
// %bb.2:                               // %next.173
    cmp	x5, #11
    b.ne	.LBB6_4
// %bb.3:                               // %next.173
    cmp	w24, #100
    b.eq	.LBB6_22
.LBB6_4:                                // %next.182
    ldrb	w8, [x20, #4]!
    cbz	w8, .LBB6_8
// %bb.5:                               // %next.58.i
    mov	x28, x1
    adrp	x1, :got:reservation_acquire
    mov	x26, x0
    ldr	x1, [x1, :got_lo12:reservation_acquire]
    mov	x0, x20
    mov	x21, x3
    mov	x25, x2
    mov	x23, x4
    mov	x27, x5
    bl	asmx_streq
    cbz	x0, .LBB6_21
// %bb.6:
    mov	w20, #1                         // =0x1
.LBB6_7:                                // %next.194
    mov	x1, x28
    mov	x5, x27
    mov	x0, x26
    mov	x4, x23
    mov	x2, x25
    mov	x3, x21
    b	.LBB6_9
.LBB6_8:
    mov	x20, xzr
.LBB6_9:                                // %next.194
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_22
// %bb.10:                              // %next.201
    cmp	x22, #1
    b.hi	.LBB6_22
// %bb.11:                              // %next.100.i
    lsl	x23, x3, #3
    add	x8, x2, x23
    ldur	x9, [x8, #-24]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB6_22
// %bb.12:                              // %next.111.i
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB6_22
// %bb.13:                              // %next.121.i
    mov	x27, x4
    mov	x21, x0
    mov	x25, x5
    cbz	x22, .LBB6_16
// %bb.14:                              // %next.123.i
    ldr	x0, [x2, #24]
    mov	x22, x2
    mov	x26, x1
    bl	asmx_literal
    cbz	x0, .LBB6_22
// %bb.15:                              // %next.135.i
    ldr	x8, [x26]
    mov	x1, x26
    mov	x2, x22
    cbnz	x8, .LBB6_22
.LBB6_16:                               // %reserve_address.exit
    add	x8, x2, x23
    mov	x26, x1
    mov	x28, x2
    ldur	x0, [x8, #-16]
    bl	asmx_rv_register
    cbz	x0, .LBB6_22
// %bb.17:                              // %next.211
    mov	x22, x0
    ldr	x0, [x28, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB6_22
// %bb.18:                              // %next.218
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB6_22
// %bb.19:                              // %next.224
    mov	x1, x22
    mov	x23, x0
    bl	asmx_streq
    cbnz	x0, .LBB6_22
// %bb.20:                              // %next.231
    adrp	x8, .LCPI6_0
    adrp	x9, .LCPI6_1
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_2
    ldr	q2, [x9, :lo12:.LCPI6_1]
    adrp	x9, .LCPI6_3
    dup	v3.2d, x23
    ldr	q4, [x8, :lo12:.LCPI6_2]
    ldr	q5, [x9, :lo12:.LCPI6_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	w8, #1                          // =0x1
    adrp	x2, :got:reservation_observed
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    str	x8, [x27, #88]
    adrp	x4, :got:reservation_zero
    adrp	x7, :got:reservation_load
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v3.4s, v3.4s, v4.4s
    mov	x0, x21
    mov	x1, x26
    mov	x3, x22
    mov	x5, x19
    mov	x6, x20
    uzp1	v0.8h, v5.8h, v0.8h
    mov	v2.b[0], w19
    uzp1	v1.8h, v1.8h, v3.8h
    movi	v3.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    mov	v3.b[0], w20
    stp	d0, d1, [x27, #96]
    stp	d2, d3, [x27, #112]
    ldr	x2, [x2, :got_lo12:reservation_observed]
    ldr	x4, [x4, :got_lo12:reservation_zero]
    ldr	x7, [x7, :got_lo12:reservation_load]
    str	xzr, [sp]
    bl	asmx_native_atomic_emit
    adrp	x8, :got:reservation_lr32s
    adrp	x9, :got:reservation_lr32
    adrp	x10, :got:reservation_lr64
    ldr	x8, [x8, :got_lo12:reservation_lr32s]
    ldr	x9, [x9, :got_lo12:reservation_lr32]
    cmp	x25, #11
    ldr	x10, [x10, :got_lo12:reservation_lr64]
    mov	x2, x26
    mov	x3, x23
    csel	x8, x9, x8, eq
    cmp	w24, #100
    csel	x1, x10, x8, eq
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB6_23
.LBB6_21:                               // %next.66.i
    adrp	x1, :got:reservation_release
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:reservation_release]
    bl	asmx_streq
    cbz	x0, .LBB6_24
.LBB6_22:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_23:                               // %common.ret
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldr	x30, [sp, #16]                  // 8-byte Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
    add	sp, sp, #112
    ret
.LBB6_24:                               // %next.74.i
    adrp	x1, :got:reservation_full
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:reservation_full]
    bl	asmx_streq
    cbz	x0, .LBB6_22
// %bb.25:
    mov	w20, #3                         // =0x3
    b	.LBB6_7
.Lfunc_end6:
    .size	reserve_load, .Lfunc_end6-reserve_load
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function reserve_store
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
    .globl	reserve_store
    .p2align	2
    .type	reserve_store,@function
reserve_store:                          // @reserve_store
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #96
    stp	x30, x27, [sp, #16]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #32]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #48]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #64]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #80]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 96
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w30, -80
    subs	x22, x3, #8
    b.lo	.LBB7_23
// %bb.1:                               // %next.298
    ldr	x20, [x2]
    mov	w9, #3                          // =0x3
    ldr	x10, [x4, #112]
    ldrb	w8, [x20, #3]
    cmp	w8, #100
    csel	x9, x9, xzr, eq
    cmp	w8, #119
    mov	w8, #2                          // =0x2
    csel	x19, x8, x9, eq
    cmp	x19, x10
    b.ne	.LBB7_23
// %bb.2:                               // %next.310
    ldrb	w8, [x20, #4]!
    cbz	w8, .LBB7_6
// %bb.3:                               // %next.58.i
    mov	x27, x1
    adrp	x1, :got:reservation_acquire
    mov	x26, x0
    ldr	x1, [x1, :got_lo12:reservation_acquire]
    mov	x0, x20
    mov	x21, x3
    mov	x24, x2
    mov	x23, x5
    mov	x25, x4
    bl	asmx_streq
    cbnz	x0, .LBB7_23
// %bb.4:                               // %next.66.i
    adrp	x1, :got:reservation_release
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:reservation_release]
    bl	asmx_streq
    cbz	x0, .LBB7_7
// %bb.5:
    mov	w8, wzr
    mov	w9, #2                          // =0x2
    b	.LBB7_9
.LBB7_6:
    mov	x9, xzr
    b	.LBB7_10
.LBB7_7:                                // %next.74.i
    adrp	x1, :got:reservation_full
    mov	x0, x20
    ldr	x1, [x1, :got_lo12:reservation_full]
    bl	asmx_streq
    cbz	x0, .LBB7_23
// %bb.8:
    mov	w8, #1                          // =0x1
    mov	w9, #3                          // =0x3
.LBB7_9:                                // %next.322
    mov	x1, x27
    mov	x0, x26
    mov	x4, x25
    mov	x5, x23
    mov	x2, x24
    mov	x3, x21
.LBB7_10:                               // %next.322
    ldr	x10, [x4, #120]
    ldr	x11, [x2, #16]
    cmp	x10, #3
    orr	x9, x10, x9
    mov	w10, #4                         // =0x4
    csinc	w8, w8, wzr, ne
    cmp	x9, #3
    ldrb	w11, [x11]
    csel	x9, x10, x9, eq
    cmp	w8, #0
    mov	w8, #3                          // =0x3
    csel	x20, x8, x9, ne
    cmp	w11, #44
    b.ne	.LBB7_23
// %bb.11:                              // %next.349
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_23
// %bb.12:                              // %next.356
    cmp	x22, #1
    b.hi	.LBB7_23
// %bb.13:                              // %next.100.i
    lsl	x27, x3, #3
    add	x8, x2, x27
    ldur	x9, [x8, #-24]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB7_23
// %bb.14:                              // %next.111.i
    ldur	x8, [x8, #-8]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB7_23
// %bb.15:                              // %next.121.i
    mov	x24, x5
    mov	x25, x4
    mov	x21, x0
    cbz	x22, .LBB7_18
// %bb.16:                              // %next.123.i
    ldr	x0, [x2, #40]
    mov	x22, x2
    mov	x23, x1
    bl	asmx_literal
    cbz	x0, .LBB7_23
// %bb.17:                              // %next.135.i
    ldr	x8, [x23]
    mov	x1, x23
    mov	x2, x22
    cbnz	x8, .LBB7_23
.LBB7_18:                               // %reserve_address.exit
    add	x8, x2, x27
    mov	x26, x1
    mov	x23, x2
    ldur	x0, [x8, #-16]
    bl	asmx_rv_register
    cbz	x0, .LBB7_23
// %bb.19:                              // %next.366
    ldr	x1, [x25, #96]
    mov	x22, x0
    bl	asmx_streq
    cbz	x0, .LBB7_23
// %bb.20:                              // %next.375
    ldr	x0, [x23, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB7_23
// %bb.21:                              // %next.382
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB7_23
// %bb.22:                              // %next.388
    mov	x1, x22
    mov	x27, x0
    bl	asmx_streq
    cbz	x0, .LBB7_25
.LBB7_23:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB7_24:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x30, x27, [sp, #16]             // 16-byte Folded Reload
    add	sp, sp, #96
    ret
.LBB7_25:                               // %next.395
    ldr	x0, [x23, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB7_23
// %bb.26:                              // %next.402
    mov	x23, x0
    cbz	x24, .LBB7_28
// %bb.27:                              // %next.404
    ldr	x1, [x25, #128]
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_23
.LBB7_28:                               // %bb.emit
    adrp	x8, .LCPI7_0
    dup	v0.2d, x27
    adrp	x9, .LCPI7_1
    adrp	x10, .LCPI7_2
    ldr	q1, [x8, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_3
    ldr	q2, [x9, :lo12:.LCPI7_1]
    ldr	q3, [x10, :lo12:.LCPI7_2]
    ldr	q4, [x8, :lo12:.LCPI7_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w8, #3                          // =0x3
    adrp	x2, :got:reservation_received
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	x8, [x25, #88]
    adrp	x8, :got:reservation_observed
    adrp	x7, :got:reservation_cas
    mov	x0, x21
    mov	x1, x26
    mov	x3, x22
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x4, x23
    mov	x5, x19
    mov	x6, x20
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x25, #136]
    ldr	x8, [x8, :got_lo12:reservation_observed]
    ldr	x2, [x2, :got_lo12:reservation_received]
    ldr	x7, [x7, :got_lo12:reservation_cas]
    str	x8, [sp]
    bl	asmx_native_atomic_emit
    adrp	x1, :got:reservation_status
    mov	x2, x26
    mov	x3, x27
    ldr	x1, [x1, :got_lo12:reservation_status]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB7_24
.Lfunc_end7:
    .size	reserve_store, .Lfunc_end7-reserve_store
    .cfi_endproc
                                        // -- End function
    .globl	reserve_gp                      // -- Begin function reserve_gp
    .p2align	2
    .type	reserve_gp,@function
reserve_gp:                             // @reserve_gp
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #2
    b.ne	.LBB8_3
// %bb.1:                               // %bb.a64
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.hs	.LBB8_4
// %bb.2:                               // %common.ret
    mov	x0, xzr
    ret
.LBB8_3:                                // %next.459
    b	asmx_rv_register
.LBB8_4:                                // %next.475
    b	asmx_arm_register
.Lfunc_end8:
    .size	reserve_gp, .Lfunc_end8-reserve_gp
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function reserve_prepare
.LCPI9_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI9_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI9_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI9_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	reserve_prepare
    .p2align	2
    .type	reserve_prepare,@function
reserve_prepare:                        // @reserve_prepare
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #6
    b.ne	.LBB9_4
// %bb.1:                               // %next.494
    str	x30, [sp, #-64]!                // 8-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w30, -64
    adrp	x24, :got:reservation_alu
    ldr	x23, [x0]
    mov	x20, x3
    ldr	x24, [x24, :got_lo12:reservation_alu]
    mov	x19, x2
    mov	x22, x0
    mov	x21, x4
.LBB9_2:                                // %next.501
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB9_5
// %bb.3:                               // %bb.next
                                        //   in Loop: Header=BB9_2 Depth=1
    ldrb	w8, [x24, #8]!
    cbnz	w8, .LBB9_2
    b	.LBB9_10
.LBB9_4:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB9_5:                                // %bb.registers
    ldr	x0, [x22, #8]
    cmp	x20, #2
    b.ne	.LBB9_8
// %bb.6:                               // %bb.a64.i
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	.LBB9_10
// %bb.7:                               // %next.475.i
    mov	x2, x21
    bl	asmx_arm_register
    cbnz	x0, .LBB9_9
    b	.LBB9_10
.LBB9_8:                                // %next.459.i
    bl	asmx_rv_register
    cbz	x0, .LBB9_10
.LBB9_9:                                // %next.521
    ldr	x1, [x19, #96]
    mov	x24, x0
    bl	asmx_streq
    cbz	x0, .LBB9_12
.LBB9_10:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB9_11:
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.LBB9_12:                               // %next.530
    ldr	x0, [x22, #24]
    cmp	x20, #2
    b.ne	.LBB9_15
// %bb.13:                              // %bb.a64.i40
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	.LBB9_10
// %bb.14:                              // %next.475.i44
    mov	x2, x21
    bl	asmx_arm_register
    b	.LBB9_16
.LBB9_15:                               // %next.459.i37
    bl	asmx_rv_register
.LBB9_16:                               // %reserve_gp.exit47
    cbz	x0, .LBB9_10
// %bb.17:                              // %next.541
    ldr	x23, [x19, #104]
    mov	x1, x23
    bl	asmx_streq
    cbz	x0, .LBB9_19
.LBB9_18:                               // %bb.keep
    adrp	x8, .LCPI9_0
    dup	v0.2d, x24
    adrp	x9, .LCPI9_1
    adrp	x10, .LCPI9_2
    ldr	q1, [x8, :lo12:.LCPI9_0]
    adrp	x8, .LCPI9_3
    ldr	q2, [x9, :lo12:.LCPI9_1]
    ldr	q3, [x10, :lo12:.LCPI9_2]
    ldr	q4, [x8, :lo12:.LCPI9_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x0, xzr
    mov	w8, #2                          // =0x2
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    str	x8, [x19, #88]
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #128]
    b	.LBB9_11
.LBB9_19:                               // %next.550
    ldr	x0, [x22, #40]
    mov	x1, x20
    mov	x2, x21
    bl	reserve_gp
    cbz	x0, .LBB9_10
// %bb.20:                              // %next.561
    mov	x1, x23
    bl	asmx_streq
    cbnz	x0, .LBB9_18
    b	.LBB9_10
.Lfunc_end9:
    .size	reserve_prepare, .Lfunc_end9-reserve_prepare
    .cfi_endproc
                                        // -- End function
    .globl	reserve_retry                   // -- Begin function reserve_retry
    .p2align	2
    .type	reserve_retry,@function
reserve_retry:                          // @reserve_retry
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-64]!                // 8-byte Folded Spill
    stp	x24, x23, [sp, #16]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #32]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #48]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 64
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w30, -64
    adrp	x8, :got:reservation_cbnz
    adrp	x9, :got:reservation_bnez
    cmp	x3, #2
    ldr	x8, [x8, :got_lo12:reservation_cbnz]
    ldr	x9, [x9, :got_lo12:reservation_bnez]
    ldr	x24, [x0]
    mov	x20, x0
    mov	x23, x1
    mov	x21, x4
    csel	x1, x9, x8, ne
    mov	x0, x24
    mov	x22, x3
    mov	x19, x2
    bl	asmx_streq
    cbz	x0, .LBB10_4
// %bb.1:                               // %next.597
    cmp	x23, #4
    b.ne	.LBB10_17
// %bb.2:                               // %next.601
    ldr	x0, [x20, #8]
    cmp	x22, #2
    b.eq	.LBB10_11
// %bb.3:                               // %next.459.i
    bl	asmx_rv_register
    cbnz	x0, .LBB10_13
    b	.LBB10_17
.LBB10_4:                               // %bb.explicit
    cmp	x23, #6
    ccmp	x22, #2, #4, eq
    b.eq	.LBB10_17
// %bb.5:                               // %next.629
    adrp	x1, :got:reservation_bne
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:reservation_bne]
    bl	asmx_streq
    cbz	x0, .LBB10_17
// %bb.6:                               // %next.637
    ldr	x0, [x20, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB10_17
// %bb.7:                               // %next.644
    mov	x21, x0
    ldr	x0, [x20, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB10_17
// %bb.8:                               // %next.651
    ldrb	w8, [x21]
    ldrb	w9, [x0]
    cmp	w8, #48
    cset	w10, eq
    cmp	w9, #48
    cset	w9, ne
    eor	w9, w10, w9
    tbnz	w9, #0, .LBB10_17
// %bb.9:                               // %next.664
    cmp	w8, #48
    ldr	x1, [x19, #136]
    csel	x0, x0, x21, eq
    bl	asmx_streq
    cbz	x0, .LBB10_17
// %bb.10:
    mov	w8, #40                         // =0x28
    b	.LBB10_15
.LBB10_11:                              // %bb.a64.i
    ldrb	w1, [x0]
    sub	w8, w1, #121
    cmn	w8, #2
    b.lo	.LBB10_17
// %bb.12:                              // %next.475.i
    mov	x2, x21
    bl	asmx_arm_register
    cbz	x0, .LBB10_17
.LBB10_13:                              // %next.612
    ldr	x1, [x19, #136]
    bl	asmx_streq
    cbz	x0, .LBB10_17
// %bb.14:
    mov	w8, #24                         // =0x18
.LBB10_15:                              // %bb.target
    ldr	x0, [x20, x8]
    ldr	x1, [x19, #80]
    bl	asmx_streq
    cbz	x0, .LBB10_17
// %bb.16:                              // %next.688
    ldr	x0, [x19, #80]
    bl	free
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	q0, [x19, #80]
    b	.LBB10_18
.LBB10_17:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB10_18:                              // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end10:
    .size	reserve_retry, .Lfunc_end10-reserve_retry
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_rv_reservation       // -- Begin function asmx_lower_rv_reservation
    .p2align	2
    .type	asmx_lower_rv_reservation,@function
asmx_lower_rv_reservation:              // @asmx_lower_rv_reservation
    .cfi_startproc
// %bb.0:                               // %entry
    ldr	x9, [x4, #88]
    mov	x8, x1
    cmp	x9, #3
    b.ne	.LBB11_2
// %bb.1:                               // %bb.retry
    mov	x0, x2
    mov	x1, x3
    mov	x2, x4
    mov	x3, x5
    mov	x4, x8
    b	reserve_retry
.LBB11_2:                               // %next.704
    ldr	x10, [x2]
    movi	v1.2d, #0000000000000000
    mov	w12, #29292                     // =0x726c
    ldr	h0, [x10]
    ushll	v0.8h, v0.8b, #0
    ushll	v0.4s, v0.4h, #0
    mov	v1.b[0], v0.b[0]
    mov	w11, v0.s[1]
    mov	v1.b[1], w11
    fmov	x11, d1
    cmp	x11, x12
    mov	w12, #25459                     // =0x6373
    ccmp	w11, w12, #4, ne
    fmov	w12, s0
    b.ne	.LBB11_7
// %bb.3:                               // %next.717
    ldrb	w10, [x10, #2]
    cmp	w10, #46
    b.ne	.LBB11_7
// %bb.4:                               // %next.723
    mov	w10, #29292                     // =0x726c
    cmp	x11, x10
    b.ne	.LBB11_12
// %bb.5:                               // %bb.load
    cbnz	x9, .LBB11_14
// %bb.6:                               // %next.746
    mov	x1, x8
    b	reserve_load
.LBB11_7:                               // %bb.other
    cmp	x9, #1
    b.eq	.LBB11_11
// %bb.8:                               // %bb.other
    cbnz	x9, .LBB11_14
// %bb.9:                               // %next.767
    cmp	w12, #46
    b.ne	.LBB11_15
// %bb.10:
    mov	x0, xzr
    ret
.LBB11_11:                              // %bb.prepare
    mov	x0, x2
    mov	x1, x3
    mov	x2, x4
    mov	x3, x5
    mov	x4, x8
    b	reserve_prepare
.LBB11_12:                              // %next.725
    cbz	x9, .LBB11_14
// %bb.13:                              // %next.727
    cmp	x9, #2
    mov	x1, x8
    cset	w5, eq
    b	reserve_store
.LBB11_14:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB11_15:                              // %next.773
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    ldr	x0, [x4, #80]
    mov	x19, x4
    bl	free
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	q0, [x19, #80]
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end11:
    .size	asmx_lower_rv_reservation, .Lfunc_end11-asmx_lower_rv_reservation
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function reserve_arm_memory
.LCPI12_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI12_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI12_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI12_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	reserve_arm_memory
    .p2align	2
    .type	reserve_arm_memory,@function
reserve_arm_memory:                     // @reserve_arm_memory
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x6, #0
    mov	w8, #6                          // =0x6
    mov	w9, #8                          // =0x8
    csel	x8, x9, x8, eq
    cmp	x3, x8
    b.ne	.LBB12_4
// %bb.1:                               // %next.818
    sub	sp, sp, #112
    stp	x29, x30, [sp, #16]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #32]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #48]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #64]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #80]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #96]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 112
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w27, -72
    .cfi_offset w28, -80
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    mov	x8, x2
    ldr	x9, [x8, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB12_32
// %bb.2:                               // %next.825
    cbz	x6, .LBB12_5
// %bb.3:
    mov	w9, #24                         // =0x18
    b	.LBB12_7
.LBB12_4:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB12_5:                               // %next.827
    ldr	x9, [x2, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB12_32
// %bb.6:
    mov	w9, #40                         // =0x28
.LBB12_7:                               // %bb.shape
    ldr	x10, [x9, x2]
    ldrb	w10, [x10]
    cmp	w10, #91
    b.ne	.LBB12_32
// %bb.8:                               // %next.844
    ldr	x8, [x8, x9]
    ldrb	w8, [x8]
    cmp	w8, #93
    b.ne	.LBB12_32
// %bb.9:                               // %next.854
    add	x27, x2, #8
    mov	x19, x0
    mov	x29, x2
    ldr	x0, [x27, x9]
    mov	x2, x1
    mov	w1, #120                        // =0x78
    mov	x22, x5
    mov	x28, x6
    mov	x25, x4
    mov	x26, x7
    mov	x20, x2
    bl	asmx_arm_register
    cbz	x0, .LBB12_32
// %bb.10:                              // %next.869
    cmp	x28, #0
    mov	w8, #8                          // =0x8
    mov	w9, #24                         // =0x18
    csel	x8, x9, x8, eq
    ldr	x8, [x8, x29]
    ldrb	w24, [x8]
    sub	w9, w24, #121
    cmn	w9, #2
    b.lo	.LBB12_32
// %bb.11:                              // %next.885
    mov	x23, x0
    mov	x0, x8
    mov	x1, x24
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB12_32
// %bb.12:                              // %next.894
    mov	x21, x0
    mov	x0, x22
    bl	strlen
    ldr	x8, [x29]
    cmp	w24, #119
    add	x10, x8, x0
    mov	w8, #2                          // =0x2
    ldrb	w11, [x10]
    cinc	x22, x8, ne
    cbz	w11, .LBB12_17
// %bb.13:                              // %next.906
    cmp	w24, #119
    b.ne	.LBB12_32
// %bb.14:                              // %next.908
    mov	x8, x25
    mov	x0, x23
    mov	x9, x28
    cmp	w11, #104
    b.eq	.LBB12_16
// %bb.15:                              // %next.908
    cmp	w11, #98
    b.ne	.LBB12_32
.LBB12_16:                              // %next.917
    ldrb	w10, [x10, #1]
    cmp	w11, #104
    cset	w22, eq
    cbnz	w10, .LBB12_32
    b	.LBB12_18
.LBB12_17:
    mov	x8, x25
    mov	x0, x23
    mov	x9, x28
.LBB12_18:                              // %bb.apply
    ldr	x28, [x8, #88]
    cbz	x9, .LBB12_25
// %bb.19:                              // %next.929
    cbnz	x28, .LBB12_32
// %bb.20:                              // %next.931
    ldr	x8, [x8, #80]
    cbz	x8, .LBB12_32
// %bb.21:                              // %next.935
    ldrb	w8, [x21]
    cmp	w8, #48
    b.eq	.LBB12_32
// %bb.22:                              // %next.941
    mov	x1, x0
    mov	x0, x21
    bl	asmx_streq
    cbnz	x0, .LBB12_32
// %bb.23:                              // %next.948
    adrp	x8, .LCPI12_0
    adrp	x9, .LCPI12_1
    dup	v0.2d, x23
    ldr	q1, [x8, :lo12:.LCPI12_0]
    adrp	x8, .LCPI12_2
    ldr	q2, [x9, :lo12:.LCPI12_1]
    adrp	x9, .LCPI12_3
    dup	v5.2d, x21
    dup	v17.2d, x26
    ldr	q3, [x8, :lo12:.LCPI12_2]
    ldr	q4, [x9, :lo12:.LCPI12_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    mov	w8, #1                          // =0x1
    adrp	x2, :got:reservation_observed
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v18.2d, v5.2d, v1.2d
    ushl	v19.2d, v5.2d, v2.2d
    ushl	v20.2d, v5.2d, v3.2d
    ushl	v5.2d, v5.2d, v4.2d
    ushl	v1.2d, v17.2d, v1.2d
    ushl	v2.2d, v17.2d, v2.2d
    ushl	v3.2d, v17.2d, v3.2d
    ushl	v4.2d, v17.2d, v4.2d
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v6.4s, v7.4s, v6.4s
    uzp1	v5.4s, v5.4s, v20.4s
    uzp1	v7.4s, v19.4s, v18.4s
    str	x8, [x25, #88]
    uzp1	v1.4s, v2.4s, v1.4s
    adrp	x4, :got:reservation_zero
    adrp	x7, :got:reservation_load
    uzp1	v3.4s, v4.4s, v3.4s
    movi	v4.2d, #0000000000000000
    mov	x6, x26
    uzp1	v0.8h, v6.8h, v0.8h
    mov	x0, x19
    mov	x1, x20
    uzp1	v2.8h, v7.8h, v5.8h
    mov	x3, x23
    mov	x5, x22
    uzp1	v1.8h, v1.8h, v3.8h
    mov	v4.b[0], w22
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x25, #96]
    stp	d4, d1, [x25, #112]
    ldr	x2, [x2, :got_lo12:reservation_observed]
    ldr	x4, [x4, :got_lo12:reservation_zero]
    ldr	x7, [x7, :got_lo12:reservation_load]
    str	xzr, [sp]
    bl	asmx_native_atomic_emit
    adrp	x8, :got:reservation_lr32
    adrp	x9, :got:reservation_lr64
    cmp	w24, #120
    ldr	x8, [x8, :got_lo12:reservation_lr32]
    ldr	x9, [x9, :got_lo12:reservation_lr64]
    mov	x2, x20
    mov	x3, x21
    csel	x1, x9, x8, eq
.LBB12_24:
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB12_33
.LBB12_25:                              // %bb.store
    cbz	x28, .LBB12_32
// %bb.26:                              // %next.1001
    ldr	x9, [x8, #112]
    cmp	x9, x22
    b.ne	.LBB12_32
// %bb.27:                              // %next.1008
    ldr	x1, [x8, #96]
    bl	asmx_streq
    cbz	x0, .LBB12_32
// %bb.28:                              // %next.1017
    ldr	x0, [x27]
    mov	w1, #119                        // =0x77
    mov	x2, x20
    bl	asmx_arm_register
    cbz	x0, .LBB12_32
// %bb.29:                              // %next.1027
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB12_32
// %bb.30:                              // %next.1033
    mov	x1, x21
    mov	x24, x0
    bl	asmx_streq
    cbnz	x0, .LBB12_32
// %bb.31:                              // %next.1040
    mov	x0, x24
    mov	x1, x23
    bl	asmx_streq
    cbz	x0, .LBB12_34
.LBB12_32:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB12_33:
    ldp	x20, x19, [sp, #96]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #80]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #64]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #48]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #32]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #16]             // 16-byte Folded Reload
    add	sp, sp, #112
    ret
.LBB12_34:                              // %next.1047
    cmp	x28, #2
    b.ne	.LBB12_36
// %bb.35:                              // %next.1051
    ldr	x0, [x25, #128]
    mov	x1, x21
    bl	asmx_streq
    cbz	x0, .LBB12_32
.LBB12_36:                              // %bb.exchange
    adrp	x8, .LCPI12_0
    dup	v0.2d, x24
    adrp	x9, .LCPI12_1
    adrp	x10, .LCPI12_2
    ldr	q1, [x8, :lo12:.LCPI12_0]
    adrp	x8, .LCPI12_3
    ldr	q2, [x9, :lo12:.LCPI12_1]
    ldr	q3, [x10, :lo12:.LCPI12_2]
    ldr	q4, [x8, :lo12:.LCPI12_3]
    ushl	v1.2d, v0.2d, v1.2d
    ldr	x8, [x25, #120]
    mov	w9, #3                          // =0x3
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    orr	x8, x8, x26
    str	x9, [x25, #88]
    mov	w9, #4                          // =0x4
    cmp	x8, #3
    adrp	x2, :got:reservation_received
    adrp	x7, :got:reservation_cas
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x6, x9, x8, eq
    adrp	x8, :got:reservation_observed
    mov	x0, x19
    mov	x1, x20
    mov	x3, x23
    mov	x4, x21
    mov	x5, x22
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x25, #136]
    ldr	x8, [x8, :got_lo12:reservation_observed]
    ldr	x2, [x2, :got_lo12:reservation_received]
    ldr	x7, [x7, :got_lo12:reservation_cas]
    str	x8, [sp]
    bl	asmx_native_atomic_emit
    adrp	x1, :got:reservation_status
    mov	x2, x20
    mov	x3, x24
    ldr	x1, [x1, :got_lo12:reservation_status]
    b	.LBB12_24
.Lfunc_end12:
    .size	reserve_arm_memory, .Lfunc_end12-reserve_arm_memory
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_arm_reservation      // -- Begin function asmx_lower_arm_reservation
    .p2align	2
    .type	asmx_lower_arm_reservation,@function
asmx_lower_arm_reservation:             // @asmx_lower_arm_reservation
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-80]!                // 8-byte Folded Spill
    stp	x26, x25, [sp, #16]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #32]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #48]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #64]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 80
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w26, -64
    .cfi_offset w30, -80
    ldr	x26, [x4, #88]
    mov	x19, x1
    cmp	x26, #3
    b.ne	.LBB13_2
// %bb.1:                               // %bb.retry
    mov	x0, x2
    mov	x2, x4
    mov	x4, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	x1, x3
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    mov	w3, #2                          // =0x2
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	reserve_retry
.LBB13_2:                               // %next.1120
    adrp	x21, :got:reservation_a64_ldxr
    ldr	x22, [x2]
    mov	x20, x0
    ldr	x21, [x21, :got_lo12:reservation_a64_ldxr]
    mov	x23, x2
    mov	w2, #4                          // =0x4
    mov	x0, x22
    mov	x24, x3
    mov	x25, x4
    mov	x1, x21
    bl	strncmp
    cbz	w0, .LBB13_10
// %bb.3:                               // %next.1131
    adrp	x21, :got:reservation_a64_ldaxr
    mov	x0, x22
    mov	w2, #5                          // =0x5
    ldr	x21, [x21, :got_lo12:reservation_a64_ldaxr]
    mov	x1, x21
    bl	strncmp
    cbz	w0, .LBB13_11
// %bb.4:                               // %next.1140
    adrp	x21, :got:reservation_a64_stxr
    mov	x0, x22
    mov	w2, #4                          // =0x4
    ldr	x21, [x21, :got_lo12:reservation_a64_stxr]
    mov	x1, x21
    bl	strncmp
    cbz	w0, .LBB13_12
// %bb.5:                               // %next.1149
    adrp	x21, :got:reservation_a64_stlxr
    mov	x0, x22
    mov	w2, #5                          // =0x5
    ldr	x21, [x21, :got_lo12:reservation_a64_stlxr]
    mov	x1, x21
    bl	strncmp
    cbz	w0, .LBB13_13
// %bb.6:                               // %next.1158
    cmp	x26, #1
    mov	x2, x25
    b.eq	.LBB13_15
// %bb.7:                               // %next.1158
    cbnz	x26, .LBB13_16
// %bb.8:                               // %next.1164
    ldrb	w8, [x22]
    cmp	w8, #46
    b.ne	.LBB13_17
// %bb.9:
    mov	x0, xzr
    b	.LBB13_18
.LBB13_10:
    mov	x7, xzr
    mov	w6, #1                          // =0x1
    b	.LBB13_14
.LBB13_11:
    mov	w6, #1                          // =0x1
    mov	w7, #1                          // =0x1
    b	.LBB13_14
.LBB13_12:
    mov	x6, xzr
    mov	x7, xzr
    b	.LBB13_14
.LBB13_13:
    mov	x6, xzr
    mov	w7, #2                          // =0x2
.LBB13_14:                              // %bb.emit
    mov	x4, x25
    mov	x3, x24
    mov	x2, x23
    mov	x0, x20
    mov	x1, x19
    mov	x5, x21
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	reserve_arm_memory
.LBB13_15:                              // %bb.alu
    mov	x1, x24
    mov	x0, x23
    mov	x4, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    mov	w3, #2                          // =0x2
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    b	reserve_prepare
.LBB13_16:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB13_18
.LBB13_17:                              // %next.1170
    ldr	x0, [x2, #80]
    mov	x19, x2
    bl	free
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	q0, [x19, #80]
.LBB13_18:                              // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.Lfunc_end13:
    .size	asmx_lower_arm_reservation, .Lfunc_end13-asmx_lower_arm_reservation
    .cfi_endproc
                                        // -- End function
    .type	reservation_alu,@object         // @reservation_alu
    .section	.rodata,"a",@progbits
    .globl	reservation_alu
reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"
    .size	reservation_alu, 73

    .type	reservation_acquire,@object     // @reservation_acquire
    .globl	reservation_acquire
reservation_acquire:
    .asciz	".aq"
    .size	reservation_acquire, 4

    .type	reservation_release,@object     // @reservation_release
    .globl	reservation_release
reservation_release:
    .asciz	".rl"
    .size	reservation_release, 4

    .type	reservation_full,@object        // @reservation_full
    .globl	reservation_full
reservation_full:
    .asciz	".aqrl"
    .size	reservation_full, 6

    .type	reservation_bnez,@object        // @reservation_bnez
    .globl	reservation_bnez
reservation_bnez:
    .asciz	"bnez"
    .size	reservation_bnez, 5

    .type	reservation_bne,@object         // @reservation_bne
    .globl	reservation_bne
reservation_bne:
    .asciz	"bne"
    .size	reservation_bne, 4

    .type	reservation_cbnz,@object        // @reservation_cbnz
    .globl	reservation_cbnz
reservation_cbnz:
    .asciz	"cbnz"
    .size	reservation_cbnz, 5

    .type	reservation_a64_ldxr,@object    // @reservation_a64_ldxr
    .globl	reservation_a64_ldxr
reservation_a64_ldxr:
    .asciz	"ldxr"
    .size	reservation_a64_ldxr, 5

    .type	reservation_a64_ldaxr,@object   // @reservation_a64_ldaxr
    .globl	reservation_a64_ldaxr
reservation_a64_ldaxr:
    .asciz	"ldaxr"
    .size	reservation_a64_ldaxr, 6

    .type	reservation_a64_stxr,@object    // @reservation_a64_stxr
    .globl	reservation_a64_stxr
reservation_a64_stxr:
    .asciz	"stxr"
    .size	reservation_a64_stxr, 5

    .type	reservation_a64_stlxr,@object   // @reservation_a64_stlxr
    .globl	reservation_a64_stlxr
reservation_a64_stlxr:
    .asciz	"stlxr"
    .size	reservation_a64_stlxr, 6

    .type	reservation_load,@object        // @reservation_load
    .globl	reservation_load
reservation_load:
    .asciz	"load"
    .size	reservation_load, 5

    .type	reservation_cas,@object         // @reservation_cas
    .globl	reservation_cas
reservation_cas:
    .asciz	"cas"
    .size	reservation_cas, 4

    .type	reservation_zero,@object        // @reservation_zero
    .globl	reservation_zero
reservation_zero:
    .asciz	"0"
    .size	reservation_zero, 2

    .type	reservation_observed,@object    // @reservation_observed
    .globl	reservation_observed
reservation_observed:
    .asciz	"__asmx_lr_value"
    .size	reservation_observed, 16

    .type	reservation_received,@object    // @reservation_received
    .globl	reservation_received
reservation_received:
    .asciz	"__asmx_sc_value"
    .size	reservation_received, 16

    .type	reservation_lr64,@object        // @reservation_lr64
    .globl	reservation_lr64
reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"
    .size	reservation_lr64, 29

    .type	reservation_lr32,@object        // @reservation_lr32
    .globl	reservation_lr32
reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"
    .size	reservation_lr32, 31

    .type	reservation_lr32s,@object       // @reservation_lr32s
    .globl	reservation_lr32s
reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"
    .size	reservation_lr32s, 32

    .type	reservation_status,@object      // @reservation_status
    .globl	reservation_status
reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"
    .size	reservation_status, 45

    .section	".note.GNU-stack","",@progbits
