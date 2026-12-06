    .file	"<stdin>"
    .text
    .globl	rv_address_delimiter            // -- Begin function rv_address_delimiter
    .p2align	2
    .type	rv_address_delimiter,@function
rv_address_delimiter:                   // @rv_address_delimiter
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
.Lfunc_end0:
    .size	rv_address_delimiter, .Lfunc_end0-rv_address_delimiter
                                        // -- End function
    .globl	asmx_address_register           // -- Begin function asmx_address_register
    .p2align	2
    .type	asmx_address_register,@function
asmx_address_register:                  // @asmx_address_register
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    mov	x20, x1
    add	x21, x0, #64
.LBB1_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    mov	x19, x21
    ldr	x21, [x21]
    cbz	x21, .LBB1_3
// %bb.2:                               // %next.22
                                        //   in Loop: Header=BB1_1 Depth=1
    ldr	x1, [x21, #8]
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB1_1
    b	.LBB1_4
.LBB1_3:
    mov	x19, xzr
.LBB1_4:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_address_register, .Lfunc_end1-asmx_address_register
    .cfi_endproc
                                        // -- End function
    .globl	rv_address_discard              // -- Begin function rv_address_discard
    .p2align	2
    .type	rv_address_discard,@function
rv_address_discard:                     // @rv_address_discard
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    mov	x19, x0
    ldr	x0, [x0, #16]
    ldr	x20, [x19, #24]
    bl	free
    mov	x0, x20
    bl	free
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	free
.Lfunc_end2:
    .size	rv_address_discard, .Lfunc_end2-rv_address_discard
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_discard_address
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
    .globl	asmx_discard_address
    .p2align	2
    .type	asmx_discard_address,@function
asmx_discard_address:                   // @asmx_discard_address
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    ldr	x19, [x0]
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    ld1r	{ v0.2d }, [x19]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x0]
    ldp	x0, x20, [x19, #16]
    bl	free
    mov	x0, x20
    bl	free
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    b	free
.Lfunc_end3:
    .size	asmx_discard_address, .Lfunc_end3-asmx_discard_address
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_remember_address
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
    .text
    .globl	asmx_remember_address
    .p2align	2
    .type	asmx_remember_address,@function
asmx_remember_address:                  // @asmx_remember_address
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
    mov	x20, x3
    mov	x22, x2
    mov	x21, x1
    mov	x19, x0
    add	x23, x0, #64
.LBB4_1:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x23, [x23]
    cbz	x23, .LBB4_4
// %bb.2:                               // %next.22.i
                                        //   in Loop: Header=BB4_1 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB4_1
.LBB4_3:                                // %common.ret
    mov	x0, xzr
    b	.LBB4_7
.LBB4_4:                                // %next.67
    mov	x0, x22
    bl	strdup
    cbz	x0, .LBB4_7
// %bb.5:                               // %next.72
    mov	x22, x0
    mov	w0, #40                         // =0x28
    bl	malloc
    cbz	x0, .LBB4_8
// %bb.6:                               // %next.76
    add	x8, x19, #64
    adrp	x9, .LCPI4_0
    dup	v5.2d, x21
    ld1r	{ v4.2d }, [x8]
    adrp	x8, .LCPI4_1
    ldr	q0, [x9, :lo12:.LCPI4_0]
    ldr	q1, [x8, :lo12:.LCPI4_1]
    adrp	x8, .LCPI4_2
    adrp	x9, .LCPI4_3
    ldr	q2, [x8, :lo12:.LCPI4_2]
    ldr	q3, [x9, :lo12:.LCPI4_3]
    dup	v6.2d, x22
    ushl	v7.2d, v4.2d, v0.2d
    ushl	v16.2d, v4.2d, v1.2d
    ushl	v18.2d, v5.2d, v0.2d
    ushl	v17.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v3.2d
    add	x8, x19, #72
    ushl	v21.2d, v6.2d, v0.2d
    ushl	v22.2d, v6.2d, v1.2d
    ushl	v23.2d, v6.2d, v2.2d
    ushl	v6.2d, v6.2d, v3.2d
    uzp1	v4.4s, v4.4s, v17.4s
    uzp1	v7.4s, v16.4s, v7.4s
    ld1r	{ v16.2d }, [x8]
    uzp1	v17.4s, v19.4s, v18.4s
    dup	v18.2d, x20
    uzp1	v5.4s, v5.4s, v20.4s
    dup	v20.2d, x0
    uzp1	v19.4s, v22.4s, v21.4s
    uzp1	v6.4s, v6.4s, v23.4s
    ushl	v21.2d, v16.2d, v0.2d
    ushl	v22.2d, v16.2d, v1.2d
    ushl	v23.2d, v16.2d, v2.2d
    ushl	v16.2d, v16.2d, v3.2d
    ushl	v24.2d, v18.2d, v0.2d
    ushl	v25.2d, v18.2d, v1.2d
    ushl	v26.2d, v18.2d, v2.2d
    ushl	v18.2d, v18.2d, v3.2d
    ushl	v0.2d, v20.2d, v0.2d
    ushl	v1.2d, v20.2d, v1.2d
    ushl	v2.2d, v20.2d, v2.2d
    ushl	v3.2d, v20.2d, v3.2d
    uzp1	v16.4s, v16.4s, v23.4s
    uzp1	v20.4s, v22.4s, v21.4s
    uzp1	v4.8h, v7.8h, v4.8h
    uzp1	v7.4s, v18.4s, v26.4s
    uzp1	v18.4s, v25.4s, v24.4s
    uzp1	v5.8h, v17.8h, v5.8h
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v19.8h, v6.8h
    uzp1	v3.8h, v20.8h, v16.8h
    xtn	v4.8b, v4.8h
    uzp1	v6.8h, v18.8h, v7.8h
    xtn	v5.8b, v5.8h
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v3.8h
    xtn	v3.8b, v6.8h
    stp	d4, d5, [x0]
    movi	v4.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x0, #16]
    str	d3, [x0, #32]
    mov	w0, #1                          // =0x1
    stp	d0, d4, [x19, #64]
.LBB4_7:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB4_8:                                // %bb.release
    mov	x0, x22
    bl	free
    b	.LBB4_3
.Lfunc_end4:
    .size	asmx_remember_address, .Lfunc_end4-asmx_remember_address
    .cfi_endproc
                                        // -- End function
    .globl	asmx_clear_addresses            // -- Begin function asmx_clear_addresses
    .p2align	2
    .type	asmx_clear_addresses,@function
asmx_clear_addresses:                   // @asmx_clear_addresses
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    mov	x20, x0
    ldr	x0, [x0, #72]
    bl	free
    movi	v0.2d, #0000000000000000
    ldr	x19, [x20, #64]
    str	q0, [x20, #64]
    cbz	x19, .LBB5_2
.LBB5_1:                                // %next.117
                                        // =>This Inner Loop Header: Depth=1
    ldp	x0, x20, [x19, #16]
    ldr	x21, [x19]
    bl	free
    mov	x0, x20
    bl	free
    mov	x0, x19
    bl	free
    mov	x19, x21
    cbnz	x21, .LBB5_1
.LBB5_2:                                // %bb.done
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end5:
    .size	asmx_clear_addresses, .Lfunc_end5-asmx_clear_addresses
                                        // -- End function
    .globl	rv_address_high                 // -- Begin function rv_address_high
    .p2align	2
    .type	rv_address_high,@function
rv_address_high:                        // @rv_address_high
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #7
    b.ne	.LBB6_7
// %bb.1:                               // %next.132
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
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_19
// %bb.2:                               // %next.139
    ldr	x8, [x2, #32]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB6_19
// %bb.3:                               // %next.146
    ldr	x8, [x2, #48]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB6_19
// %bb.4:                               // %next.153
    ldr	x22, [x2, #24]
    mov	x21, x4
    mov	x20, x0
    mov	x19, x1
    mov	x24, x2
    cbz	x5, .LBB6_8
// %bb.5:                               // %bb.absolute_high
    adrp	x1, :got:rv_address_hi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:rv_address_hi]
    bl	asmx_streq
    cbz	x0, .LBB6_10
// %bb.6:
    mov	w22, #3                         // =0x3
    b	.LBB6_14
.LBB6_7:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB6_8:                                // %next.157
    adrp	x1, :got:rv_address_got_hi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:rv_address_got_hi]
    bl	asmx_streq
    cbz	x0, .LBB6_12
// %bb.9:
    mov	w22, #1                         // =0x1
    b	.LBB6_14
.LBB6_10:                               // %next.181
    adrp	x1, :got:rv_address_tprel_hi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:rv_address_tprel_hi]
    bl	asmx_streq
    cbz	x0, .LBB6_19
// %bb.11:
    mov	w22, #5                         // =0x5
    b	.LBB6_14
.LBB6_12:                               // %next.165
    adrp	x1, :got:rv_address_pcrel_hi
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:rv_address_pcrel_hi]
    bl	asmx_streq
    cbz	x0, .LBB6_19
// %bb.13:
    mov	w22, #2                         // =0x2
.LBB6_14:                               // %bb.operand
    ldr	x0, [x24, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB6_19
// %bb.15:                              // %next.196
    ldrb	w8, [x0]
    mov	x23, x0
    cmp	w8, #48
    b.eq	.LBB6_19
// %bb.16:                              // %next.202
    ldr	x24, [x24, #40]
    mov	x0, x24
    bl	asmx_is_data_name
    cbz	x0, .LBB6_19
// %bb.17:                              // %next.209
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x22
    bl	asmx_remember_address
    cbz	x0, .LBB6_19
// %bb.18:                              // %next.220
    adrp	x1, :got:rv_address_kill
    mov	x0, x20
    mov	x2, x19
    ldr	x1, [x1, :got_lo12:rv_address_kill]
    mov	x3, x23
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB6_20
.LBB6_19:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_20:
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end6:
    .size	rv_address_high, .Lfunc_end6-rv_address_high
    .cfi_endproc
                                        // -- End function
    .globl	rv_address_tls_add              // -- Begin function rv_address_tls_add
    .p2align	2
    .type	rv_address_tls_add,@function
rv_address_tls_add:                     // @rv_address_tls_add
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
    mov	x20, x1
    ldr	x8, [x2]
    adrp	x1, :got:rv_address_add
    ldr	x1, [x1, :got_lo12:rv_address_add]
    mov	x19, x0
    mov	x21, x3
    mov	x0, x8
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.1:                               // %next.246
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.2:                               // %next.253
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.3:                               // %next.260
    ldr	x8, [x22, #48]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.4:                               // %next.267
    ldr	x8, [x22, #64]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB7_17
// %bb.5:                               // %next.274
    ldr	x8, [x22, #80]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB7_17
// %bb.6:                               // %next.281
    adrp	x1, :got:rv_address_tprel_add
    ldr	x0, [x22, #56]
    ldr	x1, [x1, :got_lo12:rv_address_tprel_add]
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.7:                               // %next.291
    ldr	x23, [x22, #40]
    adrp	x1, :got:rv_address_tp
    ldr	x1, [x1, :got_lo12:rv_address_tp]
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB7_9
// %bb.8:                               // %next.301
    adrp	x1, :got:rv_address_x4
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:rv_address_x4]
    bl	asmx_streq
    cbz	x0, .LBB7_17
.LBB7_9:                                // %bb.high_register
    ldr	x0, [x22, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB7_17
// %bb.10:                              // %next.316
    mov	x23, x0
    add	x25, x21, #64
    add	x26, x21, #64
.LBB7_11:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x24, x26
    ldr	x26, [x26]
    cbz	x26, .LBB7_17
// %bb.12:                              // %next.22.i
                                        //   in Loop: Header=BB7_11 Depth=1
    ldr	x1, [x26, #8]
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_11
// %bb.13:                              // %next.323
    ldr	x26, [x24]
    ldr	x8, [x26, #32]
    cmp	x8, #5
    b.ne	.LBB7_17
// %bb.14:                              // %next.331
    ldr	x24, [x26, #16]
    ldr	x0, [x22, #72]
    mov	x1, x24
    bl	asmx_streq
    cbz	x0, .LBB7_17
// %bb.15:                              // %next.342
    ldr	x0, [x22, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB7_17
// %bb.16:                              // %next.349
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB7_19
.LBB7_17:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB7_18:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB7_19:                               // %next.355
    cmp	x0, x23
    b.ne	.LBB7_21
// %bb.20:                              // %bb.joined
    mov	w8, #6                          // =0x6
    mov	w0, #1                          // =0x1
    str	x8, [x26, #32]
    strb	wzr, [x19]
    b	.LBB7_18
.LBB7_21:                               // %next.360
    mov	x1, x0
    mov	x0, x21
    mov	x2, x24
    mov	w3, #6                          // =0x6
    mov	x21, x1
    bl	asmx_remember_address
    cbz	x0, .LBB7_17
.LBB7_22:                               // %bb.next.i94
                                        // =>This Inner Loop Header: Depth=1
    mov	x22, x25
    ldr	x25, [x25]
    cbz	x25, .LBB7_24
// %bb.23:                              // %next.22.i99
                                        //   in Loop: Header=BB7_22 Depth=1
    ldr	x1, [x25, #8]
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB7_22
    b	.LBB7_25
.LBB7_24:
    mov	x22, xzr
.LBB7_25:                               // %asmx_address_register.exit106
    mov	x0, x22
    bl	asmx_discard_address
    adrp	x1, :got:rv_address_kill
    mov	x0, x19
    mov	x2, x20
    ldr	x1, [x1, :got_lo12:rv_address_kill]
    mov	x3, x21
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB7_18
.Lfunc_end7:
    .size	rv_address_tls_add, .Lfunc_end7-rv_address_tls_add
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function rv_address_low
.LCPI8_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI8_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI8_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI8_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	rv_address_low
    .p2align	2
    .type	rv_address_low,@function
rv_address_low:                         // @rv_address_low
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #128
    stp	x29, x30, [sp, #32]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #48]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #64]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 128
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
    mov	x19, x1
    ldr	x21, [x2]
    adrp	x1, :got:rv_address_addi
    ldr	x1, [x1, :got_lo12:rv_address_addi]
    mov	x20, x0
    mov	x23, x4
    mov	x0, x21
    mov	x24, x3
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB8_23
// %bb.1:                               // %bb.add_shape
    cmp	x24, #9
    b.ne	.LBB8_30
// %bb.2:                               // %next.464
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB8_30
// %bb.3:                               // %next.471
    mov	x21, xzr
    mov	w25, wzr
    add	x8, x22, #24
    mov	w28, #40                        // =0x28
    mov	x29, x0
.LBB8_4:                                // %bb.apply
    mov	x27, x22
    ldr	x9, [x27, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB8_30
// %bb.5:                               // %next.480
    add	x26, x22, #8
    ldr	x9, [x26, x28]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB8_30
// %bb.6:                               // %next.490
    add	x9, x22, x28
    ldr	x9, [x9, #24]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB8_30
// %bb.7:                               // %next.500
    str	x0, [sp, #24]                   // 8-byte Spill
    ldr	x0, [x8]
    bl	asmx_rv_register
    cbz	x0, .LBB8_30
// %bb.8:                               // %next.505
    mov	x24, x0
    add	x23, x23, #64
    stp	x21, x23, [sp, #8]              // 16-byte Folded Spill
.LBB8_9:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x21, x23
    ldr	x23, [x23]
    cbz	x23, .LBB8_30
// %bb.10:                              // %next.22.i
                                        //   in Loop: Header=BB8_9 Depth=1
    ldr	x1, [x23, #8]
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB8_9
// %bb.11:                              // %next.512
    ldr	x8, [x21]
    mov	x0, #-1                         // =0xffffffffffffffff
    ldr	x24, [x8, #32]
    cmp	x24, #1
    cset	w10, eq
    cmp	x24, #5
    b.eq	.LBB8_31
// %bb.12:                              // %next.512
    and	x9, x29, x10
    cbnz	x9, .LBB8_31
// %bb.13:                              // %next.540
    str	x10, [sp]                       // 8-byte Spill
    adrp	x9, :got:rv_address_pcrel_lo
    adrp	x10, :got:rv_address_tprel_lo
    ldr	x9, [x9, :got_lo12:rv_address_pcrel_lo]
    ldp	x23, x29, [x8, #16]
    adrp	x8, :got:rv_address_lo
    cmp	x24, #3
    ldr	x8, [x8, :got_lo12:rv_address_lo]
    ldr	x10, [x10, :got_lo12:rv_address_tprel_lo]
    ldr	x0, [x28, x22]
    csel	x8, x8, x9, eq
    cmp	x24, #6
    csel	x1, x10, x8, eq
    bl	asmx_streq
    cbz	x0, .LBB8_30
// %bb.14:                              // %next.563
    cmp	x24, #6
    ldr	x0, [x27, x28]
    ccmp	x24, #3, #4, ne
    csel	x1, x23, x29, eq
    bl	asmx_streq
    cbz	x0, .LBB8_30
// %bb.15:                              // %next.582
    ldr	x0, [x26]
    bl	asmx_rv_register
    cbz	x0, .LBB8_30
// %bb.16:                              // %next.589
    ldrb	w8, [x0]
    mov	x22, x0
    cmp	w8, #48
    cset	w8, ne
    orr	w8, w8, w25
    tbz	w8, #0, .LBB8_30
// %bb.17:                              // %bb.next.i145.preheader
    ldr	x27, [sp, #16]                  // 8-byte Reload
.LBB8_18:                               // %bb.next.i145
                                        // =>This Inner Loop Header: Depth=1
    mov	x26, x27
    ldr	x27, [x27]
    cbz	x27, .LBB8_21
// %bb.19:                              // %next.22.i150
                                        //   in Loop: Header=BB8_18 Depth=1
    ldr	x1, [x27, #8]
    mov	x0, x22
    bl	asmx_streq
    cbz	x0, .LBB8_18
// %bb.20:                              // %asmx_address_register.exit157
    cmp	x26, x21
    csinc	w8, w25, wzr, eq
    tbnz	w8, #0, .LBB8_30
.LBB8_21:                               // %next.623
    adrp	x8, .LCPI8_0
    dup	v0.2d, x22
    adrp	x9, .LCPI8_1
    adrp	x10, .LCPI8_2
    ldr	q1, [x8, :lo12:.LCPI8_0]
    adrp	x8, .LCPI8_3
    ldr	q2, [x9, :lo12:.LCPI8_1]
    ldr	q3, [x10, :lo12:.LCPI8_2]
    ldr	q4, [x8, :lo12:.LCPI8_3]
    ushl	v1.2d, v0.2d, v1.2d
    ldr	x8, [sp, #24]                   // 8-byte Reload
    ldr	x9, [sp]                        // 8-byte Reload
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    orr	x8, x8, x9
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    cbz	x8, .LBB8_32
// %bb.22:                              // %bb.output_address
    adrp	x8, :got:rv_address_value
    adrp	x9, :got:rv_address_tls_value
    cmp	x24, #6
    ldr	x8, [x8, :got_lo12:rv_address_value]
    ldr	x9, [x9, :got_lo12:rv_address_tls_value]
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    csel	x1, x9, x8, eq
    b	.LBB8_33
.LBB8_23:                               // %next.409
    cmp	x24, #10
    b.ne	.LBB8_30
// %bb.24:                              // %next.418.preheader
    adrp	x24, :got:rv_address_access
    mov	x25, x0
    ldr	x24, [x24, :got_lo12:rv_address_access]
.LBB8_25:                               // %next.418
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB8_27
// %bb.26:                              // %next.425
                                        //   in Loop: Header=BB8_25 Depth=1
    ldrb	w8, [x24, #8]!
    cbnz	w8, .LBB8_25
    b	.LBB8_30
.LBB8_27:                               // %bb.load_shape
    ldr	x9, [x22, #56]
    ldrb	w8, [x24, #6]
    adrp	x10, :got:rv_address_store_widths
    adrp	x11, :got:rv_address_widths
    ldr	x10, [x10, :got_lo12:rv_address_store_widths]
    ldr	x11, [x11, :got_lo12:rv_address_widths]
    ldrb	w12, [x9]
    tst	x8, #0x8
    csel	x9, x11, x10, eq
    cmp	w12, #40
    b.ne	.LBB8_30
// %bb.28:                              // %next.451
    ldr	x10, [x22, #72]
    ldrb	w10, [x10]
    cmp	w10, #41
    b.ne	.LBB8_30
// %bb.29:                              // %next.458
    ubfiz	x10, x8, #2, #3
    cmp	w8, #0
    mov	x0, x25
    ubfx	x25, x8, #3, #1
    add	x8, x22, #64
    cset	w29, ne
    add	x21, x9, x10
    mov	w28, #24                        // =0x18
    b	.LBB8_4
.LBB8_30:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB8_31:                               // %common.ret
    ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #64]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #48]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #32]             // 16-byte Folded Reload
    add	sp, sp, #128
    ret
.LBB8_32:                               // %next.631
    adrp	x8, :got:rv_address_memory
    adrp	x9, :got:rv_address_tls_memory
    cmp	x24, #6
    ldr	x8, [x8, :got_lo12:rv_address_memory]
    ldr	x9, [x9, :got_lo12:rv_address_tls_memory]
    mov	x0, x20
    mov	x2, x19
    mov	x3, x23
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x8, :got:rv_address_read
    adrp	x9, :got:rv_address_write
    cmp	w25, #0
    ldr	x8, [x8, :got_lo12:rv_address_read]
    ldr	x9, [x9, :got_lo12:rv_address_write]
    ldr	x3, [sp, #8]                    // 8-byte Reload
    mov	x2, x19
    csel	x1, x9, x8, ne
.LBB8_33:                               // %bb.release
    bl	asmx_render
    mov	x0, x21
    bl	asmx_discard_address
    mov	w0, #1                          // =0x1
    b	.LBB8_31
.Lfunc_end8:
    .size	rv_address_low, .Lfunc_end8-rv_address_low
    .cfi_endproc
                                        // -- End function
    .globl	rv_address_safe_alu             // -- Begin function rv_address_safe_alu
    .p2align	2
    .type	rv_address_safe_alu,@function
rv_address_safe_alu:                    // @rv_address_safe_alu
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #4
    b.hs	.LBB9_2
// %bb.1:
    mov	x0, #-1                         // =0xffffffffffffffff
    ret
.LBB9_2:                                // %next.687
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp	x21, :got:rv_address_safe
    ldr	x20, [x0]
    mov	x19, x0
    ldr	x21, [x21, :got_lo12:rv_address_safe]
    mov	x22, x2
.LBB9_3:                                // %next.694
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB9_5
// %bb.4:                               // %bb.next
                                        //   in Loop: Header=BB9_3 Depth=1
    ldrb	w8, [x21, #8]!
    cbnz	w8, .LBB9_3
    b	.LBB9_9
.LBB9_5:                                // %bb.destination
    ldr	x0, [x19, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB9_9
// %bb.6:                               // %next.710
    mov	x19, x0
    add	x20, x22, #64
.LBB9_7:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x20, [x20]
    cbz	x20, .LBB9_11
// %bb.8:                               // %next.22.i
                                        //   in Loop: Header=BB9_7 Depth=1
    ldr	x1, [x20, #8]
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB9_7
.LBB9_9:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB9_10:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.LBB9_11:
    mov	x0, xzr
    b	.LBB9_10
.Lfunc_end9:
    .size	rv_address_safe_alu, .Lfunc_end9-rv_address_safe_alu
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_rv_address
.LCPI10_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI10_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI10_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI10_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_rv_address
    .p2align	2
    .type	asmx_lower_rv_address,@function
asmx_lower_rv_address:                  // @asmx_lower_rv_address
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
    ldr	x8, [x4, #72]
    ldr	x24, [x2]
    mov	x19, x4
    mov	x23, x3
    mov	x20, x2
    mov	x22, x1
    mov	x21, x0
    cbz	x8, .LBB10_4
// %bb.1:                               // %bb.relative_high
    adrp	x1, :got:rv_address_auipc
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:rv_address_auipc]
    bl	asmx_streq
    cbz	x0, .LBB10_18
// %bb.2:                               // %next.769
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
    mov	x5, xzr
.LBB10_3:                               // %next.769
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    b	rv_address_high
.LBB10_4:                               // %next.730
    cmp	x23, #7
    b.eq	.LBB10_10
// %bb.5:                               // %next.730
    cmp	x23, #2
    b.ne	.LBB10_12
// %bb.6:                               // %next.734
    adrp	x1, :got:rv_address_anchor
    mov	x0, x24
    mov	w2, #10                         // =0xa
    ldr	x1, [x1, :got_lo12:rv_address_anchor]
    bl	strncmp
    cbnz	w0, .LBB10_12
// %bb.7:                               // %next.743
    ldr	x8, [x20, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB10_12
// %bb.8:                               // %next.750
    mov	x0, x24
    bl	strdup
    cbz	x0, .LBB10_18
// %bb.9:                               // %next.755
    adrp	x8, .LCPI10_0
    dup	v0.2d, x0
    adrp	x9, .LCPI10_1
    adrp	x10, .LCPI10_2
    ldr	q1, [x8, :lo12:.LCPI10_0]
    adrp	x8, .LCPI10_3
    ldr	q2, [x9, :lo12:.LCPI10_1]
    ldr	q3, [x10, :lo12:.LCPI10_2]
    ldr	q4, [x8, :lo12:.LCPI10_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #72]
    strb	wzr, [x21]
    b	.LBB10_27
.LBB10_10:                              // %next.787
    adrp	x1, :got:rv_address_lui
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:rv_address_lui]
    bl	asmx_streq
    cbz	x0, .LBB10_12
// %bb.11:                              // %next.795
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	w3, #7                          // =0x7
    mov	x4, x19
    mov	w5, #1                          // =0x1
    b	.LBB10_3
.LBB10_12:                              // %bb.maybe_low
    mov	x24, x19
    ldr	x8, [x24, #64]!
    cbz	x8, .LBB10_26
// %bb.13:                              // %next.813
    cmp	x23, #11
    b.ne	.LBB10_15
// %bb.14:                              // %bb.join_tls
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x19
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    b	rv_address_tls_add
.LBB10_15:                              // %next.817
    sub	x8, x23, #9
    cmp	x8, #2
    b.hs	.LBB10_17
// %bb.16:                              // %bb.apply_low
    mov	x0, x21
    mov	x1, x22
    mov	x2, x20
    mov	x3, x23
    mov	x4, x19
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    b	rv_address_low
.LBB10_17:                              // %next.826
    cmp	x23, #4
    b.hs	.LBB10_19
.LBB10_18:
    mov	x0, #-1                         // =0xffffffffffffffff
    b	.LBB10_27
.LBB10_19:                              // %next.687.i
    adrp	x21, :got:rv_address_safe
    ldr	x19, [x20]
    ldr	x21, [x21, :got_lo12:rv_address_safe]
.LBB10_20:                              // %next.694.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB10_22
// %bb.21:                              // %bb.next.i
                                        //   in Loop: Header=BB10_20 Depth=1
    ldrb	w8, [x21, #8]!
    mov	x0, #-1                         // =0xffffffffffffffff
    cbnz	w8, .LBB10_20
    b	.LBB10_27
.LBB10_22:                              // %bb.destination.i
    ldr	x0, [x20, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB10_18
// %bb.23:                              // %bb.next.i.i.preheader
    mov	x19, x0
.LBB10_24:                              // %bb.next.i.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x24, [x24]
    cbz	x24, .LBB10_26
// %bb.25:                              // %next.22.i.i
                                        //   in Loop: Header=BB10_24 Depth=1
    ldr	x1, [x24, #8]
    mov	x0, x19
    bl	asmx_streq
    mov	x8, x0
    mov	x0, #-1                         // =0xffffffffffffffff
    cbz	x8, .LBB10_24
    b	.LBB10_27
.LBB10_26:
    mov	x0, xzr
.LBB10_27:                              // %common.ret
    ldp	x20, x19, [sp, #48]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #32]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #64                  // 8-byte Folded Reload
    ret
.Lfunc_end10:
    .size	asmx_lower_rv_address, .Lfunc_end10-asmx_lower_rv_address
    .cfi_endproc
                                        // -- End function
    .type	rv_address_anchor,@object       // @rv_address_anchor
    .section	.rodata,"a",@progbits
    .globl	rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"
    .size	rv_address_anchor, 11

    .type	rv_address_auipc,@object        // @rv_address_auipc
    .globl	rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"
    .size	rv_address_auipc, 6

    .type	rv_address_lui,@object          // @rv_address_lui
    .globl	rv_address_lui
rv_address_lui:
    .asciz	"lui"
    .size	rv_address_lui, 4

    .type	rv_address_add,@object          // @rv_address_add
    .globl	rv_address_add
rv_address_add:
    .asciz	"add"
    .size	rv_address_add, 4

    .type	rv_address_addi,@object         // @rv_address_addi
    .globl	rv_address_addi
rv_address_addi:
    .asciz	"addi"
    .size	rv_address_addi, 5

    .type	rv_address_got_hi,@object       // @rv_address_got_hi
    .globl	rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"
    .size	rv_address_got_hi, 14

    .type	rv_address_pcrel_hi,@object     // @rv_address_pcrel_hi
    .globl	rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"
    .size	rv_address_pcrel_hi, 10

    .type	rv_address_pcrel_lo,@object     // @rv_address_pcrel_lo
    .globl	rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"
    .size	rv_address_pcrel_lo, 10

    .type	rv_address_hi,@object           // @rv_address_hi
    .globl	rv_address_hi
rv_address_hi:
    .asciz	"%hi"
    .size	rv_address_hi, 4

    .type	rv_address_lo,@object           // @rv_address_lo
    .globl	rv_address_lo
rv_address_lo:
    .asciz	"%lo"
    .size	rv_address_lo, 4

    .type	rv_address_tprel_hi,@object     // @rv_address_tprel_hi
    .globl	rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"
    .size	rv_address_tprel_hi, 10

    .type	rv_address_tprel_add,@object    // @rv_address_tprel_add
    .globl	rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"
    .size	rv_address_tprel_add, 11

    .type	rv_address_tprel_lo,@object     // @rv_address_tprel_lo
    .globl	rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"
    .size	rv_address_tprel_lo, 10

    .type	rv_address_tp,@object           // @rv_address_tp
    .globl	rv_address_tp
rv_address_tp:
    .asciz	"tp"
    .size	rv_address_tp, 3

    .type	rv_address_x4,@object           // @rv_address_x4
    .globl	rv_address_x4
rv_address_x4:
    .asciz	"x4"
    .size	rv_address_x4, 3

    .type	rv_address_access,@object       // @rv_address_access
    .globl	rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"
    .size	rv_address_access, 89

    .type	rv_address_safe,@object         // @rv_address_safe
    .globl	rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"
    .size	rv_address_safe, 153

    .type	rv_address_widths,@object       // @rv_address_widths
    .globl	rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"
    .size	rv_address_widths, 28

    .type	rv_address_store_widths,@object // @rv_address_store_widths
    .globl	rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"
    .size	rv_address_store_widths, 16

    .type	rv_address_value,@object        // @rv_address_value
    .globl	rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"
    .size	rv_address_value, 17

    .type	rv_address_memory,@object       // @rv_address_memory
    .globl	rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_memory, 30

    .type	rv_address_tls_value,@object    // @rv_address_tls_value
    .globl	rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	rv_address_tls_value, 27

    .type	rv_address_tls_memory,@object   // @rv_address_tls_memory
    .globl	rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_tls_memory, 40

    .type	rv_address_read,@object         // @rv_address_read
    .globl	rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"
    .size	rv_address_read, 35

    .type	rv_address_write,@object        // @rv_address_write
    .globl	rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"
    .size	rv_address_write, 36

    .type	rv_address_kill,@object         // @rv_address_kill
    .globl	rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	rv_address_kill, 19

    .section	".note.GNU-stack","",@progbits
