    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_i386_argument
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
    .globl	asmx_i386_argument
    .p2align	2
    .type	asmx_i386_argument,@function
asmx_i386_argument:                     // @asmx_i386_argument
    .cfi_startproc
// %bb.0:                               // %entry
    cmp	x3, #7
    b.ne	.LBB0_14
// %bb.1:                               // %next.8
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
    mov	x19, x1
    adrp	x1, :got:i386_move_name
    mov	x21, x0
    ldr	x0, [x2]
    ldr	x1, [x1, :got_lo12:i386_move_name]
    mov	x20, x2
    mov	x23, x4
    bl	asmx_streq
    cbz	x0, .LBB0_15
// %bb.2:                               // %next.18
    adrp	x1, :got:i386_stack_name
    ldr	x0, [x20, #24]
    ldr	x1, [x1, :got_lo12:i386_stack_name]
    bl	asmx_streq
    cbz	x0, .LBB0_15
// %bb.3:                               // %next.28
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB0_15
// %bb.4:                               // %next.36
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB0_15
// %bb.5:                               // %next.44
    ldr	x8, [x20, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_15
// %bb.6:                               // %next.52
    ldr	x0, [x20, #8]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_15
// %bb.7:                               // %next.61
    ldr	x8, [x19]
    tst	x8, #0x3
    b.ne	.LBB0_15
// %bb.8:                               // %next.67
    lsr	x8, x8, #2
    sub	x22, x8, #1
    cmp	x22, x23
    b.hs	.LBB0_15
// %bb.9:                               // %next.76
    ldr	x0, [x20, #48]
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbz	x0, .LBB0_15
// %bb.10:                              // %next.84
    ldrb	w8, [x0, #2]
    cmp	w8, #120
    b.ne	.LBB0_15
// %bb.11:                              // %next.90
    ldrb	w8, [x0, #1]
    sub	w10, w8, #97
    mov	x8, xzr
    cmp	w10, #3
    b.hi	.LBB0_16
// %bb.12:                              // %next.90
    cmp	w10, #1
    b.eq	.LBB0_16
// %bb.13:                              // %next.106
    mov	x9, x0
    adrp	x8, .LCPI0_0
    adrp	x10, .LCPI0_1
    dup	v0.2d, x9
    ldr	q1, [x8, :lo12:.LCPI0_0]
    adrp	x8, .LCPI0_2
    dup	v3.2d, x22
    adrp	x9, .LCPI0_3
    ldr	q2, [x10, :lo12:.LCPI0_1]
    ldr	q4, [x8, :lo12:.LCPI0_2]
    ldr	q5, [x9, :lo12:.LCPI0_3]
    adrp	x1, :got:i386_stack_load
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    mov	x0, x21
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x2, x19
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
    ldr	x1, [x1, :got_lo12:i386_stack_load]
    bl	asmx_render
    mov	w8, #1                          // =0x1
    b	.LBB0_16
.LBB0_14:
    mov	x0, xzr
    ret
.LBB0_15:
    mov	x8, xzr
.LBB0_16:
    ldp	x20, x19, [sp, #32]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x23, [sp], #48             // 16-byte Folded Reload
    mov	x0, x8
    ret
.Lfunc_end0:
    .size	asmx_i386_argument, .Lfunc_end0-asmx_i386_argument
    .cfi_endproc
                                        // -- End function
    .globl	asmx_lower_i386                 // -- Begin function asmx_lower_i386
    .p2align	2
    .type	asmx_lower_i386,@function
asmx_lower_i386:                        // @asmx_lower_i386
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
    mov	x19, x5
    mov	x20, x3
    mov	x21, x2
    mov	x22, x1
    mov	x23, x0
    bl	asmx_i386_argument
    cbz	x0, .LBB1_3
// %bb.1:
    mov	w0, #1                          // =0x1
.LBB1_2:                                // %common.ret
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    ret
.LBB1_3:                                // %bb.check.preheader
    cmp	x20, #2
    b.lo	.LBB1_11
// %bb.4:                               // %next.147.preheader
    adrp	x24, :got:i386_eax
    adrp	x25, :got:i386_ecx
    adrp	x26, :got:i386_edx
    ldr	x24, [x24, :got_lo12:i386_eax]
    ldr	x25, [x25, :got_lo12:i386_ecx]
    ldr	x26, [x26, :got_lo12:i386_edx]
    add	x29, x21, #8
    sub	x27, x20, #1
    b	.LBB1_6
.LBB1_5:                                // %bb.next
                                        //   in Loop: Header=BB1_6 Depth=1
    subs	x27, x27, #1
    add	x29, x29, #8
    b.eq	.LBB1_11
.LBB1_6:                                // %next.147
                                        // =>This Inner Loop Header: Depth=1
    ldr	x28, [x29]
    ldrb	w8, [x28]
    cmp	w8, #37
    b.ne	.LBB1_5
// %bb.7:                               // %next.158
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x0, x24
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB1_5
// %bb.8:                               // %next.166
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x0, x25
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB1_5
// %bb.9:                               // %next.174
                                        //   in Loop: Header=BB1_6 Depth=1
    mov	x0, x26
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB1_5
// %bb.10:                              // %next.182
                                        //   in Loop: Header=BB1_6 Depth=1
    adrp	x0, :got:i386_cl
    mov	x1, x28
    ldr	x0, [x0, :got_lo12:i386_cl]
    bl	asmx_streq
    cbnz	x0, .LBB1_5
    b	.LBB1_2
.LBB1_11:                               // %bb.lower
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    ldp	x20, x19, [sp, #80]             // 16-byte Folded Reload
    ldp	x22, x21, [sp, #64]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #48]             // 16-byte Folded Reload
    ldp	x26, x25, [sp, #32]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #16]             // 16-byte Folded Reload
    ldp	x29, x30, [sp], #96             // 16-byte Folded Reload
    b	asmx_lower_x86_full
.Lfunc_end1:
    .size	asmx_lower_i386, .Lfunc_end1-asmx_lower_i386
    .cfi_endproc
                                        // -- End function
    .type	i386_move_name,@object          // @i386_move_name
    .section	.rodata,"a",@progbits
    .globl	i386_move_name
i386_move_name:
    .asciz	"movl"
    .size	i386_move_name, 5

    .type	i386_stack_name,@object         // @i386_stack_name
    .globl	i386_stack_name
i386_stack_name:
    .asciz	"%esp"
    .size	i386_stack_name, 5

    .type	i386_stack_load,@object         // @i386_stack_load
    .globl	i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"
    .size	i386_stack_load, 20

    .type	i386_eax,@object                // @i386_eax
    .globl	i386_eax
i386_eax:
    .asciz	"%eax"
    .size	i386_eax, 5

    .type	i386_ecx,@object                // @i386_ecx
    .globl	i386_ecx
i386_ecx:
    .asciz	"%ecx"
    .size	i386_ecx, 5

    .type	i386_edx,@object                // @i386_edx
    .globl	i386_edx
i386_edx:
    .asciz	"%edx"
    .size	i386_edx, 5

    .type	i386_cl,@object                 // @i386_cl
    .globl	i386_cl
i386_cl:
    .asciz	"%cl"
    .size	i386_cl, 4

    .section	".note.GNU-stack","",@progbits
