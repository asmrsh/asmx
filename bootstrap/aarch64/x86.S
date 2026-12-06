    .file	"<stdin>"
    .text
    .globl	asmx_streq                      // -- Begin function asmx_streq
    .p2align	2
    .type	asmx_streq,@function
asmx_streq:                             // @asmx_streq
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    ldrb	w9, [x1]
    cmp	w8, w9
    b.ne	.LBB0_4
// %bb.1:                               // %next.10.preheader
    add	x9, x0, #1
    add	x10, x1, #1
    mov	w0, #1                          // =0x1
.LBB0_2:                                // %next.10
                                        // =>This Inner Loop Header: Depth=1
    cbz	w8, .LBB0_5
// %bb.3:                               // %next.12
                                        //   in Loop: Header=BB0_2 Depth=1
    ldrb	w8, [x9], #1
    ldrb	w11, [x10], #1
    cmp	w8, w11
    b.eq	.LBB0_2
.LBB0_4:
    mov	x0, xzr
.LBB0_5:                                // %common.ret
    ret
.Lfunc_end0:
    .size	asmx_streq, .Lfunc_end0-asmx_streq
                                        // -- End function
    .globl	asmx_x86_register               // -- Begin function asmx_x86_register
    .p2align	2
    .type	asmx_x86_register,@function
asmx_x86_register:                      // @asmx_x86_register
// %bb.0:                               // %entry
    ldrb	w9, [x0]
    cmp	w9, #37
    b.ne	.LBB1_7
