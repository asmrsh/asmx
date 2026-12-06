    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	o32_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	o32_register                    // -- Begin function o32_register
    .p2align	2
o32_register:                           // @o32_register
.seh_proc o32_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	.LBB0_6
// %bb.1:                               // %next.7
    mov	x19, x0
    mov	x20, x1
    adrp	x1, o32_zero_name
    add	x1, x1, :lo12:o32_zero_name
    add	x0, x0, #1
    bl	asmx_streq
    cbz	x0, .LBB0_3
.LBB0_2:
    adrp	x0, o32_zero_value
    add	x0, x0, :lo12:o32_zero_value
    b	.LBB0_7
.LBB0_3:                                // %next.17
    add	x0, x19, #1
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB0_8
// %bb.4:                               // %next.24
    ldr	x21, [x20]
    cbz	x21, .LBB0_2
// %bb.5:                               // %next.28
    and	x8, x21, #0xfffffffffffffffe
    sub	x9, x21, #2
    cmp	x8, #24
    ccmp	x9, #14, #0, ne
    b.lo	.LBB0_12
.LBB0_6:
    mov	x0, xzr
.LBB0_7:                                // %common.ret
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB0_8:                                // %next.47.preheader
    adrp	x20, o32_aliases+8
    add	x20, x20, :lo12:o32_aliases+8
    mov	w21, #2                         // =0x2
    b	.LBB0_10
.LBB0_9:                                // %bb.advance
                                        //   in Loop: Header=BB0_10 Depth=1
    add	x21, x21, #1
    add	x20, x20, #4
    cmp	x21, #26
    b.eq	.LBB0_6
.LBB0_10:                               // %next.47
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x20]
    cbz	w8, .LBB0_9
// %bb.11:                              // %next.51
                                        //   in Loop: Header=BB0_10 Depth=1
    add	x0, x19, #1
    mov	x1, x20
    bl	asmx_streq
    cbz	x0, .LBB0_9
.LBB0_12:                               // %bb.found
    adrp	x8, o32_names
    add	x8, x8, :lo12:o32_names
    add	x0, x8, x21, lsl #2
    b	.LBB0_7
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_mips_o32_pointer_mask;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_mips_o32_pointer_mask      // -- Begin function asmx_mips_o32_pointer_mask
    .p2align	2
asmx_mips_o32_pointer_mask:             // @asmx_mips_o32_pointer_mask
// %bb.0:                               // %entry
    cbz	x0, .LBB1_4
// %bb.1:                               // %next.77
    ldr	x9, [x0]
    cbz	x9, .LBB1_4
// %bb.2:                               // %next.84.lr.ph
    cmp	x9, #4
    b.hs	.LBB1_5
// %bb.3:
    mov	x8, xzr
    mov	x10, xzr
    b	.LBB1_8
.LBB1_4:
    mov	x0, xzr
    ret
.LBB1_5:                                // %vector.ph
    mov	x11, xzr
    mov	x8, xzr
    mov	x12, xzr
    mov	x13, xzr
    mov	x14, xzr
    and	x10, x9, #0xfffffffffffffffc
    mov	w15, #61                        // =0x3d
