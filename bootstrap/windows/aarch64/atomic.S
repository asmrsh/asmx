    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	atomic_record;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	atomic_record                   // -- Begin function atomic_record
    .p2align	2
atomic_record:                          // @atomic_record
.seh_proc atomic_record
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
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
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	atomic_type;
    .scl	2;
    .type	32;
    .endef
    .globl	atomic_type                     // -- Begin function atomic_type
    .p2align	2
atomic_type:                            // @atomic_type
// %bb.0:                               // %entry
    adrp	x8, atomic_widths
    add	x8, x8, :lo12:atomic_widths
    add	x0, x8, x0, lsl #2
    ret
                                        // -- End function
    .def	atomic_write;
    .scl	2;
    .type	32;
    .endef
    .globl	atomic_write                    // -- Begin function atomic_write
    .p2align	2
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
                                        // -- End function
    .def	asmx_emit_fence;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_emit_fence                 // -- Begin function asmx_emit_fence
    .p2align	2
asmx_emit_fence:                        // @asmx_emit_fence
.seh_proc asmx_emit_fence
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    cmp	x1, #2
    b.ne	.LBB3_7
// %bb.1:                               // %next.47
    ldr	x21, [x0, #8]
    mov	x19, x3
    mov	x22, x2
    adrp	x20, atomic_orders
    add	x20, x20, :lo12:atomic_orders
.LBB3_2:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_4
// %bb.3:                               // %next.13.i
                                        //   in Loop: Header=BB3_2 Depth=1
    ldrb	w8, [x20, #21]!
    cbnz	w8, .LBB3_2
    b	.LBB3_7
.LBB3_4:                                // %atomic_record.exit
    cbz	x20, .LBB3_7
// %bb.5:                               // %next.58
    ldrb	w8, [x20, #20]
    cbz	w8, .LBB3_7
// %bb.6:                               // %next.62
    adrp	x1, atomic_fence_ir
    add	x1, x1, :lo12:atomic_fence_ir
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    mov	x3, x20
    bl	asmx_render
    ldr	x1, [x22, #8]
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB3_8
.LBB3_7:
    mov	w0, #1                          // =0x1
.LBB3_8:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_emit_atomic:                       // @asmx_emit_atomic
.seh_proc asmx_emit_atomic
// %bb.0:                               // %entry
    sub	sp, sp, #160
    .seh_stackalloc	160
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x28, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x27, 128
    str	x30, [sp, #144]                 // 8-byte Spill
    .seh_save_reg	x30, 144
    .seh_endprologue
    orr	x8, x1, #0x2
    cmp	x8, #14
    b.ne	.LBB4_9
// %bb.1:                               // %next.103.preheader
    add	x8, x0, #16
    mov	w9, #2                          // =0x2
.LBB4_2:                                // %next.103
                                        // =>This Inner Loop Header: Depth=1
    ldr	x10, [x8], #16
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB4_9
// %bb.3:                               // %bb.separators
                                        //   in Loop: Header=BB4_2 Depth=1
    add	x9, x9, #2
    cmp	x9, x1
    b.lo	.LBB4_2
// %bb.4:                               // %bb.operation
    ldr	x22, [x0, #88]
    mov	x24, x1
    mov	x21, x4
    mov	x20, x2
    mov	x19, x3
    mov	x25, x0
    adrp	x23, atomic_actions
    add	x23, x23, :lo12:atomic_actions
.LBB4_5:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB4_7
// %bb.6:                               // %next.13.i
                                        //   in Loop: Header=BB4_5 Depth=1
    ldrb	w8, [x23, #17]!
    cbnz	w8, .LBB4_5
    b	.LBB4_9
.LBB4_7:                                // %atomic_record.exit
    cbz	x23, .LBB4_9
// %bb.8:                               // %next.127
    ldrb	w26, [x23, #16]
    cmp	x24, #14
    cset	w8, eq
    cmp	w26, #5
    cset	w9, eq
    eor	w8, w8, w9
    tbz	w8, #0, .LBB4_11
.LBB4_9:
    mov	w0, #1                          // =0x1
.LBB4_10:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #144]                 // 8-byte Reload
    .seh_save_reg	x30, 144
    ldp	x27, x28, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #160
    .seh_stackalloc	160
    .seh_endepilogue
    ret
.LBB4_11:                               // %next.138
    ldr	x24, [x25, #72]
    adrp	x22, atomic_orders
    add	x22, x22, :lo12:atomic_orders
.LBB4_12:                               // %next.6.i180
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB4_14
// %bb.13:                              // %next.13.i185
                                        //   in Loop: Header=BB4_12 Depth=1
    ldrb	w8, [x22, #21]!
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB4_12
    b	.LBB4_10
.LBB4_14:                               // %atomic_record.exit190
    cbz	x22, .LBB4_9
// %bb.15:                              // %next.153
    ldrb	w8, [x22, #20]
    cmp	w26, #7
    mov	w0, #1                          // =0x1
    and	w9, w8, #0xfffffffd
    and	w10, w8, #0xfe
    ccmp	w9, #1, #0, eq
    cset	w8, eq
    cmp	w10, #2
    ccmp	w26, #6, #0, eq
    b.eq	.LBB4_10
// %bb.16:                              // %next.153
    tbnz	w8, #0, .LBB4_10
// %bb.17:                              // %next.180
    ldr	x0, [x25, #56]
    add	x1, x19, #2, lsl #12            // =8192
    add	x24, x19, #2, lsl #12           // =8192
    bl	asmx_literal
    cbz	x0, .LBB4_9
// %bb.18:                              // %next.191
    ldr	x24, [x24]
    sub	x8, x24, #1
    eor	x9, x24, x8
    cmp	x9, x8
    b.ls	.LBB4_9
// %bb.19:                              // %next.191.split
    rbit	x8, x24
    clz	x27, x8
    cmp	x27, #3
    b.hi	.LBB4_9
// %bb.20:                              // %bb.operands
    ldr	x0, [x25, #24]
    mov	x1, x19
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_9
// %bb.21:                              // %next.215
    cmp	w26, #6
    mov	x8, x19
    add	x28, x19, #32
    add	x9, x19, #64
    str	x9, [sp, #152]                  // 8-byte Spill
    b.ne	.LBB4_26
.LBB4_22:                               // %bb.setup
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
    lsl	x12, x12, x27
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
    adrp	x9, atomic_widths
    add	x9, x9, :lo12:atomic_widths
    uzp1	v1.4s, v2.4s, v1.4s
    fmov	d2, x12
    adrp	x1, atomic_address
    add	x1, x1, :lo12:atomic_address
    uzp1	v0.4s, v0.4s, v3.4s
    ushl	v20.2d, v5.2d, v23.2d
    add	x0, x8, #128
    add	x2, x8, #2, lsl #12             // =8192
    mov	x3, xzr
    add	x27, x9, x27, lsl #2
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
    dup	v4.2d, x11
    uzp1	v1.8h, v6.8h, v1.8h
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
    bl	asmx_render
    dup	v0.2d, x24
    dup	v1.2d, x27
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
    b.eq	.LBB4_24
// %bb.23:                              // %next.296
    adrp	x1, atomic_endian
    add	x1, x1, :lo12:atomic_endian
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
.LBB4_24:                               // %bb.lower
    cmp	w26, #6
    b.ne	.LBB4_29
// %bb.25:                              // %bb.load_value
    adrp	x1, atomic_load
    add	x1, x1, :lo12:atomic_load
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    b	.LBB4_46
.LBB4_26:                               // %next.217
    ldr	x0, [x25, #40]
    add	x1, x8, #32
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_9
// %bb.27:                              // %next.230
    cmp	w26, #5
    mov	x8, x19
    b.ne	.LBB4_22
// %bb.28:                              // %next.232
    ldr	x0, [x25, #104]
    add	x1, x8, #64
    mov	x2, x20
    mov	x3, x21
    bl	asmx_read_operand
    mov	x8, x19
    cbnz	w0, .LBB4_9
    b	.LBB4_22
.LBB4_29:                               // %next.307
    dup	v0.2d, x28
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x8, atomic_value_short
    add	x8, x8, :lo12:atomic_value_short
    adrp	x9, atomic_value_long
    add	x9, x9, :lo12:atomic_value_long
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    cmp	x24, #8
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    csel	x1, x9, x8, eq
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    cmp	w26, #5
    b.ne	.LBB4_31
// %bb.30:                              // %bb.compare_exchange
    ldr	x8, [sp, #152]                  // 8-byte Reload
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x9, atomic_cmp_long
    add	x9, x9, :lo12:atomic_cmp_long
    dup	v0.2d, x8
    adrp	x8, atomic_cmp_short
    add	x8, x8, :lo12:atomic_cmp_short
    cmp	x24, #8
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    adrp	x8, atomic_encode_expected
    add	x8, x8, :lo12:atomic_encode_expected
    cmp	x24, #1
    adrp	x9, atomic_byte_expected
    add	x9, x9, :lo12:atomic_byte_expected
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    b	.LBB4_32
.LBB4_31:                               // %next.326
    cmp	w26, #7
    b.ne	.LBB4_34
.LBB4_32:                               // %bb.encode
    adrp	x1, atomic_exchange
    add	x1, x1, :lo12:atomic_exchange
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, atomic_encode_update
    add	x8, x8, :lo12:atomic_encode_update
    cmp	x24, #1
    adrp	x9, atomic_byte_update
    add	x9, x9, :lo12:atomic_byte_update
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    cmp	w26, #7
    b.ne	.LBB4_44
// %bb.33:                              // %bb.commit_store
    adrp	x1, atomic_store
    add	x1, x1, :lo12:atomic_store
    b	.LBB4_49
.LBB4_34:                               // %next.328
    adrp	x1, atomic_start
    add	x1, x1, :lo12:atomic_start
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, atomic_decode
    add	x8, x8, :lo12:atomic_decode
    cmp	x24, #1
    adrp	x9, atomic_byte_decode
    add	x9, x9, :lo12:atomic_byte_decode
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    mov	x4, x0
    cmp	w26, #2
    mov	w0, #1                          // =0x1
    b.gt	.LBB4_38
// %bb.35:                              // %next.328
    cmp	w26, #1
    b.eq	.LBB4_41
// %bb.36:                              // %next.328
    cmp	w26, #2
    b.ne	.LBB4_10
// %bb.37:                              // %bb.exchange
    adrp	x1, atomic_exchange
    add	x1, x1, :lo12:atomic_exchange
    b	.LBB4_43
.LBB4_38:                               // %next.328
    cmp	w26, #3
    b.eq	.LBB4_42
// %bb.39:                              // %next.328
    cmp	w26, #4
    b.ne	.LBB4_10
// %bb.40:                              // %bb.minimum_maximum
    adrp	x1, atomic_minmax
    add	x1, x1, :lo12:atomic_minmax
    b	.LBB4_43
.LBB4_41:
    adrp	x1, atomic_update
    add	x1, x1, :lo12:atomic_update
    b	.LBB4_43
.LBB4_42:                               // %bb.clear
    adrp	x1, atomic_clear
    add	x1, x1, :lo12:atomic_clear
.LBB4_43:                               // %bb.encode.thread
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x23, #8
    mov	x0, x4
    bl	asmx_render
    adrp	x8, atomic_encode_update
    add	x8, x8, :lo12:atomic_encode_update
    cmp	x24, #1
    adrp	x9, atomic_byte_update
    add	x9, x9, :lo12:atomic_byte_update
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
.LBB4_44:                               // %next.421
    dup	v0.2d, x22
    ldp	q2, q1, [sp, #32]               // 32-byte Folded Reload
    ldp	q4, q3, [sp]                    // 32-byte Folded Reload
    adrp	x8, atomic_weak_exchange
    add	x8, x8, :lo12:atomic_weak_exchange
    cmp	w26, #5
    adrp	x10, atomic_strong_exchange
    add	x10, x10, :lo12:atomic_strong_exchange
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    csel	x1, x10, x8, eq
    add	x2, x19, #2, lsl #12            // =8192
    add	x3, x22, #10
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8216]
    bl	asmx_render
    cmp	w26, #5
    b.ne	.LBB4_50
// %bb.45:                              // %bb.cas_read
    adrp	x1, atomic_cas_read
    add	x1, x1, :lo12:atomic_cas_read
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
.LBB4_46:                               // %bb.decode_read
    bl	asmx_render
    adrp	x8, atomic_decode_read
    add	x8, x8, :lo12:atomic_decode_read
    cmp	x24, #1
    adrp	x9, atomic_byte_read
    add	x9, x9, :lo12:atomic_byte_read
    csel	x1, x9, x8, eq
.LBB4_47:                               // %bb.result
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    ldr	x22, [x25, #8]
    mov	x23, x0
    mov	x1, x20
    mov	x2, x21
    mov	x0, x22
    bl	asmx_write_register
    cbz	x0, .LBB4_9
// %bb.48:                              // %next.494
    adrp	x8, atomic_result_short
    add	x8, x8, :lo12:atomic_result_short
    cmp	x24, #8
    adrp	x9, atomic_result_long
    add	x9, x9, :lo12:atomic_result_long
    add	x2, x19, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x0, x23
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, atomic_assign
    add	x1, x1, :lo12:atomic_assign
.LBB4_49:                               // %bb.write
    add	x2, x19, #2, lsl #12            // =8192
    mov	x3, x22
    bl	asmx_render
    ldr	x1, [x20, #8]
    add	x0, x19, #128
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB4_10
.LBB4_50:                               // %next.441
    adrp	x1, atomic_retry
    add	x1, x1, :lo12:atomic_retry
    b	.LBB4_47
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_declare_atomics;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_declare_atomics            // -- Begin function asmx_declare_atomics
    .p2align	2
asmx_declare_atomics:                   // @asmx_declare_atomics
.seh_proc asmx_declare_atomics
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    cbz	x1, .LBB5_8
// %bb.1:                               // %next.543
    mov	x20, x0
    mov	x21, x1
    adrp	x0, atomic_declarations
    add	x0, x0, :lo12:atomic_declarations
    mov	x1, x20
    mov	x19, x2
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
// %bb.2:                               // %next.551
    tbz	w21, #1, .LBB5_4
// %bb.3:                               // %next.564
    adrp	x1, atomic_bswap_decl
    add	x1, x1, :lo12:atomic_bswap_decl
    adrp	x3, atomic_widths+4
    add	x3, x3, :lo12:atomic_widths+4
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
.LBB5_4:                                // %bb.advance
    tbz	w21, #2, .LBB5_6
// %bb.5:                               // %next.564.1
    adrp	x1, atomic_bswap_decl
    add	x1, x1, :lo12:atomic_bswap_decl
    adrp	x3, atomic_widths+8
    add	x3, x3, :lo12:atomic_widths+8
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    bl	asmx_render
    mov	x0, x19
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB5_9
.LBB5_6:                                // %bb.advance.1
    tbz	w21, #3, .LBB5_8
// %bb.7:                               // %next.564.2
    adrp	x1, atomic_bswap_decl
    add	x1, x1, :lo12:atomic_bswap_decl
    adrp	x3, atomic_widths+12
    add	x3, x3, :lo12:atomic_widths+12
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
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
.LBB5_10:                               // %common.ret
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	atomic_orders                   // @atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"

    .globl	atomic_actions                  // @atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"

    .globl	atomic_widths                   // @atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"

    .globl	atomic_address                  // @atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"

    .globl	atomic_endian                   // @atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"

    .globl	atomic_value_short              // @atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"

    .globl	atomic_value_long               // @atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"

    .globl	atomic_cmp_short                // @atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"

    .globl	atomic_cmp_long                 // @atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"

    .globl	atomic_start                    // @atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"

    .globl	atomic_decode                   // @atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"

    .globl	atomic_byte_decode              // @atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"

    .globl	atomic_update                   // @atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"

    .globl	atomic_exchange                 // @atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"

    .globl	atomic_clear                    // @atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"

    .globl	atomic_minmax                   // @atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"

    .globl	atomic_encode_update            // @atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"

    .globl	atomic_byte_update              // @atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"

    .globl	atomic_encode_expected          // @atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"

    .globl	atomic_byte_expected            // @atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"

    .globl	atomic_weak_exchange            // @atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	atomic_strong_exchange          // @atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	atomic_retry                    // @atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"

    .globl	atomic_cas_read                 // @atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"

    .globl	atomic_load                     // @atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	atomic_store                    // @atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	atomic_decode_read              // @atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"

    .globl	atomic_byte_read                // @atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"

    .globl	atomic_result_short             // @atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"

    .globl	atomic_result_long              // @atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"

    .globl	atomic_assign                   // @atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"

    .globl	atomic_fence_ir                 // @atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"

    .globl	atomic_declarations             // @atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"

    .globl	atomic_bswap_decl               // @atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"

