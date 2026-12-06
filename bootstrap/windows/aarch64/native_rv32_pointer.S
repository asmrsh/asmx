    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_rv32_pointer_mask;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_rv32_pointer_mask          // -- Begin function asmx_rv32_pointer_mask
    .p2align	2
asmx_rv32_pointer_mask:                 // @asmx_rv32_pointer_mask
// %bb.0:                               // %entry
    cbz	x0, .LBB0_4
// %bb.1:                               // %next.2
    ldr	x9, [x0]
    mov	x8, x0
    cbz	x9, .LBB0_5
// %bb.2:                               // %next.9.lr.ph
    mov	x0, xzr
    mov	x10, xzr
    add	x8, x8, #24
.LBB0_3:                                // %next.9
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x8], #1
    cmp	w11, #3
    cset	w12, eq
    cmp	w11, #1
    lsl	x11, x12, x10
    cinc	x10, x10, eq
    subs	x9, x9, #1
    add	x10, x10, #1
    orr	x0, x11, x0
    b.ne	.LBB0_3
.LBB0_4:                                // %bb.done
    ret
.LBB0_5:
    mov	x0, xzr
    ret
                                        // -- End function
    .def	rv32_typed_pointer;
    .scl	2;
    .type	32;
    .endef
    .globl	rv32_typed_pointer              // -- Begin function rv32_typed_pointer
    .p2align	2
rv32_typed_pointer:                     // @rv32_typed_pointer
.seh_proc rv32_typed_pointer
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	x19, x1
    bl	asmx_rv_register
    cbz	x0, .LBB1_5
// %bb.1:                               // %next.40
    movi	d0, #0x0000000000ffff
    ldr	h1, [x0]
    mov	w9, #12664                      // =0x3178
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    cmp	x8, x9
    b.ne	.LBB1_3
