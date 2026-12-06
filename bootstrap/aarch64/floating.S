    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function floating_record
.LCPI0_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI0_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	floating_record
    .p2align	2
    .type	floating_record,@function
floating_record:                        // @floating_record
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-96]!                // 8-byte Folded Spill
    stp	x28, x27, [sp, #16]             // 16-byte Folded Spill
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
    .cfi_offset w28, -80
    .cfi_offset w30, -96
    adrp	x24, :got:floating_operations
    adrp	x22, :got:floating_suffix32
    adrp	x23, :got:floating_suffix64
    ldr	x24, [x24, :got_lo12:floating_operations]
    ldr	x22, [x22, :got_lo12:floating_suffix32]
    ldr	x23, [x23, :got_lo12:floating_suffix64]
    mov	x19, x1
    mov	x21, x0
    mov	x28, xzr
    mov	w26, #4                         // =0x4
    mov	x27, x24
    b	.LBB0_2
.LBB0_1:                                // %bb.advance
                                        //   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x27, #6]!
    add	x28, x28, #1
    mov	x24, x27
    cbz	w8, .LBB0_8
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    bl	strlen
    add	x8, x27, x0
    mov	x25, x0
    add	x20, x8, #1
    mov	x0, x20
    bl	strlen
    add	x27, x20, x0
    mov	x0, x21
    mov	x1, x24
    mov	x2, x25
    bl	strncmp
    cbnz	w0, .LBB0_1
// %bb.3:                               // %next.31
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x25
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB0_6
// %bb.4:                               // %next.42
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x0, x21, x25
    mov	x1, x23
    bl	asmx_streq
    cbz	x0, .LBB0_1
// %bb.5:
    mov	w26, #5                         // =0x5
.LBB0_6:                                // %bb.matched
    ldrb	w8, [x27, #5]
    cbz	x8, .LBB0_9
// %bb.7:                               // %bb.matched
    cmp	x26, x8
    b.eq	.LBB0_9
.LBB0_8:
    mov	x0, xzr
    b	.LBB0_10
.LBB0_9:                                // %bb.write
    adrp	x8, .LCPI0_0
    fmov	s2, w20
    dup	v0.2d, x20
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_2
    adrp	x9, .LCPI0_1
    lsr	w10, w20, #8
    ldr	q4, [x8, :lo12:.LCPI0_2]
    dup	v5.2d, x28
    adrp	x8, .LCPI0_3
    ldr	q3, [x9, :lo12:.LCPI0_1]
    ushl	v6.2d, v0.2d, v1.2d
    ldr	q16, [x8, :lo12:.LCPI0_3]
    mov	v2.s[1], w10
    add	x0, x27, #1
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v16.2d, v5.2d, v16.2d
    ushl	v4.2d, v5.2d, v4.2d
    ushl	v3.2d, v5.2d, v3.2d
    uzp1	v0.4s, v7.4s, v0.4s
    xtn2	v2.4s, v6.2d
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.4s, v16.4s, v1.4s
    uzp1	v0.8h, v2.8h, v0.8h
    movi	v2.2d, #0000000000000000
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    mov	v2.b[0], w26
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
.LBB0_10:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #96                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	floating_record, .Lfunc_end0-floating_record
    .cfi_endproc
                                        // -- End function
    .globl	floating_type                   // -- Begin function floating_type
    .p2align	2
    .type	floating_type,@function
floating_type:                          // @floating_type
// %bb.0:                               // %entry
    cmp	x0, #0
    csel	x0, x1, x0, eq
    ret
.Lfunc_end1:
    .size	floating_type, .Lfunc_end1-floating_type
                                        // -- End function
    .globl	floating_suffix                 // -- Begin function floating_suffix
    .p2align	2
    .type	floating_suffix,@function
floating_suffix:                        // @floating_suffix
// %bb.0:                               // %entry
    adrp	x8, :got:floating_ir64
    adrp	x9, :got:floating_ir32
    cmp	x0, #4
    ldr	x8, [x8, :got_lo12:floating_ir64]
    ldr	x9, [x9, :got_lo12:floating_ir32]
    csel	x0, x9, x8, eq
    ret
.Lfunc_end2:
    .size	floating_suffix, .Lfunc_end2-floating_suffix
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_float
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
.LCPI3_4:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .text
    .globl	asmx_emit_float
    .p2align	2
    .type	asmx_emit_float,@function
asmx_emit_float:                        // @asmx_emit_float
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #256
    stp	d9, d8, [sp, #144]              // 16-byte Folded Spill
    stp	x29, x30, [sp, #160]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #176]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #192]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #208]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #224]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #240]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 256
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
    .cfi_offset b8, -104
    .cfi_offset b9, -112
    mov	x22, x0
    ldr	x0, [x0]
    mov	x23, x1
    add	x1, x3, #64
    mov	x24, x5
    mov	x21, x4
    mov	x20, x3
    mov	x19, x2
    bl	floating_record
    cbz	x0, .LBB3_9
// %bb.1:                               // %next.116
    ldrb	w28, [x0, #2]
    ubfiz	x8, x28, #1, #32
    add	x8, x8, #2
    cmp	x23, x8
    b.ne	.LBB3_23
// %bb.2:                               // %next.139
    mov	x26, x20
    ldrb	w8, [x0]
    ldrb	w10, [x0, #3]
    ldr	x9, [x26, #80]!
    ldp	x11, x23, [x26, #-16]
    cmp	w8, #0
    stp	x9, x24, [sp, #8]               // 16-byte Folded Spill
    ldrb	w9, [x0, #1]
    str	w10, [sp, #52]                  // 4-byte Spill
    csel	x25, x23, x8, eq
    cmp	w9, #0
    add	x8, x20, #96
    stp	x8, x11, [sp, #24]              // 16-byte Folded Spill
    csel	x8, x23, x9, eq
    mov	x0, x25
    stp	x22, x8, [sp, #56]              // 16-byte Folded Spill
    bl	asmx_llvm_type
    add	x27, x20, #96
    str	x0, [sp, #40]                   // 8-byte Spill
    cbz	w28, .LBB3_7
// %bb.3:                               // %next.158.preheader
    adrp	x8, .LCPI3_0
    add	x29, x20, #32
    mov	x24, x28
    ldr	q0, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_1
    add	x27, x20, #96
    str	q0, [sp, #128]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    str	q0, [sp, #112]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_2]
    adrp	x8, .LCPI3_3
    str	q0, [sp, #96]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_3]
    ldr	x8, [sp, #56]                   // 8-byte Reload
    add	x22, x8, #16
    str	q0, [sp, #80]                   // 16-byte Spill
.LBB3_4:                                // %next.158
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x22]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_23
// %bb.5:                               // %next.171
                                        //   in Loop: Header=BB3_4 Depth=1
    ldr	x0, [x22, #8]
    mov	x1, x20
    mov	x2, x19
    mov	x3, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB3_23
// %bb.6:                               // %next.184
                                        //   in Loop: Header=BB3_4 Depth=1
    ldr	x4, [x19, #16]
    ldp	q6, q3, [sp, #112]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #80]              // 32-byte Folded Reload
    add	x1, x20, #64
    add	x8, x4, #1
    dup	v0.2d, x4
    mov	x0, x27
    dup	v1.2d, x8
    mov	x2, x25
    mov	x3, x20
    mov	w5, #1                          // =0x1
    ushl	v2.2d, v0.2d, v3.2d
    ushl	v3.2d, v1.2d, v3.2d
    ushl	v4.2d, v1.2d, v6.2d
    ushl	v5.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    ushl	v6.2d, v0.2d, v6.2d
    ushl	v7.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v1.4s, v5.4s
    uzp1	v2.4s, v6.4s, v2.4s
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v1.8h, v3.8h, v1.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d1, [x19, #16]
    str	d0, [x29], #8
    bl	asmx_render_cast
    mov	x27, x0
    subs	x24, x24, #1
    add	x22, x22, #16
    b.ne	.LBB3_4
.LBB3_7:                                // %bb.instruction
    ldr	x25, [x19, #16]
    ldr	w29, [sp, #52]                  // 4-byte Reload
    add	x8, x25, #1
    dup	v0.2d, x25
    cmp	w29, #2
    dup	v1.2d, x8
    adrp	x8, .LCPI3_0
    ldr	q16, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_1
    ldr	q17, [x8, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_2
    ldr	q18, [x8, :lo12:.LCPI3_2]
    adrp	x8, .LCPI3_3
    ushl	v2.2d, v0.2d, v16.2d
    ldr	q19, [x8, :lo12:.LCPI3_3]
    ushl	v3.2d, v1.2d, v16.2d
    ushl	v4.2d, v1.2d, v17.2d
    ushl	v5.2d, v1.2d, v18.2d
    ushl	v6.2d, v0.2d, v17.2d
    ushl	v7.2d, v0.2d, v18.2d
    ushl	v1.2d, v1.2d, v19.2d
    ushl	v0.2d, v0.2d, v19.2d
    stp	q19, q18, [sp, #80]             // 32-byte Folded Spill
    uzp1	v3.4s, v4.4s, v3.4s
    stp	q17, q16, [sp, #112]            // 32-byte Folded Spill
    uzp1	v2.4s, v6.4s, v2.4s
    uzp1	v1.4s, v1.4s, v5.4s
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v1.8h, v3.8h, v1.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v8.8b, v0.8h
    str	d1, [x19, #16]
    stur	d8, [x20, #64]
    b.ne	.LBB3_10
// %bb.8:                               // %bb.call_intrinsic
    ldp	x8, x10, [sp, #8]               // 16-byte Folded Reload
    mov	w9, #1                          // =0x1
    ldr	x24, [sp, #64]                  // 8-byte Reload
    add	w8, w23, w8, lsl #1
    mov	x0, x24
    add	w8, w8, #60
    lsl	x8, x9, x8
    ldr	x9, [x10]
    orr	x8, x9, x8
    fmov	s1, w8
    dup	v0.2d, x8
    lsr	w9, w8, #8
    mov	v1.s[1], w9
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v3.2d, v0.2d, v19.2d
    ushl	v0.2d, v0.2d, v18.2d
    uzp1	v0.4s, v3.4s, v0.4s
    xtn2	v1.4s, v2.2d
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x10]
    bl	asmx_llvm_type
    ldr	x8, [sp, #32]                   // 8-byte Reload
    ldp	q19, q18, [sp, #80]             // 32-byte Folded Reload
    ldp	q17, q16, [sp, #112]            // 32-byte Folded Reload
    dup	v1.2d, x0
    dup	v0.2d, x8
    adrp	x8, :got:floating_ir64
    adrp	x9, :got:floating_ir32
    ldr	x8, [x8, :got_lo12:floating_ir64]
    ldr	x9, [x9, :got_lo12:floating_ir32]
    adrp	x1, :got:floating_ir_call
    ushl	v3.2d, v1.2d, v16.2d
    ushl	v4.2d, v1.2d, v17.2d
    ushl	v5.2d, v1.2d, v18.2d
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v1.2d, v1.2d, v19.2d
    ushl	v6.2d, v0.2d, v17.2d
    ushl	v7.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    cmp	x23, #4
    uzp1	v3.4s, v4.4s, v3.4s
    ldr	x1, [x1, :got_lo12:floating_ir_call]
    ldr	x22, [sp, #40]                  // 8-byte Reload
    uzp1	v1.4s, v1.4s, v5.4s
    uzp1	v2.4s, v6.4s, v2.4s
    csel	x8, x9, x8, eq
    uzp1	v0.4s, v0.4s, v7.4s
    add	x26, x20, #88
    uzp1	v1.8h, v3.8h, v1.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x20, #72]
    b	.LBB3_11
.LBB3_9:
    mov	w0, #2                          // =0x2
    b	.LBB3_24
.LBB3_10:                               // %next.225
    ldp	x8, x22, [sp, #32]              // 16-byte Folded Reload
    adrp	x1, :got:floating_ir_plain
    ldr	x1, [x1, :got_lo12:floating_ir_plain]
    ldr	x24, [sp, #64]                  // 8-byte Reload
    dup	v0.2d, x8
    mov	x8, x22
    ushl	v1.2d, v0.2d, v16.2d
    ushl	v2.2d, v0.2d, v17.2d
    ushl	v3.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #72]
.LBB3_11:                               // %bb.parameters
    dup	v0.2d, x8
    add	x2, x20, #64
    mov	x0, x27
    mov	x3, xzr
    ushl	v1.2d, v0.2d, v16.2d
    ushl	v2.2d, v0.2d, v17.2d
    ushl	v3.2d, v0.2d, v18.2d
    ushl	v0.2d, v0.2d, v19.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x26]
    bl	asmx_render
    cbz	w28, .LBB3_15
// %bb.12:                              // %bb.parameter_value.peel
    add	x8, x20, #32
    dup	v0.2d, x22
    adrp	x9, :got:floating_ir_parameter
    ld1r	{ v1.2d }, [x8]
    ldp	q6, q3, [sp, #112]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #80]              // 32-byte Folded Reload
    adrp	x8, :got:floating_ir_operand
    ldr	x8, [x8, :got_lo12:floating_ir_operand]
    ldr	x9, [x9, :got_lo12:floating_ir_parameter]
    cmp	w29, #2
    ushl	v2.2d, v0.2d, v3.2d
    ushl	v3.2d, v1.2d, v3.2d
    ushl	v4.2d, v1.2d, v6.2d
    ushl	v5.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    ushl	v6.2d, v0.2d, v6.2d
    ushl	v7.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    csel	x26, x9, x8, eq
    uzp1	v3.4s, v4.4s, v3.4s
    add	x2, x20, #64
    mov	x1, x26
    uzp1	v1.4s, v1.4s, v5.4s
    uzp1	v2.4s, v6.4s, v2.4s
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v1.8h, v3.8h, v1.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v9.8b, v0.8h
    stp	d1, d9, [x20, #64]
    bl	asmx_render
    cmp	w28, #1
    b.eq	.LBB3_15
// %bb.13:                              // %bb.parameter_value.preheader
    adrp	x8, .LCPI3_4
    adrp	x27, :got:floating_ir_comma
    add	x22, x20, #40
    ldr	x27, [x27, :got_lo12:floating_ir_comma]
    ldr	q0, [x8, :lo12:.LCPI3_4]
    sub	x23, x28, #1
    str	q0, [sp, #64]                   // 16-byte Spill
.LBB3_14:                               // %bb.parameter_value
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x20, #64
    mov	x1, x27
    mov	x3, xzr
    bl	asmx_render
    ld1r	{ v0.2d }, [x22], #8
    add	x2, x20, #64
    ldp	q5, q1, [sp, #80]               // 32-byte Folded Reload
    mov	x1, x26
    mov	x3, xzr
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #112]              // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp, #64]                   // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    stp	d0, d9, [x20, #64]
    bl	asmx_render
    subs	x23, x23, #1
    b.ne	.LBB3_14
.LBB3_15:                               // %bb.close
    cmp	w29, #1
    b.ne	.LBB3_17
// %bb.16:                              // %next.334
    mov	x26, x0
    mov	x0, x24
    bl	asmx_llvm_type
    adrp	x1, :got:floating_ir_conversion
    mov	x3, x0
    add	x2, x20, #64
    ldr	x1, [x1, :got_lo12:floating_ir_conversion]
    mov	x0, x26
    b	.LBB3_18
.LBB3_17:                               // %bb.complete
    adrp	x8, :got:floating_ir_nl
    adrp	x9, :got:floating_ir_close
    cmp	w29, #2
    ldr	x8, [x8, :got_lo12:floating_ir_nl]
    ldr	x9, [x9, :got_lo12:floating_ir_close]
    add	x2, x20, #64
    mov	x3, xzr
    csel	x1, x9, x8, eq
.LBB3_18:                               // %bb.result_value
    bl	asmx_render
    ldr	x22, [sp, #56]                  // 8-byte Reload
    cmp	x24, #7
    stur	d8, [x20, #64]
    b.ne	.LBB3_20
// %bb.19:                              // %bb.comparison
    adrp	x1, :got:floating_ir_boolean
    add	x2, x20, #64
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:floating_ir_boolean]
    bl	asmx_render
    b	.LBB3_21
.LBB3_20:                               // %next.362
    adrp	x1, :got:floating_ir_result
    add	x2, x20, #64
    mov	x26, x0
    ldr	x1, [x1, :got_lo12:floating_ir_result]
    mov	x0, x20
    mov	x3, xzr
    bl	asmx_render
    add	x1, x20, #64
    mov	x0, x26
    mov	x2, x24
    mov	x3, x20
    mov	x4, x25
    mov	x5, xzr
    bl	asmx_render_cast
.LBB3_21:                               // %bb.assign
    ldr	x22, [x22, #8]
    mov	x24, x0
    mov	x1, x19
    mov	x2, x21
    mov	x0, x22
    bl	asmx_write_register
    cbz	x0, .LBB3_23
// %bb.22:                              // %next.403
    adrp	x1, :got:floating_ir_store
    add	x2, x20, #64
    mov	x0, x24
    ldr	x1, [x1, :got_lo12:floating_ir_store]
    mov	x3, x22
    bl	asmx_render
    ldr	x1, [x19, #8]
    ldr	x0, [sp, #24]                   // 8-byte Reload
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    b	.LBB3_24
.LBB3_23:
    mov	w0, #1                          // =0x1
.LBB3_24:                               // %common.ret
    ldp	x20, x19, [sp, #240]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #224]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #208]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #192]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #176]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #160]            // 16-byte Folded Reload
    ldp	d9, d8, [sp, #144]              // 16-byte Folded Reload
    add	sp, sp, #256
    ret
.Lfunc_end3:
    .size	asmx_emit_float, .Lfunc_end3-asmx_emit_float
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_declare_float
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .byte	0                               // 0x0
    .byte	8                               // 0x8
    .byte	16                              // 0x10
    .byte	24                              // 0x18
    .byte	32                              // 0x20
    .byte	40                              // 0x28
    .byte	48                              // 0x30
    .byte	56                              // 0x38
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
    .byte	255                             // 0xff
.LCPI4_4:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_declare_float
    .p2align	2
    .type	asmx_declare_float,@function
asmx_declare_float:                     // @asmx_declare_float
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #224
    stp	x29, x30, [sp, #128]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #144]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #160]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #176]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #192]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #208]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 224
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
    adrp	x8, .LCPI4_0
    str	x0, [sp, #56]                   // 8-byte Spill
    adrp	x24, :got:floating_operations
    ldr	q4, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_2
    adrp	x25, :got:floating_ir_text
    ldr	q6, [x8, :lo12:.LCPI4_2]
    adrp	x8, .LCPI4_3
    ldr	x24, [x24, :got_lo12:floating_operations]
    ldr	q0, [x8, :lo12:.LCPI4_3]
    adrp	x8, .LCPI4_4
    adrp	x9, .LCPI4_1
    ldr	q1, [x8, :lo12:.LCPI4_4]
    ldr	x25, [x25, :got_lo12:floating_ir_text]
    adrp	x26, :got:floating_ir_comma
    ldr	q5, [x9, :lo12:.LCPI4_1]
    mov	x19, x2
    mov	x20, x1
    str	q1, [sp, #32]                   // 16-byte Spill
    mov	x21, xzr
    mov	w29, #2                         // =0x2
    ldr	x26, [x26, :got_lo12:floating_ir_comma]
    stp	q5, q4, [sp, #96]               // 32-byte Folded Spill
    str	q6, [sp, #80]                   // 16-byte Spill
    str	q0, [sp]                        // 16-byte Spill
    b	.LBB4_2
.LBB4_1:                                // %next.559
                                        //   in Loop: Header=BB4_2 Depth=1
    ldr	x21, [sp, #24]                  // 8-byte Reload
    ldrb	w8, [x24, #6]!
    add	w29, w29, #2
    add	x21, x21, #1
    cbz	w8, .LBB4_12
.LBB4_2:                                // %next.437
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB4_5 Depth 2
                                        //       Child Loop BB4_9 Depth 3
    mov	x0, x24
    bl	strlen
    add	x8, x24, x0
    str	x21, [sp, #24]                  // 8-byte Spill
    lsl	x22, x21, #1
    add	x24, x8, #1
    mov	x0, x24
    bl	strlen
    dup	v0.2d, x24
    ldp	q6, q5, [sp, #80]               // 32-byte Folded Reload
    ldr	q4, [sp, #112]                  // 16-byte Reload
    lsr	x8, x24, #8
    ldr	q7, [sp]                        // 16-byte Reload
    add	x24, x24, x0
    mov	w21, #1                         // =0x1
    ushl	v1.2d, v0.2d, v4.2d
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    mov	v0.d[1], x8
    mov	w8, #4                          // =0x4
    tbl	v0.16b, { v0.16b, v1.16b, v2.16b, v3.16b }, v7.16b
    str	q0, [sp, #64]                   // 16-byte Spill
    b	.LBB4_5
.LBB4_3:                                // %bb.close
                                        //   in Loop: Header=BB4_5 Depth=2
    adrp	x1, :got:floating_ir_close
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:floating_ir_close]
    bl	asmx_render
    ldr	x1, [sp, #56]                   // 8-byte Reload
    add	x0, x19, #96
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_10
.LBB4_4:                                // %bb.next_precision
                                        //   in Loop: Header=BB4_5 Depth=2
    add	x22, x22, #1
    mov	w21, wzr
    mov	w8, #5                          // =0x5
    cmp	w29, w22
    b.eq	.LBB4_1
.LBB4_5:                                // %bb.precision_entry
                                        //   Parent Loop BB4_2 Depth=1
                                        // =>  This Loop Header: Depth=2
                                        //       Child Loop BB4_9 Depth 3
    lsr	x9, x20, x22
    tbz	w9, #0, .LBB4_4
// %bb.6:                               // %next.462
                                        //   in Loop: Header=BB4_5 Depth=2
    ldrb	w9, [x24, #1]
    ldrb	w10, [x24, #2]
    ldrb	w23, [x24, #3]
    cmp	w9, #0
    csel	x0, x8, x9, eq
    cmp	w10, #0
    csel	x28, x8, x10, eq
    bl	asmx_llvm_type
    mov	x27, x0
    mov	x0, x28
    bl	asmx_llvm_type
    adrp	x8, :got:floating_ir64
    adrp	x9, :got:floating_ir32
    tst	w21, #0x1
    ldr	x8, [x8, :got_lo12:floating_ir64]
    ldr	x9, [x9, :got_lo12:floating_ir32]
    dup	v0.2d, x0
    ldp	q16, q5, [sp, #96]              // 32-byte Folded Reload
    ldr	q6, [sp, #32]                   // 16-byte Reload
    csel	x8, x9, x8, ne
    ldr	q7, [sp, #80]                   // 16-byte Reload
    adrp	x1, :got:floating_ir_declaration
    dup	v1.2d, x8
    ushl	v3.2d, v0.2d, v6.2d
    add	x0, x19, #96
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    mov	x2, x19
    mov	x3, xzr
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v2.8b, v0.8h
    ldr	q0, [sp, #64]                   // 16-byte Reload
    xtn	v1.8b, v1.8h
    stp	d2, d0, [x19, #8]
    str	d1, [x19, #24]
    ldr	x1, [x1, :got_lo12:floating_ir_declaration]
    bl	asmx_render
    cbz	w23, .LBB4_3
// %bb.7:                               // %bb.parameter_type.peel
                                        //   in Loop: Header=BB4_5 Depth=2
    mov	x1, x25
    mov	x2, x19
    mov	x3, x27
    bl	asmx_render
    cmp	w23, #1
    b.eq	.LBB4_3
// %bb.8:                               // %bb.parameter_type.preheader
                                        //   in Loop: Header=BB4_5 Depth=2
    sub	x21, x23, #1
.LBB4_9:                                // %bb.parameter_type
                                        //   Parent Loop BB4_2 Depth=1
                                        //     Parent Loop BB4_5 Depth=2
                                        // =>    This Inner Loop Header: Depth=3
    mov	x1, x26
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x1, x25
    mov	x2, x19
    mov	x3, x27
    bl	asmx_render
    subs	x21, x21, #1
    b.ne	.LBB4_9
    b	.LBB4_3
.LBB4_10:
    mov	w0, #1                          // =0x1
.LBB4_11:                               // %common.ret
    ldp	x20, x19, [sp, #208]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #192]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #176]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #160]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #144]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #128]            // 16-byte Folded Reload
    add	sp, sp, #224
    ret
.LBB4_12:
    mov	w0, wzr
    b	.LBB4_11
.Lfunc_end4:
    .size	asmx_declare_float, .Lfunc_end4-asmx_declare_float
    .cfi_endproc
                                        // -- End function
    .type	floating_operations,@object     // @floating_operations
    .section	.rodata,"a",@progbits
    .globl	floating_operations
floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"
    .size	floating_operations, 434

    .type	floating_suffix32,@object       // @floating_suffix32
    .globl	floating_suffix32
floating_suffix32:
    .asciz	".f32"
    .size	floating_suffix32, 5

    .type	floating_suffix64,@object       // @floating_suffix64
    .globl	floating_suffix64
floating_suffix64:
    .asciz	".f64"
    .size	floating_suffix64, 5

    .type	floating_ir32,@object           // @floating_ir32
    .globl	floating_ir32
floating_ir32:
    .asciz	"f32"
    .size	floating_ir32, 4

    .type	floating_ir64,@object           // @floating_ir64
    .globl	floating_ir64
floating_ir64:
    .asciz	"f64"
    .size	floating_ir64, 4

    .type	floating_ir_plain,@object       // @floating_ir_plain
    .globl	floating_ir_plain
floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "
    .size	floating_ir_plain, 18

    .type	floating_ir_call,@object        // @floating_ir_call
    .globl	floating_ir_call
floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("
    .size	floating_ir_call, 26

    .type	floating_ir_declaration,@object // @floating_ir_declaration
    .globl	floating_ir_declaration
floating_ir_declaration:
    .asciz	"declare #b @#c#d("
    .size	floating_ir_declaration, 18

    .type	floating_ir_parameter,@object   // @floating_ir_parameter
    .globl	floating_ir_parameter
floating_ir_parameter:
    .asciz	"#b %out.#0"
    .size	floating_ir_parameter, 11

    .type	floating_ir_operand,@object     // @floating_ir_operand
    .globl	floating_ir_operand
floating_ir_operand:
    .asciz	"%out.#0"
    .size	floating_ir_operand, 8

    .type	floating_ir_text,@object        // @floating_ir_text
    .globl	floating_ir_text
floating_ir_text:
    .asciz	"#s"
    .size	floating_ir_text, 3

    .type	floating_ir_nl,@object          // @floating_ir_nl
    .globl	floating_ir_nl
floating_ir_nl:
    .asciz	"\n"
    .size	floating_ir_nl, 2

    .type	floating_ir_close,@object       // @floating_ir_close
    .globl	floating_ir_close
floating_ir_close:
    .asciz	")\n"
    .size	floating_ir_close, 3

    .type	floating_ir_comma,@object       // @floating_ir_comma
    .globl	floating_ir_comma
floating_ir_comma:
    .asciz	", "
    .size	floating_ir_comma, 3

    .type	floating_ir_conversion,@object  // @floating_ir_conversion
    .globl	floating_ir_conversion
floating_ir_conversion:
    .asciz	" to #s\n"
    .size	floating_ir_conversion, 8

    .type	floating_ir_result,@object      // @floating_ir_result
    .globl	floating_ir_result
floating_ir_result:
    .asciz	"%fp.#0"
    .size	floating_ir_result, 7

    .type	floating_ir_boolean,@object     // @floating_ir_boolean
    .globl	floating_ir_boolean
floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"
    .size	floating_ir_boolean, 33

    .type	floating_ir_store,@object       // @floating_ir_store
    .globl	floating_ir_store
floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	floating_ir_store, 30

    .section	".note.GNU-stack","",@progbits
