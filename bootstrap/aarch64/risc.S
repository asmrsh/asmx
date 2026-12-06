    .file	"<stdin>"
    .text
    .globl	asmx_arm_register               // -- Begin function asmx_arm_register
    .p2align	2
    .type	asmx_arm_register,@function
asmx_arm_register:                      // @asmx_arm_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    cmp	x1, x8
    b.ne	.LBB0_3
// %bb.1:                               // %next.9
    adrp	x1, :got:risc_zr
    mov	x20, x0
    add	x0, x0, #1
    ldr	x1, [x1, :got_lo12:risc_zr]
    mov	x19, x2
    bl	asmx_streq
    cbz	x0, .LBB0_5
// %bb.2:
    adrp	x0, :got:risc_zero
    ldr	x0, [x0, :got_lo12:risc_zero]
    b	.LBB0_4
.LBB0_3:
    mov	x0, xzr
.LBB0_4:                                // %common.ret
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.LBB0_5:                                // %next.19
    add	x0, x20, #1
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_4
// %bb.6:                               // %next.26
    ldr	x8, [x19]
    mov	x0, xzr
    cmp	x8, #29
    b.hi	.LBB0_4
// %bb.7:                               // %next.26
    cmp	x8, #18
    b.eq	.LBB0_4
// %bb.8:                               // %next.37
    adrp	x9, :got:risc_register_names
    ldr	x9, [x9, :got_lo12:risc_register_names]
    add	x0, x9, x8, lsl #2
    b	.LBB0_4
.Lfunc_end0:
    .size	asmx_arm_register, .Lfunc_end0-asmx_arm_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_arm_preserved_index        // -- Begin function asmx_arm_preserved_index
    .p2align	2
    .type	asmx_arm_preserved_index,@function
asmx_arm_preserved_index:               // @asmx_arm_preserved_index
// %bb.0:                               // %entry
    adrp	x8, :got:risc_register_names
    ldr	x8, [x8, :got_lo12:risc_register_names]
    sub	x8, x0, x8
    sub	x8, x8, #76
    lsr	x9, x8, #2
    cmp	x8, #40
    csinv	x0, x9, xzr, ls
    ret
.Lfunc_end1:
    .size	asmx_arm_preserved_index, .Lfunc_end1-asmx_arm_preserved_index
                                        // -- End function
    .globl	asmx_rv_register                // -- Begin function asmx_rv_register
    .p2align	2
    .type	asmx_rv_register,@function
asmx_rv_register:                       // @asmx_rv_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-48]!                // 8-byte Folded Spill
    stp	x22, x21, [sp, #16]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #32]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp	x19, :got:risc_register_names
    adrp	x21, :got:rv_register_aliases
    mov	x20, x0
    ldr	x19, [x19, :got_lo12:risc_register_names]
    ldr	x21, [x21, :got_lo12:rv_register_aliases]
    mov	x22, xzr
    b	.LBB2_2
.LBB2_1:                                // %bb.advance
                                        //   in Loop: Header=BB2_2 Depth=1
    add	x22, x22, #1
    add	x19, x19, #4
    add	x21, x21, #5
    cmp	x22, #32
    b.eq	.LBB2_6
.LBB2_2:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21]
    cbz	w8, .LBB2_1
// %bb.3:                               // %next.72
                                        //   in Loop: Header=BB2_2 Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB2_5
// %bb.4:                               // %next.79
                                        //   in Loop: Header=BB2_2 Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbz	x0, .LBB2_1
.LBB2_5:                                // %bb.known
    adrp	x8, :got:risc_zero
    cmp	x22, #0
    ldr	x8, [x8, :got_lo12:risc_zero]
    csel	x0, x8, x19, eq
    b	.LBB2_7
.LBB2_6:
    mov	x0, xzr
.LBB2_7:                                // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #48                  // 8-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_rv_register, .Lfunc_end2-asmx_rv_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_rv_preserved_index         // -- Begin function asmx_rv_preserved_index
    .p2align	2
    .type	asmx_rv_preserved_index,@function
asmx_rv_preserved_index:                // @asmx_rv_preserved_index
// %bb.0:                               // %entry
    adrp	x8, :got:risc_register_names
    ldr	x8, [x8, :got_lo12:risc_register_names]
    sub	x8, x0, x8
    lsr	x8, x8, #2
    sub	x9, x8, #28
    sub	x10, x8, #8
    sub	x8, x8, #16
    cmn	x9, #10
    csinv	x8, x8, xzr, hs
    cmp	x10, #2
    csel	x0, x10, x8, lo
    ret