// %bb.2:                               // %next.46
    ldrb	w8, [x0, #2]
    sub	x8, x8, #48
    cmp	x8, #8
    b.lo	.LBB1_4
.LBB1_3:
    mov	x0, xzr
    b	.LBB1_5
.LBB1_4:                                // %next.54
    lsr	x8, x19, x8
    sbfx	x8, x8, #0, #1
    and	x0, x8, x0
.LBB1_5:                                // %common.ret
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
    .def	rv32_pointer_operation;
    .scl	2;
    .type	32;
    .endef
    .globl	rv32_pointer_operation          // -- Begin function rv32_pointer_operation
    .p2align	2
rv32_pointer_operation:                 // @rv32_pointer_operation
.seh_proc rv32_pointer_operation
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    ldrb	w8, [x1]
    cbz	w8, .LBB2_4
// %bb.1:                               // %next.71.preheader
    mov	x20, x1
    mov	x21, x0
    mov	w19, #1                         // =0x1
.LBB2_2:                                // %next.71
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x21
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB2_5
// %bb.3:                               // %next.78
                                        //   in Loop: Header=BB2_2 Depth=1
    mov	x0, x20
    bl	strlen
    add	x20, x20, x0
    ldrb	w8, [x20, #1]!
    cbnz	w8, .LBB2_2
.LBB2_4:
    mov	x19, xzr
.LBB2_5:                                // %common.ret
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
    .def	asmx_lower_rv32_pointer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_lower_rv32_pointer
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
    .globl	asmx_lower_rv32_pointer
    .p2align	2
asmx_lower_rv32_pointer:                // @asmx_lower_rv32_pointer
.seh_proc asmx_lower_rv32_pointer
// %bb.0:                               // %entry
    sub	sp, sp, #112
    .seh_stackalloc	112
    stp	x19, x20, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x19, 16
    stp	x21, x22, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x21, 32
    stp	x23, x24, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x23, 48
    stp	x25, x26, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x25, 64
    stp	x27, x28, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x27, 80
    str	x30, [sp, #96]                  // 8-byte Spill
    .seh_save_reg	x30, 96
    str	d8, [sp, #104]                  // 8-byte Spill
    .seh_save_freg	d8, 104
    .seh_endprologue
    cbz	x4, .LBB3_17
// %bb.1:                               // %next.96
    ldr	x23, [x2]
    mov	x19, x1
    mov	x20, x0
    adrp	x1, rv32_pointer_ret
    add	x1, x1, :lo12:rv32_pointer_ret
    mov	x21, x5
    mov	x0, x23
    mov	x26, x4
    mov	x25, x3
    mov	x22, x2
    bl	asmx_streq
    ldr	x8, [x21, #168]
    cbz	x0, .LBB3_5
// %bb.2:                               // %bb.returning
    cmp	x25, #1
    b.ne	.LBB3_6
// %bb.3:                               // %next.267
    cbz	x8, .LBB3_16
.LBB3_4:                                // %bb.finished
    movi	v0.2d, #0000000000000000
    mov	x24, xzr
    str	d0, [x21, #168]
    b	.LBB3_18
.LBB3_5:                                // %next.108
    str	x19, [sp, #8]                   // 8-byte Spill
    cbz	x8, .LBB3_7
.LBB3_6:                                // %bb.invalid
    mov	x24, #-1                        // =0xffffffffffffffff
    b	.LBB3_18
.LBB3_7:                                // %bb.next.preheader
    cmp	x25, #2
    b.lo	.LBB3_17
// %bb.8:                               // %next.115.preheader
    movi	d8, #0x0000000000ffff
    mov	x24, xzr
    add	x27, x22, #8
    mov	w28, #12664                     // =0x3178
    mov	w19, #1                         // =0x1
    b	.LBB3_10
.LBB3_9:                                // %bb.advance
                                        //   in Loop: Header=BB3_10 Depth=1
    add	x19, x19, #1
    add	x27, x27, #8
    cmp	x25, x19
    b.eq	.LBB3_19
.LBB3_10:                               // %next.115
                                        // =>This Inner Loop Header: Depth=1
    ldr	x0, [x27]
    bl	asmx_rv_register
    cbz	x0, .LBB3_9
// %bb.11:                              // %next.40.i
                                        //   in Loop: Header=BB3_10 Depth=1
    ldr	h0, [x0]
    and	v0.8b, v0.8b, v8.8b
    fmov	x8, d0
    cmp	x8, x28
    b.ne	.LBB3_9
// %bb.12:                              // %next.46.i
                                        //   in Loop: Header=BB3_10 Depth=1
    ldrb	w8, [x0, #2]
    sub	x8, x8, #48
    cmp	x8, #7
    b.hi	.LBB3_9
// %bb.13:                              // %next.54.i
                                        //   in Loop: Header=BB3_10 Depth=1
    lsr	x8, x26, x8
    tbz	w8, #0, .LBB3_9
// %bb.14:                              // %next.127
                                        //   in Loop: Header=BB3_10 Depth=1
    cmp	x19, #63
    b.hi	.LBB3_6
// %bb.15:                              // %next.131
                                        //   in Loop: Header=BB3_10 Depth=1
    mov	w8, #1                          // =0x1
    lsl	x8, x8, x19
    orr	x24, x8, x24
    b	.LBB3_9
.LBB3_16:                               // %next.269
    ldr	x8, [x21, #152]
    cmp	x8, #6
    b.ne	.LBB3_26
.LBB3_17:
    mov	x24, xzr
.LBB3_18:                               // %common.ret
    mov	x0, x24
    .seh_startepilogue
    ldr	d8, [sp, #104]                  // 8-byte Reload
    .seh_save_freg	d8, 104
    ldr	x30, [sp, #96]                  // 8-byte Reload
    .seh_save_reg	x30, 96
    ldp	x27, x28, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x27, 80
    ldp	x25, x26, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x25, 64
    ldp	x23, x24, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x23, 48
    ldp	x21, x22, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x21, 32
    ldp	x19, x20, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x19, 16
    add	sp, sp, #112
    .seh_stackalloc	112
    .seh_endepilogue
    ret
.LBB3_19:                               // %bb.classify
    cmp	x24, #9
    b.le	.LBB3_27
// %bb.20:                              // %bb.classify
    cmp	x24, #10
    b.eq	.LBB3_31
// %bb.21:                              // %bb.classify
    cmp	x24, #34
    b.eq	.LBB3_36
// %bb.22:                              // %bb.classify
    cmp	x24, #32
    b.ne	.LBB3_6
// %bb.23:                              // %bb.memory
    cmp	x25, #7
    b.ne	.LBB3_6
// %bb.24:                              // %next.143
    adrp	x1, rv32_pointer_loads
    add	x1, x1, :lo12:rv32_pointer_loads
    mov	x0, x23
    bl	rv32_pointer_operation
    cbnz	x0, .LBB3_17
// %bb.25:                              // %next.151
    adrp	x1, rv32_pointer_stores
    add	x1, x1, :lo12:rv32_pointer_stores
    mov	x0, x23
    bl	rv32_pointer_operation
    cbnz	x0, .LBB3_17
    b	.LBB3_6
.LBB3_26:                               // %next.275
    cmp	x8, #1
    mov	w8, #3                          // =0x3
    csinc	x8, x8, xzr, eq
    tst	x8, x26
    b.ne	.LBB3_6
    b	.LBB3_4
.LBB3_27:                               // %bb.classify
    cbz	x24, .LBB3_18
// %bb.28:                              // %bb.classify
    cmp	x24, #2
    b.ne	.LBB3_6
// %bb.29:                              // %bb.check_move
    cmp	x25, #4
    b.ne	.LBB3_6
// %bb.30:                              // %next.163
    adrp	x1, rv32_pointer_mov
    add	x1, x1, :lo12:rv32_pointer_mov
    mov	x0, x23
    bl	asmx_streq
    cbnz	x0, .LBB3_38
    b	.LBB3_6
.LBB3_31:                               // %bb.advance_pointer
    cmp	x25, #6
    b.ne	.LBB3_6
// %bb.32:                              // %next.209
    adrp	x1, rv32_pointer_addi
    add	x1, x1, :lo12:rv32_pointer_addi
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB3_6
// %bb.33:                              // %next.217
    ldr	x0, [x22, #8]
    bl	asmx_rv_register
    ldr	x8, [x22, #24]
    mov	x21, x0
    mov	x0, x8
    bl	asmx_rv_register
    cmp	x0, x21
    b.ne	.LBB3_6
// %bb.34:                              // %next.232
    ldr	x0, [x22, #40]
    ldr	x1, [sp, #8]                    // 8-byte Reload
    bl	asmx_literal
    cbz	x0, .LBB3_6
// %bb.35:                              // %next.241
    ldr	x2, [sp, #8]                    // 8-byte Reload
    adrp	x10, .LCPI3_0
    dup	v0.2d, x21
    ldr	q3, [x10, :lo12:.LCPI3_0]
    adrp	x10, .LCPI3_3
    adrp	x1, rv32_pointer_add
    add	x1, x1, :lo12:rv32_pointer_add
    ldr	x8, [x2]
    ldr	q6, [x10, :lo12:.LCPI3_3]
    ushl	v7.2d, v0.2d, v3.2d
    mov	x0, x20
    mov	x3, xzr
    fmov	d1, x8
    sbfx	x9, x8, #0, #12
    adrp	x8, .LCPI3_1
    ldr	q4, [x8, :lo12:.LCPI3_1]
    dup	v2.2d, x9
    mov	v1.d[1], x9
    adrp	x9, .LCPI3_2
    ldr	q5, [x9, :lo12:.LCPI3_2]
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v16.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    ushl	v5.2d, v0.2d, v5.2d
    ushl	v1.2d, v1.2d, v4.2d
    ushl	v4.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v2.4s, v2.4s, v16.4s
    uzp1	v1.4s, v1.4s, v3.4s
    uzp1	v0.4s, v0.4s, v5.4s
    uzp1	v3.4s, v4.4s, v7.4s
    uzp1	v1.8h, v1.8h, v2.8h
    uzp1	v0.8h, v3.8h, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    stp	d1, d0, [x2]
    bl	asmx_render
    mov	w24, #1                         // =0x1
    b	.LBB3_18
.LBB3_36:                               // %bb.check_load
    cmp	x25, #7
    b.ne	.LBB3_6
// %bb.37:                              // %next.175
    adrp	x1, rv32_pointer_loads
    add	x1, x1, :lo12:rv32_pointer_loads
    mov	x0, x23
    bl	rv32_pointer_operation
    cbz	x0, .LBB3_6
.LBB3_38:                               // %bb.finish_scalar
    ldr	x8, [x21, #152]
    cmp	x8, #2
    b.ne	.LBB3_6
// %bb.39:                              // %next.189
    ldr	x0, [x22, #8]
    bl	asmx_rv_register
    cbz	x0, .LBB3_6
// %bb.40:                              // %next.196
    movi	d0, #0x000000ffffffff
    ldr	s1, [x0]
    and	v0.8b, v1.8b, v0.8b
    fmov	x8, d0
    sub	x8, x8, #771, lsl #12           // =3158016
    cmp	x8, #376
    b.ne	.LBB3_6
// %bb.41:                              // %next.202
    mov	w8, #1                          // =0x1
    mov	x24, xzr
    str	x8, [x21, #168]
    b	.LBB3_18
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	rv32_pointer_addi               // @rv32_pointer_addi
rv32_pointer_addi:
    .asciz	"addi"

    .globl	rv32_pointer_mov                // @rv32_pointer_mov
rv32_pointer_mov:
    .asciz	"mv"

    .globl	rv32_pointer_ret                // @rv32_pointer_ret
rv32_pointer_ret:
    .asciz	"ret"

    .globl	rv32_pointer_add                // @rv32_pointer_add
rv32_pointer_add:
    .asciz	"    add #b, #b, #0\n"

    .globl	rv32_pointer_loads              // @rv32_pointer_loads
rv32_pointer_loads:
    .asciz	"lw\000lh\000lhu\000lb\000lbu\000"

    .globl	rv32_pointer_stores             // @rv32_pointer_stores
rv32_pointer_stores:
    .asciz	"sw\000sh\000sb\000"

