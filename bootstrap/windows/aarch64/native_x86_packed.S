    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	packed_operand;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	packed_operand                  // -- Begin function packed_operand
    .p2align	2
packed_operand:                         // @packed_operand
.seh_proc packed_operand
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #37
    b.ne	.LBB0_4
// %bb.1:                               // %next.7
    ldrb	w8, [x0, #1]
    sub	x19, x8, #120
    cmp	x19, #1
    b.hi	.LBB0_4
// %bb.2:                               // %next.15
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0, #2]
    mov	w9, #28013                      // =0x6d6d
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB0_4
// %bb.3:                               // %next.21
    ldrb	w8, [x0, #4]!
    sub	w8, w8, #58
    cmn	w8, #10
    b.hs	.LBB0_6
.LBB0_4:
    mov	x0, xzr
.LBB0_5:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB0_6:                                // %next.31
    mov	x20, x1
    bl	asmx_literal
    cbz	x0, .LBB0_5
// %bb.7:                               // %next.38
    ldr	x0, [x20]
    strb	w19, [x20, #64]
    bl	asmx_x86_packed_name
    b	.LBB0_5
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	packed_copy;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function packed_copy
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
    .globl	packed_copy
    .p2align	2
packed_copy:                            // @packed_copy
.seh_proc packed_copy
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    stp	d8, d9, [sp, #48]               // 16-byte Folded Spill
    .seh_save_fregp	d8, 48
    .seh_endprologue
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    ldr	q2, [x9, :lo12:.LCPI1_1]
    adrp	x8, .LCPI1_2
    adrp	x9, .LCPI1_3
    dup	v3.2d, x3
    ldr	q4, [x8, :lo12:.LCPI1_2]
    ldr	q5, [x9, :lo12:.LCPI1_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    cmp	x4, #0
    mov	w8, #4                          // =0x4
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	w9, #2                          // =0x2
    mov	x19, x2
    mov	x20, x1
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    csel	x23, x9, x8, eq
    uzp1	v3.4s, v3.4s, v4.4s
    adrp	x8, packed_copy_word
    add	x8, x8, :lo12:packed_copy_word
    cmp	x3, #0
    adrp	x9, packed_zero_word
    add	x9, x9, :lo12:packed_zero_word
    mov	x22, xzr
    csel	x21, x9, x8, eq
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v8.8b, v0.8h
    xtn	v9.8b, v1.8h
.LBB1_1:                                // %next.61
                                        // =>This Inner Loop Header: Depth=1
    movi	v0.2d, #0000000000000000
    mov	x1, x21
    mov	x2, x20
    mov	x3, x19
    str	d9, [x20, #16]
    mov	v0.b[0], w22
    stp	d0, d8, [x20]
    bl	asmx_render
    add	x22, x22, #1
    cmp	x23, x22
    b.ne	.LBB1_1
// %bb.2:                               // %bb.complete
    mov	w0, #1                          // =0x1
    .seh_startepilogue
    ldp	d8, d9, [sp, #48]               // 16-byte Folded Reload
    .seh_save_fregp	d8, 48
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	packed_access;
    .scl	2;
    .type	32;
    .endef
    .globl	packed_access                   // -- Begin function packed_access
    .p2align	2
packed_access:                          // @packed_access
.seh_proc packed_access
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x19, x1
    mov	x1, x2
    mov	x2, x3
    mov	x3, x19
    mov	x21, x6
    mov	x22, x5
    mov	x20, x4
    bl	asmx_x86_address
    cbz	x0, .LBB2_2
// %bb.1:                               // %next.104
    ldp	x8, x9, [x19, #16]
    adrp	x10, packed_shapes
    add	x10, x10, :lo12:packed_shapes
    adrp	x11, packed_vstore
    add	x11, x11, :lo12:packed_vstore
    add	x10, x10, x22, lsl #3
    adrp	x12, packed_vload
    add	x12, x12, :lo12:packed_vload
    cmp	x21, #0
    mov	x1, x19
    mov	x7, xzr
    csel	x2, x12, x11, eq
    csel	x4, x20, x8, eq
    csel	x5, x8, x9, eq
    csel	x6, x9, x20, eq
    add	x3, x10, #48
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	asmx_expand_native_vector
.LBB2_2:                                // %common.ret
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
    .def	asmx_lower_x86_packed;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_x86_packed           // -- Begin function asmx_lower_x86_packed
    .p2align	2
asmx_lower_x86_packed:                  // @asmx_lower_x86_packed
.seh_proc asmx_lower_x86_packed
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x19, 32
    stp	x21, x22, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x21, 48
    stp	x23, x24, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x23, 64
    stp	x25, x26, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x25, 80
    stp	x27, x28, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x27, 96
    str	x30, [sp, #112]                 // 8-byte Spill
    .seh_save_reg	x30, 112
    .seh_endprologue
    ldr	x21, [x2]
    mov	x19, x1
    mov	x20, x0
    adrp	x1, packed_vzero
    add	x1, x1, :lo12:packed_vzero
    mov	x22, x3
    mov	x0, x21
    mov	x24, x2
    bl	asmx_streq
    cbz	x0, .LBB3_4
// %bb.1:                               // %bb.zero_all_upper
    cmp	x22, #1
    b.ne	.LBB3_5
// %bb.2:                               // %next.635.preheader
    mov	x0, xzr
    bl	asmx_x86_packed_name
    adrp	x21, packed_zero_upper
    add	x21, x21, :lo12:packed_zero_upper
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #1                          // =0x1
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #2                          // =0x2
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #3                          // =0x3
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #4                          // =0x4
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #5                          // =0x5
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #6                          // =0x6
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #7                          // =0x7
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #8                          // =0x8
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #9                          // =0x9
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #10                         // =0xa
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #11                         // =0xb
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #12                         // =0xc
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #13                         // =0xd
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #14                         // =0xe
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
    bl	asmx_render
    mov	x20, x0
    mov	w0, #15                         // =0xf
    bl	asmx_x86_packed_name
    mov	x3, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x19
.LBB3_3:                                // %common.ret
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB3_6
.LBB3_4:                                // %next.167
    cmp	x22, #4
    b.hs	.LBB3_7
.LBB3_5:
    mov	x0, xzr
.LBB3_6:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #112]                 // 8-byte Reload
    .seh_save_reg	x30, 112
    ldp	x27, x28, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x27, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    ret
.LBB3_7:                                // %next.171
    mov	x8, x21
    adrp	x1, packed_operations
    add	x1, x1, :lo12:packed_operations
    ldrb	w28, [x8], #1
    mov	w2, #10                         // =0xa
    cmp	w28, #118
    csel	x0, x21, x8, ne
    bl	asmx_x86_find
    cbz	x0, .LBB3_6
// %bb.8:                               // %next.187
    ldrb	w25, [x0, #8]
    cbz	w25, .LBB3_23
// %bb.9:                               // %next.193
    cmp	w28, #118
    cset	w8, eq
    cmp	w25, #9
    cset	w9, ne
    cset	w10, eq
    ands	w23, w8, w9
    mov	x8, #-4                         // =0xfffffffffffffffc
    mov	x9, #-6                         // =0xfffffffffffffffa
    csel	x8, x9, x8, ne
    add	x21, x8, x22
    cmp	x21, #7
    b.hi	.LBB3_5
// %bb.10:                              // %next.209
    add	x26, x21, #1
    add	x27, x24, #8
    ldr	x8, [x27, x26, lsl #3]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.11:                              // %next.226
    lsl	x22, x22, #3
    ldrb	w9, [x0, #9]
    mov	x1, x19
    add	x8, x24, x22
    stp	x9, x10, [sp, #16]              // 16-byte Folded Spill
    ldur	x0, [x8, #-8]
    bl	packed_operand
    str	x0, [sp, #120]                  // 8-byte Spill
    cbz	x0, .LBB3_6
// %bb.12:                              // %next.240
    ldrb	w8, [x19, #64]
    cmp	w28, #118
    b.eq	.LBB3_14
// %bb.13:                              // %next.240
    tbnz	w8, #0, .LBB3_5
.LBB3_14:                               // %next.249
    str	x8, [sp, #8]                    // 8-byte Spill
    cbz	x21, .LBB3_42
// %bb.15:
    adrp	x4, packed_memory_input
    add	x4, x4, :lo12:packed_memory_input
.LBB3_16:                               // %bb.second_operand
    ldr	x8, [sp, #120]                  // 8-byte Reload
    cmp	w25, #9
    csel	x0, x4, x8, eq
    tbz	w23, #0, .LBB3_20
// %bb.17:                              // %next.274
    add	x8, x24, x22
    ldur	x9, [x8, #-16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_5
// %bb.18:                              // %next.287
    ldur	x0, [x8, #-24]
    mov	x1, x19
    mov	x22, x4
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.19:                              // %next.299
    ldrb	w8, [x19, #64]
    ldr	x9, [sp, #8]                    // 8-byte Reload
    mov	x4, x22
    cmp	w8, w9
    b.ne	.LBB3_5
.LBB3_20:                               // %bb.arithmetic
    cmp	w25, #5
    b.ne	.LBB3_44
// %bb.21:                              // %bb.arithmetic
    cmp	x0, x4
    b.ne	.LBB3_44
// %bb.22:                              // %bb.zero_vector
    ldr	x22, [sp, #120]                 // 8-byte Reload
    ldr	x21, [sp, #8]                   // 8-byte Reload
    mov	x0, x20
    mov	x1, x19
    mov	x3, xzr
    mov	x2, x22
    b	.LBB3_29
.LBB3_23:                               // %bb.move
    cmp	x22, #4
    b.ne	.LBB3_30
// %bb.24:                              // %bb.move_register
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.25:                              // %next.544
    ldr	x0, [x24, #8]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.26:                              // %next.553
    mov	x23, x0
    ldr	x0, [x24, #24]
    ldrb	w21, [x19, #64]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.27:                              // %next.564
    ldrb	w8, [x19, #64]
    and	x9, x21, #0x1
    cmp	w28, #118
    csel	x9, xzr, x9, eq
    cmp	w8, w21
    csinc	x8, x9, xzr, eq
    cbnz	x8, .LBB3_5
// %bb.28:                              // %next.579
    mov	x22, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          // =0x2
    bl	asmx_x86_sync_low
    mov	x1, x19
    mov	x2, x22
    mov	x3, x23
.LBB3_29:                               // %bb.updated
    mov	x4, x21
    bl	packed_copy
    b	.LBB3_54
.LBB3_30:                               // %next.438
    sub	x8, x22, #12
    cmn	x8, #6
    b.lo	.LBB3_5
// %bb.31:                              // %next.444
    mov	x25, x24
    mov	x1, x19
    ldr	x0, [x25, #8]!
    bl	packed_operand
    mov	x23, x0
    cbz	x0, .LBB3_38
// %bb.32:                              // %bb.store
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_5
// %bb.33:                              // %bb.memory.thread
    ldrb	w21, [x19, #64]
    cmp	w28, #118
    b.eq	.LBB3_35
// %bb.34:                              // %bb.memory.thread
    tbnz	w21, #0, .LBB3_5
.LBB3_35:                               // %next.509
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	w3, #2                          // =0x2
    add	x25, x24, #24
    sub	x26, x22, #3
    bl	asmx_x86_sync_low
    mov	x1, x0
    mov	w0, #1                          // =0x1
    mov	x22, x23
.LBB3_36:                               // %bb.transferred
    mov	x6, x0
    mov	x0, x1
    mov	x1, x19
    mov	x2, x25
    mov	x3, x26
    mov	x4, x22
    mov	x5, x21
    bl	packed_access
    cmp	x0, #0
    mov	x8, x0
    cset	w0, ne
    cbnz	x23, .LBB3_6
// %bb.37:                              // %bb.transferred
    cbnz	x8, .LBB3_54
    b	.LBB3_6
.LBB3_38:                               // %next.453
    sub	x26, x22, #3
    lsl	x8, x26, #3
    ldr	x9, [x25, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB3_5
// %bb.39:                              // %next.468
    add	x8, x24, x8
    mov	x1, x19
    ldr	x0, [x8, #16]
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.40:                              // %bb.memory
    ldrb	w21, [x19, #64]
    mov	x22, x0
    cmp	w28, #118
    mov	x0, xzr
    mov	x1, x20
    b.eq	.LBB3_36
// %bb.41:                              // %bb.memory
    tbnz	w21, #0, .LBB3_6
    b	.LBB3_36
.LBB3_42:                               // %next.252
    ldr	x0, [x27]
    mov	x1, x19
    bl	packed_operand
    cbz	x0, .LBB3_6
// %bb.43:                              // %next.261
    ldrb	w8, [x19, #64]
    ldr	x9, [sp, #8]                    // 8-byte Reload
    mov	x4, x0
    cmp	w8, w9
    b.ne	.LBB3_5
    b	.LBB3_16
.LBB3_44:                               // %next.316
    cmp	w25, #6
    ccmp	w25, #15, #4, ne
    csel	x22, x4, x0, eq
    csel	x24, x0, x4, eq
    cbz	x21, .LBB3_48
// %bb.45:                              // %next.351
    ldr	x21, [sp, #8]                   // 8-byte Reload
    mov	x0, x20
    mov	x1, x19
    mov	x2, x27
    mov	x3, x26
    mov	x6, xzr
    mov	x5, x21
    bl	packed_access
    cbz	x0, .LBB3_6
// %bb.46:                              // %next.369
    mov	x0, x20
    mov	x27, x22
    bl	strlen
    ldr	x23, [sp, #16]                  // 8-byte Reload
    cmp	w25, #9
    add	x0, x20, x0
    b.ne	.LBB3_49
// %bb.47:
    ldr	x22, [sp, #120]                 // 8-byte Reload
    b	.LBB3_53
.LBB3_48:                               // %bb.join_first
    mov	x23, x0
    mov	x0, x20
    mov	x1, x19
    mov	x2, x22
    mov	w3, #2                          // =0x2
    mov	x27, x22
    mov	x21, x4
    bl	asmx_x86_sync_low
    cmp	x23, x21
    ldp	x21, x23, [sp, #8]              // 16-byte Folded Reload
    ldr	x22, [sp, #120]                 // 8-byte Reload
    b.ne	.LBB3_51
    b	.LBB3_53
.LBB3_49:                               // %next.377
    ldr	x22, [sp, #120]                 // 8-byte Reload
    cmp	w25, #6
    b.eq	.LBB3_51
// %bb.50:                              // %next.377
    cmp	w25, #15
    b.ne	.LBB3_57
.LBB3_51:                               // %bb.join_second
    mov	x1, x19
    mov	x2, x24
.LBB3_52:                               // %bb.expanded
    mov	w3, #2                          // =0x2
    bl	asmx_x86_sync_low
.LBB3_53:                               // %bb.expanded
    adrp	x9, packed_shapes
    add	x9, x9, :lo12:packed_shapes
    mov	w8, #12                         // =0xc
    add	x9, x9, x23, lsl #4
    adrp	x10, packed_portable
    add	x10, x10, :lo12:packed_portable
    umaddl	x2, w25, w8, x10
    ldr	x7, [sp, #24]                   // 8-byte Reload
    mov	x1, x19
    add	x3, x9, x21, lsl #3
    mov	x4, x22
    mov	x5, x27
    mov	x6, x24
    bl	asmx_expand_native_vector
    cbz	x0, .LBB3_6
.LBB3_54:                               // %bb.updated
    mov	x0, x20
    bl	strlen
    add	x0, x20, x0
    mov	x1, x19
    mov	x2, x22
    mov	w3, #3                          // =0x3
    bl	asmx_x86_sync_low
    mov	x2, x0
    cmp	w28, #118
    mov	w0, #1                          // =0x1
    b.ne	.LBB3_6
// %bb.55:                              // %bb.updated
    cbnz	x21, .LBB3_6
// %bb.56:                              // %next.616
    adrp	x1, packed_zero_upper
    add	x1, x1, :lo12:packed_zero_upper
    mov	x0, x2
    mov	x2, x19
    mov	x3, x22
    b	.LBB3_3
.LBB3_57:                               // %next.379
    mov	x1, x19
    mov	x2, x27
    b	.LBB3_52
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	packed_operations               // @packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"

    .globl	packed_portable                 // @packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"

    .globl	packed_shapes                   // @packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"

    .globl	packed_vzero                    // @packed_vzero
packed_vzero:
    .asciz	"vzeroupper"

    .globl	packed_vload                    // @packed_vload
packed_vload:
    .asciz	"vload"

    .globl	packed_vstore                   // @packed_vstore
packed_vstore:
    .asciz	"vstore"

    .globl	packed_memory_input             // @packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"

    .globl	packed_copy_word                // @packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"

    .globl	packed_zero_word                // @packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"

    .globl	packed_zero_upper               // @packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"

