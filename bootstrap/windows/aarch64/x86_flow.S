    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_x86_find;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_x86_find                   // -- Begin function asmx_x86_find
    .p2align	2
asmx_x86_find:                          // @asmx_x86_find
.seh_proc asmx_x86_find
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    ldrb	w8, [x1]
    cbz	w8, .LBB0_4
// %bb.1:                               // %next.6.preheader
    mov	x20, x2
    mov	x19, x1
    mov	x21, x0
.LBB0_2:                                // %next.6
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x19
    bl	asmx_streq
    cbnz	x0, .LBB0_5
// %bb.3:                               // %next.13
                                        //   in Loop: Header=BB0_2 Depth=1
    add	x19, x19, x20
    ldrb	w8, [x19]
    cbnz	w8, .LBB0_2
.LBB0_4:
    mov	x19, xzr
.LBB0_5:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_operand                // -- Begin function asmx_x86_operand
    .p2align	2
asmx_x86_operand:                       // @asmx_x86_operand
.seh_proc asmx_x86_operand
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	.LBB1_2
// %bb.1:                               // %bb.constant
    mov	x19, x0
    add	x0, x0, #1
    mov	x1, x2
    bl	asmx_literal
    cmp	x0, #0
    csinc	x0, xzr, x19, eq
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
.LBB1_2:                                // %next.28
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    b	asmx_x86_register
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_control;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_control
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
    .globl	asmx_x86_control
    .p2align	2
asmx_x86_control:                       // @asmx_x86_control
.seh_proc asmx_x86_control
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
    ldr	x23, [x2]
    mov	x21, x4
    mov	x25, x3
    mov	x24, x2
    mov	x19, x1
    mov	x20, x0
    adrp	x22, x86_compare_codes
    add	x22, x22, :lo12:x86_compare_codes
.LBB2_1:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x23
    mov	x1, x22
    bl	asmx_streq
    cbnz	x0, .LBB2_3