.LBB1_6:                                // %vector.body
                                        // =>This Inner Loop Header: Depth=1
    add	x16, x0, x11
    add	w2, w11, #1
    ldrb	w17, [x16, #24]
    ldrb	w1, [x16, #25]
    ldrb	w3, [x16, #26]
    ldrb	w16, [x16, #27]
    and	x2, x2, x15
    cmp	w17, #3
    cset	w17, eq
    cmp	w1, #3
    add	w1, w11, #2
    cset	w4, eq
    cmp	w3, #3
    add	w3, w11, #3
    cset	w5, eq
    cmp	w16, #3
    and	x16, x11, #0x3c
    cset	w6, eq
    and	x1, x1, #0x3e
    lsl	x16, x17, x16
    lsl	x17, x4, x2
    lsl	x1, x5, x1
    lsl	x2, x6, x3
    add	x11, x11, #4
    orr	x8, x16, x8
    cmp	x10, x11
    orr	x12, x17, x12
    orr	x13, x1, x13
    orr	x14, x2, x14
    b.ne	.LBB1_6
// %bb.7:                               // %middle.block
    orr	x8, x12, x8
    orr	x11, x14, x13
    cmp	x9, x10
    orr	x8, x11, x8
    b.eq	.LBB1_10
.LBB1_8:                                // %next.84.preheader
    add	x11, x0, #24
.LBB1_9:                                // %next.84
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w12, [x11, x10]
    cmp	w12, #3
    cset	w12, eq
    lsl	x12, x12, x10
    add	x10, x10, #1
    cmp	x9, x10
    orr	x8, x12, x8
    b.ne	.LBB1_9
.LBB1_10:                               // %bb.done
    mov	x0, x8
    ret
                                        // -- End function
    .def	o32_scalar_register;
    .scl	2;
    .type	32;
    .endef
    .globl	o32_scalar_register             // -- Begin function o32_scalar_register
    .p2align	2
o32_scalar_register:                    // @o32_scalar_register
.seh_proc o32_scalar_register
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	.LBB2_13
// %bb.1:                               // %next.7.i
    mov	x20, x0
    mov	x21, x1
    adrp	x1, o32_zero_name
    add	x1, x1, :lo12:o32_zero_name
    add	x0, x0, #1
    mov	x19, x2
    bl	asmx_streq
    cbz	x0, .LBB2_5
.LBB2_2:
    adrp	x0, o32_zero_value
    add	x0, x0, :lo12:o32_zero_value
.LBB2_3:                                // %next.111
    ldrb	w8, [x0, #1]
    sub	x8, x8, #52
    cmp	x8, #3
    b.hi	.LBB2_14
// %bb.4:                               // %next.119
    lsr	x8, x19, x8
    tbnz	w8, #0, .LBB2_13
    b	.LBB2_14
.LBB2_5:                                // %next.17.i
    add	x0, x20, #1
    mov	x1, x21
    bl	asmx_literal
    cbz	x0, .LBB2_8
// %bb.6:                               // %next.24.i
    ldr	x22, [x21]
    cbz	x22, .LBB2_2
// %bb.7:                               // %next.28.i
    and	x8, x22, #0xfffffffffffffffe
    sub	x9, x22, #2
    cmp	x8, #24
    ccmp	x9, #14, #0, ne
    b.lo	.LBB2_12
    b	.LBB2_13
.LBB2_8:                                // %next.47.i.preheader
    adrp	x21, o32_aliases+8
    add	x21, x21, :lo12:o32_aliases+8
    mov	w22, #2                         // =0x2
    b	.LBB2_10
.LBB2_9:                                // %bb.advance.i
                                        //   in Loop: Header=BB2_10 Depth=1
    add	x22, x22, #1
    add	x21, x21, #4
    cmp	x22, #26
    b.eq	.LBB2_13
.LBB2_10:                               // %next.47.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    cbz	w8, .LBB2_9
// %bb.11:                              // %next.51.i
                                        //   in Loop: Header=BB2_10 Depth=1
    add	x0, x20, #1
    mov	x1, x21
    bl	asmx_streq
    cbz	x0, .LBB2_9
.LBB2_12:                               // %o32_register.exit
    adrp	x8, o32_names
    add	x8, x8, :lo12:o32_names
    adds	x0, x8, x22, lsl #2
    b.ne	.LBB2_3
.LBB2_13:                               // %bb.invalid
    mov	x0, xzr
.LBB2_14:                               // %common.ret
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
    .def	o32_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function o32_memory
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
    .globl	o32_memory
    .p2align	2
o32_memory:                             // @o32_memory
.seh_proc o32_memory
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    and	x8, x3, #0xfffffffffffffffe
    cmp	x8, #6
    b.ne	.LBB3_20
// %bb.1:                               // %next.144
    mov	x28, x0
    ldr	x0, [x2]
    mov	x20, x2
    mov	x19, x1
    adrp	x1, o32_memory_codes
    add	x1, x1, :lo12:o32_memory_codes
    mov	w2, #6                          // =0x6
    mov	x21, x4
    mov	x22, x3
    mov	x27, x5
    bl	asmx_x86_find
    cbz	x0, .LBB3_21
// %bb.2:                               // %next.155
    mov	x23, x20
    ldrb	w25, [x0, #4]
    ldrb	w26, [x0, #5]
    ldr	x0, [x23, #8]!
    mov	x1, x19
    mov	x2, x21
    bl	o32_scalar_register
    cbz	x0, .LBB3_21
// %bb.3:                               // %next.176
    ldrb	w8, [x0]
    cmp	w8, #48
    b.ne	.LBB3_5
// %bb.4:                               // %next.176
    tbz	w26, #1, .LBB3_20
.LBB3_5:                                // %next.187
    mov	x8, x20
    ldr	x9, [x8, #16]!
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_20
// %bb.6:                               // %next.195
    cmp	x22, #6
    mov	w9, #32                         // =0x20
    mov	w10, #24                        // =0x18
    csel	x9, x10, x9, eq
    ldr	x10, [x9, x20]
    ldrb	w10, [x10]
    cmp	w10, #40
    b.ne	.LBB3_20
// %bb.7:                               // %next.206
    ldr	x8, [x8, x9]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB3_20
// %bb.8:                               // %next.217
    mov	x24, x0
    ldr	x0, [x23, x9]
    mov	x1, x19
    bl	o32_register
    cbz	x0, .LBB3_21
// %bb.9:                               // %next.229
    mov	x23, x0
    cmp	x22, #6
    b.ne	.LBB3_11
// %bb.10:
    adrp	x22, o32_zero_value
    add	x22, x22, :lo12:o32_zero_value
    mov	x0, x28
    b	.LBB3_12
.LBB3_11:                               // %next.232
    ldr	x22, [x20, #24]
    mov	x1, x19
    mov	x0, x22
    bl	asmx_literal
    mov	x8, x0
    mov	x0, x28
    cbz	x8, .LBB3_20
.LBB3_12:                               // %bb.endian
    and	x8, x27, #0x1
    cmp	w25, #0
    lsr	x9, x26, #1
    csel	x27, xzr, x8, eq
    cmp	w25, #1
    mov	w8, #32                         // =0x20
    mov	w10, #16                        // =0x10
    csel	x21, x10, x8, eq
    tst	x9, x27
    b.eq	.LBB3_14
// %bb.13:                              // %next.255
    mov	x1, x19
    mov	x2, x24
    mov	x3, x21
    bl	asmx_native_byte_swap
    adrp	x24, o32_memory_bytes
    add	x24, x24, :lo12:o32_memory_bytes
.LBB3_14:                               // %bb.access
    adrp	x8, .LCPI3_0
    dup	v0.2d, x24
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    dup	v4.2d, x23
    dup	v6.2d, x22
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q5, [x8, :lo12:.LCPI3_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    add	x11, x25, x25, lsl #1
    adrp	x8, o32_memory_widths
    add	x8, x8, :lo12:o32_memory_widths
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    adrp	x9, o32_memory_store
    add	x9, x9, :lo12:o32_memory_store
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    adrp	x10, o32_memory_load
    add	x10, x10, :lo12:o32_memory_load
    tst	x26, #0x2
    add	x3, x11, x8
    mov	x2, x19
    uzp1	v0.8h, v6.8h, v0.8h
    csel	x1, x10, x9, eq
    mov	x20, x24
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19, #8]
    str	d1, [x19, #24]
    bl	asmx_render
    tbnz	w26, #1, .LBB3_19
// %bb.15:                              // %next.297
    cbz	x27, .LBB3_17
// %bb.16:                              // %next.299
    mov	x1, x19
    mov	x2, x20
    mov	x3, x21
    bl	asmx_native_byte_swap
    adrp	x1, o32_swapped_value
    add	x1, x1, :lo12:o32_swapped_value
    mov	x2, x19
    mov	x3, x20
    bl	asmx_render
.LBB3_17:                               // %bb.signed_load
    tbz	w26, #0, .LBB3_19
// %bb.18:                              // %next.320
    movi	v0.2d, #0000000000000000
    cmp	w25, #1
    mov	w8, #24                         // =0x18
    mov	w9, #16                         // =0x10
    adrp	x1, o32_sign_load
    add	x1, x1, :lo12:o32_sign_load
    csel	w8, w9, w8, eq
    mov	x2, x19
    mov	x3, x20
    mov	v0.b[0], w8
    str	d0, [x19]
    bl	asmx_render
.LBB3_19:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB3_21
.LBB3_20:
    mov	x0, xzr
.LBB3_21:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_mips_o32_reorder;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_mips_o32_reorder           // -- Begin function asmx_mips_o32_reorder
    .p2align	2
asmx_mips_o32_reorder:                  // @asmx_mips_o32_reorder
.seh_proc asmx_mips_o32_reorder
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x19, x2
    cmp	x1, #2
    b.ne	.LBB4_8
// %bb.1:                               // %next.344
    mov	x20, x0
    ldr	x0, [x0]
    adrp	x1, o32_set
    add	x1, x1, :lo12:o32_set
    bl	asmx_streq
    cbz	x0, .LBB4_8
// %bb.2:                               // %next.354
    ldr	x20, [x20, #8]
    adrp	x1, o32_noreorder
    add	x1, x1, :lo12:o32_noreorder
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB4_4
// %bb.3:
    mov	w19, #1                         // =0x1
    b	.LBB4_8
.LBB4_4:                                // %next.364
    adrp	x1, o32_reorder
    add	x1, x1, :lo12:o32_reorder
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB4_7
// %bb.5:                               // %next.372
    adrp	x1, o32_push
    add	x1, x1, :lo12:o32_push
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB4_7
// %bb.6:                               // %next.380
    adrp	x1, o32_pop
    add	x1, x1, :lo12:o32_pop
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB4_8
.LBB4_7:                                // %bb.unknown_order
    mov	x19, xzr
.LBB4_8:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	o32_trap;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function o32_trap
.LCPI5_0:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI5_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI5_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI5_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	o32_trap
    .p2align	2
o32_trap:                               // @o32_trap
.seh_proc o32_trap
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x19, 48
    stp	x21, x22, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x21, 64
    stp	x23, x24, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x23, 80
    stp	x25, x30, [sp, #96]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 96
    .seh_endprologue
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	.LBB5_10
// %bb.1:                               // %next.406
    mov	x20, x0
    ldr	x0, [x2]
    mov	x23, x2
    mov	x19, x1
    adrp	x1, o32_traps
    add	x1, x1, :lo12:o32_traps
    mov	w2, #17                         // =0x11
    mov	x22, x4
    mov	x21, x3
    bl	asmx_x86_find
    cbz	x0, .LBB5_11
// %bb.2:                               // %next.417
    ldrb	w25, [x0, #16]
    cmp	x21, #6
    b.ne	.LBB5_6
// %bb.3:                               // %next.425
    tbnz	w25, #1, .LBB5_10
// %bb.4:                               // %next.427
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_10
// %bb.5:                               // %next.435
    ldr	x8, [x23, #40]
    mov	x21, x0
    mov	x1, x19
    mov	x0, x8
    bl	asmx_literal
    mov	x8, x0
    mov	x0, x21
    cbz	x8, .LBB5_10
.LBB5_6:                                // %bb.operands
    ldr	x8, [x23, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_10
// %bb.7:                               // %next.452
    mov	x24, x0
    ldr	x0, [x23, #8]
    mov	x1, x19
    mov	x2, x22
    bl	o32_scalar_register
    cbz	x0, .LBB5_11
// %bb.8:                               // %next.463
    mov	x21, x0
    ldr	x0, [x23, #24]
    mov	x1, x19
    tbnz	w25, #1, .LBB5_12
// %bb.9:                               // %next.467
    mov	x2, x22
    bl	o32_scalar_register
    mov	x8, x0
    mov	x0, x20
    cbnz	x8, .LBB5_14
.LBB5_10:
    mov	x0, xzr
.LBB5_11:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #96]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 96
    ldp	x23, x24, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x23, 80
    ldp	x21, x22, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x21, 64
    ldp	x19, x20, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x19, 48
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB5_12:                               // %bb.constant
    bl	asmx_literal
    cbz	x0, .LBB5_11
// %bb.13:                              // %next.483
    ldr	x8, [x19]
    adrp	x10, .LCPI5_0
    adrp	x1, o32_narrow_immediate
    add	x1, x1, :lo12:o32_narrow_immediate
    ldr	q0, [x10, :lo12:.LCPI5_0]
    adrp	x10, .LCPI5_3
    sxth	x9, w8
    dup	v1.2d, x8
    adrp	x8, .LCPI5_1
    ldr	q3, [x8, :lo12:.LCPI5_1]
    ldr	q5, [x10, :lo12:.LCPI5_3]
    mov	x0, x20
    dup	v2.2d, x9
    adrp	x9, .LCPI5_2
    mov	x2, x19
    ldr	q4, [x9, :lo12:.LCPI5_2]
    ushl	v0.2d, v1.2d, v0.2d
    mov	x3, xzr
    ushl	v1.2d, v2.2d, v3.2d
    ushl	v3.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    uzp1	v2.4s, v2.4s, v3.4s
    uzp1	v0.4s, v0.4s, v1.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    bl	asmx_render
    adrp	x8, o32_immediate
    add	x8, x8, :lo12:o32_immediate
.LBB5_14:                               // %bb.operands_ready
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_0
    dup	v0.2d, x21
    ldr	q16, [x9, :lo12:.LCPI5_1]
    adrp	x9, .LCPI5_2
    dup	v2.2d, x8
    adrp	x8, .LCPI5_3
    ldr	q1, [x10, :lo12:.LCPI5_0]
    ldr	q17, [x9, :lo12:.LCPI5_2]
    ldr	q18, [x8, :lo12:.LCPI5_3]
    ushl	v3.2d, v0.2d, v16.2d
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v5.2d, v0.2d, v17.2d
    ushl	v6.2d, v2.2d, v16.2d
    ushl	v0.2d, v0.2d, v18.2d
    ushl	v1.2d, v2.2d, v1.2d
    ushl	v7.2d, v2.2d, v17.2d
    ushl	v2.2d, v2.2d, v18.2d
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v1.4s, v1.4s, v6.4s
    uzp1	v2.4s, v2.4s, v7.4s
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v1.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #16]
    tbz	w25, #0, .LBB5_16
// %bb.15:                              // %next.510
    adrp	x1, o32_sign_left
    add	x1, x1, :lo12:o32_sign_left
    mov	x2, x19
    mov	x3, xzr
    stp	q17, q16, [sp, #16]             // 32-byte Folded Spill
    str	q18, [sp]                       // 16-byte Spill
    bl	asmx_render
    adrp	x1, o32_sign_right
    add	x1, x1, :lo12:o32_sign_right
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, o32_left
    add	x8, x8, :lo12:o32_left
    adrp	x9, o32_right
    add	x9, x9, :lo12:o32_right
    ldp	q18, q17, [sp]                  // 32-byte Folded Reload
    dup	v0.2d, x8
    dup	v1.2d, x9
    fmov	d4, x8
    ldr	q16, [sp, #32]                  // 16-byte Reload
    ushl	v2.2d, v0.2d, v18.2d
    ushl	v3.2d, v1.2d, v18.2d
    ushl	v0.2d, v0.2d, v17.2d
    ushl	v1.2d, v1.2d, v17.2d
    xtn	v2.2s, v2.2d
    xtn	v3.2s, v3.2d
    xtn	v0.2s, v0.2d
    xtn	v1.2s, v1.2d
    mov	w10, v2.s[1]
    mov	w11, v3.s[1]
    mov	v2.b[1], w10
    mov	v3.b[1], w11
    mov	w10, v0.s[1]
    mov	w11, v1.s[1]
    mov	v2.b[2], v0.b[0]
    mov	v3.b[2], v1.b[0]
    mov	v2.b[3], w10
    mov	v3.b[3], w11
    zip1	v2.2s, v4.2s, v2.2s
    fmov	d4, x9
    zip1	v3.2s, v4.2s, v3.2s
    stp	d2, d3, [x19, #16]
.LBB5_16:                               // %bb.condition
    add	x8, x24, #8
    adrp	x1, o32_conditional_trap
    add	x1, x1, :lo12:o32_conditional_trap
    fmov	s1, w8
    dup	v0.2d, x8
    lsr	w9, w8, #8
    mov	x2, x19
    mov	x3, xzr
    mov	v1.s[1], w9
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v3.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v17.2d
    uzp1	v0.4s, v3.4s, v0.4s
    xtn2	v1.4s, v2.2d
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB5_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	o32_branches;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function o32_branches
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
    .globl	o32_branches
    .p2align	2
o32_branches:                           // @o32_branches
.seh_proc o32_branches
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    str	x30, [sp, #64]                  // 8-byte Spill
    .seh_save_reg	x30, 64
    .seh_endprologue
    ldr	x26, [x2]
    mov	x19, x4
    mov	x23, x2
    mov	x20, x1
    cmp	x3, #2
    mov	x21, x0
    b.ne	.LBB6_4
// %bb.1:                               // %bb.unconditional
    adrp	x1, o32_jump
    add	x1, x1, :lo12:o32_jump
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB6_21
// %bb.2:                               // %next.676
    ldr	x0, [x23, #8]
    strb	wzr, [x21]
    adrp	x21, o32_branch_jump
    add	x21, x21, :lo12:o32_branch_jump
    bl	asmx_native_label
    cbz	x0, .LBB6_21
.LBB6_3:                                // %next.686
    mov	x3, x0
    mov	x0, x19
    mov	x1, x21
    mov	x2, x20
    bl	asmx_render
    mov	w0, #3                          // =0x3
    b	.LBB6_21
.LBB6_4:                                // %next.564
    adrp	x1, o32_ne
    add	x1, x1, :lo12:o32_ne
    mov	x0, x26
    mov	x24, x5
    mov	x25, x3
    bl	asmx_streq
    mov	x22, x0
    cbnz	x0, .LBB6_6
// %bb.5:                               // %next.572
    adrp	x1, o32_eq
    add	x1, x1, :lo12:o32_eq
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB6_10
.LBB6_6:                                // %bb.two_registers
    cmp	x25, #6
    b.ne	.LBB6_20
// %bb.7:                               // %next.607
    ldr	x8, [x23, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_20
// %bb.8:                               // %next.615
    ldr	x0, [x23, #24]
    mov	x1, x20
    mov	x2, x24
    bl	o32_scalar_register
    cbz	x0, .LBB6_21
// %bb.9:
    mov	x25, x0
    mov	w8, #40                         // =0x28
    b	.LBB6_17
.LBB6_10:                               // %next.580
    adrp	x1, o32_nez
    add	x1, x1, :lo12:o32_nez
    mov	x0, x26
    bl	asmx_streq
    cbz	x0, .LBB6_13
// %bb.11:                              // %bb.one_register
    cmp	x25, #4
    b.ne	.LBB6_20
// %bb.12:
    adrp	x25, o32_zero_value
    add	x25, x25, :lo12:o32_zero_value
    mov	w22, #1                         // =0x1
    b	.LBB6_16
.LBB6_13:                               // %next.588
    mov	x22, x0
    adrp	x1, o32_eqz
    add	x1, x1, :lo12:o32_eqz
    mov	x0, x26
    bl	asmx_streq
    mov	x8, x0
    cmp	x25, #4
    mov	x0, xzr
    b.ne	.LBB6_21
// %bb.14:                              // %next.588
    cbz	x8, .LBB6_21
// %bb.15:
    adrp	x25, o32_zero_value
    add	x25, x25, :lo12:o32_zero_value
.LBB6_16:                               // %bb.left_operand
    mov	w8, #24                         // =0x18
.LBB6_17:                               // %bb.left_operand
    ldr	x9, [x23, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB6_20
// %bb.18:                              // %next.636
    ldr	x0, [x23, #8]
    ldr	x26, [x23, x8]
    mov	x1, x20
    mov	x2, x24
    bl	o32_scalar_register
    cbz	x0, .LBB6_21
// %bb.19:                              // %next.647
    adrp	x8, .LCPI6_0
    adrp	x9, .LCPI6_1
    dup	v0.2d, x0
    ldr	q1, [x8, :lo12:.LCPI6_0]
    ldr	q2, [x9, :lo12:.LCPI6_1]
    adrp	x8, .LCPI6_2
    dup	v3.2d, x25
    adrp	x9, .LCPI6_3
    ldr	q4, [x8, :lo12:.LCPI6_2]
    ldr	q5, [x9, :lo12:.LCPI6_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x8, o32_branch_ne
    add	x8, x8, :lo12:o32_branch_ne
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    cmp	x22, #0
    adrp	x9, o32_branch_eq
    add	x9, x9, :lo12:o32_branch_eq
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x1, x9, x8, eq
    uzp1	v3.4s, v3.4s, v4.4s
    mov	x0, x21
    mov	x2, x20
    mov	x3, xzr
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20]
    bl	asmx_render
    adrp	x21, o32_branch_conditional
    add	x21, x21, :lo12:o32_branch_conditional
    mov	x0, x26
    bl	asmx_native_label
    cbnz	x0, .LBB6_3
    b	.LBB6_21
.LBB6_20:
    mov	x0, xzr
.LBB6_21:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #64]                  // 8-byte Reload
    .seh_save_reg	x30, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #80             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 80
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_mips_o32;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_mips_o32
.LCPI7_0:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI7_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI7_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_mips_o32
    .p2align	2
asmx_lower_mips_o32:                    // @asmx_lower_mips_o32
.seh_proc asmx_lower_mips_o32
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    mov	x23, x6
    mov	x22, x3
    mov	x21, x4
    mov	x24, x2
    mov	x19, x1
    cmp	x3, #2
    mov	x20, x0
    b.eq	.LBB7_16
// %bb.1:                               // %next.709
    orr	x8, x22, #0x2
    mov	x25, x5
    cmp	x8, #6
    b.ne	.LBB7_13
// %bb.2:                               // %next.718
    ldr	x0, [x24]
    adrp	x1, o32_operations
    add	x1, x1, :lo12:o32_operations
    mov	w2, #17                         // =0x11
    mov	x26, x7
    bl	asmx_x86_find
    mov	x7, x26
    cbz	x0, .LBB7_13
// %bb.3:                               // %next.729
    ldrb	w8, [x0, #16]
    cmp	x22, #6
    sub	w9, w8, #1
    and	x25, x8, #0xff
    and	w8, w9, #0xff
    cset	w9, eq
    sub	x21, x25, #4
    cmp	w8, #10
    ccmp	x21, #5, #0, lo
    cset	w8, hi
    cmp	w9, w8
    b.eq	.LBB7_17
// %bb.4:                               // %next.752
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.5:                               // %next.760
    mov	x27, x0
    ldr	x0, [x24, #8]
    mov	x1, x19
    mov	x2, x23
    bl	o32_scalar_register
    cbz	x0, .LBB7_18
// %bb.6:                               // %next.771
    ldrb	w26, [x0]
    cmp	w25, #10
    b.hi	.LBB7_8
// %bb.7:                               // %next.771
    cmp	w26, #48
    b.eq	.LBB7_17
.LBB7_8:                                // %next.782
    and	x28, x25, #0xfe
    ldr	x22, [x24, #24]
    str	x0, [sp, #88]                   // 8-byte Spill
    cmp	x28, #2
    b.ne	.LBB7_21
// %bb.9:                               // %bb.move_immediate
    mov	x0, x22
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB7_18
// %bb.10:                              // %next.918
    ldr	x8, [sp, #88]                   // 8-byte Reload
    cmp	w25, #3
    b.ne	.LBB7_27
// %bb.11:
    adrp	x24, o32_sixteen
    add	x24, x24, :lo12:o32_sixteen
.LBB7_12:                               // %bb.binary_result
    mov	x9, x27
    b	.LBB7_25
.LBB7_13:                               // %bb.memory
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x23
    mov	x5, x7
    bl	o32_memory
    cbnz	x0, .LBB7_15
// %bb.14:                              // %next.1019
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x23
    bl	o32_trap
    mov	x5, x25
    cbz	x0, .LBB7_16
.LBB7_15:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB7_18
.LBB7_16:                               // %bb.branch
    cbz	x5, .LBB7_19
.LBB7_17:
    mov	x0, xzr
.LBB7_18:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
.LBB7_19:                               // %next.1034
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x22
    mov	x4, x21
    mov	x5, x23
    bl	o32_branches
    cmp	x0, #0
    ccmp	x22, #2, #0, eq
    b.ne	.LBB7_18
// %bb.20:                              // %next.1053
    mov	x0, x21
    mov	x1, x19
    mov	x2, x24
    mov	w3, #2                          // =0x2
    mov	w4, #14                         // =0xe
    bl	asmx_lower_other
    mov	w8, #4                          // =0x4
    cmp	x0, #0
    csel	x0, xzr, x8, eq
    b	.LBB7_18
.LBB7_21:                               // %next.791
    mov	x0, x22
    mov	x1, x19
    mov	x2, x23
    bl	o32_scalar_register
    cbz	x0, .LBB7_18
// %bb.22:                              // %next.800
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x22, x0
    cmp	w25, #1
    b.eq	.LBB7_27
// %bb.23:                              // %next.800
    cmp	w25, #10
    b.ne	.LBB7_33
// %bb.24:
    mov	x9, x27
    mov	x24, x22
    adrp	x22, o32_zero_value
    add	x22, x22, :lo12:o32_zero_value
.LBB7_25:                               // %bb.binary_result
    adrp	x10, .LCPI7_1
    dup	v4.2d, x24
    adrp	x11, .LCPI7_0
    adrp	x12, .LCPI7_2
    ldr	q0, [x10, :lo12:.LCPI7_1]
    adrp	x10, .LCPI7_3
    ldr	q1, [x11, :lo12:.LCPI7_0]
    ldr	q2, [x12, :lo12:.LCPI7_2]
    ldr	q3, [x10, :lo12:.LCPI7_3]
    ushl	v5.2d, v4.2d, v0.2d
    cmp	w25, #10
    ushl	v6.2d, v4.2d, v1.2d
    ushl	v7.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    uzp1	v4.4s, v4.4s, v7.4s
    uzp1	v5.4s, v6.4s, v5.4s
    uzp1	v4.8h, v5.8h, v4.8h
    xtn	v4.8b, v4.8h
    str	d4, [x19, #24]
    b.hi	.LBB7_30
// %bb.26:
    adrp	x1, o32_binary
    add	x1, x1, :lo12:o32_binary
    b	.LBB7_28
.LBB7_27:
    adrp	x1, o32_move
    add	x1, x1, :lo12:o32_move
    mov	x9, x27
.LBB7_28:                               // %bb.render
    add	x9, x9, #8
    adrp	x10, .LCPI7_1
    dup	v4.2d, x8
    dup	v0.2d, x9
    adrp	x9, .LCPI7_0
    dup	v5.2d, x22
    ldr	q2, [x9, :lo12:.LCPI7_0]
    adrp	x9, .LCPI7_2
    ldr	q1, [x10, :lo12:.LCPI7_1]
    ldr	q3, [x9, :lo12:.LCPI7_2]
    adrp	x9, .LCPI7_3
    mov	x0, x20
    ldr	q6, [x9, :lo12:.LCPI7_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v0.2d, v0.2d, v6.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v6.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    ushl	v5.2d, v5.2d, v6.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    mov	x2, x19
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x3, xzr
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
    bl	asmx_render
    cmp	w25, #9
    b.ne	.LBB7_15
// %bb.29:                              // %next.954
    adrp	x1, o32_complement
    add	x1, x1, :lo12:o32_complement
    mov	x2, x19
    mov	x3, xzr
    b	.LBB7_32
.LBB7_30:                               // %bb.overflow
    dup	v4.2d, x22
    adrp	x8, o32_add_overflow
    add	x8, x8, :lo12:o32_add_overflow
    cmp	w25, #13
    adrp	x9, o32_sub_overflow
    add	x9, x9, :lo12:o32_sub_overflow
    csel	x1, x9, x8, eq
    mov	x0, x20
    mov	x2, x19
    ushl	v0.2d, v4.2d, v0.2d
    ushl	v1.2d, v4.2d, v1.2d
    ushl	v2.2d, v4.2d, v2.2d
    ushl	v3.2d, v4.2d, v3.2d
    mov	x3, xzr
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #16]
    bl	asmx_render
    adrp	x1, o32_trap_overflow
    add	x1, x1, :lo12:o32_trap_overflow
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    cmp	w26, #48
    b.eq	.LBB7_15
// %bb.31:                              // %next.993
    ldr	x3, [sp, #88]                   // 8-byte Reload
    adrp	x1, o32_overflow_result
    add	x1, x1, :lo12:o32_overflow_result
    mov	x2, x19
.LBB7_32:                               // %common.ret
    bl	asmx_render
    b	.LBB7_15
.LBB7_33:                               // %next.808
    ldr	x8, [x24, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB7_17
// %bb.34:                              // %next.816
    ldr	x24, [x24, #40]
    cmp	x21, #2
    b.lo	.LBB7_37
// %bb.35:                              // %switch.early.test
    cmp	w25, #12
    b.hi	.LBB7_40
// %bb.36:                              // %switch.early.test
    mov	w8, #4480                       // =0x1180
    lsr	w8, w8, w25
    tbz	w8, #0, .LBB7_40
.LBB7_37:                               // %bb.immediate_rhs
    mov	x0, x24
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB7_18
// %bb.38:                              // %next.855
    cmp	w25, #4
    b.eq	.LBB7_43
// %bb.39:                              // %next.861
    ldr	x8, [x19]
    adrp	x10, .LCPI7_0
    adrp	x1, o32_narrow_immediate
    add	x1, x1, :lo12:o32_narrow_immediate
    ldr	q0, [x10, :lo12:.LCPI7_0]
    adrp	x10, .LCPI7_3
    sxth	x9, w8
    dup	v1.2d, x8
    adrp	x8, .LCPI7_1
    ldr	q3, [x8, :lo12:.LCPI7_1]
    ldr	q5, [x10, :lo12:.LCPI7_3]
    mov	x0, x20
    dup	v2.2d, x9
    adrp	x9, .LCPI7_2
    mov	x2, x19
    ldr	q4, [x9, :lo12:.LCPI7_2]
    ushl	v0.2d, v1.2d, v0.2d
    mov	x3, xzr
    ushl	v1.2d, v2.2d, v3.2d
    ushl	v3.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    uzp1	v2.4s, v2.4s, v3.4s
    uzp1	v0.4s, v0.4s, v1.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    bl	asmx_render
    mov	x20, x0
    adrp	x24, o32_immediate
    add	x24, x24, :lo12:o32_immediate
    b	.LBB7_41
.LBB7_40:                               // %next.839
    mov	x0, x24
    mov	x1, x19
    mov	x2, x23
    bl	o32_scalar_register
    mov	x24, x0
    cbz	x0, .LBB7_18
.LBB7_41:                               // %bb.signed_inputs
    cmp	x28, #6
    b.ne	.LBB7_43
// %bb.42:                              // %next.885
    adrp	x8, .LCPI7_1
    adrp	x9, .LCPI7_0
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI7_1]
    ldr	q2, [x9, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_2
    dup	v3.2d, x24
    adrp	x9, .LCPI7_3
    ldr	q4, [x8, :lo12:.LCPI7_2]
    ldr	q5, [x9, :lo12:.LCPI7_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x1, o32_sign_left
    add	x1, x1, :lo12:o32_sign_left
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #16]
    bl	asmx_render
    adrp	x1, o32_sign_right
    add	x1, x1, :lo12:o32_sign_right
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    ldr	x8, [sp, #88]                   // 8-byte Reload
    mov	x20, x0
    adrp	x22, o32_left
    add	x22, x22, :lo12:o32_left
    adrp	x24, o32_right
    add	x24, x24, :lo12:o32_right
    b	.LBB7_12
.LBB7_43:
    ldr	x8, [sp, #88]                   // 8-byte Reload
    b	.LBB7_12
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	o32_operations                  // @o32_operations
o32_operations:
    .asciz	"move\000\000\000\000mov32\000\000\000\001li\000\000\000\000\000\000mov32\000\000\000\002lui\000\000\000\000\000shl32\000\000\000\003addu\000\000\000\000add32\000\000\000\000addiu\000\000\000add32\000\000\000\005subu\000\000\000\000sub32\000\000\000\000mul\000\000\000\000\000mul32\000\000\000\000and\000\000\000\000\000and32\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000\000andi\000\000\000\000and32\000\000\000\004ori\000\000\000\000\000or32\000\000\000\000\004xori\000\000\000\000xor32\000\000\000\004sll\000\000\000\000\000shl32\000\000\000\004srl\000\000\000\000\000lshr32\000\000\004sra\000\000\000\000\000ashr32\000\000\004sllv\000\000\000\000shl32\000\000\000\000srlv\000\000\000\000lshr32\000\000\000srav\000\000\000\000ashr32\000\000\000slt\000\000\000\000\000slt\000\000\000\000\000\006slti\000\000\000\000slt\000\000\000\000\000\007sltu\000\000\000\000ult\000\000\000\000\000\000sltiu\000\000\000ult\000\000\000\000\000\bnor\000\000\000\000\000or32\000\000\000\000\tnegu\000\000\000\000sub32\000\000\000\nadd\000\000\000\000\000add32\000\000\000\013addi\000\000\000\000add32\000\000\000\fsub\000\000\000\000\000sub32\000\000\000\r"

    .globl	o32_traps                       // @o32_traps
o32_traps:
    .asciz	"teq\000\000\000\000\000eq\000\000\000\000\000\000\000tne\000\000\000\000\000ne\000\000\000\000\000\000\000tlt\000\000\000\000\000slt\000\000\000\000\000\001tge\000\000\000\000\000sge\000\000\000\000\000\001tltu\000\000\000\000ult\000\000\000\000\000\000tgeu\000\000\000\000uge\000\000\000\000\000\000teqi\000\000\000\000eq\000\000\000\000\000\000\002tnei\000\000\000\000ne\000\000\000\000\000\000\002tlti\000\000\000\000slt\000\000\000\000\000\003tgei\000\000\000\000sge\000\000\000\000\000\003tltiu\000\000\000ult\000\000\000\000\000\002tgeiu\000\000\000uge\000\000\000\000\000\002"

    .globl	o32_aliases                     // @o32_aliases
o32_aliases:
    .asciz	"\000\000\000\000\000\000\000\000v0\000\000v1\000\000a0\000\000a1\000\000a2\000\000a3\000\000t0\000\000t1\000\000t2\000\000t3\000\000t4\000\000t5\000\000t6\000\000t7\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t8\000\000t9\000"

    .globl	o32_names                       // @o32_names
o32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25"

    .globl	o32_zero_name                   // @o32_zero_name
o32_zero_name:
    .asciz	"zero"

    .globl	o32_zero_value                  // @o32_zero_value
o32_zero_value:
    .asciz	"0"

    .globl	o32_sixteen                     // @o32_sixteen
o32_sixteen:
    .asciz	"16"

    .globl	o32_immediate                   // @o32_immediate
o32_immediate:
    .asciz	"__asmx_o32_imm"

    .globl	o32_left                        // @o32_left
o32_left:
    .asciz	"__asmx_o32_left"

    .globl	o32_right                       // @o32_right
o32_right:
    .asciz	"__asmx_o32_right"

    .globl	o32_complement                  // @o32_complement
o32_complement:
    .asciz	"    xor32 #b, #b, -1\n"

    .globl	o32_narrow_immediate            // @o32_narrow_immediate
o32_narrow_immediate:
    .asciz	"    mov32 __asmx_o32_imm, #0\n"

    .globl	o32_move                        // @o32_move
o32_move:
    .asciz	"    #a #b, #c\n"

    .globl	o32_binary                      // @o32_binary
o32_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	o32_sign_left                   // @o32_sign_left
o32_sign_left:
    .asciz	"    mov32s __asmx_o32_left, #c\n"

    .globl	o32_sign_right                  // @o32_sign_right
o32_sign_right:
    .asciz	"    mov32s __asmx_o32_right, #d\n"

    .globl	o32_jump                        // @o32_jump
o32_jump:
    .asciz	"b"

    .globl	o32_eq                          // @o32_eq
o32_eq:
    .asciz	"beq"

    .globl	o32_ne                          // @o32_ne
o32_ne:
    .asciz	"bne"

    .globl	o32_eqz                         // @o32_eqz
o32_eqz:
    .asciz	"beqz"

    .globl	o32_nez                         // @o32_nez
o32_nez:
    .asciz	"bnez"

    .globl	o32_branch_jump                 // @o32_branch_jump
o32_branch_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	o32_branch_eq                   // @o32_branch_eq
o32_branch_eq:
    .asciz	"    eq __asmx_o32_condition, #a, #b\n"

    .globl	o32_branch_ne                   // @o32_branch_ne
o32_branch_ne:
    .asciz	"    ne __asmx_o32_condition, #a, #b\n"

    .globl	o32_branch_conditional          // @o32_branch_conditional
o32_branch_conditional:
    .asciz	"    br __asmx_o32_condition, asmx_bb_#s\n"

    .globl	o32_set                         // @o32_set
o32_set:
    .asciz	".set"

    .globl	o32_noreorder                   // @o32_noreorder
o32_noreorder:
    .asciz	"noreorder"

    .globl	o32_reorder                     // @o32_reorder
o32_reorder:
    .asciz	"reorder"

    .globl	o32_push                        // @o32_push
o32_push:
    .asciz	"push"

    .globl	o32_pop                         // @o32_pop
o32_pop:
    .asciz	"pop"

    .globl	o32_memory_codes                // @o32_memory_codes
o32_memory_codes:
    .asciz	"lb\000\000\000\001lbu\000\000\000lh\000\000\001\001lhu\000\001\000lw\000\000\002\000sb\000\000\000\002sh\000\000\001\002sw\000\000\002\002"

    .globl	o32_memory_widths               // @o32_memory_widths
o32_memory_widths:
    .asciz	"8\000\00016\00032"

    .globl	o32_memory_load                 // @o32_memory_load
o32_memory_load:
    .asciz	"    load#s #b, #c, #d\n"

    .globl	o32_memory_store                // @o32_memory_store
o32_memory_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	o32_memory_bytes                // @o32_memory_bytes
o32_memory_bytes:
    .asciz	"__asmx_endian_value"

    .globl	o32_swapped_value               // @o32_swapped_value
o32_swapped_value:
    .asciz	"    mov32 #s, __asmx_endian_value\n"

    .globl	o32_sign_load                   // @o32_sign_load
o32_sign_load:
    .asciz	"    shl32 #s, #s, #0\n    ashr32 #s, #s, #0\n"

    .globl	o32_conditional_trap            // @o32_conditional_trap
o32_conditional_trap:
    .asciz	"    #a __asmx_o32_trap, #c, #d\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	o32_add_overflow                // @o32_add_overflow
o32_add_overflow:
    .asciz	"    add32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #d, __asmx_o32_result\n"

    .globl	o32_sub_overflow                // @o32_sub_overflow
o32_sub_overflow:
    .asciz	"    sub32 __asmx_o32_result, #c, #d\n    xor32 __asmx_o32_over_a, #c, __asmx_o32_result\n    xor32 __asmx_o32_over_b, #c, #d\n"

    .globl	o32_trap_overflow               // @o32_trap_overflow
o32_trap_overflow:
    .asciz	"    and32 __asmx_o32_trap, __asmx_o32_over_a, __asmx_o32_over_b\n    lshr32 __asmx_o32_trap, __asmx_o32_trap, 31\n    .asmx_trap_if __asmx_o32_trap\n"

    .globl	o32_overflow_result             // @o32_overflow_result
o32_overflow_result:
    .asciz	"    mov32 #s, __asmx_o32_result\n"

