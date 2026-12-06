    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	scalar_instruction;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function scalar_instruction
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
    .globl	scalar_instruction
    .p2align	2
scalar_instruction:                     // @scalar_instruction
.seh_proc scalar_instruction
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 48
    .seh_endprologue
    mov	x19, x1
    mov	x21, x0
    mov	x25, xzr
    adrp	x20, scalar_operations
    add	x20, x20, :lo12:scalar_operations
    adrp	x22, scalar_narrow
    add	x22, x22, :lo12:scalar_narrow
    adrp	x23, scalar_narrow_signed
    add	x23, x23, :lo12:scalar_narrow_signed
    b	.LBB0_2
.LBB0_1:                                // %bb.next
                                        //   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x20, #8]!
    add	x25, x25, #1
    cbz	w8, .LBB0_12
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_8
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    cmp	x25, #8
    b.hi	.LBB0_1
// %bb.4:                               // %next.17
                                        //   in Loop: Header=BB0_2 Depth=1
    mov	x0, x20
    bl	strlen
    mov	x24, x0
    mov	x0, x21
    mov	x1, x20
    mov	x2, x24
    bl	strncmp
    cbnz	w0, .LBB0_1
// %bb.5:                               // %next.29
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB0_20
// %bb.6:                               // %next.40
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x24
    mov	x1, x23
    bl	asmx_streq
    cbz	x0, .LBB0_1
// %bb.7:                               // %bb.narrow_signed
    cmp	x25, #5
    mov	w8, #768                        // =0x300
    b	.LBB0_9
.LBB0_8:                                // %bb.plain
    cmp	x25, #5
    cset	w8, hi
    cmp	x25, #8
.LBB0_9:                                // %bb.found
    cinc	x22, x8, hi
