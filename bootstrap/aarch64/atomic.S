    .file	"<stdin>"
    .text
    .globl	atomic_record                   // -- Begin function atomic_record
    .p2align	2
    .type	atomic_record,@function
atomic_record:                          // @atomic_record
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cbz	w8, .LBB0_4
// %bb.1:                               // %next.6.preheader
    mov	x20, x2
    mov	x19, x0
    mov	x21, x1
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_5
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x21
    ldrb	w8, [x19]
    cbnz	w8, .LBB0_2
.LBB0_4:
    mov	x19, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	atomic_record, .Lfunc_end0-atomic_record
    .cfi_endproc
                                        // -- End function
    .globl	atomic_type                     // -- Begin function atomic_type
    .p2align	2
    .type	atomic_type,@function
atomic_type:                            // @atomic_type
// %bb.0:                               // %entry
    adrp	x8, :got:atomic_widths
    ldr	x8, [x8, :got_lo12:atomic_widths]
    add	x0, x8, x0, lsl #2
    ret
.Lfunc_end1:
    .size	atomic_type, .Lfunc_end1-atomic_type
                                        // -- End function
    .globl	atomic_write                    // -- Begin function atomic_write
    .p2align	2
    .type	atomic_write,@function
atomic_write:                           // @atomic_write
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    mov	x8, x0
    mov	x0, x1
    mov	x1, x8
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	atomic_write, .Lfunc_end2-atomic_write
                                        // -- End function
    .globl	asmx_emit_fence                 // -- Begin function asmx_emit_fence
    .p2align	2
    .type	asmx_emit_fence,@function
asmx_emit_fence:                        // @asmx_emit_fence
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x1, #2
    b.ne	.LBB3_4