.Lfunc_end3:
    .size	asmx_rv_preserved_index, .Lfunc_end3-asmx_rv_preserved_index
                                        // -- End function
    .globl	asmx_risc_operand               // -- Begin function asmx_risc_operand
    .p2align	2
    .type	asmx_risc_operand,@function
asmx_risc_operand:                      // @asmx_risc_operand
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
    mov	x20, x2
    cmp	x3, #2
    mov	x19, x0
    b.ne	.LBB4_3
// %bb.1:                               // %next.138
    ldrb	w8, [x19]
    cmp	x8, #35
    b.ne	.LBB4_9
// %bb.2:                               // %next.144
    add	x19, x19, #1
    b	.LBB4_16
.LBB4_3:                                // %bb.next.i.preheader
    adrp	x21, :got:risc_register_names
    adrp	x22, :got:rv_register_aliases
    mov	x23, xzr
    ldr	x21, [x21, :got_lo12:risc_register_names]
    ldr	x22, [x22, :got_lo12:rv_register_aliases]
    b	.LBB4_5
.LBB4_4:                                // %bb.advance.i
                                        //   in Loop: Header=BB4_5 Depth=1
    add	x23, x23, #1
    add	x21, x21, #4
    add	x22, x22, #5
    cmp	x23, #32
    b.eq	.LBB4_16
.LBB4_5:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x22]
    cbz	w8, .LBB4_4
// %bb.6:                               // %next.72.i
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x0, x22
    mov	x1, x19
    bl	asmx_streq
    cbnz	x0, .LBB4_8
// %bb.7:                               // %next.79.i
                                        //   in Loop: Header=BB4_5 Depth=1
    mov	x0, x21
    mov	x1, x19
    bl	asmx_streq
    cbz	x0, .LBB4_4
.LBB4_8:                                // %bb.known.i
    adrp	x8, :got:risc_zero
    cmp	x23, #0
    ldr	x8, [x8, :got_lo12:risc_zero]
    csel	x0, x8, x21, eq
    b	.LBB4_17
.LBB4_9:                                // %bb.arm_register
    cmp	x1, x8
    b.ne	.LBB4_16
// %bb.10:                              // %next.9.i
    adrp	x1, :got:risc_zr
    add	x0, x19, #1
    ldr	x1, [x1, :got_lo12:risc_zr]
    bl	asmx_streq
    cbz	x0, .LBB4_12
// %bb.11:
    adrp	x0, :got:risc_zero
    ldr	x0, [x0, :got_lo12:risc_zero]
    b	.LBB4_17
.LBB4_12:                               // %next.19.i
    add	x0, x19, #1
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB4_16
// %bb.13:                              // %next.26.i
    ldr	x8, [x20]
    cmp	x8, #29
    b.hi	.LBB4_16
// %bb.14:                              // %next.26.i
    cmp	x8, #18
    b.eq	.LBB4_16
// %bb.15:                              // %asmx_arm_register.exit
    adrp	x9, :got:risc_register_names
    ldr	x9, [x9, :got_lo12:risc_register_names]
    adds	x0, x9, x8, lsl #2
    b.ne	.LBB4_17
.LBB4_16:                               // %bb.number
    mov	x0, x19
    mov	x1, x20
    bl	asmx_literal
    cmp	x0, #0
    csel	x0, xzr, x19, eq
.LBB4_17:                               // %common.ret
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    ret
.Lfunc_end4:
    .size	asmx_risc_operand, .Lfunc_end4-asmx_risc_operand
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_risc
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
    .globl	asmx_lower_risc
    .p2align	2
    .type	asmx_lower_risc,@function