// %bb.2:                               // %next.13.i
                                        //   in Loop: Header=BB2_1 Depth=1
    ldrb	w8, [x22, #20]!
    cbnz	w8, .LBB2_1
    b	.LBB2_9
.LBB2_3:                                // %asmx_x86_find.exit
    cbz	x22, .LBB2_9
// %bb.4:                               // %next.63
    cmp	x25, #4
    b.ne	.LBB2_21
// %bb.5:                               // %next.67
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_21
// %bb.6:                               // %next.77
    ldrb	w26, [x22, #16]
    ldr	x0, [x24, #24]
    and	x1, x26, #0xff
    and	x25, x26, #0xff
    bl	asmx_x86_register
    cbz	x0, .LBB2_22
// %bb.7:                               // %next.86
    mov	x23, x0
    ldr	x0, [x24, #8]
    ldrb	w8, [x0]
    cmp	w8, #36
    b.ne	.LBB2_18
// %bb.8:                               // %bb.constant.i
    add	x24, x0, #1
    mov	x1, x19
    mov	x0, x24
    bl	asmx_literal
    cbnz	x0, .LBB2_19
    b	.LBB2_22
.LBB2_9:                                // %bb.branch
    cmp	x25, #2
    b.ne	.LBB2_15
// %bb.10:                              // %next.126
    ldr	x0, [x24, #8]
    bl	asmx_native_label
    cbz	x0, .LBB2_22
// %bb.11:                              // %next.133
    mov	x22, x0
    adrp	x1, x86_jmp
    add	x1, x1, :lo12:x86_jmp
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB2_13
// %bb.12:                              // %next.141
    adrp	x1, x86_jmpq
    add	x1, x1, :lo12:x86_jmpq
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB2_16
.LBB2_13:                               // %bb.unconditional
    adrp	x8, .LCPI2_0
    dup	v0.2d, x22
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, x86_branch_jump
    add	x1, x1, :lo12:x86_branch_jump
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    strb	wzr, [x21]
.LBB2_14:                               // %bb.emit
    mov	x0, x20
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB2_22
.LBB2_15:                               // %bb.conditional_move
    mov	x0, x20
    mov	x1, x19
    mov	x2, x24
    mov	x3, x25
    mov	x4, x21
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
    b	x86_lift_cmov
.LBB2_16:                               // %next.149
    mov	x0, x20
    mov	x1, x19
    mov	x2, x23
    mov	x3, x21
    bl	x86_read_condition
    cbz	x0, .LBB2_22
// %bb.17:                              // %next.160
    adrp	x8, .LCPI2_0
    dup	v0.2d, x22
    adrp	x9, .LCPI2_1
    adrp	x10, .LCPI2_2
    ldr	q1, [x8, :lo12:.LCPI2_0]
    adrp	x8, .LCPI2_3
    ldr	q2, [x9, :lo12:.LCPI2_1]
    ldr	q3, [x10, :lo12:.LCPI2_2]
    ldr	q4, [x8, :lo12:.LCPI2_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x20, x0
    adrp	x1, x86_branch
    add	x1, x1, :lo12:x86_branch
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    b	.LBB2_14
.LBB2_18:                               // %next.28.i
    and	x1, x26, #0xff
    bl	asmx_x86_register
    mov	x24, x0
.LBB2_19:                               // %asmx_x86_operand.exit
    cbz	x24, .LBB2_21
// %bb.20:                              // %next.97
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    dup	v0.2d, x23
    ldr	q1, [x8, :lo12:.LCPI2_0]
    ldr	q2, [x9, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    dup	v3.2d, x24
    adrp	x9, .LCPI2_3
    ldr	q4, [x8, :lo12:.LCPI2_2]
    ldr	q5, [x9, :lo12:.LCPI2_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    adrp	x8, x86_compare_wide
    add	x8, x8, :lo12:x86_compare_wide
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    adrp	x9, x86_compare_word
    add	x9, x9, :lo12:x86_compare_word
    adrp	x11, x86_test_wide
    add	x11, x11, :lo12:x86_test_wide
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    fmov	s2, w26
    cmp	w25, #52
    adrp	x12, x86_test_word
    add	x12, x12, :lo12:x86_test_word
    csel	x8, x9, x8, eq
    csel	x9, x12, x11, eq
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19]
    ldrb	w10, [x22, #8]
    str	b2, [x21]
    cmp	w10, #116
    csel	x1, x9, x8, eq
    b	.LBB2_14
.LBB2_21:
    mov	x0, xzr
.LBB2_22:                               // %common.ret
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
    .def	x86_read_condition;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_read_condition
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
    .globl	x86_read_condition
    .p2align	2
x86_read_condition:                     // @x86_read_condition
.seh_proc x86_read_condition
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldrb	w19, [x3]
    cbz	w19, .LBB3_9
// %bb.1:                               // %entry
    mov	x21, x2
    cmp	w19, #1
    b.ne	.LBB3_3
// %bb.2:                               // %bb.float
    mov	x2, x21
    bl	asmx_x86_float_condition
    mov	x19, x0
    b	.LBB3_9
.LBB3_3:                                // %next.6.i.preheader
    mov	x22, x0
    mov	x23, x1
    adrp	x20, x86_branch_codes
    add	x20, x20, :lo12:x86_branch_codes
.LBB3_4:                                // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB3_6
// %bb.5:                               // %next.13.i
                                        //   in Loop: Header=BB3_4 Depth=1
    ldrb	w8, [x20, #20]!
    cbnz	w8, .LBB3_4
    b	.LBB3_8
.LBB3_6:                                // %asmx_x86_find.exit
    cbz	x20, .LBB3_8
// %bb.7:                               // %next.214
    mov	x8, x20
    ldrb	w9, [x8, #8]!
    cmp	w9, #106
    b.ne	.LBB3_10
.LBB3_8:
    mov	x19, xzr
.LBB3_9:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB3_10:                               // %next.222
    dup	v0.2d, x8
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x9, x86_condition_sign
    add	x9, x9, :lo12:x86_condition_sign
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x23
    mov	x0, x22
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x23]
    ldrb	w8, [x20, #16]
    cmp	w8, #115
    mov	w8, #52                         // =0x34
    ccmp	w19, w8, #0, eq
    adrp	x8, x86_condition
    add	x8, x8, :lo12:x86_condition
    csel	x1, x8, x9, ne
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	asmx_render
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_condition_name;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_condition_name              // -- Begin function x86_condition_name
    .p2align	2
x86_condition_name:                     // @x86_condition_name
// %bb.0:                               // %entry
    mov	w8, #106                        // =0x6a
    strb	w8, [x1]
    ldrb	w8, [x0]
    cbz	w8, .LBB4_5
// %bb.1:                               // %next.266.preheader
    fmov	s0, w8
    stur	b0, [x1, #1]
    ldrb	w8, [x0, #1]
    cbz	w8, .LBB4_6
// %bb.2:                               // %next.266.1
    fmov	s0, w8
    stur	b0, [x1, #2]
    ldrb	w8, [x0, #2]
    cbz	w8, .LBB4_7
// %bb.3:                               // %next.266.2
    fmov	s0, w8
    stur	b0, [x1, #3]
    ldrb	w8, [x0, #3]
    cbz	w8, .LBB4_8
// %bb.4:                               // %next.266.3
    fmov	s0, w8
    stur	b0, [x1, #4]
    ldrb	w8, [x0, #4]
    cbz	w8, .LBB4_9
.LBB4_5:
    mov	x0, xzr
    ret
.LBB4_6:
    mov	w0, #2                          // =0x2
    strb	wzr, [x0, x1]
    ret
.LBB4_7:
    mov	w0, #3                          // =0x3
    strb	wzr, [x0, x1]
    ret
.LBB4_8:
    mov	w0, #4                          // =0x4
    strb	wzr, [x0, x1]
    ret
.LBB4_9:
    mov	w0, #5                          // =0x5
    strb	wzr, [x0, x1]
    ret
                                        // -- End function
    .def	x86_lift_cmov;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_lift_cmov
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
    .globl	x86_lift_cmov
    .p2align	2
x86_lift_cmov:                          // @x86_lift_cmov
.seh_proc x86_lift_cmov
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
    cmp	x3, #4
    b.ne	.LBB5_40
// %bb.1:                               // %next.297
    ldr	x8, [x2]
    movi	d0, #0x000000ffffffff
    mov	w10, #28003                     // =0x6d63
    movk	w10, #30319, lsl #16
    ldr	s1, [x8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cmp	x9, x10
    b.ne	.LBB5_40
// %bb.2:                               // %next.305
    mov	w9, #106                        // =0x6a
    mov	x20, x1
    strb	w9, [x20, #80]!
    ldrb	w9, [x8, #4]
    cbz	w9, .LBB5_40
// %bb.3:                               // %next.266.preheader.i
    fmov	s0, w9
    mov	x19, x1
    stur	b0, [x1, #81]
    ldrb	w9, [x8, #5]
    cbz	w9, .LBB5_8
// %bb.4:                               // %next.266.1.i
    fmov	s0, w9
    stur	b0, [x1, #82]
    ldrb	w9, [x8, #6]
    cbz	w9, .LBB5_9
// %bb.5:                               // %next.266.2.i
    fmov	s0, w9
    stur	b0, [x1, #83]
    ldrb	w9, [x8, #7]
    cbz	w9, .LBB5_10
// %bb.6:                               // %next.266.3.i
    fmov	s0, w9
    stur	b0, [x1, #84]
    ldrb	w8, [x8, #8]
    cbnz	w8, .LBB5_40
// %bb.7:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #5                         // =0x5
    b	.LBB5_11
.LBB5_8:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #2                         // =0x2
    b	.LBB5_11
.LBB5_9:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #3                         // =0x3
    b	.LBB5_11
.LBB5_10:
    mov	x22, x0
    mov	x24, x2
    mov	w23, #4                         // =0x4
.LBB5_11:                               // %next.316
    strb	wzr, [x23, x20]
    mov	x25, x4
    ldrb	w26, [x4]
    cbz	w26, .LBB5_21
// %bb.12:                              // %next.316
    cmp	w26, #1
    b.ne	.LBB5_15
// %bb.13:                              // %bb.float.i
    mov	x0, x22
    mov	x1, x19
    mov	x2, x20
    bl	asmx_x86_float_condition
    cbz	x0, .LBB5_21
.LBB5_14:
    mov	x21, xzr
    b	.LBB5_26
.LBB5_15:                               // %next.6.i.i.preheader
    adrp	x21, x86_branch_codes
    add	x21, x21, :lo12:x86_branch_codes
.LBB5_16:                               // %next.6.i.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB5_18
// %bb.17:                              // %next.13.i.i
                                        //   in Loop: Header=BB5_16 Depth=1
    ldrb	w8, [x21, #20]!
    cbnz	w8, .LBB5_16
    b	.LBB5_21
.LBB5_18:                               // %asmx_x86_find.exit.i
    cbz	x21, .LBB5_21
// %bb.19:                              // %next.214.i
    mov	x8, x21
    ldrb	w9, [x8, #8]!
    cmp	w9, #106
    b.eq	.LBB5_21
// %bb.20:                              // %next.222.i
    dup	v0.2d, x8
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x9, x86_condition
    add	x9, x9, :lo12:x86_condition
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x19
    mov	x0, x22
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    ldrb	w8, [x21, #16]
    cmp	w8, #115
    mov	w8, #52                         // =0x34
    ccmp	w26, w8, #0, eq
    adrp	x8, x86_condition_sign
    add	x8, x8, :lo12:x86_condition_sign
    csel	x1, x9, x8, ne
    bl	asmx_render
    cbnz	x0, .LBB5_14
.LBB5_21:                               // %next.327
    add	x9, x19, #79
    mov	x1, x19
    ldrb	w8, [x9, x23]
    cmp	w8, #113
    b.eq	.LBB5_23
// %bb.22:                              // %next.327
    cmp	w8, #108
    b.ne	.LBB5_40
.LBB5_23:                               // %next.341
    strb	wzr, [x23, x9]
    cmp	w8, #108
    mov	w8, #56                         // =0x38
    ldrb	w25, [x25]
    mov	w9, #52                         // =0x34
    csel	x21, x9, x8, eq
    cbz	w25, .LBB5_34
// %bb.24:                              // %next.341
    cmp	w25, #1
    b.ne	.LBB5_35
// %bb.25:                              // %bb.float.i48
    mov	x0, x22
    mov	x2, x20
    bl	asmx_x86_float_condition
    cbz	x0, .LBB5_41
.LBB5_26:                               // %bb.operands
    ldr	x8, [x24, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB5_40
// %bb.27:                              // %next.365
    mov	x20, x0
    ldr	x0, [x24, #24]
    mov	x23, x24
    cbnz	x21, .LBB5_29
// %bb.28:                              // %next.369
    mov	w1, #52                         // =0x34
    mov	x21, x0
    mov	w22, #52                        // =0x34
    bl	asmx_x86_register
    mov	x8, x0
    mov	w9, #56                         // =0x38
    mov	x0, x21
    cmp	x8, #0
    csel	x21, x9, x22, eq
.LBB5_29:                               // %bb.explicit
    mov	x1, x21
    bl	asmx_x86_register
    cbz	x0, .LBB5_41
// %bb.30:                              // %next.382
    mov	x22, x0
    ldr	x0, [x23, #8]
    mov	x1, x21
    bl	asmx_x86_register
    cbz	x0, .LBB5_41
// %bb.31:                              // %next.391
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI5_0]
    ldr	q2, [x9, :lo12:.LCPI5_1]
    adrp	x8, .LCPI5_2
    dup	v3.2d, x0
    adrp	x9, .LCPI5_3
    ldr	q4, [x8, :lo12:.LCPI5_2]
    ldr	q5, [x9, :lo12:.LCPI5_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	x2, x19
    adrp	x1, x86_cmov
    add	x1, x1, :lo12:x86_cmov
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x0, x20
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x19, #8]
    bl	asmx_render
    cmp	x21, #52
    b.ne	.LBB5_33
// %bb.32:                              // %next.410
    adrp	x1, x86_load_trunc
    add	x1, x1, :lo12:x86_load_trunc
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB5_33:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB5_41
.LBB5_34:
    mov	x0, x25
    b	.LBB5_41
.LBB5_35:                               // %next.6.i.i52.preheader
    adrp	x23, x86_branch_codes
    add	x23, x23, :lo12:x86_branch_codes
.LBB5_36:                               // %next.6.i.i52
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x23
    bl	asmx_streq
    cbnz	x0, .LBB5_38
// %bb.37:                              // %next.13.i.i96
                                        //   in Loop: Header=BB5_36 Depth=1
    ldrb	w8, [x23, #20]!
    cbnz	w8, .LBB5_36
    b	.LBB5_41
.LBB5_38:                               // %asmx_x86_find.exit.i56
    cbz	x23, .LBB5_40
// %bb.39:                              // %next.214.i58
    mov	x8, x23
    ldrb	w9, [x8, #8]!
    cmp	w9, #106
    b.ne	.LBB5_42
.LBB5_40:
    mov	x0, xzr
.LBB5_41:                               // %common.ret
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
.LBB5_42:                               // %next.222.i63
    dup	v0.2d, x8
    adrp	x8, .LCPI5_0
    adrp	x9, .LCPI5_1
    adrp	x10, .LCPI5_2
    ldr	q1, [x8, :lo12:.LCPI5_0]
    adrp	x8, .LCPI5_3
    ldr	q2, [x9, :lo12:.LCPI5_1]
    ldr	q3, [x10, :lo12:.LCPI5_2]
    ldr	q4, [x8, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x9, x86_condition
    add	x9, x9, :lo12:x86_condition
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x19
    mov	x0, x22
    mov	x3, xzr
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    ldrb	w8, [x23, #16]
    cmp	w8, #115
    mov	w8, #52                         // =0x34
    ccmp	w25, w8, #0, eq
    adrp	x8, x86_condition_sign
    add	x8, x8, :lo12:x86_condition_sign
    csel	x1, x9, x8, ne
    bl	asmx_render
    cbnz	x0, .LBB5_26
    b	.LBB5_41
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_lower_x86_setcc;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_setcc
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
    .globl	asmx_lower_x86_setcc
    .p2align	2
asmx_lower_x86_setcc:                   // @asmx_lower_x86_setcc
.seh_proc asmx_lower_x86_setcc
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    ldr	x21, [x5, #168]
    ldr	x20, [x2]
    mov	x19, x2
    cbz	x21, .LBB6_4
// %bb.1:                               // %bb.extend
    cmp	x3, #4
    b.ne	.LBB6_19
// %bb.2:                               // %next.487
    mov	x23, x0
    mov	x22, x1
    adrp	x1, x86_movzbl
    add	x1, x1, :lo12:x86_movzbl
    mov	x0, x20
    mov	x24, x5
    bl	asmx_streq
    cbz	x0, .LBB6_13
// %bb.3:
    mov	w20, #52                        // =0x34
    b	.LBB6_15
.LBB6_4:                                // %next.433
    cmp	x3, #2
    b.ne	.LBB6_12
// %bb.5:                               // %next.437
    movi	d0, #0x0000000000ffff
    ldr	h1, [x20]
    mov	w9, #25971                      // =0x6573
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB6_12
// %bb.6:                               // %next.443
    ldrb	w8, [x20, #2]
    cmp	w8, #116
    b.ne	.LBB6_12
// %bb.7:                               // %next.449
    mov	w8, #106                        // =0x6a
    mov	x21, x1
    strb	w8, [x21, #80]!
    ldrb	w8, [x20, #3]
    cbz	w8, .LBB6_12
// %bb.8:                               // %next.266.preheader.i
    fmov	s0, w8
    stur	b0, [x1, #81]
    ldrb	w8, [x20, #4]
    cbz	w8, .LBB6_21
// %bb.9:                               // %next.266.1.i
    fmov	s0, w8
    stur	b0, [x1, #82]
    ldrb	w8, [x20, #5]
    cbz	w8, .LBB6_22
// %bb.10:                              // %next.266.2.i
    fmov	s0, w8
    stur	b0, [x1, #83]
    ldrb	w8, [x20, #6]
    cbz	w8, .LBB6_23
// %bb.11:                              // %next.266.3.i
    fmov	s0, w8
    stur	b0, [x1, #84]
    ldrb	w8, [x20, #7]
    cbz	w8, .LBB6_24
.LBB6_12:
    mov	x0, xzr
    b	.LBB6_20
.LBB6_13:                               // %next.495
    adrp	x1, x86_movzbq
    add	x1, x1, :lo12:x86_movzbq
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB6_19
// %bb.14:
    mov	w20, #56                        // =0x38
.LBB6_15:                               // %bb.decode
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB6_19
// %bb.16:                              // %next.513
    ldr	x0, [x19, #8]
    mov	w1, #49                         // =0x31
    bl	asmx_x86_register
    cmp	x0, x21
    b.ne	.LBB6_19
// %bb.17:                              // %next.524
    ldr	x0, [x19, #24]
    mov	x1, x20
    bl	asmx_x86_register
    cmp	x0, x21
    b.ne	.LBB6_19
// %bb.18:                              // %next.536
    adrp	x1, x86_set_value
    add	x1, x1, :lo12:x86_set_value
    mov	x0, x23
    mov	x2, x22
    mov	x3, x21
    bl	asmx_render
    movi	v0.2d, #0000000000000000
    b	.LBB6_28
.LBB6_19:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_20:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
.LBB6_21:
    mov	x20, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #2                          // =0x2
    b	.LBB6_25
.LBB6_22:
    mov	x20, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #3                          // =0x3
    b	.LBB6_25
.LBB6_23:
    mov	x20, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #4                          // =0x4
    b	.LBB6_25
.LBB6_24:
    mov	x20, x4
    mov	x23, x0
    mov	x22, x1
    mov	x24, x5
    mov	w8, #5                          // =0x5
.LBB6_25:                               // %next.460
    strb	wzr, [x8, x21]
    mov	w1, #49                         // =0x31
    ldr	x0, [x19, #8]
    bl	asmx_x86_register
    cbz	x0, .LBB6_20
// %bb.26:                              // %next.468
    mov	x19, x0
    mov	x0, x23
    mov	x1, x22
    mov	x2, x21
    mov	x3, x20
    bl	x86_read_condition
    cbz	x0, .LBB6_20
// %bb.27:                              // %next.479
    adrp	x8, .LCPI6_0
    dup	v0.2d, x19
    adrp	x9, .LCPI6_1
    adrp	x10, .LCPI6_2
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_3
    ldr	q2, [x9, :lo12:.LCPI6_1]
    ldr	q3, [x10, :lo12:.LCPI6_2]
    ldr	q4, [x8, :lo12:.LCPI6_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
.LBB6_28:                               // %common.ret.sink.split
    mov	w0, #1                          // =0x1
    str	d0, [x24, #168]
    b	.LBB6_20
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_mark_initial_tls;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_mark_initial_tls
.LCPI7_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI7_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	asmx_x86_mark_initial_tls
    .p2align	2
asmx_x86_mark_initial_tls:              // @asmx_x86_mark_initial_tls
// %bb.0:                               // %entry
    adrp	x9, x86_fs_name
    add	x9, x9, :lo12:x86_fs_name
    adrp	x8, .LCPI7_0
    dup	v0.2d, x9
    ldr	q1, [x8, :lo12:.LCPI7_0]
    adrp	x8, .LCPI7_1
    ldr	q2, [x8, :lo12:.LCPI7_1]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    fmov	d2, x9
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.b[1], w8
    mov	w8, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w8
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x1, x0]
    ret
                                        // -- End function
    .def	asmx_x86_initial_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_initial_symbol         // -- Begin function asmx_x86_initial_symbol
    .p2align	2
asmx_x86_initial_symbol:                // @asmx_x86_initial_symbol
.seh_proc asmx_x86_initial_symbol
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    ldrb	w8, [x0]
    cbz	w8, .LBB8_3
.LBB8_1:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB8_4
// %bb.2:                               // %next.568
                                        //   in Loop: Header=BB8_1 Depth=1
    add	x0, x0, #1
    ldrb	w8, [x0]
    cbnz	w8, .LBB8_1
.LBB8_3:                                // %bb.invalid
    mov	x0, xzr
    b	.LBB8_7
.LBB8_4:                                // %bb.model
    adrp	x1, x86_initial_relocation
    add	x1, x1, :lo12:x86_initial_relocation
    mov	x19, x0
    bl	asmx_streq
    cbnz	x0, .LBB8_6
// %bb.5:                               // %next.578
    adrp	x1, x86_initial_relocation_lower
    add	x1, x1, :lo12:x86_initial_relocation_lower
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB8_3
.LBB8_6:
    mov	x0, x19
.LBB8_7:                                // %common.ret
    .seh_startepilogue
    ldp	x19, x30, [sp]                  // 16-byte Folded Reload
    .seh_save_lrpair	x19, 0
    add	sp, sp, #16
    .seh_stackalloc	16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_module_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_module_symbol          // -- Begin function asmx_x86_module_symbol
    .p2align	2
asmx_x86_module_symbol:                 // @asmx_x86_module_symbol
// %bb.0:                               // %entry
    ldrb	w8, [x0]
    cbz	w8, .LBB9_5
.LBB9_1:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB9_3
// %bb.2:                               // %next.599
                                        //   in Loop: Header=BB9_1 Depth=1
    add	x0, x0, #1
    ldrb	w8, [x0]
    cbnz	w8, .LBB9_1
    b	.LBB9_5
.LBB9_3:                                // %bb.model
    movi	d0, #0x000000ffffffff
    ldur	s1, [x0, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #21572                      // =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	.LBB9_5
// %bb.4:                               // %next.609
    movi	d0, #0x0000000000ffff
    ldur	h1, [x0, #5]
    mov	w9, #57311                      // =0xdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #17990                      // =0x4646
    cmp	x8, x9
    b.eq	.LBB9_6
.LBB9_5:                                // %bb.invalid
    mov	x0, xzr
.LBB9_6:                                // %common.ret
    ret
                                        // -- End function
    .def	asmx_x86_initial_tls;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_initial_tls
.LCPI10_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI10_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI10_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI10_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_x86_initial_tls
    .p2align	2
asmx_x86_initial_tls:                   // @asmx_x86_initial_tls
.seh_proc asmx_x86_initial_tls
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x23, x3
    mov	x20, x2
    mov	x21, x1
    mov	x19, x2
    ldrb	w8, [x19]
    cbz	w8, .LBB10_3
.LBB10_1:                               // %bb.scan.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB10_4
// %bb.2:                               // %next.568.i
                                        //   in Loop: Header=BB10_1 Depth=1
    add	x19, x19, #1
    ldrb	w8, [x19]
    cbnz	w8, .LBB10_1
.LBB10_3:                               // %common.ret.loopexit
    mov	x0, xzr
    b	.LBB10_9
.LBB10_4:                               // %bb.model.i
    mov	x22, x0
    adrp	x1, x86_initial_relocation
    add	x1, x1, :lo12:x86_initial_relocation
    mov	x0, x19
    bl	asmx_streq
    cbnz	x0, .LBB10_6
// %bb.5:                               // %next.578.i
    adrp	x1, x86_initial_relocation_lower
    add	x1, x1, :lo12:x86_initial_relocation_lower
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB10_9
.LBB10_6:                               // %next.629
    mov	x0, x20
    strb	wzr, [x19]
    bl	asmx_is_data_name
    cbz	x0, .LBB10_8
// %bb.7:                               // %next.636
    adrp	x8, .LCPI10_0
    dup	v0.2d, x23
    adrp	x9, .LCPI10_1
    adrp	x10, .LCPI10_2
    ldr	q1, [x8, :lo12:.LCPI10_0]
    adrp	x8, .LCPI10_3
    ldr	q2, [x9, :lo12:.LCPI10_1]
    ldr	q3, [x10, :lo12:.LCPI10_2]
    ldr	q4, [x8, :lo12:.LCPI10_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, x86_tls_address
    add	x1, x1, :lo12:x86_tls_address
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x22
    mov	x2, x21
    mov	x3, x20
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #8]
    bl	asmx_render
.LBB10_8:                               // %bb.restore
    mov	w8, #64                         // =0x40
    strb	w8, [x19]
.LBB10_9:                               // %common.ret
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
    .def	asmx_x86_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_address
.LCPI11_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI11_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI11_2:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI11_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_x86_address
    .p2align	2
asmx_x86_address:                       // @asmx_x86_address
.seh_proc asmx_x86_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    ldr	x19, [x1]
    ldr	x8, [x3, #32]
    cmp	x8, x19
    b.ne	.LBB11_4
// %bb.1:
    mov	x23, x19
    ldrb	w8, [x23]
    cbz	w8, .LBB11_42
.LBB11_2:                               // %bb.scan.i.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB11_8
// %bb.3:                               // %next.599.i.i
                                        //   in Loop: Header=BB11_2 Depth=1
    add	x23, x23, #1
    ldrb	w8, [x23]
    cbnz	w8, .LBB11_2
    b	.LBB11_42
.LBB11_4:                               // %next.670
    adrp	x8, x86_fs_name
    add	x8, x8, :lo12:x86_fs_name
    cmp	x19, x8
    b.ne	.LBB11_15
// %bb.5:                               // %bb.initial_pointer
    cmp	x2, #5
    b.eq	.LBB11_23
// %bb.6:                               // %bb.initial_pointer
    cmp	x2, #6
    b.ne	.LBB11_42
// %bb.7:                               // %next.809
    ldr	x19, [x1, #16]
    adrp	x22, x86_initial_tls_slot
    add	x22, x22, :lo12:x86_initial_tls_slot
    b	.LBB11_24
.LBB11_8:                               // %bb.model.i.i
    movi	d0, #0x000000ffffffff
    ldur	s1, [x23, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #21572                      // =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	.LBB11_42
// %bb.9:                               // %next.609.i.i
    movi	d0, #0x0000000000ffff
    ldur	h1, [x23, #5]
    mov	w9, #57311                      // =0xdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #17990                      // =0x4646
    cmp	x8, x9
    b.ne	.LBB11_42
// %bb.10:                              // %next.996.i
    mov	x8, x23
    ldrb	w9, [x8, #7]!
    cbz	w9, .LBB11_44
// %bb.11:                              // %next.996.i
    cmp	w9, #45
    b.eq	.LBB11_13
// %bb.12:                              // %next.996.i
    cmp	w9, #43
    b.ne	.LBB11_42
.LBB11_13:                              // %next.1012.i
    mov	x20, x0
    mov	x0, x8
    mov	x1, x3
    mov	x24, x3
    bl	asmx_literal
    cbz	x0, .LBB11_43
// %bb.14:
    adrp	x21, x86_tls_displaced
    add	x21, x21, :lo12:x86_tls_displaced
    b	.LBB11_45
.LBB11_15:                              // %next.676
    mov	x22, x1
    mov	x21, x0
    adrp	x1, x86_fs_name
    add	x1, x1, :lo12:x86_fs_name
    mov	x0, x19
    mov	x23, x2
    mov	x20, x3
    bl	asmx_streq
    cbz	x0, .LBB11_21
// %bb.16:                              // %bb.thread_pointer
    cmp	x23, #3
    b.ne	.LBB11_42
// %bb.17:                              // %next.931.i
    ldr	x8, [x22, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB11_42
// %bb.18:                              // %next.939.i
    ldr	x19, [x22, #16]
    mov	x1, x20
    mov	x24, x19
    ldrb	w8, [x24]
    cbz	w8, .LBB11_42
.LBB11_19:                              // %bb.modifier.i.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB11_34
// %bb.20:                              // %next.971.i.i
                                        //   in Loop: Header=BB11_19 Depth=1
    add	x24, x24, #1
    ldrb	w8, [x24]
    cbnz	w8, .LBB11_19
    b	.LBB11_42
.LBB11_21:                              // %next.683
    ldrb	w8, [x19]
    mov	x1, x20
    mov	x3, x23
    cmp	w8, #40
    b.ne	.LBB11_25
// %bb.22:
    mov	x2, x22
    mov	x22, xzr
    adrp	x19, x86_zero_offset
    add	x19, x19, :lo12:x86_zero_offset
    b	.LBB11_27
.LBB11_23:
    adrp	x22, x86_initial_tls_slot
    add	x22, x22, :lo12:x86_initial_tls_slot
    adrp	x19, x86_zero_offset
    add	x19, x19, :lo12:x86_zero_offset
.LBB11_24:                              // %bb.ready
    adrp	x8, .LCPI11_2
    adrp	x9, .LCPI11_3
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI11_2]
    ldr	q2, [x9, :lo12:.LCPI11_3]
    adrp	x8, .LCPI11_1
    dup	v3.2d, x19
    adrp	x9, .LCPI11_0
    ldr	q4, [x8, :lo12:.LCPI11_1]
    ldr	q5, [x9, :lo12:.LCPI11_0]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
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
    stp	d0, d1, [x3, #16]
    b	.LBB11_43
.LBB11_25:                              // %next.689
    cmp	x3, #4
    b.lo	.LBB11_42
// %bb.26:                              // %next.693
    mov	x0, x19
    bl	asmx_literal
    cmp	x0, #0
    mov	x1, x20
    add	x2, x22, #8
    csel	x22, x19, xzr, eq
    sub	x3, x23, #1
.LBB11_27:                              // %bb.base
    ldr	x8, [x2]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB11_42
// %bb.28:                              // %next.715
    cmp	x3, #3
    b.ne	.LBB11_41
// %bb.29:                              // %next.719
    ldr	x8, [x2, #16]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB11_42
// %bb.30:                              // %next.727
    ldr	x23, [x2, #8]
    adrp	x1, x86_rip_name
    add	x1, x1, :lo12:x86_rip_name
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB11_51
// %bb.31:                              // %bb.pc_relative
    cbz	x22, .LBB11_42
// %bb.32:                              // %next.761
    mov	x0, x21
    mov	x1, x20
    mov	x2, x22
    bl	x86_rip_relative
    cbz	x0, .LBB11_43
// %bb.33:
    adrp	x22, x86_rip_slot
    add	x22, x22, :lo12:x86_rip_slot
    b	.LBB11_47
.LBB11_34:                              // %bb.suffix.i.i
    movi	d0, #0x000000ffffffff
    ldur	s1, [x24, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #20564                      // =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	.LBB11_42
// %bb.35:                              // %next.981.i.i
    ldrb	w8, [x24, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	.LBB11_42
// %bb.36:                              // %bb.address.i.i
    mov	x0, x24
    ldrb	w8, [x0, #6]!
    cbz	w8, .LBB11_53
// %bb.37:                              // %bb.address.i.i
    cmp	w8, #45
    b.eq	.LBB11_39
// %bb.38:                              // %bb.address.i.i
    cmp	w8, #43
    b.ne	.LBB11_42
.LBB11_39:                              // %next.1012.i.i
    bl	asmx_literal
    cbz	x0, .LBB11_43
// %bb.40:
    adrp	x23, x86_tls_displaced
    add	x23, x23, :lo12:x86_tls_displaced
    b	.LBB11_54
.LBB11_41:                              // %bb.indexed
    cbz	x22, .LBB11_49
.LBB11_42:                              // %common.ret.loopexit100
    mov	x0, xzr
.LBB11_43:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 64
    .seh_endepilogue
    ret
.LBB11_44:
    mov	x24, x3
    mov	x20, x0
    adrp	x21, x86_tls_address
    add	x21, x21, :lo12:x86_tls_address
.LBB11_45:                              // %bb.named.i
    mov	x0, x19
    strb	wzr, [x23]
    bl	asmx_is_data_name
    cbz	x0, .LBB11_48
// %bb.46:                              // %x86_tls_symbol.exit
    adrp	x22, x86_tls_slot
    add	x22, x22, :lo12:x86_tls_slot
    adrp	x8, .LCPI11_0
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI11_0]
    adrp	x8, .LCPI11_1
    ldr	q2, [x8, :lo12:.LCPI11_1]
    mov	x2, x24
    mov	x0, x20
    mov	x1, x21
    mov	x3, x19
    mov	x20, x24
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    fmov	d2, x22
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.b[1], w8
    mov	w8, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w8
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x24, #8]
    bl	asmx_render
    mov	w8, #64                         // =0x40
    strb	w8, [x23]
    cbz	x0, .LBB11_43
.LBB11_47:
    adrp	x19, x86_zero_offset
    add	x19, x19, :lo12:x86_zero_offset
    mov	x3, x20
    b	.LBB11_24
.LBB11_48:                              // %x86_tls_symbol.exit.thread66
    mov	w8, #64                         // =0x40
    strb	w8, [x23]
    b	.LBB11_43
.LBB11_49:                              // %next.747
    mov	x0, x21
    bl	x86_indexed_address
    cbz	x0, .LBB11_43
// %bb.50:
    adrp	x22, x86_index_slot
    add	x22, x22, :lo12:x86_index_slot
    mov	x3, x20
    b	.LBB11_24
.LBB11_51:                              // %next.737
    cbnz	x22, .LBB11_42
// %bb.52:                              // %next.739
    mov	x0, x23
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    mov	x22, x0
    mov	x0, x21
    mov	x3, x20
    cbnz	x22, .LBB11_24
    b	.LBB11_42
.LBB11_53:
    adrp	x23, x86_tls_address
    add	x23, x23, :lo12:x86_tls_address
.LBB11_54:                              // %bb.named.i.i
    mov	x0, x19
    strb	wzr, [x24]
    bl	asmx_is_data_name
    cbz	x0, .LBB11_56
// %bb.55:                              // %x86_fs_address.exit
    adrp	x22, x86_tls_slot
    add	x22, x22, :lo12:x86_tls_slot
    adrp	x8, .LCPI11_0
    dup	v0.2d, x22
    ldr	q1, [x8, :lo12:.LCPI11_0]
    adrp	x8, .LCPI11_1
    ldr	q2, [x8, :lo12:.LCPI11_1]
    mov	x2, x20
    mov	x0, x21
    mov	x1, x23
    mov	x3, x19
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    fmov	d2, x22
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w8, v1.s[1]
    mov	v1.b[1], w8
    mov	w8, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w8
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x20, #8]
    bl	asmx_render
    mov	w8, #64                         // =0x40
    strb	w8, [x24]
    cbnz	x0, .LBB11_47
    b	.LBB11_43
.LBB11_56:                              // %x86_fs_address.exit.thread61
    mov	w8, #64                         // =0x40
    strb	w8, [x24]
    b	.LBB11_43
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_indexed_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_indexed_address
.LCPI12_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI12_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI12_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI12_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	x86_indexed_address
    .p2align	2
x86_indexed_address:                    // @x86_indexed_address
.seh_proc x86_indexed_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x3, #4
    b.lo	.LBB12_17
// %bb.1:                               // %next.828
    mov	x23, x2
    mov	x20, x0
    mov	x22, x3
    ldr	x0, [x23, #8]!
    mov	x19, x1
    ldrb	w8, [x0]
    cmp	w8, #44
    b.ne	.LBB12_3
// %bb.2:
    adrp	x21, x86_zero_offset
    add	x21, x21, :lo12:x86_zero_offset
    b	.LBB12_5
.LBB12_3:                               // %next.836
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB12_17
// %bb.4:                               // %next.842
    mov	x21, x0
    sub	x22, x22, #1
    mov	x2, x23
.LBB12_5:                               // %bb.punctuation
    orr	x8, x22, #0x2
    cmp	x8, #6
    b.ne	.LBB12_17
// %bb.6:                               // %next.856
    ldr	x8, [x2, #8]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB12_17
// %bb.7:                               // %next.864
    ldr	x0, [x2, #16]
    mov	w1, #56                         // =0x38
    mov	x23, x2
    bl	asmx_x86_register
    cbz	x0, .LBB12_17
// %bb.8:                               // %next.872
    ldr	x9, [x23, #24]
    mov	x8, x23
    cmp	x22, #4
    b.ne	.LBB12_12
// %bb.9:
    mov	w8, wzr
.LBB12_10:                              // %bb.close
    ldrb	w9, [x9]
    cmp	w9, #41
    b.ne	.LBB12_17
// %bb.11:                              // %next.902
    adrp	x9, .LCPI12_0
    adrp	x10, .LCPI12_1
    dup	v0.2d, x21
    ldr	q1, [x9, :lo12:.LCPI12_0]
    ldr	q2, [x10, :lo12:.LCPI12_1]
    adrp	x9, .LCPI12_2
    adrp	x10, .LCPI12_3
    dup	v5.2d, x0
    ldr	q3, [x9, :lo12:.LCPI12_2]
    ldr	q4, [x10, :lo12:.LCPI12_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    mov	x3, xzr
    adrp	x1, x86_index_address
    add	x1, x1, :lo12:x86_index_address
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v1.2d, v5.2d, v1.2d
    ushl	v2.2d, v5.2d, v2.2d
    ushl	v3.2d, v5.2d, v3.2d
    ushl	v4.2d, v5.2d, v4.2d
    uzp1	v5.4s, v7.4s, v6.4s
    mov	x0, x20
    mov	x2, x19
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    movi	v2.2d, #0000000000000000
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    mov	v2.b[0], w8
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d2, d0, [x19]
    str	d1, [x19, #16]
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	asmx_render
.LBB12_12:                              // %next.876
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB12_17
// %bb.13:                              // %next.882
    ldr	x8, [x8, #32]
    mov	x22, x0
    mov	x1, x19
    mov	x0, x8
    bl	asmx_literal
    cbz	x0, .LBB12_17
// %bb.14:                              // %next.891
    ldr	x8, [x19]
    sub	x9, x8, #1
    eor	x10, x8, x9
    cmp	x10, x9
    b.ls	.LBB12_17
// %bb.15:                              // %next.891.split
    rbit	x8, x8
    clz	x8, x8
    cmp	x8, #3
    b.hi	.LBB12_17
// %bb.16:                              // %bb.end_scale
    ldr	x9, [x23, #40]
    mov	x0, x22
    b	.LBB12_10
.LBB12_17:                              // %common.ret
    mov	x0, xzr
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
    .def	x86_fs_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_fs_address
.LCPI13_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI13_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
    .text
    .globl	x86_fs_address
    .p2align	2
x86_fs_address:                         // @x86_fs_address
.seh_proc x86_fs_address
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x3, #3
    b.ne	.LBB13_12
// %bb.1:                               // %next.931
    ldr	x8, [x2, #8]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB13_12
// %bb.2:                               // %next.939
    ldr	x19, [x2, #16]
    mov	x22, x19
    ldrb	w8, [x22]
    cbz	w8, .LBB13_12
.LBB13_3:                               // %bb.modifier.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB13_5
// %bb.4:                               // %next.971.i
                                        //   in Loop: Header=BB13_3 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, .LBB13_3
    b	.LBB13_12
.LBB13_5:                               // %bb.suffix.i
    movi	d0, #0x000000ffffffff
    ldur	s1, [x22, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #20564                      // =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	.LBB13_12
// %bb.6:                               // %next.981.i
    ldrb	w8, [x22, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	.LBB13_12
// %bb.7:                               // %bb.address.i
    mov	x8, x22
    ldrb	w9, [x8, #6]!
    cbz	w9, .LBB13_14
// %bb.8:                               // %bb.address.i
    cmp	w9, #45
    b.eq	.LBB13_10
// %bb.9:                               // %bb.address.i
    cmp	w9, #43
    b.ne	.LBB13_12
.LBB13_10:                              // %next.1012.i
    mov	x20, x0
    mov	x0, x8
    mov	x23, x1
    bl	asmx_literal
    cbz	x0, .LBB13_13
// %bb.11:
    adrp	x21, x86_tls_displaced
    add	x21, x21, :lo12:x86_tls_displaced
    b	.LBB13_15
.LBB13_12:                              // %common.ret.loopexit
    mov	x0, xzr
.LBB13_13:                              // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB13_14:
    mov	x20, x0
    mov	x23, x1
    adrp	x21, x86_tls_address
    add	x21, x21, :lo12:x86_tls_address
.LBB13_15:                              // %bb.named.i
    mov	x0, x19
    strb	wzr, [x22]
    bl	asmx_is_data_name
    cbz	x0, .LBB13_17
// %bb.16:                              // %next.1027.i
    adrp	x8, x86_tls_slot
    add	x8, x8, :lo12:x86_tls_slot
    adrp	x9, .LCPI13_0
    dup	v0.2d, x8
    ldr	q1, [x9, :lo12:.LCPI13_0]
    adrp	x9, .LCPI13_1
    ldr	q2, [x9, :lo12:.LCPI13_1]
    mov	x2, x23
    mov	x0, x20
    mov	x1, x21
    mov	x3, x19
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    fmov	d2, x8
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w9, v1.s[1]
    mov	v1.b[1], w9
    mov	w9, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w9
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x23, #8]
    bl	asmx_render
.LBB13_17:                              // %bb.restore.i
    mov	w8, #64                         // =0x40
    strb	w8, [x22]
    b	.LBB13_13
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_tls_symbol;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_tls_symbol
.LCPI14_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI14_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI14_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI14_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	x86_tls_symbol
    .p2align	2
x86_tls_symbol:                         // @x86_tls_symbol
.seh_proc x86_tls_symbol
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    mov	x22, x2
    cbz	x4, .LBB14_5
// %bb.1:                               // %bb.scan.i
    ldrb	w8, [x22]
    cbz	w8, .LBB14_21
.LBB14_2:                               // %bb.scan.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB14_11
// %bb.3:                               // %next.599.i
                                        //   in Loop: Header=BB14_2 Depth=1
    add	x22, x22, #1
    ldrb	w8, [x22]
    cbnz	w8, .LBB14_2
    b	.LBB14_21
.LBB14_4:                               // %next.971
                                        //   in Loop: Header=BB14_5 Depth=1
    add	x22, x22, #1
.LBB14_5:                               // %bb.modifier
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x22]
    cbz	w8, .LBB14_21
// %bb.6:                               // %bb.modifier
                                        //   in Loop: Header=BB14_5 Depth=1
    cmp	w8, #64
    b.ne	.LBB14_4
// %bb.7:                               // %bb.suffix
    movi	d0, #0x000000ffffffff
    ldur	s1, [x22, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #20564                      // =0x5054
    movk	w9, #17999, lsl #16
    cmp	x8, x9
    b.ne	.LBB14_21
// %bb.8:                               // %next.981
    ldrb	w8, [x22, #5]
    and	w8, w8, #0xffffffdf
    cmp	w8, #70
    b.ne	.LBB14_21
// %bb.9:                               // %bb.address
    add	x8, x22, #6
    ldrb	w9, [x8]
    cbnz	w9, .LBB14_14
.LBB14_10:
    mov	x24, x3
    mov	x19, x0
    mov	x23, x1
    adrp	x20, x86_tls_address
    add	x20, x20, :lo12:x86_tls_address
    b	.LBB14_18
.LBB14_11:                              // %bb.model.i
    movi	d0, #0x000000ffffffff
    ldur	s1, [x22, #1]
    mov	w9, #-538976289                 // =0xdfdfdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #21572                      // =0x5444
    movk	w9, #20304, lsl #16
    cmp	x8, x9
    b.ne	.LBB14_21
// %bb.12:                              // %next.609.i
    movi	d0, #0x0000000000ffff
    ldur	h1, [x22, #5]
    mov	w9, #57311                      // =0xdfdf
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    and	x8, x8, x9
    mov	w9, #17990                      // =0x4646
    cmp	x8, x9
    b.ne	.LBB14_21
// %bb.13:                              // %next.996
    add	x8, x22, #7
    ldrb	w9, [x8]
    cbz	w9, .LBB14_10
.LBB14_14:                              // %bb.addend
    cmp	w9, #45
    b.eq	.LBB14_16
// %bb.15:                              // %bb.addend
    cmp	w9, #43
    b.ne	.LBB14_21
.LBB14_16:                              // %next.1012
    mov	x19, x0
    mov	x0, x8
    mov	x24, x3
    mov	x21, x2
    mov	x23, x1
    bl	asmx_literal
    cbz	x0, .LBB14_22
// %bb.17:
    adrp	x20, x86_tls_displaced
    add	x20, x20, :lo12:x86_tls_displaced
    mov	x2, x21
.LBB14_18:                              // %bb.named
    mov	x0, x2
    strb	wzr, [x22]
    mov	x21, x2
    bl	asmx_is_data_name
    cbz	x0, .LBB14_20
// %bb.19:                              // %next.1027
    adrp	x8, .LCPI14_0
    dup	v0.2d, x24
    adrp	x9, .LCPI14_1
    adrp	x10, .LCPI14_2
    ldr	q1, [x8, :lo12:.LCPI14_0]
    adrp	x8, .LCPI14_3
    ldr	q2, [x9, :lo12:.LCPI14_1]
    ldr	q3, [x10, :lo12:.LCPI14_2]
    ldr	q4, [x8, :lo12:.LCPI14_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x2, x23
    mov	x0, x19
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x1, x20
    mov	x3, x21
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x23, #8]
    bl	asmx_render
.LBB14_20:                              // %bb.restore
    mov	w8, #64                         // =0x40
    strb	w8, [x22]
    b	.LBB14_22
.LBB14_21:                              // %common.ret.loopexit57
    mov	x0, xzr
.LBB14_22:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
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
    .def	asmx_lower_x86_tls_pointer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_x86_tls_pointer
.LCPI15_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI15_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI15_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI15_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_lower_x86_tls_pointer
    .p2align	2
asmx_lower_x86_tls_pointer:             // @asmx_lower_x86_tls_pointer
.seh_proc asmx_lower_x86_tls_pointer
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
    ldr	x20, [x4, #160]
    ldr	x23, [x2]
    mov	x19, x2
    cbz	x20, .LBB15_5
// %bb.1:                               // %bb.complete_pointer
    cmp	x3, #7
    b.ne	.LBB15_26
// %bb.2:                               // %next.1132
    mov	x22, x0
    mov	x21, x1
    adrp	x1, x86_lea_q
    add	x1, x1, :lo12:x86_lea_q
    mov	x0, x23
    mov	x24, x4
    bl	asmx_streq
    cbz	x0, .LBB15_14
// %bb.3:                               // %bb.complete_address.thread
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB15_26
// %bb.4:                               // %next.1162
    mov	x25, x0
    ldr	x0, [x19, #24]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cmp	x0, x20
    b.eq	.LBB15_17
    b	.LBB15_26
.LBB15_5:                               // %next.1058
    cmp	x3, #6
    b.ne	.LBB15_13
// %bb.6:                               // %next.1062
    mov	x21, x0
    mov	x20, x1
    adrp	x1, x86_move_q
    add	x1, x1, :lo12:x86_move_q
    mov	x0, x23
    mov	x22, x4
    bl	asmx_streq
    cbz	x0, .LBB15_27
// %bb.7:                               // %next.1070
    ldr	x0, [x19, #8]
    adrp	x1, x86_fs_name
    add	x1, x1, :lo12:x86_fs_name
    bl	asmx_streq
    cbz	x0, .LBB15_27
// %bb.8:                               // %next.1080
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB15_13
// %bb.9:                               // %next.1088
    ldr	x0, [x19, #24]
    adrp	x1, x86_zero_offset
    add	x1, x1, :lo12:x86_zero_offset
    bl	asmx_streq
    cbz	x0, .LBB15_27
// %bb.10:                              // %next.1098
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB15_26
// %bb.11:                              // %next.1106
    ldr	x0, [x19, #40]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB15_26
// %bb.12:                              // %next.1114
    adrp	x8, .LCPI15_0
    dup	v0.2d, x0
    adrp	x9, .LCPI15_1
    adrp	x10, .LCPI15_2
    ldr	q1, [x8, :lo12:.LCPI15_0]
    adrp	x8, .LCPI15_3
    ldr	q2, [x9, :lo12:.LCPI15_1]
    ldr	q3, [x10, :lo12:.LCPI15_2]
    ldr	q4, [x8, :lo12:.LCPI15_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x3, x0
    adrp	x1, x86_tls_kill_base
    add	x1, x1, :lo12:x86_tls_kill_base
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x21
    mov	x2, x20
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #160]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    b	.LBB15_27
.LBB15_13:
    mov	x0, xzr
    b	.LBB15_27
.LBB15_14:                              // %next.1140
    mov	x25, x0
    adrp	x1, x86_add_q
    add	x1, x1, :lo12:x86_add_q
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB15_26
// %bb.15:                              // %bb.complete_address
    ldr	x8, [x19, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB15_26
// %bb.16:                              // %bb.initial_rip
    ldr	x0, [x19, #24]
    adrp	x1, x86_rip_name
    add	x1, x1, :lo12:x86_rip_name
    bl	asmx_streq
    cbz	x0, .LBB15_26
.LBB15_17:                              // %bb.closing_paren
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB15_26
// %bb.18:                              // %next.1187
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB15_26
// %bb.19:                              // %next.1195
    ldr	x0, [x19, #48]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB15_26
// %bb.20:                              // %next.1203
    ldr	x2, [x19, #8]
    mov	x3, x0
    cbz	x25, .LBB15_22
// %bb.21:                              // %next.1207
    mov	x0, x22
    mov	x1, x21
    mov	x4, xzr
    bl	x86_tls_symbol
    b	.LBB15_24
.LBB15_22:                              // %bb.initial_tls
    cmp	x3, x20
    b.ne	.LBB15_26
// %bb.23:                              // %next.1222
    mov	x0, x22
    mov	x1, x21
    mov	x3, x20
    bl	asmx_x86_initial_tls
    movi	v0.2d, #0000000000000000
    str	d0, [x24, #40]
.LBB15_24:                              // %bb.validated
    cbz	x0, .LBB15_26
// %bb.25:                              // %next.1235
    movi	v0.2d, #0000000000000000
    mov	w0, #1                          // =0x1
    str	d0, [x24, #160]
    b	.LBB15_27
.LBB15_26:
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB15_27:                              // %common.ret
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
    .def	x86_rip_relative;
    .scl	2;
    .type	32;
    .endef
    .globl	x86_rip_relative                // -- Begin function x86_rip_relative
    .p2align	2
x86_rip_relative:                       // @x86_rip_relative
.seh_proc x86_rip_relative
// %bb.0:                               // %entry
    sub	sp, sp, #64
    .seh_stackalloc	64
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x30, [sp, #48]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 48
    .seh_endprologue
    mov	x19, x2
    mov	x20, x1
    mov	x22, x0
    mov	x21, x2
    ldrb	w23, [x21]
    cbz	w23, .LBB16_4
.LBB16_1:                               // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w23, #43
    b.eq	.LBB16_6
// %bb.2:                               // %bb.scan
                                        //   in Loop: Header=BB16_1 Depth=1
    cmp	w23, #45
    b.eq	.LBB16_6
// %bb.3:                               // %next.1257
                                        //   in Loop: Header=BB16_1 Depth=1
    add	x21, x21, #1
    ldrb	w23, [x21]
    cbnz	w23, .LBB16_1
.LBB16_4:                               // %bb.direct
    mov	x0, x19
    bl	asmx_is_data_name
    cbz	x0, .LBB16_10
// %bb.5:                               // %next.1264
    adrp	x1, x86_rip_address
    add	x1, x1, :lo12:x86_rip_address
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    .seh_startepilogue
    ldp	x23, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #64
    .seh_stackalloc	64
    .seh_endepilogue
    b	asmx_render
.LBB16_6:                               // %bb.displaced
    mov	x0, x21
    mov	x1, x20
    bl	asmx_literal
    cbz	x0, .LBB16_10
// %bb.7:                               // %next.1283
    fmov	s0, w23
    mov	x0, x19
    strb	wzr, [x21]
    str	q0, [sp]                        // 16-byte Spill
    bl	asmx_is_data_name
    cbz	x0, .LBB16_9
// %bb.8:                               // %next.1290
    adrp	x1, x86_rip_displaced
    add	x1, x1, :lo12:x86_rip_displaced
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	asmx_render
    ldr	q0, [sp]                        // 16-byte Reload
    str	b0, [x21]
    b	.LBB16_11
.LBB16_9:                               // %bb.bad_name
    ldr	q0, [sp]                        // 16-byte Reload
    str	b0, [x21]
.LBB16_10:                              // %common.ret
    mov	x0, xzr
.LBB16_11:                              // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #48]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #64
    .seh_stackalloc	64
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	x86_lea;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_lea
.LCPI17_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI17_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI17_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI17_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	x86_lea
    .p2align	2
x86_lea:                                // @x86_lea
.seh_proc x86_lea
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 64
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    str	x30, [sp, #48]                  // 8-byte Spill
    .seh_save_reg	x30, 48
    .seh_endprologue
    sub	x8, x3, #12
    cmn	x8, #6
    b.lo	.LBB17_10
// %bb.1:                               // %next.1319
    ldr	x23, [x2]
    mov	x21, x0
    mov	x19, x1
    adrp	x1, x86_lea_q
    add	x1, x1, :lo12:x86_lea_q
    mov	x22, x2
    mov	x0, x23
    mov	x24, x3
    bl	asmx_streq
    mov	x20, x0
    cbnz	x0, .LBB17_3
// %bb.2:                               // %next.1329
    adrp	x1, x86_lea_l
    add	x1, x1, :lo12:x86_lea_l
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB17_11
.LBB17_3:                               // %bb.operands
    mov	x23, x22
    adrp	x1, x86_fs_name
    add	x1, x1, :lo12:x86_fs_name
    ldr	x0, [x23, #8]!
    bl	asmx_streq
    cbnz	x0, .LBB17_10
// %bb.4:                               // %next.1347
    sub	x24, x24, #3
    lsl	x8, x24, #3
    ldr	x9, [x23, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB17_10
// %bb.5:                               // %next.1362
    add	x8, x22, x8
    cmp	x20, #0
    mov	w9, #52                         // =0x34
    ldr	x0, [x8, #16]
    mov	w8, #56                         // =0x38
    csel	x1, x9, x8, eq
    bl	asmx_x86_register
    cbz	x0, .LBB17_11
// %bb.6:                               // %next.1376
    mov	x22, x0
    mov	x0, x21
    mov	x1, x23
    mov	x2, x24
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB17_11
// %bb.7:                               // %next.1389
    adrp	x8, .LCPI17_0
    dup	v0.2d, x22
    adrp	x9, .LCPI17_1
    adrp	x10, .LCPI17_2
    ldr	q1, [x8, :lo12:.LCPI17_0]
    adrp	x8, .LCPI17_3
    ldr	q2, [x9, :lo12:.LCPI17_1]
    ldr	q3, [x10, :lo12:.LCPI17_2]
    ldr	q4, [x8, :lo12:.LCPI17_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x2, x19
    adrp	x1, x86_lea_address
    add	x1, x1, :lo12:x86_lea_address
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8]
    bl	asmx_render
    cbnz	x20, .LBB17_9
// %bb.8:                               // %next.1403
    adrp	x1, x86_load_trunc
    add	x1, x1, :lo12:x86_load_trunc
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB17_9:                               // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB17_11
.LBB17_10:
    mov	x0, xzr
.LBB17_11:                              // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #48]                  // 8-byte Reload
    .seh_save_reg	x30, 48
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
    .def	x86_got;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_got
.LCPI18_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI18_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI18_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI18_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	x86_got
    .p2align	2
x86_got:                                // @x86_got
.seh_proc x86_got
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    cmp	x3, #7
    b.ne	.LBB18_10
// %bb.1:                               // %next.1422
    mov	x19, x0
    ldr	x0, [x2]
    mov	x22, x1
    adrp	x1, x86_move_q
    add	x1, x1, :lo12:x86_move_q
    mov	x20, x2
    bl	asmx_streq
    cbz	x0, .LBB18_11
// %bb.2:                               // %next.1432
    ldr	x0, [x20, #24]
    adrp	x1, x86_rip_name
    add	x1, x1, :lo12:x86_rip_name
    bl	asmx_streq
    cbz	x0, .LBB18_11
// %bb.3:                               // %next.1442
    ldr	x8, [x20, #16]
    ldrb	w8, [x8]
    cmp	w8, #40
    b.ne	.LBB18_10
// %bb.4:                               // %next.1450
    ldr	x8, [x20, #32]
    ldrb	w8, [x8]
    cmp	w8, #41
    b.ne	.LBB18_10
// %bb.5:                               // %next.1458
    ldr	x8, [x20, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB18_10
// %bb.6:                               // %next.1466
    ldr	x0, [x20, #48]
    mov	w1, #56                         // =0x38
    bl	asmx_x86_register
    cbz	x0, .LBB18_11
// %bb.7:                               // %next.1474
    ldr	x21, [x20, #8]
    mov	x20, x21
    ldrb	w8, [x20]
    cbz	w8, .LBB18_10
.LBB18_8:                               // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #64
    b.eq	.LBB18_12
// %bb.9:                               // %next.1485
                                        //   in Loop: Header=BB18_8 Depth=1
    add	x20, x20, #1
    ldrb	w8, [x20]
    cbnz	w8, .LBB18_8
.LBB18_10:                              // %common.ret.loopexit
    mov	x0, xzr
.LBB18_11:                              // %common.ret
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB18_12:                              // %bb.suffix
    mov	x23, x0
    adrp	x1, x86_got_suffix
    add	x1, x1, :lo12:x86_got_suffix
    mov	x0, x20
    bl	asmx_streq
    cbnz	x0, .LBB18_14
// %bb.13:                              // %next.1495
    adrp	x1, x86_got_suffix_lower
    add	x1, x1, :lo12:x86_got_suffix_lower
    mov	x0, x20
    bl	asmx_streq
    cbz	x0, .LBB18_11
.LBB18_14:                              // %bb.address
    mov	x0, x21
    strb	wzr, [x20]
    bl	asmx_is_data_name
    cbz	x0, .LBB18_16
// %bb.15:                              // %next.1510
    adrp	x8, .LCPI18_0
    dup	v0.2d, x23
    adrp	x9, .LCPI18_1
    adrp	x10, .LCPI18_2
    ldr	q1, [x8, :lo12:.LCPI18_0]
    adrp	x8, .LCPI18_3
    ldr	q2, [x9, :lo12:.LCPI18_1]
    ldr	q3, [x10, :lo12:.LCPI18_2]
    ldr	q4, [x8, :lo12:.LCPI18_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x2, x22
    adrp	x1, x86_got_address
    add	x1, x1, :lo12:x86_got_address
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, x21
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #8]
    mov	x22, x0
    mov	x0, x19
    bl	asmx_render
    mov	x0, x22
.LBB18_16:                              // %bb.restore
    mov	w8, #64                         // =0x40
    strb	w8, [x20]
    b	.LBB18_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_x86_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_x86_memory
.LCPI19_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI19_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI19_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI19_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_x86_memory
    .p2align	2
asmx_x86_memory:                        // @asmx_x86_memory
.seh_proc asmx_x86_memory
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 64
    .seh_endprologue
    sub	x8, x3, #12
    cmn	x8, #6
    b.lo	.LBB19_20
// %bb.1:                               // %next.1540
    ldr	x22, [x2]
    mov	x21, x2
    mov	x26, x3
    mov	x20, x0
    mov	x19, x1
    adrp	x25, x86_memory_codes+16
    add	x25, x25, :lo12:x86_memory_codes+16
.LBB19_2:                               // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    sub	x1, x25, #16
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB19_4
// %bb.3:                               // %next.13.i
                                        //   in Loop: Header=BB19_2 Depth=1
    ldrb	w8, [x25, #16]
    add	x25, x25, #32
    cbnz	w8, .LBB19_2
    b	.LBB19_20
.LBB19_4:                               // %asmx_x86_find.exit
    cmp	x25, #16
    b.eq	.LBB19_20
// %bb.5:                               // %next.1551
    mov	x23, x21
    ldrb	w22, [x25, #8]
    ldr	x24, [x23, #8]!
    ldrb	w8, [x24]
    cmp	w8, #37
    b.ne	.LBB19_7
// %bb.6:                               // %next.1561
    adrp	x1, x86_fs_name
    add	x1, x1, :lo12:x86_fs_name
    mov	x0, x24
    bl	asmx_streq
    cbz	x0, .LBB19_15
.LBB19_7:                               // %bb.load_instruction
    mov	x27, x25
    ldrb	w8, [x27, #-8]!
    cbz	w8, .LBB19_20
// %bb.8:                               // %next.1573
    sub	x24, x26, #3
    lsl	x8, x24, #3
    ldr	x9, [x23, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB19_20
// %bb.9:                               // %next.1588
    add	x8, x21, x8
    mov	x1, x22
    ldr	x0, [x8, #16]
    bl	asmx_x86_register
    cbz	x0, .LBB19_21
// %bb.10:                              // %next.1600
    mov	x22, x0
    mov	x0, x20
    mov	x1, x23
    mov	x2, x24
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB19_21
// %bb.11:                              // %next.1613
    ldrb	w8, [x25, #9]
    adrp	x1, x86_load
    add	x1, x1, :lo12:x86_load
    mov	x25, x27
    cmp	w8, #116
    cset	w20, ne
.LBB19_12:                              // %bb.render
    adrp	x8, .LCPI19_0
    adrp	x9, .LCPI19_1
    dup	v0.2d, x25
    ldr	q1, [x8, :lo12:.LCPI19_0]
    ldr	q2, [x9, :lo12:.LCPI19_1]
    adrp	x8, .LCPI19_2
    dup	v3.2d, x22
    adrp	x9, .LCPI19_3
    ldr	q4, [x8, :lo12:.LCPI19_2]
    ldr	q5, [x9, :lo12:.LCPI19_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	x2, x19
    mov	x3, xzr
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
    bl	asmx_render
    tbnz	w20, #0, .LBB19_14
// %bb.13:                              // %next.1673
    adrp	x1, x86_load_trunc
    add	x1, x1, :lo12:x86_load_trunc
    mov	x2, x19
    mov	x3, xzr
    bl	asmx_render
.LBB19_14:                              // %common.ret
    mov	w0, #1                          // =0x1
    b	.LBB19_21
.LBB19_15:                              // %bb.store_instruction
    ldrb	w8, [x25]
    cbz	w8, .LBB19_20
// %bb.16:                              // %next.1624
    mov	x0, x24
    mov	x1, x22
    bl	asmx_x86_register
    cbz	x0, .LBB19_21
// %bb.17:                              // %next.1631
    ldr	x8, [x21, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB19_20
// %bb.18:                              // %next.1639
    mov	x22, x0
    sub	x2, x26, #3
    add	x1, x21, #24
    mov	x0, x20
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB19_21
// %bb.19:
    adrp	x1, x86_store
    add	x1, x1, :lo12:x86_store
    mov	w20, #1                         // =0x1
    b	.LBB19_12
.LBB19_20:
    mov	x0, xzr
.LBB19_21:                              // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 64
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
    .def	x86_memory_alu;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function x86_memory_alu
.LCPI20_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI20_1:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI20_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI20_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	x86_memory_alu
    .p2align	2
x86_memory_alu:                         // @x86_memory_alu
.seh_proc x86_memory_alu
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
    sub	x8, x3, #12
    cmn	x8, #6
    b.lo	.LBB20_9
// %bb.1:                               // %next.1695
    ldr	x24, [x2]
    mov	x23, x3
    mov	x20, x2
    mov	x22, x0
    mov	x19, x1
    mov	x26, x4
    adrp	x21, x86_memory_alu_codes
    add	x21, x21, :lo12:x86_memory_alu_codes
.LBB20_2:                               // %next.6.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB20_4
// %bb.3:                               // %next.13.i
                                        //   in Loop: Header=BB20_2 Depth=1
    ldrb	w8, [x21, #17]!
    cbnz	w8, .LBB20_2
    b	.LBB20_9
.LBB20_4:                               // %asmx_x86_find.exit
    cbz	x21, .LBB20_9
// %bb.5:                               // %next.1706
    sub	x24, x23, #3
    add	x25, x20, #8
    lsl	x8, x24, #3
    ldr	x9, [x25, x8]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB20_9
// %bb.6:                               // %next.1723
    add	x8, x20, x8
    ldrb	w20, [x21, #16]
    ldr	x0, [x8, #16]
    mov	x1, x20
    bl	asmx_x86_register
    cbz	x0, .LBB20_10
// %bb.7:                               // %next.1735
    mov	x23, x0
    mov	x0, x22
    mov	x1, x25
    mov	x2, x24
    mov	x3, x19
    bl	asmx_x86_address
    cbz	x0, .LBB20_10
// %bb.8:                               // %next.1748
    add	x8, x21, #8
    adrp	x9, .LCPI20_0
    adrp	x10, .LCPI20_1
    ldr	q2, [x9, :lo12:.LCPI20_0]
    adrp	x9, .LCPI20_2
    fmov	s5, w8
    dup	v0.2d, x23
    dup	v1.2d, x8
    ldr	q3, [x10, :lo12:.LCPI20_1]
    lsr	w10, w8, #8
    ldr	q4, [x9, :lo12:.LCPI20_2]
    adrp	x9, .LCPI20_3
    ldr	q6, [x9, :lo12:.LCPI20_3]
    adrp	x8, x86_memory_alu_word
    add	x8, x8, :lo12:x86_memory_alu_word
    mov	v5.s[1], w10
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v16.2d, v1.2d, v3.2d
    ushl	v1.2d, v1.2d, v4.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v6.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v3.2d
    cmp	w20, #56
    adrp	x9, x86_memory_alu_wide
    add	x9, x9, :lo12:x86_memory_alu_wide
    mov	x2, x19
    uzp1	v1.4s, v16.4s, v1.4s
    xtn2	v5.4s, v7.2d
    uzp1	v2.4s, v6.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    csel	x1, x9, x8, eq
    mov	x3, xzr
    uzp1	v1.8h, v5.8h, v1.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x19]
    bl	asmx_render
    mov	w0, #1                          // =0x1
    strb	wzr, [x26]
    b	.LBB20_10
.LBB20_9:
    mov	x0, xzr
.LBB20_10:                              // %common.ret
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
    .def	asmx_lower_x86_full;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_x86_full             // -- Begin function asmx_lower_x86_full
    .p2align	2
asmx_lower_x86_full:                    // @asmx_lower_x86_full
.seh_proc asmx_lower_x86_full
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x19, x4
    mov	x21, x3
    mov	x20, x2
    mov	x22, x1
    mov	x23, x0
    bl	asmx_x86_control
    cbz	x0, .LBB21_2
.LBB21_1:
    mov	w0, #1                          // =0x1
    b	.LBB21_3
.LBB21_2:                               // %next.1794
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	x86_got
    cbz	x0, .LBB21_4
.LBB21_3:                               // %bb.done
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB21_4:                               // %next.1805
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	asmx_x86_memory
    cbnz	x0, .LBB21_1
// %bb.5:                               // %next.1816
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    mov	x4, x19
    bl	x86_memory_alu
    cbnz	x0, .LBB21_1
// %bb.6:                               // %next.1829
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	x86_lea
    cbnz	x0, .LBB21_1
// %bb.7:                               // %next.1840
    mov	x0, x23
    mov	x1, x22
    mov	x2, x20
    mov	x3, x21
    bl	asmx_lower_x86
    cbz	x0, .LBB21_3
// %bb.8:                               // %next.1851
    ldr	x8, [x20]
    ldrb	w9, [x8]
    cmp	w9, #109
    b.ne	.LBB21_11
// %bb.9:                               // %next.1859
    ldrb	w9, [x8, #1]
    cmp	w9, #111
    b.ne	.LBB21_11
// %bb.10:                              // %next.1865
    ldrb	w8, [x8, #2]
    cmp	w8, #118
    b.eq	.LBB21_3
.LBB21_11:                              // %bb.clobber
    strb	wzr, [x19]
    b	.LBB21_3
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	x86_compare_codes               // @x86_compare_codes
x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_branch_codes                // @x86_branch_codes
x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_memory_codes                // @x86_memory_codes
x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	x86_compare_wide                // @x86_compare_wide
x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"

    .globl	x86_compare_word                // @x86_compare_word
x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"

    .globl	x86_test_wide                   // @x86_test_wide
x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	x86_test_word                   // @x86_test_word
x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	x86_condition                   // @x86_condition
x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"

    .globl	x86_condition_sign              // @x86_condition_sign
x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"

    .globl	x86_branch                      // @x86_branch
x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"

    .globl	x86_branch_jump                 // @x86_branch_jump
x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"

    .globl	x86_jmp                         // @x86_jmp
x86_jmp:
    .asciz	"jmp"

    .globl	x86_jmpq                        // @x86_jmpq
x86_jmpq:
    .asciz	"jmpq"

    .globl	x86_cmov                        // @x86_cmov
x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"

    .globl	x86_set_value                   // @x86_set_value
x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"

    .globl	x86_movzbl                      // @x86_movzbl
x86_movzbl:
    .asciz	"movzbl"

    .globl	x86_movzbq                      // @x86_movzbq
x86_movzbq:
    .asciz	"movzbq"

    .globl	x86_load                        // @x86_load
x86_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	x86_store                       // @x86_store
x86_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	x86_load_trunc                  // @x86_load_trunc
x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"

    .globl	x86_zero_offset                 // @x86_zero_offset
x86_zero_offset:
    .asciz	"0"

    .globl	x86_rip_name                    // @x86_rip_name
x86_rip_name:
    .asciz	"%rip"

    .globl	x86_rip_slot                    // @x86_rip_slot
x86_rip_slot:
    .asciz	"__asmx_rip_address"

    .globl	x86_index_slot                  // @x86_index_slot
x86_index_slot:
    .asciz	"__asmx_x86_indexed"

    .globl	x86_index_address               // @x86_index_address
x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"

    .globl	x86_fs_name                     // @x86_fs_name
x86_fs_name:
    .asciz	"%fs"

    .globl	x86_tls_slot                    // @x86_tls_slot
x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"

    .globl	x86_tls_address                 // @x86_tls_address
x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	x86_tls_displaced               // @x86_tls_displaced
x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"

    .globl	x86_tls_kill_base               // @x86_tls_kill_base
x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"

    .globl	x86_initial_tls_slot            // @x86_initial_tls_slot
x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"

    .globl	x86_initial_relocation          // @x86_initial_relocation
x86_initial_relocation:
    .asciz	"@GOTTPOFF"

    .globl	x86_initial_relocation_lower    // @x86_initial_relocation_lower
x86_initial_relocation_lower:
    .asciz	"@gottpoff"

    .globl	x86_add_q                       // @x86_add_q
x86_add_q:
    .asciz	"addq"

    .globl	x86_rip_address                 // @x86_rip_address
x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"

    .globl	x86_rip_displaced               // @x86_rip_displaced
x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"

    .globl	x86_lea_address                 // @x86_lea_address
x86_lea_address:
    .asciz	"    add #b, #c, #d\n"

    .globl	x86_lea_q                       // @x86_lea_q
x86_lea_q:
    .asciz	"leaq"

    .globl	x86_lea_l                       // @x86_lea_l
x86_lea_l:
    .asciz	"leal"

    .globl	x86_move_q                      // @x86_move_q
x86_move_q:
    .asciz	"movq"

    .globl	x86_got_suffix                  // @x86_got_suffix
x86_got_suffix:
    .asciz	"@GOTPCREL"

    .globl	x86_got_suffix_lower            // @x86_got_suffix_lower
x86_got_suffix_lower:
    .asciz	"@gotpcrel"

    .globl	x86_got_address                 // @x86_got_address
x86_got_address:
    .asciz	"    addr #b, #s\n"

    .globl	x86_memory_alu_codes            // @x86_memory_alu_codes
x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"

    .globl	x86_memory_alu_wide             // @x86_memory_alu_wide
x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

    .globl	x86_memory_alu_word             // @x86_memory_alu_word
x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