// %bb.1:                               // %next.47
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp	x20, :got:atomic_orders
    ldr	x21, [x0, #8]
    mov	x19, x3
    ldr	x20, [x20, :got_lo12:atomic_orders]
    mov	x22, x2
.LBB3_2:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_5
// %bb.3:                               // %next.13.i
                                        //   in Loop: Header=BB3_2 Depth=1
    ldrb	w8, [x20, #21]!
    cbnz	w8, .LBB3_2
    b	.LBB3_8
.LBB3_4:
    mov	w0, #1                          // =0x1
    ret
.LBB3_5:                                // %atomic_record.exit
    cbz	x20, .LBB3_8
// %bb.6:                               // %next.58
    ldrb	w8, [x20, #20]
    cbz	w8, .LBB3_8
// %bb.7:                               // %next.62
    adrp	x1, :got:atomic_fence_ir
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:atomic_fence_ir]
    mov	x3, x20
    bl	asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB3_9
.LBB3_8:
    mov	w0, #1                          // =0x1
.LBB3_9:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_emit_fence, .Lfunc_end3-asmx_emit_fence
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_atomic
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
    .globl	asmx_emit_atomic
    .p2align	2
    .type	asmx_emit_atomic,@function
asmx_emit_atomic:                       // @asmx_emit_atomic
    .cfi_startproc
// %bb.0:                               // %entry
    orr	x8, x1, #0x2
    cmp	x8, #14
    b.ne	.LBB4_7
// %bb.1:                               // %next.103.preheader
    sub	sp, sp, #160
    stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    add	x8, x0, #16
    mov	w9, #2                          // =0x2
.LBB4_2:                                // %next.103
                                        // =>This Inner Loop Header: Depth=1
    ldr	x10, [x8], #16
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB4_10
// %bb.3:                               // %bb.separators
                                        //   in Loop: Header=BB4_2 Depth=1
    add	x9, x9, #2
    cmp	x9, x1
    b.lo	.LBB4_2
// %bb.4:                               // %bb.operation
    adrp	x23, :got:atomic_actions
    ldr	x22, [x0, #88]
    mov	x24, x1
    ldr	x23, [x23, :got_lo12:atomic_actions]
    mov	x21, x4
    mov	x20, x2
    mov	x19, x3
    mov	x25, x0
.LBB4_5:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB4_8
// %bb.6:                               // %next.13.i
                                        //   in Loop: Header=BB4_5 Depth=1
    ldrb	w8, [x23, #17]!
    cbnz	w8, .LBB4_5
    b	.LBB4_10
.LBB4_7:
    mov	w0, #1                          // =0x1
    ret
.LBB4_8:                                // %atomic_record.exit
    cbz	x23, .LBB4_10
// %bb.9:                               // %next.127
    ldrb	w26, [x23, #16]
    cmp	x24, #14
    cset	w8, eq
    cmp	w26, #5
    cset	w9, eq
    eor	w8, w8, w9
    tbz	w8, #0, .LBB4_12
.LBB4_10:
    mov	w0, #1                          // =0x1
.LBB4_11:
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB4_12:                               // %next.138
    adrp	x22, :got:atomic_orders
    ldr	x24, [x25, #72]
    ldr	x22, [x22, :got_lo12:atomic_orders]
.LBB4_13:                               // %next.6.i180
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB4_15
// %bb.14:                              // %next.13.i185
                                        //   in Loop: Header=BB4_13 Depth=1
    ldrb	w8, [x22, #21]!
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB4_13
    b	.LBB4_11
.LBB4_15:                               // %atomic_record.exit190
    cbz	x22, .LBB4_10
// %bb.16:                              // %next.153
    ldrb	w8, [x22, #20]
    cmp	w26, #7
    mov	w0, #1                          // =0x1
    and	w9, w8, #0xfffffffd
    and	w10, w8, #0xfe
    ccmp	w9, #1, #0, eq
    cset	w8, eq
    cmp	w10, #2
    ccmp	w26, #6, #0, eq
    b.eq	.LBB4_11
// %bb.17:                              // %next.153
    tbnz	w8, #0, .LBB4_11
// %bb.18:                              // %next.180
    ldr	x0, [x25, #56]
    add	x1, x19, #2, lsl #12            // =8192
    add	x24, x19, #2, lsl #12           // =8192
    bl	asmx_literal
    cbz	x0, .LBB4_10
// %bb.19:                              // %next.191
    ldr	x24, [x24]
    sub	x8, x24, #1
    eor	x9, x24, x8
    cmp	x9, x8
    b.ls	.LBB4_10
// %bb.20:                              // %next.191.split
    rbit	x8, x24
    clz	x29, x8
    cmp	x29, #3
    b.hi	.LBB4_10
// %bb.21:                              // %bb.operands
    ldr	x0, [x25, #24]
    mov	x1, x19
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_10
// %bb.22:                              // %next.215
    cmp	w26, #6
    mov	x8, x19
    add	x28, x19, #32
    add	x27, x19, #64
    b.ne	.LBB4_27
.LBB4_23:                               // %bb.setup
    ldr	x10, [x20, #16]
    adrp	x12, .LCPI4_0
    adrp	x13, .LCPI4_1
    ldr	q21, [x12, :lo12:.LCPI4_0]
    adrp	x12, .LCPI4_3
    ldr	q7, [x13, :lo12:.LCPI4_1]
    add	x11, x10, #1
    ldr	q18, [x12, :lo12:.LCPI4_3]
    mov	w12, #1                         // =0x1
    dup	v0.2d, x11
    adrp	x11, .LCPI4_2
    lsl	x12, x12, x29
    ldr	q16, [x11, :lo12:.LCPI4_2]
    add	x11, x20, #160
    dup	v5.2d, x10
    mov	v22.16b, v7.16b
    mov	v24.16b, v18.16b
    stp	q7, q21, [sp, #32]              // 32-byte Folded Spill
    ushl	v1.2d, v0.2d, v21.2d
    ushl	v2.2d, v0.2d, v7.2d
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v0.2d, v0.2d, v18.2d
    mov	v23.16b, v16.16b
    stp	q18, q16, [sp]                  // 32-byte Folded Spill
    ushl	v19.2d, v5.2d, v22.2d
    adrp	x10, :got:atomic_widths
    adrp	x1, :got:atomic_address
    uzp1	v1.4s, v2.4s, v1.4s
    fmov	d2, x12
    add	x0, x8, #128
    uzp1	v0.4s, v0.4s, v3.4s
    ushl	v20.2d, v5.2d, v23.2d
    add	x2, x8, #2, lsl #12             // =8192
    mov	x3, xzr
    uzp1	v0.8h, v1.8h, v0.8h
    dup	v1.2d, x8
    ushl	v6.2d, v1.2d, v21.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v16.2d, v1.2d, v16.2d
    xtn	v0.8b, v0.8h
    ushl	v1.2d, v1.2d, v24.2d
    uzp1	v6.4s, v7.4s, v6.4s
    uzp1	v1.4s, v1.4s, v16.4s
    str	d0, [x20, #16]
    ld1r	{ v0.2d }, [x11]
    subs	x11, x24, #1
    ldr	x10, [x10, :got_lo12:atomic_widths]
    dup	v4.2d, x11
    uzp1	v1.8h, v6.8h, v1.8h
    add	x29, x10, x29, lsl #2
    orr	v2.16b, v0.16b, v2.16b
    ushr	v3.2d, v0.2d, #8
    ushl	v17.2d, v0.2d, v23.2d
    ushl	v18.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v21.2d
    mov	v2.d[1], v3.d[1]
    ushl	v3.2d, v5.2d, v21.2d
    ushl	v5.2d, v5.2d, v24.2d
    ushl	v21.2d, v4.2d, v21.2d
    uzp1	v17.4s, v18.4s, v17.4s
    ushl	v18.2d, v4.2d, v22.2d
    xtn	v1.8b, v1.8h
    uzp1	v5.4s, v5.4s, v20.4s
    uzp1	v3.4s, v19.4s, v3.4s
    uzp1	v0.4s, v2.4s, v0.4s
    ushl	v2.2d, v4.2d, v23.2d
    ushl	v4.2d, v4.2d, v24.2d
    uzp1	v2.4s, v4.4s, v2.4s
    uzp1	v4.4s, v18.4s, v21.4s
    uzp1	v3.8h, v3.8h, v5.8h
    uzp1	v0.8h, v0.8h, v17.8h
    uzp1	v2.8h, v4.8h, v2.8h
    xtn	v3.8b, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    str	d0, [x20, #160]
    str	d3, [x8, #8192]
    str	d1, [x8, #8200]
    str	d2, [x8, #8208]
    ldr	x1, [x1, :got_lo12:atomic_address]
    bl	asmx_render
    dup	v0.2d, x24
    dup	v1.2d, x29
    cmp	x24, #1
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8200]
    str	d1, [x19, #8208]
    b.eq	.LBB4_25
// %bb.24:                              // %next.296
    adrp	x1, :got:atomic_endian
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:atomic_endian]
    bl	asmx_render
.LBB4_25:                               // %bb.lower
    cmp	w26, #6
    b.ne	.LBB4_30
// %bb.26:                              // %bb.load_value
    adrp	x1, :got:atomic_load
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    ldr	x1, [x1, :got_lo12:atomic_load]
    b	.LBB4_47
.LBB4_27:                               // %next.217
    ldr	x0, [x25, #40]
    add	x1, x8, #32
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_10
// %bb.28:                              // %next.230
    cmp	w26, #5
    mov	x8, x19
    b.ne	.LBB4_23
// %bb.29:                              // %next.232
    ldr	x0, [x25, #104]
    add	x1, x8, #64
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    mov	x8, x19
    cbnz	w0, .LBB4_10
    b	.LBB4_23
.LBB4_30:                               // %next.307
    dup	v0.2d, x28
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x8, :got:atomic_value_short
    adrp	x9, :got:atomic_value_long
    ldr	x8, [x8, :got_lo12:atomic_value_short]
    cmp	x24, #8
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ldr	x9, [x9, :got_lo12:atomic_value_long]
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    cmp	w26, #5
    b.ne	.LBB4_32
// %bb.31:                              // %bb.compare_exchange
    dup	v0.2d, x27
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x8, :got:atomic_cmp_short
    adrp	x9, :got:atomic_cmp_long
    ldr	x8, [x8, :got_lo12:atomic_cmp_short]
    cmp	x24, #8
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ldr	x9, [x9, :got_lo12:atomic_cmp_long]
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    adrp	x8, :got:atomic_encode_expected
    adrp	x9, :got:atomic_byte_expected
    cmp	x24, #1
    ldr	x8, [x8, :got_lo12:atomic_encode_expected]
    ldr	x9, [x9, :got_lo12:atomic_byte_expected]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    b	.LBB4_33
.LBB4_32:                               // %next.326
    cmp	w26, #7
    b.ne	.LBB4_35
.LBB4_33:                               // %bb.encode
    adrp	x1, :got:atomic_exchange
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:atomic_exchange]
    bl	asmx_render
    adrp	x8, :got:atomic_encode_update
    adrp	x9, :got:atomic_byte_update
    cmp	x24, #1
    ldr	x8, [x8, :got_lo12:atomic_encode_update]
    ldr	x9, [x9, :got_lo12:atomic_byte_update]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    cmp	w26, #7
    b.ne	.LBB4_45
// %bb.34:                              // %bb.commit_store
    adrp	x1, :got:atomic_store
    ldr	x1, [x1, :got_lo12:atomic_store]
    b	.LBB4_50
.LBB4_35:                               // %next.328
    adrp	x1, :got:atomic_start
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:atomic_start]
    bl	asmx_render
    adrp	x8, :got:atomic_decode
    adrp	x9, :got:atomic_byte_decode
    cmp	x24, #1
    ldr	x8, [x8, :got_lo12:atomic_decode]
    ldr	x9, [x9, :got_lo12:atomic_byte_decode]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    mov	x4, x0
    cmp	w26, #2
    mov	w0, #1                          // =0x1
    b.gt	.LBB4_39
// %bb.36:                              // %next.328
    cmp	w26, #1
    b.eq	.LBB4_42
// %bb.37:                              // %next.328
    cmp	w26, #2
    b.ne	.LBB4_11
// %bb.38:                              // %bb.exchange
    adrp	x1, :got:atomic_exchange
    ldr	x1, [x1, :got_lo12:atomic_exchange]
    b	.LBB4_44
.LBB4_39:                               // %next.328
    cmp	w26, #3
    b.eq	.LBB4_43
// %bb.40:                              // %next.328
    cmp	w26, #4
    b.ne	.LBB4_11
// %bb.41:                              // %bb.minimum_maximum
    adrp	x1, :got:atomic_minmax
    ldr	x1, [x1, :got_lo12:atomic_minmax]
    b	.LBB4_44
.LBB4_42:
    adrp	x1, :got:atomic_update
    ldr	x1, [x1, :got_lo12:atomic_update]
    b	.LBB4_44
.LBB4_43:                               // %bb.clear
    adrp	x1, :got:atomic_clear
    ldr	x1, [x1, :got_lo12:atomic_clear]
.LBB4_44:                               // %bb.encode.thread
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x23, #8
    mov	x0, x4
    bl	asmx_render
    adrp	x8, :got:atomic_encode_update
    adrp	x9, :got:atomic_byte_update
    cmp	x24, #1
    ldr	x8, [x8, :got_lo12:atomic_encode_update]
    ldr	x9, [x9, :got_lo12:atomic_byte_update]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
.LBB4_45:                               // %next.421
    dup	v0.2d, x22
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x8, :got:atomic_weak_exchange
    adrp	x9, :got:atomic_strong_exchange
    ldr	x8, [x8, :got_lo12:atomic_weak_exchange]
    cmp	w26, #5
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ldr	x9, [x9, :got_lo12:atomic_strong_exchange]
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    add	x3, x22, #10
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    cmp	w26, #5
    b.ne	.LBB4_51
// %bb.46:                              // %bb.cas_read
    adrp	x1, :got:atomic_cas_read
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:atomic_cas_read]
.LBB4_47:                               // %bb.decode_read
    bl	asmx_render
    adrp	x8, :got:atomic_decode_read
    adrp	x9, :got:atomic_byte_read
    cmp	x24, #1
    ldr	x8, [x8, :got_lo12:atomic_decode_read]
    ldr	x9, [x9, :got_lo12:atomic_byte_read]
    csel	x1, x9, x8, eq
.LBB4_48:                               // %bb.result
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    ldr	x22, [x25, #8]
    mov	x23, x0
    mov	x1, x20
    mov	x2, x21
    mov	x0, x22
    bl	asmx_write_register
    cbz	x0, .LBB4_10
// %bb.49:                              // %next.494
    adrp	x8, :got:atomic_result_short
    adrp	x9, :got:atomic_result_long
    cmp	x24, #8
    ldr	x8, [x8, :got_lo12:atomic_result_short]
    ldr	x9, [x9, :got_lo12:atomic_result_long]
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x23
    mov	x3, xzr
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, :got:atomic_assign
    ldr	x1, [x1, :got_lo12:atomic_assign]
.LBB4_50:                               // %bb.write
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    bl	asmx_render
    ldr	x1, [x20, #8]
    add	x0, x19, #128
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB4_11
.LBB4_51:                               // %next.441
    adrp	x1, :got:atomic_retry
    ldr	x1, [x1, :got_lo12:atomic_retry]
    b	.LBB4_48
.Lfunc_end4:
    .size	asmx_emit_atomic, .Lfunc_end4-asmx_emit_atomic
    .cfi_endproc
                                        // -- End function
    .globl	asmx_declare_atomics            // -- Begin function asmx_declare_atomics
    .p2align	2
    .type	asmx_declare_atomics,@function
asmx_declare_atomics:                   // @asmx_declare_atomics
    .cfi_startproc
// %bb.0:                               // %entry
    cbz	x1, .LBB5_11
// %bb.1:                               // %next.543
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    mov	x20, x0
    adrp	x0, :got:atomic_declarations
    mov	x21, x1
    ldr	x0, [x0, :got_lo12:atomic_declarations]
    mov	x1, x20
    mov	x19, x2
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
// %bb.2:                               // %next.551
    tbz	w21, #1, .LBB5_4
// %bb.3:                               // %next.564
    adrp	x8, :got:atomic_widths
    adrp	x1, :got:atomic_bswap_decl
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x8, [x8, :got_lo12:atomic_widths]
    ldr	x1, [x1, :got_lo12:atomic_bswap_decl]
    mov	x0, x19
    add	x3, x8, #4
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
.LBB5_4:                                // %bb.advance
    tbz	w21, #2, .LBB5_6
// %bb.5:                               // %next.564.1
    adrp	x8, :got:atomic_widths
    adrp	x1, :got:atomic_bswap_decl
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x8, [x8, :got_lo12:atomic_widths]
    ldr	x1, [x1, :got_lo12:atomic_bswap_decl]
    mov	x0, x19
    add	x3, x8, #8
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
.LBB5_6:                                // %bb.advance.1
    tbz	w21, #3, .LBB5_8
// %bb.7:                               // %next.564.2
    adrp	x8, :got:atomic_widths
    adrp	x1, :got:atomic_bswap_decl
    add	x2, x19, #2, lsl #12            // =8192
    ldr	x8, [x8, :got_lo12:atomic_widths]
    ldr	x1, [x1, :got_lo12:atomic_bswap_decl]
    mov	x0, x19
    add	x3, x8, #12
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
.LBB5_8:                                // %bb.advance.2
    mov	w0, wzr
    b	.LBB5_10
.LBB5_9:
    mov	w0, #1                          // =0x1
.LBB5_10:
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.LBB5_11:
    mov	w0, wzr
    ret
.Lfunc_end5:
    .size	asmx_declare_atomics, .Lfunc_end5-asmx_declare_atomics
    .cfi_endproc
                                        // -- End function
    .type	atomic_orders,@object           // @atomic_orders
    .section	.rodata,"a",@progbits
    .globl	atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"
    .size	atomic_orders, 106

    .type	atomic_actions,@object          // @atomic_actions
    .globl	atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"
    .size	atomic_actions, 239

    .type	atomic_widths,@object           // @atomic_widths
    .globl	atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"
    .size	atomic_widths, 16

    .type	atomic_address,@object          // @atomic_address
    .globl	atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"
    .size	atomic_address, 258

    .type	atomic_endian,@object           // @atomic_endian
    .globl	atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"
    .size	atomic_endian, 104

    .type	atomic_value_short,@object      // @atomic_value_short
    .globl	atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"
    .size	atomic_value_short, 39

    .type	atomic_value_long,@object       // @atomic_value_long
    .globl	atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"
    .size	atomic_value_long, 34

    .type	atomic_cmp_short,@object        // @atomic_cmp_short
    .globl	atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"
    .size	atomic_cmp_short, 41

    .type	atomic_cmp_long,@object         // @atomic_cmp_long
    .globl	atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"
    .size	atomic_cmp_long, 36

    .type	atomic_start,@object            // @atomic_start
    .globl	atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"
    .size	atomic_start, 217

    .type	atomic_decode,@object           // @atomic_decode
    .globl	atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"
    .size	atomic_decode, 157

    .type	atomic_byte_decode,@object      // @atomic_byte_decode
    .globl	atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"
    .size	atomic_byte_decode, 48

    .type	atomic_update,@object           // @atomic_update
    .globl	atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"
    .size	atomic_update, 56

    .type	atomic_exchange,@object         // @atomic_exchange
    .globl	atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"
    .size	atomic_exchange, 44

    .type	atomic_clear,@object            // @atomic_clear
    .globl	atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"
    .size	atomic_clear, 98

    .type	atomic_minmax,@object           // @atomic_minmax
    .globl	atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"
    .size	atomic_minmax, 141

    .type	atomic_encode_update,@object    // @atomic_encode_update
    .globl	atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"
    .size	atomic_encode_update, 152

    .type	atomic_byte_update,@object      // @atomic_byte_update
    .globl	atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"
    .size	atomic_byte_update, 45

    .type	atomic_encode_expected,@object  // @atomic_encode_expected
    .globl	atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"
    .size	atomic_encode_expected, 158

    .type	atomic_byte_expected,@object    // @atomic_byte_expected
    .globl	atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"
    .size	atomic_byte_expected, 50

    .type	atomic_weak_exchange,@object    // @atomic_weak_exchange
    .globl	atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_weak_exchange, 110

    .type	atomic_strong_exchange,@object  // @atomic_strong_exchange
    .globl	atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_strong_exchange, 105

    .type	atomic_retry,@object            // @atomic_retry
    .globl	atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"
    .size	atomic_retry, 214

    .type	atomic_cas_read,@object         // @atomic_cas_read
    .globl	atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"
    .size	atomic_cas_read, 71

    .type	atomic_load,@object             // @atomic_load
    .globl	atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_load, 73

    .type	atomic_store,@object            // @atomic_store
    .globl	atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_store, 66

    .type	atomic_decode_read,@object      // @atomic_decode_read
    .globl	atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"
    .size	atomic_decode_read, 165

    .type	atomic_byte_read,@object        // @atomic_byte_read
    .globl	atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"
    .size	atomic_byte_read, 52

    .type	atomic_result_short,@object     // @atomic_result_short
    .globl	atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"
    .size	atomic_result_short, 51

    .type	atomic_result_long,@object      // @atomic_result_long
    .globl	atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"
    .size	atomic_result_long, 47

    .type	atomic_assign,@object           // @atomic_assign
    .globl	atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"
    .size	atomic_assign, 40

    .type	atomic_fence_ir,@object         // @atomic_fence_ir
    .globl	atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"
    .size	atomic_fence_ir, 12

    .type	atomic_declarations,@object     // @atomic_declarations
    .globl	atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"
    .size	atomic_declarations, 87

    .type	atomic_bswap_decl,@object       // @atomic_bswap_decl
    .globl	atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"
    .size	atomic_bswap_decl, 31

    .section	".note.GNU-stack","",@progbits
