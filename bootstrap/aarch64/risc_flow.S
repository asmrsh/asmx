    .file	"<stdin>"
    .text
    .globl	asmx_native_label               // -- Begin function asmx_native_label
    .p2align	2
    .type	asmx_native_label,@function
asmx_native_label:                      // @asmx_native_label
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x19, [sp, #-16]!           // 16-byte Folded Spill
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    ldrb	w8, [x0]
    cmp	w8, #46
    b.ne	.LBB0_2
// %bb.1:                               // %next.6
    add	x19, x0, #1
    mov	x0, x19
    bl	asmx_is_identifier
    cbnz	x0, .LBB0_3
.LBB0_2:                                // %bb.invalid
    mov	x19, xzr
.LBB0_3:                                // %common.ret
    mov	x0, x19
    ldp	x30, x19, [sp], #16             // 16-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_native_label, .Lfunc_end0-asmx_native_label
    .cfi_endproc
                                        // -- End function
    .globl	asmx_risc_table                 // -- Begin function asmx_risc_table
    .p2align	2
    .type	asmx_risc_table,@function
asmx_risc_table:                        // @asmx_risc_table
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cbz	w8, .LBB1_4
// %bb.1:                               // %next.22.preheader
    mov	x19, x0
    mov	x20, x1
.LBB1_2:                                // %next.22
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB1_5
// %bb.3:                               // %next.29
                                        //   in Loop: Header=BB1_2 Depth=1
    ldrb	w8, [x19, #20]!
    cbnz	w8, .LBB1_2
.LBB1_4:
    mov	x19, xzr
.LBB1_5:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_risc_table, .Lfunc_end1-asmx_risc_table
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_risc_flow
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
    .globl	asmx_risc_flow
    .p2align	2
    .type	asmx_risc_flow,@function
asmx_risc_flow:                         // @asmx_risc_flow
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
    adrp	x8, :got:rv_flow
    adrp	x9, :got:arm_flow
    cmp	x4, #2
    ldr	x8, [x8, :got_lo12:rv_flow]
    ldr	x9, [x9, :got_lo12:arm_flow]
    csel	x23, x9, x8, eq
    ldrb	w8, [x23]
    cbz	w8, .LBB2_33
// %bb.1:                               // %next.22.i.preheader
    ldr	x24, [x2]
    mov	x22, x3
    mov	x21, x2
    mov	x25, x4
    mov	x20, x0
    mov	x19, x1
.LBB2_2:                                // %next.22.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB2_4
// %bb.3:                               // %next.29.i
                                        //   in Loop: Header=BB2_2 Depth=1
    ldrb	w8, [x23, #20]!
    cbnz	w8, .LBB2_2
    b	.LBB2_33
.LBB2_4:                                // %asmx_risc_table.exit
    cbz	x23, .LBB2_33
// %bb.5:                               // %next.54
    ldrb	w8, [x23, #16]
    add	x23, x23, #8
    cmp	w8, #98
    b.eq	.LBB2_17
// %bb.6:                               // %next.54
    cmp	w8, #100
    b.ne	.LBB2_23
// %bb.7:                               // %bb.binary_branch
    cmp	x22, #6
    b.ne	.LBB2_33
// %bb.8:                               // %next.130
    ldr	x0, [x21, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB2_34
// %bb.9:                               // %next.137
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_33
// %bb.10:                              // %next.145
    mov	x22, x0
    ldr	x0, [x21, #24]
    bl	asmx_rv_register
    cbz	x0, .LBB2_34
// %bb.11:                              // %next.152
    ldr	x8, [x21, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_33
// %bb.12:                              // %next.160
    ldr	x8, [x21, #40]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	.LBB2_33
// %bb.13:                              // %next.6.i90
    adds	x21, x8, #1
    mov	x24, x0
    mov	x0, x21
    cset	w26, hs
    bl	asmx_is_identifier
    mov	x8, x0
    mov	x0, xzr
    tbnz	w26, #0, .LBB2_34
// %bb.14:                              // %next.6.i90
    cbz	x8, .LBB2_34
// %bb.15:                              // %next.167
    adrp	x8, .LCPI2_0
    dup	v0.2d, x23
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    dup	v5.2d, x22
    ushl	v6.2d, v0.2d, v1.2d
    dup	v17.2d, x24
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v18.2d, x21
    adrp	x1, :got:flow_compare
    cmp	x25, #11
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v21.2d, v5.2d, v3.2d
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v6.4s, v7.4s, v6.4s
    ushl	v5.2d, v5.2d, v4.2d
    ushl	v7.2d, v17.2d, v1.2d
    ushl	v16.2d, v17.2d, v2.2d
    ushl	v22.2d, v17.2d, v3.2d
    ushl	v17.2d, v17.2d, v4.2d
    ushl	v1.2d, v18.2d, v1.2d
    ushl	v2.2d, v18.2d, v2.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    uzp1	v5.4s, v5.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v17.4s, v17.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v2.8h, v18.8h, v5.8h
    xtn	v0.8b, v0.8h
    uzp1	v4.8h, v7.8h, v17.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v2.8b, v2.8h
    str	d0, [x19]
    xtn	v3.8b, v4.8h
    ldr	x1, [x1, :got_lo12:flow_compare]
    xtn	v1.8b, v1.8h
    stp	d2, d3, [x19, #8]
    str	d1, [x19, #24]
    b.ne	.LBB2_22
// %bb.16:                              // %next.184
    ldrb	w8, [x23]
    adrp	x9, :got:flow_rv32_signed
    ldr	x9, [x9, :got_lo12:flow_rv32_signed]
    cmp	w8, #115
    csel	x1, x9, x1, eq
    b	.LBB2_22
.LBB2_17:                               // %bb.simple_jump
    cmp	x22, #2
    b.ne	.LBB2_33
// %bb.18:                              // %next.195
    ldr	x8, [x21, #8]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	.LBB2_33
// %bb.19:                              // %next.6.i100
    adds	x21, x8, #1
    mov	x0, x21
    cset	w22, hs
    bl	asmx_is_identifier
    mov	x8, x0
    mov	x0, xzr
    tbnz	w22, #0, .LBB2_34
// %bb.20:                              // %next.6.i100
    cbz	x8, .LBB2_34
// %bb.21:                              // %next.202
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    dup	v0.2d, x23
    ldr	q1, [x8, :lo12:.LCPI2_0]
    ldr	q2, [x9, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    dup	v3.2d, x21
    adrp	x9, .LCPI2_3
    ldr	q4, [x8, :lo12:.LCPI2_2]
    ldr	q5, [x9, :lo12:.LCPI2_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x1, :got:flow_jump
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    ldr	x1, [x1, :got_lo12:flow_jump]
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
.LBB2_22:                               // %bb.render
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB2_34
.LBB2_23:                               // %next.66
    cmp	x22, #4
    b.ne	.LBB2_33
// %bb.24:                              // %next.70
    ldr	x0, [x21, #8]
    mov	x3, x25
    cmp	x25, #2
    b.ne	.LBB2_26
// %bb.25:                              // %next.74
    ldrb	w22, [x0]
    sub	w8, w22, #121
    cmn	w8, #2
    b.lo	.LBB2_33
    b	.LBB2_27
.LBB2_26:
    mov	w22, #120                       // =0x78
.LBB2_27:                               // %bb.single_register
    mov	x1, x22
    mov	x2, x19
    bl	asmx_risc_operand
    cbz	x0, .LBB2_34
// %bb.28:                              // %next.96
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_33
// %bb.29:                              // %next.104
    ldr	x8, [x21, #24]
    ldrb	w9, [x8]
    cmp	w9, #46
    b.ne	.LBB2_33
// %bb.30:                              // %next.6.i
    adds	x21, x8, #1
    mov	x24, x0
    mov	x0, x21
    cset	w25, hs
    bl	asmx_is_identifier
    mov	x8, x0
    mov	x0, xzr
    tbnz	w25, #0, .LBB2_34
// %bb.31:                              // %next.6.i
    cbz	x8, .LBB2_34
// %bb.32:                              // %next.111
    adrp	x8, .LCPI2_0
    dup	v0.2d, x23
    adrp	x9, .LCPI2_1
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_2
    dup	v4.2d, x24
    ldr	q3, [x8, :lo12:.LCPI2_2]
    adrp	x8, .LCPI2_3
    dup	v6.2d, x21
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q5, [x8, :lo12:.LCPI2_3]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v1.2d, v6.2d, v1.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    adrp	x8, :got:flow_branch
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    adrp	x9, :got:flow_narrow_branch
    uzp1	v3.4s, v5.4s, v3.4s
    ldr	x8, [x8, :got_lo12:flow_branch]
    ldr	x9, [x9, :got_lo12:flow_narrow_branch]
    cmp	x22, #119
    uzp1	v0.8h, v6.8h, v0.8h
    csel	x1, x9, x8, eq
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
    b	.LBB2_22
.LBB2_33:
    mov	x0, xzr
.LBB2_34:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_risc_flow, .Lfunc_end2-asmx_risc_flow
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_risc_memory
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
    .globl	asmx_risc_memory
    .p2align	2
    .type	asmx_risc_memory,@function
asmx_risc_memory:                       // @asmx_risc_memory
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #6
    b.hs	.LBB3_2
// %bb.1:
    mov	x0, xzr
    ret
.LBB3_2:                                // %next.230
    stp	x30, x27, [sp, #-80]!           // 16-byte Folded Spill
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
    .cfi_offset w27, -72
    .cfi_offset w30, -80
    adrp	x8, :got:rv_mem
    adrp	x9, :got:arm_mem
    cmp	x4, #2
    ldr	x8, [x8, :got_lo12:rv_mem]
    ldr	x9, [x9, :got_lo12:arm_mem]
    csel	x20, x9, x8, eq
    ldrb	w8, [x20]
    cbz	w8, .LBB3_33
// %bb.3:                               // %next.22.i.preheader
    ldr	x21, [x2]
    mov	x27, x3
    mov	x26, x4
    mov	x24, x0
    mov	x19, x1
    mov	x25, x2
.LBB3_4:                                // %next.22.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB3_6
// %bb.5:                               // %next.29.i
                                        //   in Loop: Header=BB3_4 Depth=1
    ldrb	w8, [x20, #20]!
    cbnz	w8, .LBB3_4
    b	.LBB3_33
.LBB3_6:                                // %asmx_risc_table.exit
    cbz	x20, .LBB3_33
// %bb.7:                               // %next.243
    ldr	x11, [x25, #16]
    mov	x10, x25
    ldrb	w11, [x11]
    cmp	w11, #44
    b.ne	.LBB3_33
// %bb.8:                               // %next.255
    ldrb	w22, [x20, #16]
    ldr	x0, [x10, #8]
    cmp	x26, #2
    add	x23, x20, #8
    b.ne	.LBB3_19
// %bb.9:                               // %next.259
    ldrb	w21, [x0]
    sub	w8, w21, #121
    cmn	w8, #2
    b.lo	.LBB3_33
// %bb.10:                              // %next.270
    mov	x1, x21
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB3_34
// %bb.11:                              // %next.279
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB3_33
// %bb.12:                              // %next.285
    ldr	x9, [x25, #24]
    ldrb	w9, [x9]
    cmp	w9, #91
    b.ne	.LBB3_33
// %bb.13:                              // %next.293
    mov	x26, x0
    ldr	x0, [x25, #32]
    mov	w1, #120                        // =0x78
    mov	x2, x19
    bl	asmx_arm_register
    cbz	x0, .LBB3_34
// %bb.14:                              // %next.303
    mov	x8, x0
    cmp	x27, #6
    b.eq	.LBB3_27
// %bb.15:                              // %next.303
    cmp	x27, #8
    b.ne	.LBB3_33
// %bb.16:                              // %next.311
    ldr	x10, [x25, #40]
    mov	x9, x25
    ldrb	w10, [x10]
    cmp	w10, #44
    b.ne	.LBB3_33
// %bb.17:                              // %next.319
    mov	x27, x8
    ldr	x8, [x9, #48]
    mov	x1, x19
    mov	x9, x8
    ldrb	w10, [x9], #1
    cmp	w10, #35
    csel	x20, x8, x9, ne
    mov	x0, x20
    bl	asmx_literal
    cbz	x0, .LBB3_34
// %bb.18:
    mov	w10, #56                        // =0x38
    mov	x2, x19
    mov	x0, x24
    mov	x9, x26
    mov	x8, x27
    b	.LBB3_28
.LBB3_19:                               // %bb.riscv
    cmp	x27, #7
    b.ne	.LBB3_33
// %bb.20:                              // %next.364
    bl	asmx_rv_register
    cbz	x0, .LBB3_34
// %bb.21:                              // %next.369
    ldrb	w8, [x0]
    cmp	w8, #48
    b.eq	.LBB3_33
// %bb.22:                              // %next.375
    ldr	x20, [x25, #24]
    mov	x27, x0
    mov	x1, x19
    mov	x0, x20
    bl	asmx_literal
    cbz	x0, .LBB3_34
// %bb.23:                              // %next.384
    ldr	x9, [x25, #32]
    ldrb	w9, [x9]
    cmp	w9, #40
    b.ne	.LBB3_33
// %bb.24:                              // %next.392
    ldr	x0, [x25, #40]
    bl	asmx_rv_register
    cbz	x0, .LBB3_34
// %bb.25:                              // %next.399
    ldr	x9, [x25, #48]
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB3_33
// %bb.26:                              // %next.407
    cmp	x26, #11
    mov	w9, #116                        // =0x74
    mov	x8, x0
    ccmp	w22, w9, #4, eq
    mov	x2, x19
    mov	x0, x24
    cset	w21, eq
    mov	x9, x27
    b	.LBB3_38
.LBB3_27:
    adrp	x20, :got:memory_zero
    mov	w10, #40                        // =0x28
    mov	x2, x19
    ldr	x20, [x20, :got_lo12:memory_zero]
    mov	x0, x24
    mov	x9, x26
.LBB3_28:                               // %bb.arm_end
    ldr	x10, [x25, x10]
    ldrb	w10, [x10]
    cmp	w10, #93
    b.ne	.LBB3_33
// %bb.29:                              // %next.346
    cmp	w21, #119
    b.ne	.LBB3_35
// %bb.30:                              // %next.348
    cmp	w22, #114
    b.eq	.LBB3_36
// %bb.31:                              // %next.348
    cmp	w22, #117
    b.ne	.LBB3_37
// %bb.32:                              // %bb.narrow_store
    adrp	x23, :got:memory_w_store
    mov	w21, #1                         // =0x1
    ldr	x23, [x23, :got_lo12:memory_w_store]
    b	.LBB3_38
.LBB3_33:
    mov	x0, xzr
.LBB3_34:
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x27, [sp], #80             // 16-byte Folded Reload
    ret
.LBB3_35:
    mov	w21, #1                         // =0x1
    b	.LBB3_38
.LBB3_36:
    adrp	x23, :got:memory_w_load
    mov	w21, #1                         // =0x1
    ldr	x23, [x23, :got_lo12:memory_w_load]
    b	.LBB3_38
.LBB3_37:                               // %next.356
    cmp	w22, #115
    cset	w21, ne
.LBB3_38:                               // %bb.choose
    adrp	x10, .LCPI3_0
    dup	v0.2d, x23
    adrp	x11, .LCPI3_1
    adrp	x12, .LCPI3_2
    ldr	q1, [x10, :lo12:.LCPI3_0]
    adrp	x10, .LCPI3_3
    ldr	q2, [x11, :lo12:.LCPI3_1]
    ldr	q3, [x12, :lo12:.LCPI3_2]
    ldr	q4, [x10, :lo12:.LCPI3_3]
    ushl	v6.2d, v0.2d, v1.2d
    dup	v5.2d, x9
    dup	v17.2d, x8
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v18.2d, x20
    adrp	x9, :got:memory_load
    adrp	x10, :got:memory_store
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v21.2d, v5.2d, v3.2d
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v6.4s, v7.4s, v6.4s
    ushl	v5.2d, v5.2d, v4.2d
    ushl	v7.2d, v17.2d, v1.2d
    ushl	v16.2d, v17.2d, v2.2d
    ushl	v22.2d, v17.2d, v3.2d
    ushl	v17.2d, v17.2d, v4.2d
    ushl	v1.2d, v18.2d, v1.2d
    ushl	v2.2d, v18.2d, v2.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    ldr	x9, [x9, :got_lo12:memory_load]
    uzp1	v5.4s, v5.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    and	w8, w22, #0xfe
    uzp1	v17.4s, v17.4s, v22.4s
    uzp1	v7.4s, v16.4s, v7.4s
    cmp	w8, #116
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x3, xzr
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v18.8h, v5.8h
    uzp1	v4.8h, v7.8h, v17.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    str	d0, [x2]
    ldr	x10, [x10, :got_lo12:memory_store]
    stp	d2, d3, [x2, #8]
    csel	x1, x10, x9, eq
    str	d1, [x2, #24]
    bl	asmx_render
    tbnz	w21, #0, .LBB3_40
// %bb.39:                              // %next.448
    adrp	x1, :got:memory_w_sign
    mov	x2, x19
    mov	x3, xzr
    ldr	x1, [x1, :got_lo12:memory_w_sign]
    bl	asmx_render
.LBB3_40:
    mov	w0, #1                          // =0x1
    b	.LBB3_34
.Lfunc_end3:
    .size	asmx_risc_memory, .Lfunc_end3-asmx_risc_memory
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_risc_full            // -- Begin function asmx_lower_risc_full
    .p2align	2
    .type	asmx_lower_risc_full,@function
asmx_lower_risc_full:                   // @asmx_lower_risc_full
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
    mov	x19, x4
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    mov	x23, x0
    bl	asmx_lower_risc
    cbnz	x0, .LBB4_3
// %bb.1:                               // %next.477
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    bl	asmx_risc_flow
    cbz	x0, .LBB4_4
// %bb.2:
    mov	w0, #1                          // =0x1
.LBB4_3:                                // %bb.done
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.LBB4_4:                                // %next.490
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    mov	x0, x23
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    b	asmx_risc_memory
.Lfunc_end4:
    .size	asmx_lower_risc_full, .Lfunc_end4-asmx_lower_risc_full
    .cfi_endproc
                                        // -- End function
    .type	arm_flow,@object                // @arm_flow
    .section	.rodata,"a",@progbits
    .globl	arm_flow
arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_flow, 80

    .type	rv_flow,@object                 // @rv_flow
    .globl	rv_flow
rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_flow, 200

    .type	arm_mem,@object                 // @arm_mem
    .globl	arm_mem
arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_mem, 240

    .type	rv_mem,@object                  // @rv_mem
    .globl	rv_mem
rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_mem, 240

    .type	flow_jump,@object               // @flow_jump
    .globl	flow_jump
flow_jump:
    .asciz	"    #a asmx_bb_#b\n"
    .size	flow_jump, 19

    .type	flow_branch,@object             // @flow_branch
    .globl	flow_branch
flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"
    .size	flow_branch, 23

    .type	flow_narrow_branch,@object      // @flow_narrow_branch
    .globl	flow_narrow_branch
flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"
    .size	flow_narrow_branch, 56

    .type	flow_rv32_signed,@object        // @flow_rv32_signed
    .globl	flow_rv32_signed
flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_rv32_signed, 155

    .type	flow_compare,@object            // @flow_compare
    .globl	flow_compare
flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_compare, 57

    .type	memory_load,@object             // @memory_load
    .globl	memory_load
memory_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	memory_load, 19

    .type	memory_store,@object            // @memory_store
    .globl	memory_store
memory_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	memory_store, 19

    .type	memory_zero,@object             // @memory_zero
    .globl	memory_zero
memory_zero:
    .asciz	"0"
    .size	memory_zero, 2

    .type	memory_w_load,@object           // @memory_w_load
    .globl	memory_w_load
memory_w_load:
    .asciz	"load32"
    .size	memory_w_load, 7

    .type	memory_w_store,@object          // @memory_w_store
    .globl	memory_w_store
memory_w_store:
    .asciz	"store32"
    .size	memory_w_store, 8

    .type	memory_w_sign,@object           // @memory_w_sign
    .globl	memory_w_sign
memory_w_sign:
    .asciz	"    mov32 #b, #b\n"
    .size	memory_w_sign, 18

    .section	".note.GNU-stack","",@progbits