asmx_lower_risc:                        // @asmx_lower_risc
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x29, x30, [sp, #-96]!           // 16-byte Folded Spill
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
    .cfi_offset w30, -88
    .cfi_offset w29, -96
    ldr	x22, [x2]
    mov	x20, x4
    mov	x19, x1
    cmp	x3, #1
    b.ne	.LBB5_4
// %bb.1:                               // %bb.possible_return
    adrp	x1, :got:risc_ret
    mov	x21, x0
    mov	x0, x22
    ldr	x1, [x1, :got_lo12:risc_ret]
    bl	asmx_streq
    cbz	x0, .LBB5_22
// %bb.2:                               // %next.346
    adrp	x8, :got:rv_return_text
    adrp	x9, :got:arm_return_text
    cmp	x20, #2
    ldr	x8, [x8, :got_lo12:rv_return_text]
    ldr	x9, [x9, :got_lo12:arm_return_text]
    mov	w20, #2                         // =0x2
    mov	x0, x21
    csel	x1, x9, x8, eq
.LBB5_3:                                // %common.ret.sink.split
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x20
    b	.LBB5_22
.LBB5_4:                                // %next.185
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	.LBB5_21
// %bb.5:                               // %next.194
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_21
// %bb.6:                               // %next.202
    adrp	x8, :got:rv_opcodes
    adrp	x9, :got:rv32_opcodes
    adrp	x10, :got:arm_opcodes
    ldr	x8, [x8, :got_lo12:rv_opcodes]
    ldr	x9, [x9, :got_lo12:rv32_opcodes]
    cmp	x20, #11
    ldr	x10, [x10, :got_lo12:arm_opcodes]
    mov	w11, #16                        // =0x10
    csel	x8, x9, x8, eq
    cmp	x20, #2
    mov	w9, #24                         // =0x18
    csel	x21, x10, x8, eq
    mov	w10, #32                        // =0x20
    csel	x28, x9, x11, eq
    ldrb	w8, [x21]
    csel	x23, x10, x9, eq
    cbz	w8, .LBB5_21
// %bb.7:                               // %next.215.preheader
    mov	x26, x3
    mov	x27, x2
    mov	x25, x0
.LBB5_8:                                // %next.215
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_10
// %bb.9:                               // %next.222
                                        //   in Loop: Header=BB5_8 Depth=1
    add	x21, x21, x23
    ldrb	w8, [x21]
    cbnz	w8, .LBB5_8
    b	.LBB5_21
.LBB5_10:                               // %bb.destination
    ldr	x22, [x27, #8]
    cmp	x20, #2
    b.ne	.LBB5_14
// %bb.11:                              // %next.229
    ldrb	w24, [x22]
    sub	w8, w24, #121
    cmn	w8, #2
    b.lo	.LBB5_21
// %bb.12:                              // %next.9.i
    adrp	x1, :got:risc_zr
    add	x0, x22, #1
    ldr	x1, [x1, :got_lo12:risc_zr]
    bl	asmx_streq
    cbz	x0, .LBB5_27
// %bb.13:
    adrp	x23, :got:risc_zero
    ldr	x23, [x23, :got_lo12:risc_zero]
    b	.LBB5_20
.LBB5_14:                               // %bb.next.i.preheader
    adrp	x23, :got:risc_register_names
    adrp	x24, :got:rv_register_aliases
    mov	x29, xzr
    ldr	x23, [x23, :got_lo12:risc_register_names]
    ldr	x24, [x24, :got_lo12:rv_register_aliases]
    b	.LBB5_16
.LBB5_15:                               // %bb.advance.i
                                        //   in Loop: Header=BB5_16 Depth=1
    add	x29, x29, #1
    mov	x0, xzr
    add	x23, x23, #4
    cmp	x29, #32
    add	x24, x24, #5
    b.eq	.LBB5_22
.LBB5_16:                               // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x24]
    cbz	w8, .LBB5_15
// %bb.17:                              // %next.72.i
                                        //   in Loop: Header=BB5_16 Depth=1
    mov	x0, x24
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB5_19
// %bb.18:                              // %next.79.i
                                        //   in Loop: Header=BB5_16 Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	asmx_streq
    cbz	x0, .LBB5_15
.LBB5_19:                               // %bb.known.i
    adrp	x8, :got:risc_zero
    cmp	x29, #0
    mov	w24, wzr
    ldr	x8, [x8, :got_lo12:risc_zero]
    csel	x23, x8, x23, eq
.LBB5_20:                               // %next.252
    ldrb	w8, [x23]
    cmp	w8, #48
    b.ne	.LBB5_23
.LBB5_21:
    mov	x0, xzr
.LBB5_22:                               // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.LBB5_23:                               // %next.258
    ldr	x0, [x27, #24]
    mov	w22, w24
    mov	x2, x19
    mov	x1, x22
    mov	x3, x20
    bl	asmx_risc_operand
    cbz	x0, .LBB5_22
// %bb.24:                              // %next.271
    ldrb	w8, [x28, x21]
    cmp	w8, #109
    b.ne	.LBB5_31
// %bb.25:                              // %bb.move_shape
    mov	x24, x0
    cmp	x26, #4
    mov	x0, xzr
    b.ne	.LBB5_22
// %bb.26:
    adrp	x1, :got:risc_move_text
    ldr	x1, [x1, :got_lo12:risc_move_text]
    b	.LBB5_35
.LBB5_27:                               // %next.19.i
    add	x0, x22, #1
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB5_22
// %bb.28:                              // %next.26.i
    ldr	x8, [x19]
    mov	x0, xzr
    cmp	x8, #29
    b.hi	.LBB5_22
// %bb.29:                              // %next.26.i
    cmp	x8, #18
    b.eq	.LBB5_22
// %bb.30:                              // %bb.check_destination
    adrp	x9, :got:risc_register_names
    ldr	x9, [x9, :got_lo12:risc_register_names]
    adds	x23, x9, x8, lsl #2
    b.ne	.LBB5_20
    b	.LBB5_21
.LBB5_31:                               // %next.278
    cmp	x26, #6
    b.ne	.LBB5_21
// %bb.32:                              // %next.282
    ldr	x8, [x27, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_21
// %bb.33:                              // %next.290
    mov	x24, x0
    ldr	x0, [x27, #40]
    mov	x1, x22
    mov	x2, x19
    mov	x3, x20
    bl	asmx_risc_operand
    cbz	x0, .LBB5_22
// %bb.34:
    adrp	x1, :got:risc_binary_text
    ldr	x1, [x1, :got_lo12:risc_binary_text]
.LBB5_35:                               // %bb.render
    cmp	w22, #119
    mov	w8, #8                          // =0x8
    mov	w9, #16                         // =0x10
    csel	x8, x9, x8, eq
    adrp	x9, .LCPI5_0
    adrp	x10, .LCPI5_1
    add	x8, x8, x21
    adrp	x11, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_0]
    dup	v0.2d, x8
    adrp	x8, .LCPI5_2
    ldr	q3, [x10, :lo12:.LCPI5_1]
    ldr	q4, [x8, :lo12:.LCPI5_2]
    ldr	q5, [x11, :lo12:.LCPI5_3]
    dup	v1.2d, x23
    dup	v6.2d, x24
    dup	v18.2d, x0
    mov	w20, #1                         // =0x1
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v17.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v19.2d, v1.2d, v2.2d
    ushl	v20.2d, v1.2d, v3.2d
    ushl	v21.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v22.2d, v6.2d, v2.2d
    uzp1	v7.4s, v16.4s, v7.4s
    ushl	v16.2d, v6.2d, v4.2d
    ushl	v2.2d, v18.2d, v2.2d
    uzp1	v0.4s, v0.4s, v17.4s
    ushl	v17.2d, v6.2d, v3.2d
    ushl	v6.2d, v6.2d, v5.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    ushl	v5.2d, v18.2d, v5.2d
    uzp1	v1.4s, v1.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    mov	x0, x25
    uzp1	v6.4s, v6.4s, v16.4s
    uzp1	v16.4s, v17.4s, v22.4s
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v1.8h, v18.8h, v1.8h
    uzp1	v3.8h, v16.8h, v6.8h
    uzp1	v2.8h, v2.8h, v4.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v3.8b, v3.8h
    xtn	v2.8b, v2.8h
    stp	d0, d1, [x19]
    stp	d3, d2, [x19, #16]
    b	.LBB5_3
.Lfunc_end5:
    .size	asmx_lower_risc, .Lfunc_end5-asmx_lower_risc
    .cfi_endproc
                                        // -- End function
    .type	arm_opcodes,@object             // @arm_opcodes
    .section	.rodata,"a",@progbits
    .globl	arm_opcodes
arm_opcodes:
    .asciz	"mov\000\000\000\000\000mov\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000orr\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000eor\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000lsl\000\000\000\000\000shl\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000lsr\000\000\000\000\000lshr\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000asr\000\000\000\000\000ashr\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_opcodes, 352

    .type	rv_opcodes,@object              // @rv_opcodes
    .globl	rv_opcodes
rv_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add\000\000\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul\000\000\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and\000\000\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor\000\000\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl\000\000\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr\000\000\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr\000\000\000\000b\000\000\000\000\000\000\000addw\000\000\000\000add32s\000\000b\000\000\000\000\000\000\000addiw\000\000\000add32s\000\000b\000\000\000\000\000\000\000subw\000\000\000\000sub32s\000\000b\000\000\000\000\000\000\000mulw\000\000\000\000mul32s\000\000b\000\000\000\000\000\000\000sllw\000\000\000\000shl32s\000\000b\000\000\000\000\000\000\000slliw\000\000\000shl32s\000\000b\000\000\000\000\000\000\000srlw\000\000\000\000lshr32s\000b\000\000\000\000\000\000\000srliw\000\000\000lshr32s\000b\000\000\000\000\000\000\000sraw\000\000\000\000ashr32s\000b\000\000\000\000\000\000\000sraiw\000\000\000ashr32s\000b\000\000\000\000\000\000\000sext.w\000\000mov32s\000\000m\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_opcodes, 720

    .type	rv32_opcodes,@object            // @rv32_opcodes
    .globl	rv32_opcodes
rv32_opcodes:
    .asciz	"mv\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000li\000\000\000\000\000\000mov32\000\000\000m\000\000\000\000\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000addi\000\000\000\000add32\000\000\000b\000\000\000\000\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000\000\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000\000\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000andi\000\000\000\000and32\000\000\000b\000\000\000\000\000\000\000or\000\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000ori\000\000\000\000\000or32\000\000\000\000b\000\000\000\000\000\000\000xor\000\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000xori\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000sll\000\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000slli\000\000\000\000shl32\000\000\000b\000\000\000\000\000\000\000srl\000\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000srli\000\000\000\000lshr32\000\000b\000\000\000\000\000\000\000sra\000\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000srai\000\000\000\000ashr32\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv32_opcodes, 456

    .type	risc_register_names,@object     // @risc_register_names
    .globl	risc_register_names
risc_register_names:
    .asciz	"x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x8\000\000x9\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000x18\000x19\000x20\000x21\000x22\000x23\000x24\000x25\000x26\000x27\000x28\000x29\000x30\000x31"
    .size	risc_register_names, 128

    .type	rv_register_aliases,@object     // @rv_register_aliases
    .globl	rv_register_aliases
rv_register_aliases:
    .asciz	"zero\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000t0\000\000\000t1\000\000\000t2\000\000\000s0\000\000\000s1\000\000\000a0\000\000\000a1\000\000\000a2\000\000\000a3\000\000\000a4\000\000\000a5\000\000\000a6\000\000\000a7\000\000\000s2\000\000\000s3\000\000\000s4\000\000\000s5\000\000\000s6\000\000\000s7\000\000\000s8\000\000\000s9\000\000\000s10\000\000s11\000\000t3\000\000\000t4\000\000\000t5\000\000\000t6\000\000"
    .size	rv_register_aliases, 160

    .type	risc_zero,@object               // @risc_zero
    .globl	risc_zero
risc_zero:
    .asciz	"0"
    .size	risc_zero, 2

    .type	risc_zr,@object                 // @risc_zr
    .globl	risc_zr
risc_zr:
    .asciz	"zr"
    .size	risc_zr, 3

    .type	risc_ret,@object                // @risc_ret
    .globl	risc_ret
risc_ret:
    .asciz	"ret"
    .size	risc_ret, 4

    .type	arm_return_text,@object         // @arm_return_text
    .globl	arm_return_text
arm_return_text:
    .asciz	"    ret x0\n"
    .size	arm_return_text, 12

    .type	rv_return_text,@object          // @rv_return_text
    .globl	rv_return_text
rv_return_text:
    .asciz	"    ret x10\n"
    .size	rv_return_text, 13

    .type	risc_move_text,@object          // @risc_move_text
    .globl	risc_move_text
risc_move_text:
    .asciz	"    #a #b, #c\n"
    .size	risc_move_text, 15

    .type	risc_binary_text,@object        // @risc_binary_text
    .globl	risc_binary_text
risc_binary_text:
    .asciz	"    #a #b, #c, #d\n"
    .size	risc_binary_text, 19

    .section	".note.GNU-stack","",@progbits
