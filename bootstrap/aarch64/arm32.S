    .file	"<stdin>"
    .text
    .globl	asmx_arm32_register             // -- Begin function asmx_arm32_register
    .p2align	2
    .type	asmx_arm32_register,@function
asmx_arm32_register:                    // @asmx_arm32_register
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    adrp	x19, :got:arm32_names
    mov	x20, x0
    ldr	x19, [x19, :got_lo12:arm32_names]
.LBB0_1:                                // %next.5
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_4
// %bb.2:                               // %next.12
                                        //   in Loop: Header=BB0_1 Depth=1
    ldrb	w8, [x19, #4]!
    cbnz	w8, .LBB0_1
// %bb.3:                               // %bb.alias
    adrp	x0, :got:arm32_ip
    mov	x1, x20
    ldr	x0, [x0, :got_lo12:arm32_ip]
    bl	asmx_streq
    adrp	x8, :got:arm32_r12
    cmp	x0, #0
    ldr	x8, [x8, :got_lo12:arm32_r12]
    csel	x19, xzr, x8, eq
.LBB0_4:                                // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_arm32_register, .Lfunc_end0-asmx_arm32_register
    .cfi_endproc
                                        // -- End function
    .globl	asmx_arm32_operand              // -- Begin function asmx_arm32_operand
    .p2align	2
    .type	asmx_arm32_operand,@function
asmx_arm32_operand:                     // @asmx_arm32_operand
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    ldrb	w8, [x0]
    mov	x19, x0
    cmp	w8, #35
    b.ne	.LBB1_2
// %bb.1:                               // %bb.number
    add	x0, x19, #1
    bl	asmx_literal
    cmp	x0, #0
    csinc	x20, xzr, x19, eq
    b	.LBB1_6
.LBB1_2:                                // %next.5.i.preheader
    adrp	x20, :got:arm32_names
    ldr	x20, [x20, :got_lo12:arm32_names]
.LBB1_3:                                // %next.5.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x19
    bl	asmx_streq
    cbnz	x0, .LBB1_6
// %bb.4:                               // %next.12.i
                                        //   in Loop: Header=BB1_3 Depth=1
    ldrb	w8, [x20, #4]!
    cbnz	w8, .LBB1_3
// %bb.5:                               // %bb.alias.i
    adrp	x0, :got:arm32_ip
    mov	x1, x19
    ldr	x0, [x0, :got_lo12:arm32_ip]
    bl	asmx_streq
    adrp	x8, :got:arm32_r12
    cmp	x0, #0
    ldr	x8, [x8, :got_lo12:arm32_r12]
    csel	x20, xzr, x8, eq
.LBB1_6:                                // %common.ret
    mov	x0, x20
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_arm32_operand, .Lfunc_end1-asmx_arm32_operand
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_arm32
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
    .globl	asmx_lower_arm32
    .p2align	2
    .type	asmx_lower_arm32,@function
asmx_lower_arm32:                       // @asmx_lower_arm32
    .cfi_startproc
// %bb.0:                               // %entry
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
    mov	x19, x1
    ldr	x1, [x2]
    mov	x22, x2
    cmp	x3, #2
    mov	x20, x0
    b.ne	.LBB2_6
// %bb.1:                               // %bb.return_instruction
    adrp	x0, :got:arm32_bx
    ldr	x0, [x0, :got_lo12:arm32_bx]
    bl	asmx_streq
    cbz	x0, .LBB2_33
// %bb.2:                               // %next.168
    ldr	x21, [x22, #8]
    adrp	x0, :got:arm32_lr
    ldr	x0, [x0, :got_lo12:arm32_lr]
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB2_4
// %bb.3:                               // %next.178
    adrp	x0, :got:arm32_r14
    mov	x1, x21
    ldr	x0, [x0, :got_lo12:arm32_r14]
    bl	asmx_streq
    cbz	x0, .LBB2_33
.LBB2_4:
    adrp	x1, :got:arm32_return
    mov	w21, #2                         // =0x2
    ldr	x1, [x1, :got_lo12:arm32_return]
.LBB2_5:                                // %common.ret.sink.split
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x21
    b	.LBB2_33
.LBB2_6:                                // %next.61
    orr	x8, x3, #0x2
    cmp	x8, #6
    b.ne	.LBB2_32
// %bb.7:                               // %next.70
    adrp	x0, :got:arm32_codes
    mov	x26, x3
    ldr	x0, [x0, :got_lo12:arm32_codes]
    bl	asmx_risc_table
    cbz	x0, .LBB2_33
// %bb.8:                               // %next.78
    adrp	x21, :got:arm32_names
    ldrb	w27, [x0, #16]
    ldr	x23, [x22, #8]
    ldr	x21, [x21, :got_lo12:arm32_names]
    add	x25, x0, #8
.LBB2_9:                                // %next.5.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x23
    bl	asmx_streq
    cbnz	x0, .LBB2_13
// %bb.10:                              // %next.12.i
                                        //   in Loop: Header=BB2_9 Depth=1
    ldrb	w8, [x21, #4]!
    cbnz	w8, .LBB2_9
// %bb.11:                              // %bb.alias.i
    adrp	x0, :got:arm32_ip
    mov	x1, x23
    ldr	x0, [x0, :got_lo12:arm32_ip]
    bl	asmx_streq
    cbz	x0, .LBB2_33
// %bb.12:
    adrp	x21, :got:arm32_r12
    ldr	x21, [x21, :got_lo12:arm32_r12]
    b	.LBB2_14
.LBB2_13:                               // %asmx_arm32_register.exit
    cbz	x21, .LBB2_32
.LBB2_14:                               // %next.89
    ldr	x8, [x22, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_32
// %bb.15:                              // %next.97
    ldr	x24, [x22, #24]
    ldrb	w8, [x24]
    cmp	w8, #35
    b.ne	.LBB2_21
// %bb.16:                              // %bb.number.i
    add	x23, x24, #1
    mov	x1, x19
    mov	x0, x23
    bl	asmx_literal
    cbz	x0, .LBB2_33
.LBB2_17:                               // %asmx_arm32_operand.exit
    cbz	x23, .LBB2_32
// %bb.18:                              // %next.106
    cmp	w27, #109
    b.ne	.LBB2_26
.LBB2_19:                               // %bb.one_operand
    cmp	x26, #4
    b.ne	.LBB2_32
// %bb.20:
    adrp	x1, :got:arm32_move
    ldr	x1, [x1, :got_lo12:arm32_move]
    b	.LBB2_31
.LBB2_21:                               // %next.5.i.i.preheader
    adrp	x23, :got:arm32_names
    ldr	x23, [x23, :got_lo12:arm32_names]
.LBB2_22:                               // %next.5.i.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x24
    bl	asmx_streq
    cbnz	x0, .LBB2_17
// %bb.23:                              // %next.12.i.i
                                        //   in Loop: Header=BB2_22 Depth=1
    ldrb	w8, [x23, #4]!
    cbnz	w8, .LBB2_22
// %bb.24:                              // %bb.alias.i.i
    adrp	x0, :got:arm32_ip
    mov	x1, x24
    ldr	x0, [x0, :got_lo12:arm32_ip]
    bl	asmx_streq
    cbz	x0, .LBB2_33
// %bb.25:
    adrp	x23, :got:arm32_r12
    ldr	x23, [x23, :got_lo12:arm32_r12]
    cmp	w27, #109
    b.eq	.LBB2_19
.LBB2_26:                               // %next.110
    cmp	x26, #4
    b.ne	.LBB2_28
// %bb.27:
    mov	x2, x21
    b	.LBB2_30
.LBB2_28:                               // %next.114
    ldr	x8, [x22, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_32
// %bb.29:                              // %next.122
    ldr	x0, [x22, #40]
    mov	x1, x19
    bl	asmx_arm32_operand
    mov	x2, x23
    mov	x23, x0
    cbz	x0, .LBB2_33
.LBB2_30:                               // %bb.two_operands
    adrp	x8, .LCPI2_0
    dup	v0.2d, x23
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, :got:arm32_binary
    mov	x23, x2
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ldr	x1, [x1, :got_lo12:arm32_binary]
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #24]
.LBB2_31:                               // %bb.render
    adrp	x8, .LCPI2_0
    dup	v0.2d, x25
    adrp	x9, .LCPI2_1
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_2
    dup	v4.2d, x21
    ldr	q3, [x8, :lo12:.LCPI2_2]
    adrp	x8, .LCPI2_3
    dup	v6.2d, x23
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
    mov	w21, #1                         // =0x1
    uzp1	v0.4s, v0.4s, v17.4s
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x19]
    str	d1, [x19, #16]
    b	.LBB2_5
.LBB2_32:
    mov	x0, xzr
.LBB2_33:                               // %common.ret
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x27, [sp], #80             // 16-byte Folded Reload
    ret
.Lfunc_end2:
    .size	asmx_lower_arm32, .Lfunc_end2-asmx_lower_arm32
    .cfi_endproc
                                        // -- End function
    .type	arm32_codes,@object             // @arm32_codes
    .section	.rodata,"a",@progbits
    .globl	arm32_codes
arm32_codes:
    .asciz	"mov\000\000\000\000\000mov32\000\000\000m\000\000\000movs\000\000\000\000mov32\000\000\000m\000\000\000movw\000\000\000\000mov32\000\000\000m\000\000\000add\000\000\000\000\000add32\000\000\000b\000\000\000adds\000\000\000\000add32\000\000\000b\000\000\000sub\000\000\000\000\000sub32\000\000\000b\000\000\000subs\000\000\000\000sub32\000\000\000b\000\000\000mul\000\000\000\000\000mul32\000\000\000b\000\000\000muls\000\000\000\000mul32\000\000\000b\000\000\000and\000\000\000\000\000and32\000\000\000b\000\000\000ands\000\000\000\000and32\000\000\000b\000\000\000orr\000\000\000\000\000or32\000\000\000\000b\000\000\000orrs\000\000\000\000or32\000\000\000\000b\000\000\000eor\000\000\000\000\000xor32\000\000\000b\000\000\000eors\000\000\000\000xor32\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm32_codes, 320

    .type	arm32_names,@object             // @arm32_names
    .globl	arm32_names
arm32_names:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r12\000\000\000\000"
    .size	arm32_names, 24

    .type	arm32_ip,@object                // @arm32_ip
    .globl	arm32_ip
arm32_ip:
    .asciz	"ip"
    .size	arm32_ip, 3

    .type	arm32_r12,@object               // @arm32_r12
    .globl	arm32_r12
arm32_r12:
    .asciz	"r12"
    .size	arm32_r12, 4

    .type	arm32_bx,@object                // @arm32_bx
    .globl	arm32_bx
arm32_bx:
    .asciz	"bx"
    .size	arm32_bx, 3

    .type	arm32_lr,@object                // @arm32_lr
    .globl	arm32_lr
arm32_lr:
    .asciz	"lr"
    .size	arm32_lr, 3

    .type	arm32_r14,@object               // @arm32_r14
    .globl	arm32_r14
arm32_r14:
    .asciz	"r14"
    .size	arm32_r14, 4

    .type	arm32_return,@object            // @arm32_return
    .globl	arm32_return
arm32_return:
    .asciz	"    ret r0\n"
    .size	arm32_return, 12

    .type	arm32_move,@object              // @arm32_move
    .globl	arm32_move
arm32_move:
    .asciz	"    #a #b, #c\n"
    .size	arm32_move, 15

    .type	arm32_binary,@object            // @arm32_binary
    .globl	arm32_binary
arm32_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	arm32_binary, 19

    .section	".note.GNU-stack","",@progbits
