    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_i386_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_i386_argument:                     // @asmx_i386_argument
.seh_proc asmx_i386_argument
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x3, #7
    b.ne	.LBB0_14
// %bb.1:                               // %next.8
    mov	x21, x0
    ldr	x0, [x2]
    mov	x19, x1
    adrp	x1, i386_move_name
    add	x1, x1, :lo12:i386_move_name
    mov	x20, x2
    mov	x23, x4
    bl	asmx_streq
    cbz	x0, .LBB0_14
// %bb.2:                               // %next.18
    ldr	x0, [x20, #24]
    adrp	x1, i386_stack_name
    add	x1, x1, :lo12:i386_stack_name
    bl	asmx_streq
    cbz	x0, .LBB0_14
// %bb.3:                               // %next.28
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB0_14
// %bb.4:                               // %next.36
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB0_14
// %bb.5:                               // %next.44
    ldr	x8, [x20, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_14
// %bb.6:                               // %next.52
    ldr	x0, [x20, #8]
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB0_14
// %bb.7:                               // %next.61
    ldr	x8, [x19]
    tst	x8, #0x3
    b.ne	.LBB0_14
// %bb.8:                               // %next.67
    lsr	x8, x8, #2
    sub	x22, x8, #1
    cmp	x22, x23
    b.hs	.LBB0_14
// %bb.9:                               // %next.76
    ldr	x0, [x20, #48]
    mov	w1, #52                         // =0x34
    bl	asmx_x86_register
    cbz	x0, .LBB0_14
// %bb.10:                              // %next.84
    ldrb	w8, [x0, #2]
    cmp	w8, #120
    b.ne	.LBB0_14
// %bb.11:                              // %next.90
    ldrb	w8, [x0, #1]
    sub	w10, w8, #97
    mov	x8, xzr
    cmp	w10, #3
    b.hi	.LBB0_15
// %bb.12:                              // %next.90
    cmp	w10, #1
    b.eq	.LBB0_15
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
    mov	x0, x21
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    adrp	x1, i386_stack_load
    add	x1, x1, :lo12:i386_stack_load
    ushl	v16.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x2, x19
    uzp1	v0.4s, v0.4s, v16.4s
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
    bl	asmx_render
    mov	w8, #1                          // =0x1
    b	.LBB0_15
.LBB0_14:
    mov	x8, xzr
.LBB0_15:                               // %common.ret
    mov	x0, x8
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_i386;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_i386                 // -- Begin function asmx_lower_i386
    .p2align	2
asmx_lower_i386:                        // @asmx_lower_i386
.seh_proc asmx_lower_i386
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
.LBB1_3:                                // %bb.check.preheader
    cmp	x20, #2
    b.lo	.LBB1_11
// %bb.4:                               // %next.147.preheader
    adrp	x24, i386_eax
    add	x24, x24, :lo12:i386_eax
    adrp	x25, i386_ecx
    add	x25, x25, :lo12:i386_ecx
    add	x27, x21, #8
    sub	x26, x20, #1
    b	.LBB1_6
.LBB1_5:                                // %bb.next
                                        //   in Loop: Header=BB1_6 Depth=1
    subs	x26, x26, #1
    add	x27, x27, #8
    b.eq	.LBB1_11
.LBB1_6:                                // %next.147
                                        // =>This Inner Loop Header: Depth=1
    ldr	x28, [x27]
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
    adrp	x0, i386_edx
    add	x0, x0, :lo12:i386_edx
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB1_5
// %bb.10:                              // %next.182
                                        //   in Loop: Header=BB1_6 Depth=1
    adrp	x0, i386_cl
    add	x0, x0, :lo12:i386_cl
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB1_5
    b	.LBB1_2
.LBB1_11:                               // %bb.lower
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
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
    b	asmx_lower_x86_full
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	i386_move_name                  // @i386_move_name
i386_move_name:
    .asciz	"movl"

    .globl	i386_stack_name                 // @i386_stack_name
i386_stack_name:
    .asciz	"%esp"

    .globl	i386_stack_load                 // @i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"

    .globl	i386_eax                        // @i386_eax
i386_eax:
    .asciz	"%eax"

    .globl	i386_ecx                        // @i386_ecx
i386_ecx:
    .asciz	"%ecx"

    .globl	i386_edx                        // @i386_edx
i386_edx:
    .asciz	"%edx"

    .globl	i386_cl                         // @i386_cl
i386_cl:
    .asciz	"%cl"

