    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	native_atomic_punct;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	native_atomic_punct             // -- Begin function native_atomic_punct
    .p2align	2
native_atomic_punct:                    // @native_atomic_punct
// %bb.0:                               // %entry
    ldr	x8, [x0, x1, lsl #3]
    ldrb	w8, [x8]
    cmp	x2, x8
    cset	w0, eq
    ret
                                        // -- End function
    .def	native_atomic_order;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_order             // -- Begin function native_atomic_order
    .p2align	2
native_atomic_order:                    // @native_atomic_order
// %bb.0:                               // %entry
    sub	x8, x0, #1
    cmp	x8, #3
    b.hi	.LBB1_2
// %bb.1:                               // %switch.lookup
    adrp	x9, .Lswitch.table.asmx_native_atomic_emit
    add	x9, x9, :lo12:.Lswitch.table.asmx_native_atomic_emit
    ldr	x0, [x9, x8, lsl #3]
    ret
.LBB1_2:
    adrp	x0, native_atomic_relaxed
    add	x0, x0, :lo12:native_atomic_relaxed
    ret
                                        // -- End function
    .def	asmx_native_atomic_emit;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_native_atomic_emit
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
    .globl	asmx_native_atomic_emit
    .p2align	2
asmx_native_atomic_emit:                // @asmx_native_atomic_emit
.seh_proc asmx_native_atomic_emit
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    adrp	x10, native_atomic_sizes
    add	x10, x10, :lo12:native_atomic_sizes
    mov	x8, x3
    sub	x9, x6, #1
    ldr	x21, [sp, #32]
    add	x3, x10, x5, lsl #1
    mov	x20, x7
    mov	x19, x1
    cmp	x9, #3
    b.hi	.LBB2_2
// %bb.1:                               // %switch.lookup
    adrp	x10, .Lswitch.table.asmx_native_atomic_emit
    add	x10, x10, :lo12:.Lswitch.table.asmx_native_atomic_emit
    ldr	x9, [x10, x9, lsl #3]
    b	.LBB2_3
.LBB2_2:
    adrp	x9, native_atomic_relaxed
    add	x9, x9, :lo12:native_atomic_relaxed
.LBB2_3:                                // %native_atomic_order.exit
    adrp	x10, .LCPI2_0
    dup	v0.2d, x9
    adrp	x9, .LCPI2_1
    ldr	q1, [x10, :lo12:.LCPI2_0]
    adrp	x10, .LCPI2_2
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldrb	w10, [x2]
    adrp	x9, .LCPI2_3
    ushl	v5.2d, v0.2d, v1.2d
    ushl	v6.2d, v0.2d, v2.2d
    ldr	q4, [x9, :lo12:.LCPI2_3]
    cmp	w10, #48
    adrp	x9, native_atomic_ignored
    add	x9, x9, :lo12:native_atomic_ignored
    csel	x9, x9, x2, eq
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v16.2d, x9
    dup	v17.2d, x8
    uzp1	v5.4s, v6.4s, v5.4s
    dup	v6.2d, x4
    adrp	x1, native_atomic_head
    add	x1, x1, :lo12:native_atomic_head
    uzp1	v0.4s, v0.4s, v7.4s
    mov	x2, x19
    ushl	v7.2d, v16.2d, v1.2d
    ushl	v18.2d, v16.2d, v2.2d
    ushl	v19.2d, v16.2d, v3.2d
    ushl	v16.2d, v16.2d, v4.2d
    ushl	v20.2d, v17.2d, v1.2d
    ushl	v21.2d, v17.2d, v2.2d
    ushl	v22.2d, v17.2d, v3.2d
    ushl	v17.2d, v17.2d, v4.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v4.2d, v6.2d, v4.2d
    uzp1	v6.4s, v16.4s, v19.4s
    uzp1	v7.4s, v18.4s, v7.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v16.4s, v17.4s, v22.4s
    uzp1	v17.4s, v21.4s, v20.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v2.8h, v7.8h, v6.8h
    xtn	v0.8b, v0.8h
    uzp1	v4.8h, v17.8h, v16.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    stp	d3, d1, [x19, #16]
    bl	asmx_render
    adrp	x1, native_atomic_argument
    add	x1, x1, :lo12:native_atomic_argument
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
    cbz	x21, .LBB2_5
// %bb.4:                               // %next.92
    adrp	x1, native_atomic_argument
    add	x1, x1, :lo12:native_atomic_argument
    mov	x2, x19
    mov	x3, x21
    bl	asmx_render
.LBB2_5:                                // %bb.finish
    adrp	x1, native_atomic_newline
    add	x1, x1, :lo12:native_atomic_newline
    mov	x2, x19
    mov	x3, xzr
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_atomic_rv_order;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_rv_order          // -- Begin function native_atomic_rv_order
    .p2align	2
native_atomic_rv_order:                 // @native_atomic_rv_order
.seh_proc native_atomic_rv_order
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    ldrb	w8, [x0]
    cbz	w8, .LBB3_3
// %bb.1:                               // %next.117
    adrp	x1, native_atomic_rv_aq
    add	x1, x1, :lo12:native_atomic_rv_aq
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB3_4
// %bb.2:
    mov	w0, #1                          // =0x1
    b	.LBB3_7
.LBB3_3:
    mov	x0, xzr
    b	.LBB3_7
.LBB3_4:                                // %next.125
    adrp	x1, native_atomic_rv_rl
    add	x1, x1, :lo12:native_atomic_rv_rl
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB3_6
// %bb.5:
    mov	w0, #2                          // =0x2
    b	.LBB3_7
.LBB3_6:                                // %next.133
    adrp	x1, native_atomic_rv_aqrl
    add	x1, x1, :lo12:native_atomic_rv_aqrl
    mov	x0, x19
    bl	asmx_streq
    mov	w8, #3                          // =0x3
    cmp	x0, #0
    csinv	x0, x8, xzr, ne
.LBB3_7:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_atomic_fence_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_operand     // -- Begin function native_atomic_fence_operand
    .p2align	2
native_atomic_fence_operand:            // @native_atomic_fence_operand
.seh_proc native_atomic_fence_operand
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x0
    adrp	x21, native_atomic_fence_rv
    add	x21, x21, :lo12:native_atomic_fence_rv
    mov	w19, #1                         // =0x1
.LBB4_1:                                // %next.152
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB4_4
// %bb.2:                               // %next.159
                                        //   in Loop: Header=BB4_1 Depth=1
    ldrb	w8, [x21, #5]!
    add	x19, x19, #1
    cbnz	w8, .LBB4_1
// %bb.3:
    mov	x19, xzr
.LBB4_4:                                // %common.ret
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
    .def	native_atomic_fence_riscv;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_riscv       // -- Begin function native_atomic_fence_riscv
    .p2align	2
native_atomic_fence_riscv:              // @native_atomic_fence_riscv
.seh_proc native_atomic_fence_riscv
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    ldr	x23, [x2]
    mov	x19, x1
    mov	x20, x0
    adrp	x1, native_atomic_rv_tso
    add	x1, x1, :lo12:native_atomic_rv_tso
    mov	x22, x3
    mov	x0, x23
    mov	x21, x2
    bl	asmx_streq
    cbz	x0, .LBB5_3
// %bb.1:                               // %bb.ordering_tso
    cmp	x22, #1
    b.ne	.LBB5_19
// %bb.2:
    adrp	x3, native_atomic_acqrel
    add	x3, x3, :lo12:native_atomic_acqrel
    b	.LBB5_18
.LBB5_3:                                // %next.180
    adrp	x1, native_atomic_fence
    add	x1, x1, :lo12:native_atomic_fence
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB5_20
// %bb.4:                               // %next.188
    cmp	x22, #1
    b.eq	.LBB5_17
// %bb.5:                               // %next.188
    cmp	x22, #4
    b.ne	.LBB5_19
// %bb.6:                               // %next.196
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_19
// %bb.7:                               // %next.203
    ldr	x22, [x21, #8]
    adrp	x23, native_atomic_fence_rv
    add	x23, x23, :lo12:native_atomic_fence_rv
    mov	w24, #3                         // =0x3
.LBB5_8:                                // %next.152.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x23
    bl	asmx_streq
    cbnz	x0, .LBB5_10
// %bb.9:                               // %next.159.i
                                        //   in Loop: Header=BB5_8 Depth=1
    ldrb	w8, [x23, #5]!
    sub	x24, x24, #1
    cbnz	w8, .LBB5_8
    b	.LBB5_20
.LBB5_10:                               // %native_atomic_fence_operand.exit
    cmp	x24, #4
    b.eq	.LBB5_19
// %bb.11:                              // %next.210
    ldr	x21, [x21, #24]
    adrp	x22, native_atomic_fence_rv
    add	x22, x22, :lo12:native_atomic_fence_rv
    mov	w23, #3                         // =0x3
.LBB5_12:                               // %next.152.i26
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_14
// %bb.13:                              // %next.159.i32
                                        //   in Loop: Header=BB5_12 Depth=1
    ldrb	w8, [x22, #5]!
    sub	x23, x23, #1
    cbnz	w8, .LBB5_12
    b	.LBB5_20
.LBB5_14:                               // %native_atomic_fence_operand.exit38
    cmp	x23, #4
    b.eq	.LBB5_19
// %bb.15:                              // %next.217
    cmp	x24, #0
    cset	w8, eq
    cmp	x23, #0
    cset	w9, ne
    cmp	w8, w9
    b.eq	.LBB5_19
// %bb.16:                              // %next.226
    cmp	x24, #3
    ccmp	x23, #1, #0, eq
    cset	w8, eq
    cmp	x24, #1
    cset	w9, eq
    cmp	x23, #2
    cset	w10, eq
    ands	w9, w9, w10
    adrp	x10, native_atomic_release
    add	x10, x10, :lo12:native_atomic_release
    orr	w8, w9, w8
    adrp	x9, native_atomic_acquire
    add	x9, x9, :lo12:native_atomic_acquire
    csel	x3, x10, x9, ne
    tbnz	w8, #0, .LBB5_18
.LBB5_17:                               // %bb.sequential.i
    adrp	x3, native_atomic_seq
    add	x3, x3, :lo12:native_atomic_seq
.LBB5_18:                               // %native_atomic_order.exit
    adrp	x1, native_atomic_fence_ir
    add	x1, x1, :lo12:native_atomic_fence_ir
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB5_20
.LBB5_19:
    mov	x0, xzr
.LBB5_20:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_rv_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_rv_atomic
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
    .globl	asmx_lower_rv_atomic
    .p2align	2
asmx_lower_rv_atomic:                   // @asmx_lower_rv_atomic
.seh_proc asmx_lower_rv_atomic
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
    ldr	x22, [x2]
    movi	d0, #0x0000000000ffff
    mov	w9, #28001                      // =0x6d61
    ldr	h1, [x22]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB6_4
// %bb.1:                               // %bb.operation
    sub	x25, x3, #8
    cmp	x25, #1
    b.ls	.LBB6_5
.LBB6_2:
    mov	x0, xzr
.LBB6_3:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB6_4:                                // %next.277
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    b	native_atomic_fence_riscv
.LBB6_5:                                // %next.299.preheader
    adrp	x23, native_atomic_rv
    add	x23, x23, :lo12:native_atomic_rv
    mov	x28, x3
    mov	x27, x2
    mov	x21, x0
    mov	x26, x4
    mov	x19, x1
    add	x20, x23, #8
    b	.LBB6_7
.LBB6_6:                                // %bb.advance
                                        //   in Loop: Header=BB6_7 Depth=1
    ldrb	w8, [x20, #9]!
    mov	x23, x20
    add	x20, x20, #8
    cbz	w8, .LBB6_2
.LBB6_7:                                // %next.299
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    bl	strlen
    mov	x24, x0
    mov	x0, x22
    mov	x1, x23
    mov	x2, x24
    bl	strncmp
    cbnz	w0, .LBB6_6
// %bb.8:                               // %next.311
                                        //   in Loop: Header=BB6_7 Depth=1
    add	x23, x22, x24
    ldrb	w8, [x23]
    cmp	w8, #46
    b.ne	.LBB6_6
// %bb.9:                               // %bb.size
    ldrb	w10, [x23, #1]
    mov	x0, xzr
    cmp	w10, #103
    b.gt	.LBB6_14
// %bb.10:                              // %bb.size
    cmp	w10, #98
    mov	x1, x19
    mov	x8, x27
    mov	x9, x28
    b.eq	.LBB6_17
// %bb.11:                              // %bb.size
    cmp	w10, #100
    b.ne	.LBB6_3
// %bb.12:                              // %bb.double
    cmp	x26, #11
    b.eq	.LBB6_2
// %bb.13:
    mov	w22, #1                         // =0x1
    mov	w0, #3                          // =0x3
    b	.LBB6_19
.LBB6_14:                               // %bb.size
    cmp	w10, #119
    mov	x1, x19
    mov	x8, x27
    mov	x9, x28
    b.eq	.LBB6_18
// %bb.15:                              // %bb.size
    cmp	w10, #104
    b.ne	.LBB6_3
// %bb.16:                              // %bb.half
    mov	w22, wzr
    mov	w0, #1                          // =0x1
    b	.LBB6_19
.LBB6_17:
    mov	w22, wzr
    b	.LBB6_19
.LBB6_18:                               // %bb.word
    mov	w22, wzr
    mov	w0, #2                          // =0x2
.LBB6_19:                               // %bb.syntax
    ldurb	w10, [x23, #2]
    cbz	w10, .LBB6_22
// %bb.20:                              // %next.117.i
    mov	x24, x0
    adrp	x1, native_atomic_rv_aq
    add	x1, x1, :lo12:native_atomic_rv_aq
    add	x0, x23, #2
    bl	asmx_streq
    cbz	x0, .LBB6_23
// %bb.21:
    mov	w23, #1                         // =0x1
    b	.LBB6_27
.LBB6_22:
    mov	x23, xzr
    b	.LBB6_28
.LBB6_23:                               // %next.125.i
    adrp	x1, native_atomic_rv_rl
    add	x1, x1, :lo12:native_atomic_rv_rl
    add	x0, x23, #2
    bl	asmx_streq
    cbz	x0, .LBB6_25
// %bb.24:
    mov	w23, #2                         // =0x2
    b	.LBB6_27
.LBB6_25:                               // %next.133.i
    adrp	x1, native_atomic_rv_aqrl
    add	x1, x1, :lo12:native_atomic_rv_aqrl
    add	x0, x23, #2
    bl	asmx_streq
    cbz	x0, .LBB6_3
// %bb.26:
    mov	w23, #3                         // =0x3
.LBB6_27:                               // %next.339
    mov	x1, x19
    mov	x0, x24
    mov	x8, x27
    mov	x9, x28
.LBB6_28:                               // %next.339
    ldr	x10, [x8, #16]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB6_2
// %bb.29:                              // %next.346
    ldr	x10, [x8, #32]
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB6_2
// %bb.30:                              // %next.353
    lsl	x28, x9, #3
    add	x9, x8, x28
    ldur	x10, [x9, #-24]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	.LBB6_2
// %bb.31:                              // %next.363
    ldur	x9, [x9, #-8]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB6_2
// %bb.32:                              // %next.373
    str	x0, [sp, #104]                  // 8-byte Spill
    cbz	x25, .LBB6_35
// %bb.33:                              // %next.375
    ldr	x0, [x8, #40]
    bl	asmx_literal
    cbz	x0, .LBB6_3
// %bb.34:                              // %next.384
    ldr	x9, [x19]
    mov	x8, x27
    cbnz	x9, .LBB6_2
.LBB6_35:                               // %bb.operands
    ldr	x0, [x8, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB6_3
// %bb.36:                              // %next.395
    mov	x24, x0
    ldr	x0, [x27, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB6_3
// %bb.37:                              // %next.402
    add	x8, x27, x28
    mov	x25, x0
    ldur	x0, [x8, #-16]
    bl	asmx_rv_register
    cbz	x0, .LBB6_3
// %bb.38:                              // %next.414
    ldrb	w8, [x20, #8]
    ldr	x5, [sp, #104]                  // 8-byte Reload
    mov	x3, x0
    mov	x0, x21
    mov	x1, x19
    mov	x2, x24
    cmp	w8, #2
    mov	x4, x25
    mov	x6, x23
    csel	x8, x24, xzr, eq
    mov	x7, x20
    str	x8, [sp]
    bl	asmx_native_atomic_emit
    ldrb	w8, [x24]
    cmp	w8, #48
    csinc	w8, w22, wzr, ne
    tbnz	w8, #0, .LBB6_41
// %bb.39:                              // %next.452
    adrp	x8, .LCPI6_0
    dup	v0.2d, x24
    adrp	x9, .LCPI6_1
    adrp	x10, .LCPI6_2
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_3
    ldr	q2, [x9, :lo12:.LCPI6_1]
    ldr	q3, [x10, :lo12:.LCPI6_2]
    ldr	q4, [x8, :lo12:.LCPI6_3]
    ushl	v1.2d, v0.2d, v1.2d
    ldr	x8, [sp, #104]                  // 8-byte Reload
    mov	w9, #-8                         // =0xfffffff8
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    lsl	w8, w9, w8
    mov	x2, x19
    adrp	x1, native_atomic_extend
    add	x1, x1, :lo12:native_atomic_extend
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    add	w8, w8, #64
    uzp1	v0.8h, v1.8h, v0.8h
    mov	v2.b[0], w8
    xtn	v0.8b, v0.8h
    stp	d2, d0, [x19]
    bl	asmx_render
    cmp	x26, #11
    b.ne	.LBB6_41
// %bb.40:                              // %next.475
    adrp	x1, native_atomic_32
    add	x1, x1, :lo12:native_atomic_32
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB6_41:
    mov	w0, #1                          // =0x1
    b	.LBB6_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_atomic_fence_a64;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_a64         // -- Begin function native_atomic_fence_a64
    .p2align	2
native_atomic_fence_a64:                // @native_atomic_fence_a64
.seh_proc native_atomic_fence_a64
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    cmp	x3, #2
    b.ne	.LBB7_8
// %bb.1:                               // %next.494
    ldr	x21, [x2, #8]
    adrp	x22, native_atomic_fence_arm
    add	x22, x22, :lo12:native_atomic_fence_arm
    mov	x19, x1
    mov	x20, x0
    add	x24, x22, #4
.LBB7_2:                                // %next.501
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    bl	strlen
    mov	x23, x0
    mov	x0, x21
    mov	x1, x22
    mov	x2, x23
    bl	strncmp
    cbz	w0, .LBB7_9
// %bb.3:                               // %bb.scope
                                        //   in Loop: Header=BB7_2 Depth=1
    mov	x22, x24
    ldrb	w8, [x24], #4
    cbnz	w8, .LBB7_2
// %bb.4:                               // %bb.suffix
    ldrb	w8, [x21]
    cbz	w8, .LBB7_10
.LBB7_5:                                // %next.522
    movi	d0, #0x0000000000ffff
    ldr	h1, [x21]
    mov	w9, #29811                      // =0x7473
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.eq	.LBB7_7
// %bb.6:                               // %next.522
    mov	w9, #25708                      // =0x646c
    cmp	w8, w9
    b.ne	.LBB7_8
.LBB7_7:                                // %next.533
    ldrb	w9, [x21, #2]
    cbz	w9, .LBB7_11
.LBB7_8:
    mov	x0, xzr
    b	.LBB7_13
.LBB7_9:                                // %bb.scoped
    add	x21, x21, x23
    ldrb	w8, [x21]
    cbnz	w8, .LBB7_5
.LBB7_10:
    adrp	x3, native_atomic_seq
    add	x3, x3, :lo12:native_atomic_seq
    b	.LBB7_12
.LBB7_11:                               // %next.537
    mov	w9, #25708                      // =0x646c
    adrp	x10, native_atomic_release
    add	x10, x10, :lo12:native_atomic_release
    cmp	x8, x9
    adrp	x8, native_atomic_acquire
    add	x8, x8, :lo12:native_atomic_acquire
    csel	x3, x8, x10, eq
.LBB7_12:                               // %native_atomic_order.exit
    adrp	x1, native_atomic_fence_ir
    add	x1, x1, :lo12:native_atomic_fence_ir
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
.LBB7_13:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_arm_atomic;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_atomic           // -- Begin function asmx_lower_arm_atomic
    .p2align	2
asmx_lower_arm_atomic:                  // @asmx_lower_arm_atomic
.seh_proc asmx_lower_arm_atomic
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    .seh_endprologue
    ldr	x24, [x2]
    mov	x19, x1
    mov	x20, x0
    adrp	x1, native_atomic_dmb
    add	x1, x1, :lo12:native_atomic_dmb
    mov	x23, x3
    mov	x0, x24
    mov	x22, x2
    bl	asmx_streq
    cbz	x0, .LBB8_10
// %bb.1:                               // %bb.fence
    cmp	x23, #2
    b.ne	.LBB8_43
// %bb.2:                               // %next.494.i
    ldr	x21, [x22, #8]
    adrp	x22, native_atomic_fence_arm
    add	x22, x22, :lo12:native_atomic_fence_arm
    add	x24, x22, #4
.LBB8_3:                                // %next.501.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    bl	strlen
    mov	x23, x0
    mov	x0, x21
    mov	x1, x22
    mov	x2, x23
    bl	strncmp
    cbz	w0, .LBB8_15
// %bb.4:                               // %bb.scope.i
                                        //   in Loop: Header=BB8_3 Depth=1
    mov	x22, x24
    ldrb	w8, [x24], #4
    cbnz	w8, .LBB8_3
// %bb.5:                               // %bb.suffix.i
    ldrb	w8, [x21]
    cbz	w8, .LBB8_16
.LBB8_6:                                // %next.522.i
    movi	d0, #0x0000000000ffff
    ldr	h1, [x21]
    mov	w9, #29811                      // =0x7473
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.eq	.LBB8_8
// %bb.7:                               // %next.522.i
    mov	w9, #25708                      // =0x646c
    cmp	w8, w9
    b.ne	.LBB8_43
.LBB8_8:                                // %next.533.i
    ldrb	w9, [x21, #2]
    cbnz	w9, .LBB8_43
// %bb.9:                               // %next.537.i
    mov	w9, #25708                      // =0x646c
    adrp	x10, native_atomic_release
    add	x10, x10, :lo12:native_atomic_release
    cmp	x8, x9
    adrp	x8, native_atomic_acquire
    add	x8, x8, :lo12:native_atomic_acquire
    csel	x3, x8, x10, eq
    b	.LBB8_17
.LBB8_10:                               // %next.568
    cmp	x23, #8
    b.eq	.LBB8_12
// %bb.11:                              // %next.568
    cmp	x23, #6
    b.ne	.LBB8_43
.LBB8_12:                               // %next.577
    adrp	x25, native_atomic_arm
    add	x25, x25, :lo12:native_atomic_arm
    add	x21, x25, #8
.LBB8_13:                               // %next.582
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x25
    bl	strlen
    mov	x26, x0
    mov	x0, x24
    mov	x1, x25
    mov	x2, x26
    bl	strncmp
    cbz	w0, .LBB8_19
// %bb.14:                              // %next.594
                                        //   in Loop: Header=BB8_13 Depth=1
    ldrb	w8, [x21, #9]!
    mov	x25, x21
    add	x21, x21, #8
    cbnz	w8, .LBB8_13
    b	.LBB8_43
.LBB8_15:                               // %bb.scoped.i
    add	x21, x21, x23
    ldrb	w8, [x21]
    cbnz	w8, .LBB8_6
.LBB8_16:
    adrp	x3, native_atomic_seq
    add	x3, x3, :lo12:native_atomic_seq
.LBB8_17:                               // %native_atomic_order.exit.i
    adrp	x1, native_atomic_fence_ir
    add	x1, x1, :lo12:native_atomic_fence_ir
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
.LBB8_18:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB8_44
.LBB8_19:                               // %bb.suffix
    ldrb	w27, [x21, #8]
    cmp	x23, #6
    cset	w8, eq
    cmp	w27, #2
    cset	w9, lo
    cmp	w8, w9
    b.eq	.LBB8_43
// %bb.20:                              // %next.608
    add	x9, x24, x26
    mov	w12, #2                         // =0x2
    mov	x10, x9
    ldrb	w8, [x10], #1
    cmp	w8, #97
    csel	x9, x9, x10, ne
    mov	x10, x9
    ldrb	w11, [x10], #1
    cmp	w11, #108
    csel	x9, x9, x10, ne
    csel	x10, x12, xzr, eq
    cmp	w8, #97
    cinc	x10, x10, eq
    cmp	w27, #2
    b.ne	.LBB8_22
// %bb.21:                              // %next.608
    cmp	w8, #97
    b.eq	.LBB8_43
.LBB8_22:                               // %next.634
    cmp	w8, #97
    mov	w8, #108                        // =0x6c
    ccmp	w11, w8, #4, ne
    cset	w8, eq
    cmp	w27, #3
    b.lo	.LBB8_24
// %bb.23:                              // %next.634
    tbnz	w8, #0, .LBB8_43
.LBB8_24:                               // %next.643
    mov	x8, x22
    cmp	w27, #3
    mov	w11, #2                         // =0x2
    ldr	x28, [x8, #8]!
    csinc	x10, x10, xzr, ne
    cmp	w27, #4
    ldrb	w26, [x28]
    csel	x24, x11, x10, eq
    sub	w12, w26, #121
    cmn	w12, #2
    b.lo	.LBB8_43
// %bb.25:                              // %next.666
    ldrb	w10, [x9]
    cbz	w10, .LBB8_31
// %bb.26:                              // %next.670
    cmp	w26, #120
    b.eq	.LBB8_43
// %bb.27:                              // %next.672
    ldrb	w9, [x9, #1]
    cbnz	w9, .LBB8_43
// %bb.28:                              // %next.676
    cmp	w10, #104
    b.eq	.LBB8_30
// %bb.29:                              // %next.676
    cmp	w10, #98
    b.ne	.LBB8_43
.LBB8_30:                               // %next.685
    cmp	w10, #98
    cset	w25, ne
    b	.LBB8_32
.LBB8_31:                               // %bb.natural
    cmp	w26, #119
    mov	w9, #2                          // =0x2
    cinc	x25, x9, ne
.LBB8_32:                               // %bb.shape
    mov	x9, x22
    ldr	x10, [x9, #16]!
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB8_43
// %bb.33:                              // %next.696
    cmp	x23, #6
    mov	w10, #40                        // =0x28
    mov	w11, #24                        // =0x18
    csel	x10, x11, x10, eq
    ldr	x11, [x10, x22]
    ldrb	w11, [x11]
    cmp	w11, #91
    b.ne	.LBB8_43
// %bb.34:                              // %next.706
    ldr	x9, [x9, x10]
    ldrb	w9, [x9]
    cmp	w9, #93
    b.ne	.LBB8_43
// %bb.35:                              // %next.716
    ldr	x0, [x8, x10]
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB8_44
// %bb.36:                              // %next.731
    str	x0, [sp, #104]                  // 8-byte Spill
    mov	x0, x28
    mov	x1, x26
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB8_44
// %bb.37:                              // %next.740
    mov	x28, x0
    cmp	x23, #6
    b.ne	.LBB8_40
// %bb.38:                              // %bb.short_form
    cmp	w27, #3
    b.ne	.LBB8_45
// %bb.39:                              // %next.777
    mov	x8, xzr
    mov	x2, x28
    adrp	x28, native_atomic_zero
    add	x28, x28, :lo12:native_atomic_zero
    b	.LBB8_46
.LBB8_40:                               // %next.744
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB8_43
// %bb.41:                              // %next.751
    ldr	x0, [x22, #24]
    mov	x1, x26
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB8_44
// %bb.42:                              // %next.762
    cmp	w27, #1
    csel	x9, x0, x28, eq
    csel	x2, x28, x0, eq
    csel	x8, x28, xzr, eq
    mov	x28, x9
    b	.LBB8_46
.LBB8_43:
    mov	x0, xzr
.LBB8_44:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB8_45:
    mov	x8, xzr
    adrp	x2, native_atomic_zero
    add	x2, x2, :lo12:native_atomic_zero
.LBB8_46:                               // %bb.emit
    ldr	x3, [sp, #104]                  // 8-byte Reload
    mov	x0, x20
    mov	x1, x19
    mov	x4, x28
    mov	x5, x25
    mov	x6, x24
    mov	x7, x21
    str	x8, [sp]
    bl	asmx_native_atomic_emit
    b	.LBB8_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	native_atomic_fence_x64;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_x64         // -- Begin function native_atomic_fence_x64
    .p2align	2
native_atomic_fence_x64:                // @native_atomic_fence_x64
.seh_proc native_atomic_fence_x64
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    cmp	x3, #1
    b.ne	.LBB9_3
// %bb.1:                               // %next.821
    mov	x19, x1
    mov	x20, x0
    adrp	x1, native_atomic_mfence
    add	x1, x1, :lo12:native_atomic_mfence
    mov	x0, x2
    mov	x21, x2
    bl	asmx_streq
    cbz	x0, .LBB9_4
// %bb.2:
    adrp	x3, native_atomic_seq
    add	x3, x3, :lo12:native_atomic_seq
    b	.LBB9_8
.LBB9_3:
    mov	x0, xzr
    b	.LBB9_9
.LBB9_4:                                // %next.829
    adrp	x1, native_atomic_lfence
    add	x1, x1, :lo12:native_atomic_lfence
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB9_6
// %bb.5:
    adrp	x3, native_atomic_acquire
    add	x3, x3, :lo12:native_atomic_acquire
    b	.LBB9_8
.LBB9_6:                                // %next.837
    adrp	x1, native_atomic_sfence
    add	x1, x1, :lo12:native_atomic_sfence
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB9_9
// %bb.7:
    adrp	x3, native_atomic_release
    add	x3, x3, :lo12:native_atomic_release
.LBB9_8:                                // %bb.emit
    adrp	x1, native_atomic_fence_ir
    add	x1, x1, :lo12:native_atomic_fence_ir
    mov	x0, x20
    mov	x2, x19
    bl	asmx_render
    mov	w0, #1                          // =0x1
.LBB9_9:                                // %common.ret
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
    .def	asmx_lower_x86_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_atomic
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
    .globl	asmx_lower_x86_atomic
    .p2align	2
asmx_lower_x86_atomic:                  // @asmx_lower_x86_atomic
.seh_proc asmx_lower_x86_atomic
// %bb.0:                               // %entry
    sub	sp, sp, #96
    .seh_stackalloc	96
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x30, [sp, #80]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 80
    .seh_endprologue
    ldr	x21, [x2]
    mov	x19, x1
    mov	x22, x0
    adrp	x1, native_atomic_lock
    add	x1, x1, :lo12:native_atomic_lock
    mov	x20, x4
    mov	x0, x21
    mov	x24, x3
    mov	x26, x2
    bl	asmx_streq
    mov	x25, x0
    cbz	x0, .LBB10_3
// %bb.1:                               // %next.875
    cmp	x24, #2
    b.lo	.LBB10_30
// %bb.2:                               // %next.879
    ldr	x21, [x26, #8]!
    sub	x24, x24, #1
    b	.LBB10_6
.LBB10_3:                               // %bb.unprefixed
    cmp	x24, #1
    b.ne	.LBB10_6
// %bb.4:                               // %next.821.i
    adrp	x1, native_atomic_mfence
    add	x1, x1, :lo12:native_atomic_mfence
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB10_17
// %bb.5:
    adrp	x3, native_atomic_seq
    add	x3, x3, :lo12:native_atomic_seq
    b	.LBB10_21
.LBB10_6:                               // %bb.opcode
    adrp	x23, native_atomic_x86
    add	x23, x23, :lo12:native_atomic_x86
.LBB10_7:                               // %next.906
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x23
    bl	asmx_streq
    cbnz	x0, .LBB10_9
// %bb.8:                               // %next.913
                                        //   in Loop: Header=BB10_7 Depth=1
    ldrb	w8, [x23, #19]!
    cbnz	w8, .LBB10_7
    b	.LBB10_30
.LBB10_9:                               // %bb.decoded
    ldrb	w27, [x23, #17]
    cmp	w27, #2
    cset	w8, eq
    orr	x8, x25, x8
    cbz	x8, .LBB10_30
// %bb.10:                              // %next.924
    ldrb	w21, [x23, #18]
    cmp	w27, #4
    b.ne	.LBB10_13
// %bb.11:                              // %bb.unary_operands
    sub	x8, x24, #10
    cmn	x8, #6
    b.lo	.LBB10_30
// %bb.12:
    adrp	x25, native_atomic_one
    add	x25, x25, :lo12:native_atomic_one
    mov	x8, #-1                         // =0xffffffffffffffff
    mov	w9, #8                          // =0x8
    b	.LBB10_27
.LBB10_13:                              // %next.934
    sub	x8, x24, #12
    cmn	x8, #6
    b.lo	.LBB10_30
// %bb.14:                              // %next.940
    ldr	x8, [x26, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB10_30
// %bb.15:                              // %next.947
    adrp	x8, native_atomic_x86_widths
    add	x8, x8, :lo12:native_atomic_x86_widths
    ldr	x0, [x26, #8]
    ldrb	w1, [x21, x8]
    cbz	w27, .LBB10_24
// %bb.16:                              // %next.953
    bl	asmx_x86_register
    b	.LBB10_25
.LBB10_17:                              // %next.829.i
    adrp	x1, native_atomic_lfence
    add	x1, x1, :lo12:native_atomic_lfence
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB10_19
// %bb.18:
    adrp	x3, native_atomic_acquire
    add	x3, x3, :lo12:native_atomic_acquire
    b	.LBB10_21
.LBB10_19:                              // %next.837.i
    adrp	x1, native_atomic_sfence
    add	x1, x1, :lo12:native_atomic_sfence
    mov	x0, x21
    bl	asmx_streq
    cbz	x0, .LBB10_31
// %bb.20:
    adrp	x3, native_atomic_release
    add	x3, x3, :lo12:native_atomic_release
.LBB10_21:                              // %bb.emit.i
    adrp	x1, native_atomic_fence_ir
    add	x1, x1, :lo12:native_atomic_fence_ir
    mov	x0, x22
.LBB10_22:                              // %common.ret
    mov	x2, x19
    bl	asmx_render
.LBB10_23:                              // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB10_31
.LBB10_24:                              // %bb.literal
    mov	x2, x19
    bl	asmx_x86_operand
.LBB10_25:                              // %bb.memory
    mov	x25, x0
    cbz	x0, .LBB10_30
// %bb.26:
    mov	x8, #-3                         // =0xfffffffffffffffd
    mov	w9, #24                         // =0x18
.LBB10_27:                              // %bb.render
    add	x1, x26, x9
    add	x2, x24, x8
    mov	x0, x22
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB10_31
// %bb.28:                              // %next.993
    adrp	x1, native_atomic_x86_base
    add	x1, x1, :lo12:native_atomic_x86_base
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    cmp	w27, #3
    b.ne	.LBB10_32
// %bb.29:                              // %bb.compare
    adrp	x1, native_atomic_x86_cmp_before
    add	x1, x1, :lo12:native_atomic_x86_cmp_before
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x2, native_atomic_rax
    add	x2, x2, :lo12:native_atomic_rax
    adrp	x3, native_atomic_x86_address
    add	x3, x3, :lo12:native_atomic_x86_address
    add	x7, x23, #9
    mov	x1, x19
    mov	x4, x25
    mov	x5, x21
    mov	w6, #3                          // =0x3
    str	x2, [sp]
    bl	asmx_native_atomic_emit
    adrp	x1, native_atomic_x86_cmp_after
    add	x1, x1, :lo12:native_atomic_x86_cmp_after
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	w8, #56                         // =0x38
    strb	w8, [x20]
    b	.LBB10_23
.LBB10_30:
    mov	x0, xzr
.LBB10_31:                              // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #80]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #96
    .seh_stackalloc	96
    .seh_endepilogue
    ret
.LBB10_32:                              // %next.1060
    sub	w8, w27, #1
    adrp	x9, native_atomic_zero
    add	x9, x9, :lo12:native_atomic_zero
    orr	w22, w21, w8
    tst	w8, #0xfe
    adrp	x3, native_atomic_x86_address
    add	x3, x3, :lo12:native_atomic_x86_address
    csel	x8, x25, x9, eq
    tst	w22, #0xfe
    adrp	x9, native_atomic_x86_old
    add	x9, x9, :lo12:native_atomic_x86_old
    add	x7, x23, #9
    csel	x2, x8, x9, ne
    mov	x1, x19
    mov	x4, x25
    mov	x5, x21
    mov	w6, #3                          // =0x3
    str	xzr, [sp]
    bl	asmx_native_atomic_emit
    cmp	w27, #2
    b.eq	.LBB10_34
// %bb.33:                              // %next.1062
    strb	wzr, [x20]
.LBB10_34:                              // %bb.preserve
    and	w8, w22, #0xff
    cmp	w8, #1
    b.hi	.LBB10_23
// %bb.35:                              // %next.1066
    adrp	x8, .LCPI10_0
    dup	v0.2d, x25
    adrp	x9, .LCPI10_1
    adrp	x10, .LCPI10_2
    ldr	q1, [x8, :lo12:.LCPI10_0]
    adrp	x8, .LCPI10_3
    ldr	q2, [x9, :lo12:.LCPI10_1]
    ldr	q3, [x10, :lo12:.LCPI10_2]
    ldr	q4, [x8, :lo12:.LCPI10_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x8, native_atomic_keep_word
    add	x8, x8, :lo12:native_atomic_keep_word
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    adrp	x9, native_atomic_keep_byte
    add	x9, x9, :lo12:native_atomic_keep_byte
    cmp	w21, #0
    csel	x3, x9, x8, eq
    adrp	x1, native_atomic_x86_low
    add	x1, x1, :lo12:native_atomic_x86_low
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    b	.LBB10_22
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	native_atomic_rv                // @native_atomic_rv
native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"

    .globl	native_atomic_arm               // @native_atomic_arm
native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"

    .globl	native_atomic_sizes             // @native_atomic_sizes
native_atomic_sizes:
    .asciz	"1\0002\0004\0008"

    .globl	native_atomic_relaxed           // @native_atomic_relaxed
native_atomic_relaxed:
    .asciz	"monotonic"

    .globl	native_atomic_acquire           // @native_atomic_acquire
native_atomic_acquire:
    .asciz	"acquire"

    .globl	native_atomic_release           // @native_atomic_release
native_atomic_release:
    .asciz	"release"

    .globl	native_atomic_seq               // @native_atomic_seq
native_atomic_seq:
    .asciz	"seq_cst"

    .globl	native_atomic_acqrel            // @native_atomic_acqrel
native_atomic_acqrel:
    .asciz	"acq_rel"

    .globl	native_atomic_ignored           // @native_atomic_ignored
native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"

    .globl	native_atomic_zero              // @native_atomic_zero
native_atomic_zero:
    .asciz	"0"

    .globl	native_atomic_rv_aq             // @native_atomic_rv_aq
native_atomic_rv_aq:
    .asciz	".aq"

    .globl	native_atomic_rv_rl             // @native_atomic_rv_rl
native_atomic_rv_rl:
    .asciz	".rl"

    .globl	native_atomic_rv_aqrl           // @native_atomic_rv_aqrl
native_atomic_rv_aqrl:
    .asciz	".aqrl"

    .globl	native_atomic_rv_tso            // @native_atomic_rv_tso
native_atomic_rv_tso:
    .asciz	"fence.tso"

    .globl	native_atomic_fence             // @native_atomic_fence
native_atomic_fence:
    .asciz	"fence"

    .globl	native_atomic_dmb               // @native_atomic_dmb
native_atomic_dmb:
    .asciz	"dmb"

    .globl	native_atomic_x86               // @native_atomic_x86
native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"

    .globl	native_atomic_lock              // @native_atomic_lock
native_atomic_lock:
    .asciz	"lock"

    .globl	native_atomic_mfence            // @native_atomic_mfence
native_atomic_mfence:
    .asciz	"mfence"

    .globl	native_atomic_lfence            // @native_atomic_lfence
native_atomic_lfence:
    .asciz	"lfence"

    .globl	native_atomic_sfence            // @native_atomic_sfence
native_atomic_sfence:
    .asciz	"sfence"

    .globl	native_atomic_x86_widths        // @native_atomic_x86_widths
native_atomic_x86_widths:
    .ascii	"1248"

    .globl	native_atomic_one               // @native_atomic_one
native_atomic_one:
    .asciz	"1"

    .globl	native_atomic_rax               // @native_atomic_rax
native_atomic_rax:
    .asciz	"rax"

    .globl	native_atomic_x86_address       // @native_atomic_x86_address
native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"

    .globl	native_atomic_x86_old           // @native_atomic_x86_old
native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"

    .globl	native_atomic_x86_base          // @native_atomic_x86_base
native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"

    .globl	native_atomic_x86_cmp_before    // @native_atomic_x86_cmp_before
native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"

    .globl	native_atomic_x86_cmp_after     // @native_atomic_x86_cmp_after
native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"

    .globl	native_atomic_x86_low           // @native_atomic_x86_low
native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"

    .globl	native_atomic_keep_byte         // @native_atomic_keep_byte
native_atomic_keep_byte:
    .asciz	"-256"

    .globl	native_atomic_keep_word         // @native_atomic_keep_word
native_atomic_keep_word:
    .asciz	"-65536"

    .globl	native_atomic_fence_rv          // @native_atomic_fence_rv
native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"

    .globl	native_atomic_fence_arm         // @native_atomic_fence_arm
native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"

    .globl	native_atomic_head              // @native_atomic_head
native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"

    .globl	native_atomic_argument          // @native_atomic_argument
native_atomic_argument:
    .asciz	", #s"

    .globl	native_atomic_newline           // @native_atomic_newline
native_atomic_newline:
    .asciz	"\n"

    .globl	native_atomic_extend            // @native_atomic_extend
native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"

    .globl	native_atomic_32                // @native_atomic_32
native_atomic_32:
    .asciz	"    mov32 #b, #b\n"

    .globl	native_atomic_fence_ir          // @native_atomic_fence_ir
native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"

    .p2align	3, 0x0                          // @switch.table.asmx_native_atomic_emit
.Lswitch.table.asmx_native_atomic_emit:
    .xword	native_atomic_acquire
    .xword	native_atomic_release
    .xword	native_atomic_seq
    .xword	native_atomic_acqrel