.LBB0_10:                               // %bb.found
    adrp	x8, .LCPI0_0
    adrp	x9, .LCPI0_1
    dup	v0.2d, x20
    ldr	q1, [x8, :lo12:.LCPI0_0]
    ldr	q2, [x9, :lo12:.LCPI0_1]
    adrp	x8, .LCPI0_2
    dup	v3.2d, x22
    adrp	x9, .LCPI0_3
    ldr	q4, [x8, :lo12:.LCPI0_2]
    ldr	q5, [x9, :lo12:.LCPI0_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	w0, #1                          // =0x1
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
.LBB0_11:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
.LBB0_12:                               // %next.72.preheader
    adrp	x20, scalar_wide_arithmetic
    add	x20, x20, :lo12:scalar_wide_arithmetic
    mov	w22, #3                         // =0x3
.LBB0_13:                               // %next.72
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_10
// %bb.14:                              // %next.79
                                        //   in Loop: Header=BB0_13 Depth=1
    ldrb	w8, [x20, #8]!
    add	x22, x22, #1
    cbnz	w8, .LBB0_13
// %bb.15:                              // %next.88.preheader
    adrp	x20, scalar_memory_operations
    add	x20, x20, :lo12:scalar_memory_operations
.LBB0_16:                               // %next.88
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_19
// %bb.17:                              // %next.95
                                        //   in Loop: Header=BB0_16 Depth=1
    ldrb	w8, [x20, #9]!
    cbnz	w8, .LBB0_16
// %bb.18:
    mov	x0, xzr
    b	.LBB0_11
.LBB0_19:                               // %bb.memory_found
    ldrb	w22, [x20, #8]
    b	.LBB0_10
.LBB0_20:                               // %bb.narrow_unsigned
    cmp	x25, #5
    mov	w8, #256                        // =0x100
    b	.LBB0_9
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	scalar_has_wide_words;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_has_wide_words           // -- Begin function scalar_has_wide_words
    .p2align	2
scalar_has_wide_words:                  // @scalar_has_wide_words
.seh_proc scalar_has_wide_words
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    cbz	x0, .LBB1_5
// %bb.1:                               // %bb.next.preheader
    mov	x20, x0
    adrp	x21, scalar_wide_targets
    add	x21, x21, :lo12:scalar_wide_targets
    mov	w19, #1                         // =0x1
    b	.LBB1_3
.LBB1_2:                                // %bb.advance
                                        //   in Loop: Header=BB1_3 Depth=1
    add	x21, x21, x22
    ldrb	w8, [x21, #1]!
    cbz	w8, .LBB1_5
.LBB1_3:                                // %next.115
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    bl	strlen
    mov	x22, x0
    mov	x0, x20
    mov	x1, x21
    mov	x2, x22
    bl	strncmp
    cbnz	w0, .LBB1_2
// %bb.4:                               // %next.127
                                        //   in Loop: Header=BB1_3 Depth=1
    ldrb	w8, [x20, x22]
    cmp	w8, #45
    b.ne	.LBB1_2
    b	.LBB1_6
.LBB1_5:
    mov	x19, xzr
.LBB1_6:                                // %common.ret
    mov	x0, x19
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
    .def	scalar_soft_divide;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_soft_divide              // -- Begin function scalar_soft_divide
    .p2align	2
scalar_soft_divide:                     // @scalar_soft_divide
.seh_proc scalar_soft_divide
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x19, x1
    adrp	x8, ir_div_unsigned_inputs
    add	x8, x8, :lo12:ir_div_unsigned_inputs
    tst	x2, #0x1
    adrp	x9, ir_div_signed_inputs
    add	x9, x9, :lo12:ir_div_signed_inputs
    mov	x20, x2
    csel	x1, x9, x8, eq
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, ir_div_software
    add	x1, x1, :lo12:ir_div_software
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, ir_div_soft_magnitude
    add	x1, x1, :lo12:ir_div_soft_magnitude
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, ir_div_soft_quotient
    add	x8, x8, :lo12:ir_div_soft_quotient
    cmp	x20, #4
    adrp	x9, ir_div_soft_remainder
    add	x9, x9, :lo12:ir_div_soft_remainder
    mov	x2, x19
    csel	x1, x9, x8, hi
    mov	x3, xzr
    bl	asmx_render
    tbnz	w20, #0, .LBB2_2
// %bb.1:                               // %bb.apply_sign
    adrp	x8, ir_div_soft_quot_sign
    add	x8, x8, :lo12:ir_div_soft_quot_sign
    cmp	x20, #4
    adrp	x9, ir_div_soft_rem_sign
    add	x9, x9, :lo12:ir_div_soft_rem_sign
    mov	x2, x19
    csel	x1, x9, x8, hi
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, ir_div_soft_sign_result
    add	x1, x1, :lo12:ir_div_soft_sign_result
    b	.LBB2_3
.LBB2_2:                                // %next.196
    adrp	x1, ir_div_soft_result
    add	x1, x1, :lo12:ir_div_soft_result
.LBB2_3:                                // %next.196
    mov	x2, x19
    mov	x3, xzr
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	scalar_soft_mulhi;
    .scl	2;
    .type	32;
    .endef
    .globl	scalar_soft_mulhi               // -- Begin function scalar_soft_mulhi
    .p2align	2
scalar_soft_mulhi:                      // @scalar_soft_mulhi
.seh_proc scalar_soft_mulhi
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x20, x1
    mov	x19, x2
    adrp	x1, ir_mulhi_software
    add	x1, x1, :lo12:ir_mulhi_software
    mov	x2, x20
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, ir_mulhi_lsign
    add	x8, x8, :lo12:ir_mulhi_lsign
    cmp	x19, #7
    adrp	x9, ir_mulhi_lzero
    add	x9, x9, :lo12:ir_mulhi_lzero
    mov	x2, x20
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, ir_mulhi_rzero
    add	x8, x8, :lo12:ir_mulhi_rzero
    cmp	x19, #8
    adrp	x9, ir_mulhi_rsign
    add	x9, x9, :lo12:ir_mulhi_rsign
    mov	x2, x20
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, ir_mulhi_result
    add	x1, x1, :lo12:ir_mulhi_result
    mov	x2, x20
    mov	x3, xzr
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_scalar;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_scalar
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
    .globl	asmx_emit_scalar
    .p2align	2
asmx_emit_scalar:                       // @asmx_emit_scalar
.seh_proc asmx_emit_scalar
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
    cmp	x1, #4
    b.lo	.LBB4_39
// %bb.1:                               // %next.297
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_39
// %bb.2:                               // %next.305
    ldr	x19, [x2, #8]
    cmp	x1, #4
    b.eq	.LBB4_21
// %bb.3:                               // %next.305
    cmp	x1, #8
    add	x27, x3, #32
    b.eq	.LBB4_12
// %bb.4:                               // %next.305
    cmp	x1, #6
    b.ne	.LBB4_39
// %bb.5:                               // %bb.binary
    ldr	x8, [x0, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB4_39
// %bb.6:                               // %next.323
    mov	x26, x0
    ldr	x0, [x0]
    add	x1, x3, #96
    mov	x24, x5
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    bl	scalar_instruction
    cbz	x0, .LBB4_39
// %bb.7:                               // %next.332
    ldp	x28, x23, [x20, #96]
    mov	w8, #8                          // =0x8
    mov	w9, #24                         // =0x18
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    tst	x23, #0x40
    csel	x8, x9, x8, eq
    ldr	x0, [x8, x26]
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.8:                               // %next.354
    tst	x23, #0x40
    mov	w8, #24                         // =0x18
    mov	w9, #40                         // =0x28
    csel	x8, x9, x8, eq
    add	x1, x20, #32
    mov	x2, x22
    ldr	x0, [x8, x26]
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.9:                               // %next.368
    ldr	x25, [x22, #16]
    adrp	x8, .LCPI4_0
    adrp	x10, .LCPI4_1
    ldr	q0, [x8, :lo12:.LCPI4_0]
    ldr	q1, [x10, :lo12:.LCPI4_1]
    adrp	x10, .LCPI4_2
    add	x8, x25, #1
    dup	v2.2d, x25
    ldr	q4, [x10, :lo12:.LCPI4_2]
    dup	v3.2d, x8
    adrp	x8, .LCPI4_3
    dup	v6.2d, x20
    ldr	q5, [x8, :lo12:.LCPI4_3]
    dup	v21.2d, x27
    dup	v22.2d, x28
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v18.2d, v3.2d, v0.2d
    ushl	v19.2d, v3.2d, v1.2d
    ushl	v20.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ushl	v23.2d, v6.2d, v0.2d
    ushl	v24.2d, v6.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    mov	w9, #80                         // =0x50
    uzp1	v2.4s, v2.4s, v17.4s
    ushl	v17.2d, v6.2d, v4.2d
    uzp1	v16.4s, v19.4s, v18.4s
    uzp1	v3.4s, v3.4s, v20.4s
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v18.2d, v21.2d, v0.2d
    ushl	v19.2d, v21.2d, v1.2d
    ushl	v20.2d, v21.2d, v4.2d
    mov	x8, x20
    ushl	v21.2d, v21.2d, v5.2d
    ushl	v0.2d, v22.2d, v0.2d
    tst	x23, x9
    ushl	v1.2d, v22.2d, v1.2d
    ushl	v4.2d, v22.2d, v4.2d
    ushl	v5.2d, v22.2d, v5.2d
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v17.4s, v24.4s, v23.4s
    uzp1	v18.4s, v19.4s, v18.4s
    uzp1	v20.4s, v21.4s, v20.4s
    uzp1	v3.8h, v16.8h, v3.8h
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v7.8h, v2.8h
    uzp1	v2.8h, v17.8h, v6.8h
    uzp1	v5.8h, v18.8h, v20.8h
    xtn	v3.8b, v3.8h
    uzp1	v0.8h, v0.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v4.8b, v5.8h
    str	d3, [x22, #16]
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x20, #96]
    stp	d4, d0, [x20, #112]
    b.eq	.LBB4_34
// %bb.10:                              // %bb.address
    adrp	x1, ir_scalar_address
    add	x1, x1, :lo12:ir_scalar_address
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x3, xzr
    bl	asmx_render
    tbnz	w23, #6, .LBB4_38
// %bb.11:                              // %next.602
    add	x1, x20, #96
    and	x2, x23, #0xf
    and	x3, x23, #0x20
    mov	x4, x25
    bl	asmx_render_load
    b	.LBB4_30
.LBB4_12:                               // %bb.selection
    mov	x26, x0
    ldr	x0, [x0]
    adrp	x1, scalar_select
    add	x1, x1, :lo12:scalar_select
    mov	x22, x2
    mov	x21, x4
    mov	x20, x3
    bl	asmx_streq
    cbz	x0, .LBB4_39
// %bb.13:                              // %next.756
    ldr	x9, [x26, #32]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_39
// %bb.14:                              // %next.764
    ldr	x9, [x26, #48]
    mov	x8, x26
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB4_39
// %bb.15:                              // %next.772
    ldr	x0, [x8, #24]
    mov	x2, x22
    mov	x1, x20
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.16:                              // %next.785
    ldr	x0, [x26, #40]
    add	x1, x20, #32
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.17:                              // %next.798
    ldr	x0, [x26, #56]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    add	x23, x20, #64
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.18:                              // %next.813
    ldr	x9, [x22, #16]
    adrp	x10, .LCPI4_0
    dup	v6.2d, x20
    ldr	q0, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_1
    dup	v21.2d, x27
    ldr	q1, [x10, :lo12:.LCPI4_1]
    add	x10, x9, #1
    dup	v2.2d, x9
    adrp	x9, .LCPI4_2
    dup	v3.2d, x10
    adrp	x10, .LCPI4_3
    ldr	q4, [x9, :lo12:.LCPI4_2]
    ldr	q5, [x10, :lo12:.LCPI4_3]
    dup	v22.2d, x23
    ushl	v7.2d, v2.2d, v0.2d
    ushl	v16.2d, v2.2d, v1.2d
    ushl	v23.2d, v6.2d, v0.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v2.2d, v2.2d, v5.2d
    ushl	v18.2d, v3.2d, v0.2d
    ushl	v19.2d, v3.2d, v1.2d
    ushl	v20.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    ushl	v24.2d, v6.2d, v1.2d
    uzp1	v7.4s, v16.4s, v7.4s
    adrp	x1, ir_scalar_select
    add	x1, x1, :lo12:ir_scalar_select
    uzp1	v2.4s, v2.4s, v17.4s
    ushl	v17.2d, v6.2d, v4.2d
    uzp1	v3.4s, v3.4s, v20.4s
    uzp1	v16.4s, v19.4s, v18.4s
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v18.2d, v21.2d, v0.2d
    ushl	v19.2d, v21.2d, v1.2d
    ushl	v20.2d, v21.2d, v4.2d
    ushl	v21.2d, v21.2d, v5.2d
    ushl	v0.2d, v22.2d, v0.2d
    add	x0, x20, #128
    ushl	v1.2d, v22.2d, v1.2d
    ushl	v4.2d, v22.2d, v4.2d
    ushl	v5.2d, v22.2d, v5.2d
    uzp1	v6.4s, v6.4s, v17.4s
    uzp1	v17.4s, v24.4s, v23.4s
    uzp1	v18.4s, v19.4s, v18.4s
    uzp1	v20.4s, v21.4s, v20.4s
    uzp1	v3.8h, v16.8h, v3.8h
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v1.8h, v7.8h, v2.8h
    uzp1	v2.8h, v17.8h, v6.8h
    uzp1	v5.8h, v18.8h, v20.8h
    xtn	v3.8b, v3.8h
    uzp1	v0.8h, v0.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v4.8b, v5.8h
    str	d3, [x22, #16]
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x20, #96]
    stp	d4, d0, [x20, #112]
.LBB4_19:                               // %bb.assign
    add	x2, x20, #96
.LBB4_20:                               // %bb.assign
    mov	x3, xzr
    b	.LBB4_29
.LBB4_21:                               // %bb.move
    ldr	x24, [x0]
    mov	x26, x0
    adrp	x1, scalar_move
    add	x1, x1, :lo12:scalar_move
    mov	x22, x2
    mov	x21, x4
    mov	x0, x24
    mov	x20, x3
    bl	asmx_streq
    cbz	x0, .LBB4_25
// %bb.22:                              // %bb.direct_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.23:                              // %next.722
    ldr	x23, [x26, #8]
    mov	x1, x22
    mov	x2, x21
    mov	x0, x23
    bl	asmx_write_register
    cbz	x0, .LBB4_39
// %bb.24:                              // %next.733
    adrp	x9, .LCPI4_0
    dup	v0.2d, x20
    adrp	x10, .LCPI4_1
    adrp	x11, .LCPI4_2
    ldr	q1, [x9, :lo12:.LCPI4_0]
    adrp	x9, .LCPI4_3
    ldr	q2, [x10, :lo12:.LCPI4_1]
    ldr	q3, [x11, :lo12:.LCPI4_2]
    ldr	q4, [x9, :lo12:.LCPI4_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, ir_scalar_move
    add	x1, x1, :lo12:ir_scalar_move
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x0, x20, #128
    add	x2, x20, #96
    mov	x3, x23
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #104]
    b	.LBB4_32
.LBB4_25:                               // %next.651
    adrp	x1, scalar_move32
    add	x1, x1, :lo12:scalar_move32
    mov	x0, x24
    bl	asmx_streq
    mov	x23, x0
    cbnz	x0, .LBB4_27
// %bb.26:                              // %next.659
    adrp	x1, scalar_move32s
    add	x1, x1, :lo12:scalar_move32s
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB4_39
.LBB4_27:                               // %bb.narrow_move
    ldr	x0, [x26, #24]
    mov	x1, x20
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB4_39
// %bb.28:                              // %next.680
    ldr	x9, [x22, #16]
    adrp	x10, .LCPI4_0
    dup	v1.2d, x20
    ldr	q3, [x10, :lo12:.LCPI4_0]
    adrp	x10, .LCPI4_3
    adrp	x8, ir_zero_extend
    add	x8, x8, :lo12:ir_zero_extend
    add	x11, x9, #1
    dup	v0.2d, x9
    adrp	x9, .LCPI4_1
    dup	v2.2d, x11
    adrp	x11, .LCPI4_2
    ldr	q4, [x9, :lo12:.LCPI4_1]
    ldr	q5, [x11, :lo12:.LCPI4_2]
    ldr	q6, [x10, :lo12:.LCPI4_3]
    ushl	v7.2d, v1.2d, v3.2d
    ushl	v16.2d, v0.2d, v3.2d
    cmp	x23, #0
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v18.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v19.2d, v0.2d, v4.2d
    ushl	v20.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v1.2d, v1.2d, v6.2d
    uzp1	v3.4s, v17.4s, v3.4s
    adrp	x9, ir_sign_extend
    add	x9, x9, :lo12:ir_sign_extend
    uzp1	v2.4s, v2.4s, v18.4s
    uzp1	v6.4s, v19.4s, v16.4s
    uzp1	v0.4s, v0.4s, v20.4s
    uzp1	v4.4s, v4.4s, v7.4s
    csel	x3, x9, x8, eq
    uzp1	v1.4s, v1.4s, v5.4s
    adrp	x1, ir_narrow_move
    add	x1, x1, :lo12:ir_narrow_move
    add	x0, x20, #128
    add	x2, x20, #96
    uzp1	v2.8h, v3.8h, v2.8h
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v1.8h, v4.8h, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d2, [x22, #16]
    stp	d0, d1, [x20, #96]
.LBB4_29:                               // %bb.assign
    bl	asmx_render
.LBB4_30:                               // %bb.assign
    ldr	x24, [x26, #8]
    mov	x23, x0
    mov	x1, x22
    mov	x2, x21
    mov	x0, x24
    bl	asmx_write_register
    cbz	x0, .LBB4_39
// %bb.31:                              // %next.852
    adrp	x1, ir_scalar_assign
    add	x1, x1, :lo12:ir_scalar_assign
    add	x2, x20, #96
    mov	x0, x23
    mov	x3, x24
.LBB4_32:                               // %bb.write
    bl	asmx_render
.LBB4_33:                               // %bb.write
    add	x0, x20, #128
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB4_40
.LBB4_34:                               // %next.391
    tbnz	w23, #8, .LBB4_41
// %bb.35:                              // %next.395
    cmp	x23, #6
    b.ls	.LBB4_43
// %bb.36:                              // %bb.mulhi
    mov	x0, x24
    bl	scalar_has_wide_words
    cbz	x0, .LBB4_49
// %bb.37:                              // %next.505
    adrp	x24, ir_sign_extend
    add	x24, x24, :lo12:ir_sign_extend
    cmp	x23, #7
    adrp	x25, ir_zero_extend
    add	x25, x25, :lo12:ir_zero_extend
    adrp	x1, ir_mulhi_left
    add	x1, x1, :lo12:ir_mulhi_left
    csel	x3, x25, x24, eq
    add	x0, x20, #128
    add	x2, x20, #96
    bl	asmx_render
    cmp	x23, #8
    adrp	x1, ir_mulhi_right
    add	x1, x1, :lo12:ir_mulhi_right
    csel	x3, x24, x25, eq
    add	x2, x20, #96
    b	.LBB4_29
.LBB4_38:                               // %bb.write_memory
    mov	x24, x0
    ldr	x0, [x26, #40]
    add	x1, x20, #64
    mov	x2, x22
    mov	x3, x21
    bl	asmx_read_operand
    cbz	w0, .LBB4_42
.LBB4_39:
    mov	w0, #1                          // =0x1
.LBB4_40:                               // %common.ret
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
.LBB4_41:                               // %bb.narrow_alu
    adrp	x1, ir_narrow_inputs
    add	x1, x1, :lo12:ir_narrow_inputs
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x3, xzr
    mov	x24, x8
    bl	asmx_render
    adrp	x8, ir_narrow_shift
    add	x8, x8, :lo12:ir_narrow_shift
    tst	x23, #0x1
    adrp	x9, ir_narrow_plain
    add	x9, x9, :lo12:ir_narrow_plain
    add	x2, x24, #96
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, ir_sign_extend
    add	x8, x8, :lo12:ir_sign_extend
    tst	x23, #0x200
    adrp	x9, ir_zero_extend
    add	x9, x9, :lo12:ir_zero_extend
    adrp	x1, ir_narrow_extend
    add	x1, x1, :lo12:ir_narrow_extend
    csel	x3, x9, x8, eq
    add	x2, x24, #96
    b	.LBB4_29
.LBB4_42:                               // %next.630
    add	x1, x20, #96
    and	x2, x23, #0xf
    add	x4, x20, #64
    mov	x0, x24
    mov	x3, x25
    bl	asmx_render_store
    b	.LBB4_33
.LBB4_43:                               // %next.399
    cmp	x23, #2
    b.ls	.LBB4_46
// %bb.44:                              // %bb.divide
    adrp	x1, ir_div_zero
    add	x1, x1, :lo12:ir_div_zero
    add	x0, x8, #128
    add	x2, x8, #96
    mov	x3, xzr
    bl	asmx_render
    mov	x25, x0
    mov	x0, x24
    bl	scalar_has_wide_words
    cbz	x0, .LBB4_50
// %bb.45:                              // %next.429
    adrp	x8, ir_div_unsigned
    add	x8, x8, :lo12:ir_div_unsigned
    tst	x23, #0x1
    adrp	x9, ir_div_signed
    add	x9, x9, :lo12:ir_div_signed
    add	x2, x20, #96
    csel	x1, x9, x8, eq
    mov	x0, x25
    mov	x3, xzr
    bl	asmx_render
    adrp	x1, ir_div_operation
    add	x1, x1, :lo12:ir_div_operation
    add	x2, x20, #96
    mov	x3, xzr
    bl	asmx_render
    adrp	x8, ir_div_word
    add	x8, x8, :lo12:ir_div_word
    cmp	x23, #4
    adrp	x9, ir_div_negate
    add	x9, x9, :lo12:ir_div_negate
    csel	x8, x9, x8, eq
    b	.LBB4_51
.LBB4_46:                               // %next.403
    cbz	x23, .LBB4_52
// %bb.47:                              // %next.403
    cmp	x23, #2
    b.ne	.LBB4_53
// %bb.48:                              // %bb.compare
    adrp	x1, ir_compare
    add	x1, x1, :lo12:ir_compare
    b	.LBB4_54
.LBB4_49:                               // %bb.soft_mulhi
    add	x0, x20, #128
    add	x1, x20, #96
    mov	x2, x23
    bl	scalar_soft_mulhi
    b	.LBB4_30
.LBB4_50:                               // %bb.soft_divide
    add	x1, x20, #96
    mov	x0, x25
    mov	x2, x23
    bl	scalar_soft_divide
    adrp	x8, ir_div_word
    add	x8, x8, :lo12:ir_div_word
    cmp	x23, #4
.LBB4_51:                               // %bb.assign
    adrp	x9, ir_div_remainder
    add	x9, x9, :lo12:ir_div_remainder
    csel	x1, x9, x8, hi
    b	.LBB4_19
.LBB4_52:
    adrp	x1, ir_scalar
    add	x1, x1, :lo12:ir_scalar
    b	.LBB4_54
.LBB4_53:                               // %bb.shift
    adrp	x1, ir_shift
    add	x1, x1, :lo12:ir_shift
    mov	x8, x20
.LBB4_54:                               // %bb.render
    add	x0, x8, #128
    add	x2, x8, #96
    b	.LBB4_20
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_address
.LCPI5_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI5_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI5_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI5_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_emit_address
    .p2align	2
asmx_emit_address:                      // @asmx_emit_address
.seh_proc asmx_emit_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x25, 48
    .seh_endprologue
    orr	x8, x1, #0x2
    cmp	x8, #6
    b.ne	.LBB5_16
// %bb.1:                               // %next.887
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_16
// %bb.2:                               // %next.895
    ldr	x22, [x0, #24]
    mov	x25, x1
    mov	x23, x0
    add	x1, x2, #104
    mov	x21, x5
    mov	x19, x2
    mov	x0, x22
    mov	x20, x4
    mov	x24, x3
    bl	asmx_symbols_find
    cbz	x0, .LBB5_11
// %bb.3:                               // %bb.known
    ldr	x8, [x0]
    movi	d0, #0x000000ffffffff
    mov	w9, #-2                         // =0xfffffffe
    ldur	s1, [x8, #-8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    cset	w9, eq
    cmp	x21, x9
    b.ne	.LBB5_16
// %bb.4:                               // %next.932
    cmp	x25, #6
    b.ne	.LBB5_13
// %bb.5:                               // %next.934
    mov	w9, #-2                         // =0xfffffffe
    cmp	x8, x9
    b.lo	.LBB5_16
// %bb.6:                               // %next.938
    ldr	x9, [x23, #32]
    mov	x1, x24
    mov	x8, x23
    ldrb	w25, [x9]
    cmp	w25, #45
    b.eq	.LBB5_8
// %bb.7:                               // %next.938
    cmp	w25, #43
    b.ne	.LBB5_16
.LBB5_8:                                // %next.951
    ldrb	w9, [x9, #1]
    cbnz	w9, .LBB5_16
// %bb.9:                               // %next.955
    ldr	x0, [x8, #40]
    bl	asmx_literal
    cbz	x0, .LBB5_16
// %bb.10:                              // %next.964
    ldr	x8, [x24]
    cmp	w25, #45
    mov	x2, x24
    cneg	x8, x8, eq
    b	.LBB5_14
.LBB5_11:                               // %next.906
    cmp	x21, #0
    ccmp	x25, #6, #4, eq
    b.eq	.LBB5_16
// %bb.12:                              // %next.910
    add	x1, x19, #112
    mov	x0, x22
    bl	asmx_find_contract
    cbz	x0, .LBB5_16
.LBB5_13:
    mov	x8, xzr
    mov	x2, x24
.LBB5_14:                               // %bb.emit
    ldr	x9, [x19, #16]
    adrp	x10, .LCPI5_0
    dup	v0.2d, x8
    ldr	q3, [x10, :lo12:.LCPI5_0]
    adrp	x10, .LCPI5_3
    cmp	x21, #0
    add	x8, x9, #1
    dup	v1.2d, x9
    adrp	x9, .LCPI5_1
    dup	v2.2d, x8
    adrp	x8, .LCPI5_2
    ldr	q4, [x9, :lo12:.LCPI5_1]
    ldr	q5, [x8, :lo12:.LCPI5_2]
    ldr	q6, [x10, :lo12:.LCPI5_3]
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v16.2d, v1.2d, v3.2d
    ushl	v19.2d, v1.2d, v4.2d
    adrp	x8, ir_tls_address
    add	x8, x8, :lo12:ir_tls_address
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v17.2d, v2.2d, v4.2d
    ushl	v18.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v20.2d, v1.2d, v5.2d
    ushl	v1.2d, v1.2d, v6.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v5.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v3.4s, v17.4s, v3.4s
    uzp1	v6.4s, v19.4s, v16.4s
    uzp1	v2.4s, v2.4s, v18.4s
    adrp	x9, ir_symbol_address
    add	x9, x9, :lo12:ir_symbol_address
    uzp1	v1.4s, v1.4s, v20.4s
    uzp1	v4.4s, v4.4s, v7.4s
    csel	x1, x9, x8, eq
    uzp1	v0.4s, v0.4s, v5.4s
    mov	x3, x22
    uzp1	v2.8h, v3.8h, v2.8h
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v0.8h, v4.8h, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d2, [x19, #16]
    stp	d1, d0, [x2, #96]!
    add	x0, x2, #32
    mov	x24, x2
    bl	asmx_render
    ldr	x21, [x23, #8]
    mov	x22, x0
    mov	x1, x19
    mov	x2, x20
    mov	x0, x21
    bl	asmx_write_register
    cbz	x0, .LBB5_16
// %bb.15:                              // %next.1015
    adrp	x1, ir_scalar_assign
    add	x1, x1, :lo12:ir_scalar_assign
    mov	x0, x22
    mov	x2, x24
    mov	x3, x21
    bl	asmx_render
    ldr	x1, [x19, #8]
    add	x0, x24, #32
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB5_17
.LBB5_16:
    mov	w0, #1                          // =0x1
.LBB5_17:                               // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x25, 48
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
    .def	asmx_emit_scalar_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_scalar_return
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
    .globl	asmx_emit_scalar_return
    .p2align	2
asmx_emit_scalar_return:                // @asmx_emit_scalar_return
.seh_proc asmx_emit_scalar_return
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldr	x19, [x3, #8]
    cmp	x2, #6
    b.ne	.LBB6_4
// %bb.1:                               // %bb.void_value
    cmp	x1, #1
    b.ne	.LBB6_6
// %bb.2:
    adrp	x0, ir_return_void
    add	x0, x0, :lo12:ir_return_void
.LBB6_3:                                // %bb.write_return
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB6_7
.LBB6_4:                                // %next.1049
    cmp	x1, #2
    b.ne	.LBB6_6
// %bb.5:                               // %next.1053
    ldr	x0, [x0, #8]
    mov	x20, x2
    mov	x1, x4
    mov	x21, x3
    mov	x2, x3
    mov	x3, x5
    mov	x22, x4
    bl	asmx_read_operand
    cbz	w0, .LBB6_8
.LBB6_6:
    mov	w0, #1                          // =0x1
.LBB6_7:                                // %common.ret
                                        // kill: def $w0 killed $w0 killed $x0
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB6_8:                                // %next.1066
    ldr	x4, [x21, #16]
    adrp	x9, .LCPI6_0
    adrp	x10, .LCPI6_1
    ldr	q1, [x9, :lo12:.LCPI6_0]
    adrp	x9, .LCPI6_3
    ldr	q2, [x10, :lo12:.LCPI6_1]
    add	x8, x4, #1
    ldr	q4, [x9, :lo12:.LCPI6_3]
    mov	x3, x22
    dup	v0.2d, x8
    adrp	x8, .LCPI6_2
    add	x0, x22, #128
    ldr	q3, [x8, :lo12:.LCPI6_2]
    add	x1, x22, #96
    mov	x2, x20
    mov	w5, #1                          // =0x1
    add	x23, x22, #128
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #16]
    bl	asmx_render_cast
    cbz	x0, .LBB6_6
// %bb.9:                               // %next.1091
    mov	x21, x0
    mov	x0, x20
    bl	asmx_llvm_type
    mov	x3, x0
    adrp	x1, ir_return_value
    add	x1, x1, :lo12:ir_return_value
    add	x2, x22, #96
    mov	x0, x21
    bl	asmx_render
    mov	x0, x23
    b	.LBB6_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	scalar_operations               // @scalar_operations
scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"

    .globl	scalar_memory_operations        // @scalar_memory_operations
scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"

    .globl	scalar_narrow                   // @scalar_narrow
scalar_narrow:
    .asciz	"32"

    .globl	scalar_narrow_signed            // @scalar_narrow_signed
scalar_narrow_signed:
    .asciz	"32s"

    .globl	scalar_wide_arithmetic          // @scalar_wide_arithmetic
scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"

    .globl	scalar_wide_targets             // @scalar_wide_targets
scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"

    .globl	ir_zero_extend                  // @ir_zero_extend
ir_zero_extend:
    .asciz	"zext"

    .globl	ir_sign_extend                  // @ir_sign_extend
ir_sign_extend:
    .asciz	"sext"

    .globl	ir_scalar                       // @ir_scalar
ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"

    .globl	ir_shift                        // @ir_shift
ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"

    .globl	ir_compare                      // @ir_compare
ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"

    .globl	ir_narrow_inputs                // @ir_narrow_inputs
ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"

    .globl	ir_narrow_plain                 // @ir_narrow_plain
ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"

    .globl	ir_narrow_shift                 // @ir_narrow_shift
ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"

    .globl	ir_narrow_extend                // @ir_narrow_extend
ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"

    .globl	ir_scalar_address               // @ir_scalar_address
ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"

    .globl	ir_scalar_assign                // @ir_scalar_assign
ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	ir_div_zero                     // @ir_div_zero
ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"

    .globl	ir_div_signed                   // @ir_div_signed
ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"

    .globl	ir_div_unsigned                 // @ir_div_unsigned
ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"

    .globl	ir_div_operation                // @ir_div_operation
ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"

    .globl	ir_div_negate                   // @ir_div_negate
ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"

    .globl	ir_div_word                     // @ir_div_word
ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"

    .globl	ir_div_remainder                // @ir_div_remainder
ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"

    .globl	ir_mulhi_left                   // @ir_mulhi_left
ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"

    .globl	ir_mulhi_right                  // @ir_mulhi_right
ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"

    .globl	ir_div_unsigned_inputs          // @ir_div_unsigned_inputs
ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"

    .globl	ir_div_signed_inputs            // @ir_div_signed_inputs
ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"

    .globl	ir_div_software                 // @ir_div_software
ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"

    .globl	ir_div_soft_quot_sign           // @ir_div_soft_quot_sign
ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"

    .globl	ir_div_soft_rem_sign            // @ir_div_soft_rem_sign
ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"

    .globl	ir_div_soft_quotient            // @ir_div_soft_quotient
ir_div_soft_quotient:
    .asciz	"%quot_out.#0"

    .globl	ir_div_soft_remainder           // @ir_div_soft_remainder
ir_div_soft_remainder:
    .asciz	"%rem_out.#0"

    .globl	ir_div_soft_sign_result         // @ir_div_soft_sign_result
ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"

    .globl	ir_div_soft_result              // @ir_div_soft_result
ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"

    .globl	ir_div_soft_magnitude           // @ir_div_soft_magnitude
ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "

    .globl	ir_mulhi_software               // @ir_mulhi_software
ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"

    .globl	ir_mulhi_lsign                  // @ir_mulhi_lsign
ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"

    .globl	ir_mulhi_lzero                  // @ir_mulhi_lzero
ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"

    .globl	ir_mulhi_rsign                  // @ir_mulhi_rsign
ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"

    .globl	ir_mulhi_rzero                  // @ir_mulhi_rzero
ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"

    .globl	ir_mulhi_result                 // @ir_mulhi_result
ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"

    .globl	scalar_move                     // @scalar_move
scalar_move:
    .asciz	"mov"

    .globl	scalar_move32                   // @scalar_move32
scalar_move32:
    .asciz	"mov32"

    .globl	scalar_move32s                  // @scalar_move32s
scalar_move32s:
    .asciz	"mov32s"

    .globl	scalar_select                   // @scalar_select
scalar_select:
    .asciz	"select"

    .globl	ir_scalar_move                  // @ir_scalar_move
ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"

    .globl	ir_narrow_move                  // @ir_narrow_move
ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"

    .globl	ir_scalar_select                // @ir_scalar_select
ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"

    .globl	ir_symbol_address               // @ir_symbol_address
ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	ir_tls_address                  // @ir_tls_address
ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	ir_return_value                 // @ir_return_value
ir_return_value:
    .asciz	"  ret #s %out.#0\n"

    .globl	ir_return_void                  // @ir_return_void
ir_return_void:
    .asciz	"  ret void\n"