// %bb.1:                               // %next.26
    cmp	x1, #50
    mov	w9, #15                         // =0xf
    mov	w10, #10                        // =0xa
    mov	x8, x0
    mov	w11, #5                         // =0x5
    csel	x9, x10, x9, eq
    cmp	x1, #52
    adrp	x0, :got:x86_registers
    csel	x9, x11, x9, eq
    cmp	x1, #56
    ldr	x0, [x0, :got_lo12:x86_registers]
    csel	x9, xzr, x9, eq
    ldrb	w10, [x8, #1]
    add	x8, x8, #2
    add	x11, x9, x0
    add	x11, x11, #1
    b	.LBB1_3
.LBB1_2:                                // %next.59
                                        //   in Loop: Header=BB1_3 Depth=1
    ldrb	w12, [x0, #20]!
    add	x11, x11, #20
    cbz	w12, .LBB1_7
.LBB1_3:                                // %next.33
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB1_5 Depth 2
    ldrb	w12, [x0, x9]
    cmp	w10, w12
    b.ne	.LBB1_2
// %bb.4:                               // %next.10.i.preheader
                                        //   in Loop: Header=BB1_3 Depth=1
    mov	x12, x11
    mov	x13, x8
    mov	w14, w10
.LBB1_5:                                // %next.10.i
                                        //   Parent Loop BB1_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cbz	w14, .LBB1_8
// %bb.6:                               // %next.12.i
                                        //   in Loop: Header=BB1_5 Depth=2
    ldrb	w14, [x13], #1
    ldrb	w15, [x12], #1
    cmp	w14, w15
    b.eq	.LBB1_5
    b	.LBB1_2
.LBB1_7:
    mov	x0, xzr
.LBB1_8:                                // %common.ret
    ret
.Lfunc_end1:
    .size	asmx_x86_register, .Lfunc_end1-asmx_x86_register
                                        // -- End function
    .globl	asmx_x86_preserved_index        // -- Begin function asmx_x86_preserved_index
    .p2align	2
    .type	asmx_x86_preserved_index,@function
asmx_x86_preserved_index:               // @asmx_x86_preserved_index
// %bb.0:                               // %entry
    adrp	x8, :got:x86_registers
    mov	x9, #-3689348814741910324       // =0xcccccccccccccccc
    ldr	x8, [x8, :got_lo12:x86_registers]
    movk	x9, #52429
    sub	x8, x0, x8
    sub	x8, x8, #180
    umulh	x9, x8, x9
    cmp	x8, #100
    lsr	x9, x9, #4
    csinv	x0, x9, xzr, ls
    ret
.Lfunc_end2:
    .size	asmx_x86_preserved_index, .Lfunc_end2-asmx_x86_preserved_index
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86
.LCPI3_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI3_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI3_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI3_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_lower_x86
    .p2align	2
    .type	asmx_lower_x86,@function
asmx_lower_x86:                         // @asmx_lower_x86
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
    ldr	x9, [x2]
    cmp	x3, #1
    b.eq	.LBB3_9
// %bb.1:                               // %entry
    cmp	x3, #4
    b.ne	.LBB3_39
// %bb.2:                               // %next.94
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_39
// %bb.3:                               // %bb.opcode.preheader
    adrp	x25, :got:x86_opcodes
    mov	w11, #109                       // =0x6d
    ldr	x25, [x25, :got_lo12:x86_opcodes]
    ldrb	w8, [x9], #1
    add	x10, x25, #1
    mov	x22, x25
    b	.LBB3_5
.LBB3_4:                                // %next.114
                                        //   in Loop: Header=BB3_5 Depth=1
    ldrb	w11, [x22, #20]!
    mov	x19, xzr
    add	x10, x10, #20
    cbz	w11, .LBB3_40
.LBB3_5:                                // %next.107
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_7 Depth 2
    cmp	w8, w11
    b.ne	.LBB3_4
// %bb.6:                               // %next.10.i.preheader
                                        //   in Loop: Header=BB3_5 Depth=1
    mov	x11, x10
    mov	x12, x9
    mov	w13, w8
.LBB3_7:                                // %next.10.i
                                        //   Parent Loop BB3_5 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cbz	w13, .LBB3_16
// %bb.8:                               // %next.12.i
                                        //   in Loop: Header=BB3_7 Depth=2
    ldrb	w13, [x12], #1
    ldrb	w14, [x11], #1
    cmp	w13, w14
    b.eq	.LBB3_7
    b	.LBB3_4
.LBB3_9:                                // %bb.single_instruction
    ldrb	w8, [x9]
    cmp	w8, #114
    b.ne	.LBB3_39
// %bb.10:                              // %next.10.i73.preheader
    adrp	x10, :got:x86_ret
    adrp	x8, :got:return_text
    add	x11, x9, #1
    ldr	x10, [x10, :got_lo12:x86_ret]
    ldr	x8, [x8, :got_lo12:return_text]
    mov	w12, #114                       // =0x72
    mov	w19, #2                         // =0x2
    add	x10, x10, #1
.LBB3_11:                               // %next.10.i73
                                        // =>This Inner Loop Header: Depth=1
    cbz	w12, .LBB3_23
// %bb.12:                              // %next.12.i78
                                        //   in Loop: Header=BB3_11 Depth=1
    ldrb	w12, [x11], #1
    ldrb	w13, [x10], #1
    cmp	w12, w13
    b.eq	.LBB3_11
// %bb.13:                              // %next.10.i91.preheader
    adrp	x10, :got:x86_retq
    adrp	x8, :got:return_text
    add	x9, x9, #1
    ldr	x10, [x10, :got_lo12:x86_retq]
    ldr	x8, [x8, :got_lo12:return_text]
    mov	w11, #114                       // =0x72
    mov	w19, #2                         // =0x2
    add	x10, x10, #1
.LBB3_14:                               // %next.10.i91
                                        // =>This Inner Loop Header: Depth=1
    cbz	w11, .LBB3_23
// %bb.15:                              // %next.12.i96
                                        //   in Loop: Header=BB3_14 Depth=1
    ldrb	w11, [x9], #1
    ldrb	w12, [x10], #1
    cmp	w11, w12
    b.eq	.LBB3_14
    b	.LBB3_39
.LBB3_16:                               // %bb.operands
    ldr	x10, [x2, #24]
    ldrb	w8, [x10]
    cmp	w8, #37
    b.ne	.LBB3_39
// %bb.17:                              // %next.26.i
    ldrb	w21, [x22, #16]
    mov	w8, #15                         // =0xf
    mov	w9, #10                         // =0xa
    mov	w11, #5                         // =0x5
    adrp	x23, :got:x86_registers
    cmp	w21, #50
    ldr	x23, [x23, :got_lo12:x86_registers]
    ldrb	w24, [x22, #17]
    csel	x8, x9, x8, eq
    cmp	w21, #52
    ldrb	w9, [x10, #1]
    csel	x8, x11, x8, eq
    cmp	w21, #56
    add	x10, x10, #2
    csel	x8, xzr, x8, eq
    add	x11, x8, x23
    add	x11, x11, #1
    b	.LBB3_19
.LBB3_18:                               // %next.59.i
                                        //   in Loop: Header=BB3_19 Depth=1
    ldrb	w12, [x23, #20]!
    mov	x19, xzr
    add	x11, x11, #20
    cbz	w12, .LBB3_40
.LBB3_19:                               // %next.33.i
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB3_21 Depth 2
    ldrb	w12, [x23, x8]
    cmp	w9, w12
    b.ne	.LBB3_18
// %bb.20:                              // %next.10.i.i.preheader
                                        //   in Loop: Header=BB3_19 Depth=1
    mov	x12, x11
    mov	x13, x10
    mov	w14, w9
.LBB3_21:                               // %next.10.i.i
                                        //   Parent Loop BB3_19 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cbz	w14, .LBB3_25
// %bb.22:                              // %next.12.i.i
                                        //   in Loop: Header=BB3_21 Depth=2
    ldrb	w14, [x13], #1
    ldrb	w15, [x12], #1
    cmp	w14, w15
    b.eq	.LBB3_21
    b	.LBB3_18
.LBB3_23:
    mov	x2, x1
.LBB3_24:                               // %common.ret.sink.split
    mov	x1, x8
    mov	x3, xzr
    bl	asmx_render
    b	.LBB3_40
.LBB3_25:                               // %asmx_x86_register.exit
    cbz	x23, .LBB3_39
// %bb.26:                              // %next.129
    ldr	x8, [x2, #8]
    ldrb	w9, [x8]
    cmp	w9, #36
    b.ne	.LBB3_28
// %bb.27:                              // %bb.immediate_source
    add	x20, x8, #1
    mov	x21, x0
    mov	x19, x1
    mov	x0, x20
    bl	asmx_literal
    mov	x1, x19
    mov	x8, x0
    mov	x0, x21
    cbnz	x8, .LBB3_38
    b	.LBB3_39
.LBB3_28:                               // %next.137
    mov	x19, x0
    cmp	w24, #115
    b.ne	.LBB3_34
// %bb.29:                              // %bb.shift_source
    cmp	w9, #37
    b.ne	.LBB3_39
// %bb.30:                              // %next.171
    ldrb	w9, [x8, #1]
    cmp	w9, #99
    b.ne	.LBB3_39
// %bb.31:                              // %next.10.i55.preheader
    adrp	x9, :got:x86_cl
    adrp	x20, :got:x86_rcx
    add	x8, x8, #2
    ldr	x9, [x9, :got_lo12:x86_cl]
    ldr	x20, [x20, :got_lo12:x86_rcx]
    mov	w10, #99                        // =0x63
    mov	x0, x19
    add	x9, x9, #1
.LBB3_32:                               // %next.10.i55
                                        // =>This Inner Loop Header: Depth=1
    cbz	w10, .LBB3_41
// %bb.33:                              // %next.12.i60
                                        //   in Loop: Header=BB3_32 Depth=1
    ldrb	w10, [x8], #1
    mov	x19, xzr
    ldrb	w11, [x9], #1
    cmp	w10, w11
    b.eq	.LBB3_32
    b	.LBB3_40
.LBB3_34:                               // %next.141
    mov	x26, x1
    mov	x0, x8
    mov	x1, x21
    bl	asmx_x86_register
    cbz	x0, .LBB3_39
// %bb.35:                              // %next.148
    mov	x20, x0
    cmp	w24, #122
    b.ne	.LBB3_37
// %bb.36:                              // %next.148
    adrp	x9, :got:x86_zero
    add	x8, x25, #20
    cmp	w21, #52
    ldr	x9, [x9, :got_lo12:x86_zero]
    csel	x8, x8, x25, eq
    mov	w10, #109                       // =0x6d
    cmp	x20, x23
    csel	w24, w10, w24, eq
    csel	x20, x9, x20, eq
    csel	x22, x8, x22, eq
.LBB3_37:
    mov	x1, x26
    mov	x0, x19
.LBB3_38:                               // %bb.render
    add	x8, x22, #8
    adrp	x9, .LCPI3_0
    adrp	x10, .LCPI3_1
    ldr	q0, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_2
    fmov	s5, w8
    ldr	q1, [x10, :lo12:.LCPI3_1]
    dup	v2.2d, x8
    ldr	q3, [x9, :lo12:.LCPI3_2]
    lsr	w9, w8, #8
    dup	v4.2d, x23
    adrp	x10, .LCPI3_3
    dup	v7.2d, x20
    ldr	q6, [x10, :lo12:.LCPI3_3]
    adrp	x10, :got:move_text
    mov	v5.s[1], w9
    ushl	v16.2d, v2.2d, v0.2d
    ushl	v17.2d, v2.2d, v1.2d
    ushl	v2.2d, v2.2d, v3.2d
    ushl	v18.2d, v4.2d, v0.2d
    ushl	v19.2d, v4.2d, v6.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v4.2d, v4.2d, v1.2d
    ushl	v0.2d, v7.2d, v0.2d
    ushl	v6.2d, v7.2d, v6.2d
    ushl	v3.2d, v7.2d, v3.2d
    ushl	v1.2d, v7.2d, v1.2d
    uzp1	v2.4s, v17.4s, v2.4s
    xtn2	v5.4s, v16.2d
    uzp1	v7.4s, v19.4s, v18.4s
    uzp1	v4.4s, v4.4s, v20.4s
    adrp	x9, :got:binary_text
    and	w8, w24, #0xff
    uzp1	v1.4s, v1.4s, v3.4s
    uzp1	v0.4s, v6.4s, v0.4s
    ldr	x9, [x9, :got_lo12:binary_text]
    ldr	x10, [x10, :got_lo12:move_text]
    cmp	w8, #109
    mov	x2, x1
    uzp1	v2.8h, v5.8h, v2.8h
    mov	w19, #1                         // =0x1
    uzp1	v3.8h, v7.8h, v4.8h
    csel	x8, x10, x9, eq
    uzp1	v0.8h, v0.8h, v1.8h
    xtn	v1.8b, v2.8h
    xtn	v2.8b, v3.8h
    xtn	v0.8b, v0.8h
    stp	d1, d2, [x1]
    str	d0, [x1, #16]
    b	.LBB3_24
.LBB3_39:
    mov	x19, xzr
.LBB3_40:                               // %common.ret
    mov	x0, x19
    ldp	x20, x19, [sp, #64]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #48]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #32]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #80                  // 8-byte Folded Reload
    ret
.LBB3_41:
    mov	w24, #115                       // =0x73
    b	.LBB3_38
.Lfunc_end3:
    .size	asmx_lower_x86, .Lfunc_end3-asmx_lower_x86
    .cfi_endproc
                                        // -- End function
    .type	x86_registers,@object           // @x86_registers
    .section	.rodata,"a",@progbits
    .globl	x86_registers
x86_registers:
    .asciz	"rax\000\000eax\000\000ax\000\000\000al\000\000\000rcx\000\000ecx\000\000cx\000\000\000cl\000\000\000rdx\000\000edx\000\000dx\000\000\000dl\000\000\000rdi\000\000edi\000\000di\000\000\000dil\000\000rsi\000\000esi\000\000si\000\000\000sil\000\000r8\000\000\000r8d\000\000r8w\000\000r8b\000\000r9\000\000\000r9d\000\000r9w\000\000r9b\000\000r10\000\000r10d\000r10w\000r10b\000r11\000\000r11d\000r11w\000r11b\000rbx\000\000ebx\000\000bx\000\000\000bl\000\000\000rbp\000\000ebp\000\000bp\000\000\000bpl\000\000r12\000\000r12d\000r12w\000r12b\000r13\000\000r13d\000r13w\000r13b\000r14\000\000r14d\000r14w\000r14b\000r15\000\000r15d\000r15w\000r15b\000"
    .size	x86_registers, 301

    .type	x86_opcodes,@object             // @x86_opcodes
    .globl	x86_opcodes
x86_opcodes:
    .asciz	"movq\000\000\000\000mov\000\000\000\000\0008m\000\000movl\000\000\000\000mov32\000\000\0004m\000\000movabsq\000mov\000\000\000\000\0008m\000\000addq\000\000\000\000add\000\000\000\000\0008b\000\000addl\000\000\000\000add32\000\000\0004b\000\000subq\000\000\000\000sub\000\000\000\000\0008b\000\000subl\000\000\000\000sub32\000\000\0004b\000\000imulq\000\000\000mul\000\000\000\000\0008b\000\000imull\000\000\000mul32\000\000\0004b\000\000xorq\000\000\000\000xor\000\000\000\000\0008z\000\000xorl\000\000\000\000xor32\000\000\0004z\000\000andq\000\000\000\000and\000\000\000\000\0008b\000\000andl\000\000\000\000and32\000\000\0004b\000\000orq\000\000\000\000\000or\000\000\000\000\000\0008b\000\000orl\000\000\000\000\000or32\000\000\000\0004b\000\000salq\000\000\000\000shl\000\000\000\000\0008s\000\000sall\000\000\000\000shl32\000\000\0004s\000\000shlq\000\000\000\000shl\000\000\000\000\0008s\000\000shll\000\000\000\000shl32\000\000\0004s\000\000shrq\000\000\000\000lshr\000\000\000\0008s\000\000shrl\000\000\000\000lshr32\000\0004s\000\000sarq\000\000\000\000ashr\000\000\000\0008s\000\000sarl\000\000\000\000ashr32\000\0004s\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_opcodes, 480

    .type	x86_cl,@object                  // @x86_cl
    .globl	x86_cl
x86_cl:
    .asciz	"cl"
    .size	x86_cl, 3

    .type	x86_rcx,@object                 // @x86_rcx
    .globl	x86_rcx
x86_rcx:
    .asciz	"rcx"
    .size	x86_rcx, 4

    .type	x86_zero,@object                // @x86_zero
    .globl	x86_zero
x86_zero:
    .asciz	"0"
    .size	x86_zero, 2

    .type	x86_ret,@object                 // @x86_ret
    .globl	x86_ret
x86_ret:
    .asciz	"ret"
    .size	x86_ret, 4

    .type	x86_retq,@object                // @x86_retq
    .globl	x86_retq
x86_retq:
    .asciz	"retq"
    .size	x86_retq, 5

    .type	return_text,@object             // @return_text
    .globl	return_text
return_text:
    .asciz	"    ret rax\n"
    .size	return_text, 13

    .type	move_text,@object               // @move_text
    .globl	move_text
move_text:
    .asciz	"    #a #b, #c\n"
    .size	move_text, 15

    .type	binary_text,@object             // @binary_text
    .globl	binary_text
binary_text:
    .asciz	"    #a #b, #b, #c\n"
    .size	binary_text, 19

    .section	".note.GNU-stack","",@progbits
