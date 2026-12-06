    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	emit_call_text;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	emit_call_text                  // -- Begin function emit_call_text
    .p2align	2
emit_call_text:                         // @emit_call_text
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    mov	x8, x0
    mov	x0, x1
    mov	x1, x8
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    ret
                                        // -- End function
    .def	asmx_emit_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_call
.LCPI1_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI1_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI1_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI1_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_emit_call
    .p2align	2
asmx_emit_call:                         // @asmx_emit_call
.seh_proc asmx_emit_call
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
    .seh_endprologue
    mov	x20, x2
    mov	x19, x3
    cbz	x2, .LBB1_9
// %bb.1:
    mov	w27, #2                         // =0x2
    mov	w8, #8                          // =0x8
.LBB1_2:                                // %bb.signature
    subs	x25, x1, x27
    cset	w9, lo
    orr	w9, w1, w9
    tbnz	w9, #0, .LBB1_12
// %bb.3:                               // %next.42
    ldr	x24, [x8, x0]
    mov	x28, x0
    add	x1, x19, #112
    mov	x23, x4
    mov	x22, x5
    mov	x21, x6
    mov	x0, x24
    mov	x26, x7
    bl	asmx_find_contract
    cbz	x0, .LBB1_13
// %bb.4:                               // %next.58
    ldr	x8, [x0]
    cmp	x8, #6
    cset	w8, eq
    cmp	x20, x8
    b.ne	.LBB1_13
// %bb.5:                               // %next.67
    ldr	x1, [x0, #8]
    cmp	x1, x25, lsr #1
    b.ne	.LBB1_13
// %bb.6:                               // %next.79
    mov	x25, x0
    add	x3, x19, #104
    add	x4, x19, #120
    mov	x0, x24
    mov	w2, wzr
                                        // kill: def $w1 killed $w1 killed $x1
    bl	asmx_reference_function
    cbz	w0, .LBB1_12
// %bb.7:                               // %next.91
    ldr	x8, [sp, #112]
    add	x0, x28, x27, lsl #3
    cbz	x20, .LBB1_15
// %bb.8:
    mov	x3, xzr
    b	.LBB1_16
.LBB1_9:                                // %next.21
    cmp	x1, #4
    b.lo	.LBB1_12
// %bb.10:                              // %next.25
    ldr	x8, [x0, #16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB1_12
// %bb.11:
    mov	w27, #4                         // =0x4
    mov	w8, #24                         // =0x18
    b	.LBB1_2
.LBB1_12:
    mov	w0, #1                          // =0x1
    b	.LBB1_14
.LBB1_13:                               // %bb.invalid_signature
    adrp	x8, .LCPI1_0
    dup	v0.2d, x24
    adrp	x9, .LCPI1_1
    adrp	x10, .LCPI1_2
    ldr	q1, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    ldr	q2, [x9, :lo12:.LCPI1_1]
    ldr	q3, [x10, :lo12:.LCPI1_2]
    ldr	q4, [x8, :lo12:.LCPI1_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	w0, #2                          // =0x2
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #128]
.LBB1_14:                               // %common.ret
    .seh_startepilogue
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
.LBB1_15:                               // %next.98
    ldr	x3, [x28, #8]
.LBB1_16:                               // %bb.emit
    mov	x1, x25
    mov	x2, x24
    mov	x4, x19
    mov	x5, x23
    mov	x6, x22
    mov	x7, x21
    stp	x26, x8, [sp]
    bl	asmx_emit_bound_call
    b	.LBB1_14
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_indirect_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_indirect_call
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
    .globl	asmx_emit_indirect_call
    .p2align	2
asmx_emit_indirect_call:                // @asmx_emit_indirect_call
.seh_proc asmx_emit_indirect_call
// %bb.0:                               // %entry
    sub	sp, sp, #176
    .seh_stackalloc	176
    stp	x19, x20, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x19, 80
    stp	x21, x22, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x21, 96
    stp	x23, x24, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x23, 112
    stp	x25, x26, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x25, 128
    stp	x27, x28, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x27, 144
    str	x30, [sp, #160]                 // 8-byte Spill
    .seh_save_reg	x30, 160
    .seh_endprologue
    cmp	x2, #0
    mov	w8, #4                          // =0x4
    mov	w9, #6                          // =0x6
    csel	x8, x9, x8, eq
    subs	x28, x1, x8
    cset	w9, lo
    orr	w9, w1, w9
    tbnz	w9, #0, .LBB2_10
// %bb.1:                               // %next.148
    cbz	x2, .LBB2_3
// %bb.2:
    mov	x19, xzr
    b	.LBB2_5
.LBB2_3:                                // %next.150
    ldr	x9, [x0, #16]
    ldrb	w9, [x9]
    cmp	w9, #44
    b.ne	.LBB2_10
// %bb.4:
    ldr	x19, [x0, #8]
.LBB2_5:                                // %bb.fetch
    lsl	x25, x8, #3
    add	x9, x0, x25
    ldur	x8, [x9, #-16]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB2_10
// %bb.6:                               // %next.178
    ldur	x8, [x9, #-24]
    ldur	x21, [x9, #-8]
    add	x1, x3, #112
    str	x0, [sp, #168]                  // 8-byte Spill
    mov	x23, x7
    mov	x24, x6
    mov	x0, x8
    mov	x20, x5
    mov	x26, x4
    mov	x27, x3
    mov	x22, x2
    bl	asmx_find_contract
    cbz	x0, .LBB2_10
// %bb.7:                               // %next.192
    ldr	x10, [x0, #8]
    cmp	x10, x28, lsr #1
    b.ne	.LBB2_10
// %bb.8:                               // %next.204
    ldr	x10, [x0]
    cmp	x10, #6
    cset	w10, eq
    cmp	x22, x10
    b.ne	.LBB2_10
// %bb.9:                               // %next.213
    mov	w22, #8624                      // =0x21b0
    mov	x2, x27
    mov	x3, x23
    add	x1, x20, x22
    mov	x28, x0
    mov	x0, x21
    bl	asmx_read_operand
    cbz	w0, .LBB2_12
.LBB2_10:                               // %common.ret
    mov	w0, #1                          // =0x1
.LBB2_11:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #160]                 // 8-byte Reload
    .seh_save_reg	x30, 160
    ldp	x27, x28, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x27, 144
    ldp	x25, x26, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x25, 128
    ldp	x23, x24, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x23, 112
    ldp	x21, x22, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x21, 96
    ldp	x19, x20, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x19, 80
    add	sp, sp, #176
    .seh_stackalloc	176
    .seh_endepilogue
    ret
.LBB2_12:                               // %next.226
    ldr	x21, [x27, #16]
    adrp	x11, .LCPI2_0
    adrp	x12, .LCPI2_1
    ldr	q1, [x11, :lo12:.LCPI2_0]
    adrp	x11, .LCPI2_3
    ldr	q2, [x12, :lo12:.LCPI2_1]
    add	x10, x21, #1
    ldr	q4, [x11, :lo12:.LCPI2_3]
    add	x3, x20, x22
    dup	v0.2d, x10
    adrp	x10, .LCPI2_2
    stp	q2, q1, [sp, #48]               // 32-byte Folded Spill
    ldr	q3, [x10, :lo12:.LCPI2_2]
    mov	w10, #8576                      // =0x2180
    mov	x0, x20
    add	x1, x20, x10
    mov	w2, #3                          // =0x3
    mov	x4, x21
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    stp	q4, q3, [sp, #16]               // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w5, #1                          // =0x1
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x27, #16]
    bl	asmx_render_cast
    ldr	x1, [x27, #8]
    mov	x0, x20
    bl	fputs
    ldr	x22, [sp, #168]                 // 8-byte Reload
    cmn	w0, #1
    b.eq	.LBB2_10
// %bb.13:                              // %next.255
    dup	v0.2d, x21
    ldp	q2, q1, [sp, #48]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #16]               // 32-byte Folded Reload
    mov	x8, x20
    mov	w10, #8704                      // =0x2200
    mov	x9, x26
    ldr	x26, [sp, #176]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    add	x0, x8, x10
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	w10, #8576                      // =0x2180
    adrp	x1, call_pointer
    add	x1, x1, :lo12:call_pointer
    add	x2, x8, x10
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x3, xzr
    mov	x21, x27
    uzp1	v0.4s, v0.4s, v3.4s
    mov	x27, x24
    mov	x24, x9
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8576]
    mov	x20, x28
    mov	x28, x23
    mov	x23, x8
    bl	asmx_render
    mov	w8, #8704                       // =0x2200
    add	x0, x25, x22
    mov	x1, x20
    add	x2, x23, x8
    mov	x3, x19
    mov	x4, x21
    mov	x5, x24
    mov	x6, x23
    mov	x7, x27
    stp	x28, x26, [sp]
    bl	asmx_emit_bound_call
    b	.LBB2_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_bound_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_bound_call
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
    .globl	asmx_emit_bound_call
    .p2align	2
asmx_emit_bound_call:                   // @asmx_emit_bound_call
.seh_proc asmx_emit_bound_call
// %bb.0:                               // %entry
    sub	sp, sp, #320
    .seh_stackalloc	320
    stp	x19, x20, [sp, #224]            // 16-byte Folded Spill
    .seh_save_regp	x19, 224
    stp	x21, x22, [sp, #240]            // 16-byte Folded Spill
    .seh_save_regp	x21, 240
    stp	x23, x24, [sp, #256]            // 16-byte Folded Spill
    .seh_save_regp	x23, 256
    stp	x25, x26, [sp, #272]            // 16-byte Folded Spill
    .seh_save_regp	x25, 272
    stp	x27, x28, [sp, #288]            // 16-byte Folded Spill
    .seh_save_regp	x27, 288
    str	x30, [sp, #304]                 // 8-byte Spill
    .seh_save_reg	x30, 304
    str	d8, [sp, #312]                  // 8-byte Spill
    .seh_save_freg	d8, 312
    .seh_endprologue
    ldp	x8, x9, [sp, #320]
    mov	x19, x6
    mov	x21, x4
    mov	x27, x0
    str	x3, [sp, #8]                    // 8-byte Spill
    str	x2, [sp, #24]                   // 8-byte Spill
    str	x8, [sp, #152]                  // 8-byte Spill
    ldp	x8, x10, [x1]
    stp	x5, x10, [sp, #128]             // 16-byte Folded Spill
    ldp	x10, x22, [x4]
    stp	x8, x1, [sp, #32]               // 16-byte Folded Spill
    stp	x9, x10, [sp, #72]              // 16-byte Folded Spill
    ldrb	w10, [x5]
    stp	x7, x10, [sp, #112]             // 16-byte Folded Spill
    ldrb	w10, [x5, #3]
    str	w10, [sp, #148]                 // 4-byte Spill
    ldrb	w10, [x2]
    str	w10, [sp, #20]                  // 4-byte Spill
    cbz	x9, .LBB3_2
// %bb.1:                               // %next.328
    mov	x0, x9
    bl	asmx_target_class
    mov	w8, w0
    str	x8, [sp, #64]                   // 8-byte Spill
    b	.LBB3_3
.LBB3_2:
    str	xzr, [sp, #64]                  // 8-byte Spill
.LBB3_3:                                // %bb.workspace
    ldr	x8, [sp, #136]                  // 8-byte Reload
    add	x28, x19, #2, lsl #12           // =8192
    mov	w25, #8576                      // =0x2180
    str	x22, [sp, #104]                 // 8-byte Spill
    cbz	x8, .LBB3_15
// %bb.4:                               // %next.344.lr.ph
    movi	v0.2d, #0000000000000000
    ldr	w11, [sp, #148]                 // 4-byte Reload
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	x20, [sp, #136]                 // 8-byte Reload
    add	x23, x19, #2, lsl #12           // =8192
    mov	v0.b[0], w11
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    str	q0, [sp, #208]                  // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI3_1]
    str	q0, [sp, #192]                  // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI3_2]
    str	q0, [sp, #176]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_3]
    ldr	x8, [sp, #40]                   // 8-byte Reload
    add	x26, x8, #16
    str	q0, [sp, #160]                  // 16-byte Spill
    b	.LBB3_6
.LBB3_5:                                // %bb.advance
                                        //   in Loop: Header=BB3_6 Depth=1
    subs	x20, x20, #1
    add	x26, x26, #8
    add	x23, x23, #8
    add	x27, x27, #16
    b.eq	.LBB3_15
.LBB3_6:                                // %next.344
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x27]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB3_43
// %bb.7:                               // %next.357
                                        //   in Loop: Header=BB3_6 Depth=1
    ldr	x24, [x26]
    ldr	x8, [x27, #8]
    cmp	x24, #6
    b.ls	.LBB3_13
// %bb.8:                               // %bb.vector_argument
                                        //   in Loop: Header=BB3_6 Depth=1
    ldr	x2, [x21, #16]
    ldp	q6, q3, [sp, #192]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #160]             // 32-byte Folded Reload
    mov	x0, x24
    add	x9, x2, #1
    dup	v0.2d, x2
    ldr	x4, [sp, #128]                  // 8-byte Reload
    dup	v1.2d, x9
    ldr	x5, [sp, #112]                  // 8-byte Reload
    ldr	x6, [sp, #152]                  // 8-byte Reload
    mov	x1, x8
    mov	x3, x21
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
    xtn	v8.8b, v0.8h
    str	d1, [x21, #16]
    str	d8, [x23]
    bl	asmx_send_vector
    cbnz	w0, .LBB3_43
// %bb.9:                               // %next.439
                                        //   in Loop: Header=BB3_6 Depth=1
    cmp	x24, #13
    b.lo	.LBB3_5
// %bb.10:                              // %next.439
                                        //   in Loop: Header=BB3_6 Depth=1
    ldr	w8, [sp, #148]                  // 4-byte Reload
    cbz	w8, .LBB3_5
// %bb.11:                              // %next.445
                                        //   in Loop: Header=BB3_6 Depth=1
    mov	x0, x24
    bl	asmx_llvm_type
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #192]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #160]              // 32-byte Folded Reload
    mov	w24, #8576                      // =0x2180
    add	x2, x19, x24
    mov	x0, x19
    adrp	x1, call_alloc_argument
    add	x1, x1, :lo12:call_alloc_argument
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    str	d8, [x19, #8576]
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, #8584]
    ldr	q0, [sp, #48]                   // 16-byte Reload
    str	d0, [x19, #8592]
    bl	asmx_render
    ldr	x1, [sp, #80]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_43
// %bb.12:                              // %next.473
                                        //   in Loop: Header=BB3_6 Depth=1
    add	x2, x19, x24
    mov	x0, x19
    adrp	x1, call_store_argument
    add	x1, x1, :lo12:call_store_argument
    mov	x3, xzr
    mov	w25, #8576                      // =0x2180
    bl	asmx_render
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB3_5
    b	.LBB3_43
.LBB3_13:                               // %next.370
                                        //   in Loop: Header=BB3_6 Depth=1
    mov	w22, #8624                      // =0x21b0
    ldr	x3, [sp, #152]                  // 8-byte Reload
    mov	x0, x8
    add	x1, x19, x22
    mov	x2, x21
    bl	asmx_read_operand
    cbnz	w0, .LBB3_43
// %bb.14:                              // %next.381
                                        //   in Loop: Header=BB3_6 Depth=1
    ldr	x4, [x21, #16]
    ldp	q6, q3, [sp, #192]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #160]             // 32-byte Folded Reload
    add	x1, x19, x25
    add	x8, x4, #1
    dup	v0.2d, x4
    add	x3, x19, x22
    dup	v1.2d, x8
    mov	x0, x19
    mov	x2, x24
    mov	w5, #1                          // =0x1
    mov	w24, #1                         // =0x1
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
    str	d1, [x21, #16]
    str	d0, [x23]
    bl	asmx_render_cast
    ldr	x22, [sp, #104]                 // 8-byte Reload
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB3_5
    b	.LBB3_44
.LBB3_15:                               // %bb.header
    ldr	x23, [sp, #32]                  // 8-byte Reload
    ldr	w8, [sp, #148]                  // 4-byte Reload
    cmp	x23, #12
    ccmp	w8, #0, #4, hi
    cset	w25, ne
    cmp	x23, #6
    b.ne	.LBB3_17
// %bb.16:                              // %bb.untyped_call
    ldr	w9, [sp, #20]                   // 4-byte Reload
    adrp	x8, call_void
    add	x8, x8, :lo12:call_void
    mov	w27, #8576                      // =0x2180
    ldr	x3, [sp, #24]                   // 8-byte Reload
    mov	x0, x19
    cmp	w9, #37
    adrp	x9, call_indirect_void
    add	x9, x9, :lo12:call_indirect_void
    csel	x1, x9, x8, eq
    add	x2, x19, x27
    bl	asmx_render
    mov	x24, xzr
    b	.LBB3_22
.LBB3_17:                               // %next.500
    ldr	x24, [x21, #16]
    adrp	x8, .LCPI3_0
    mov	w27, #8576                      // =0x2180
    ldr	q5, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_1
    add	x9, x24, #1
    ldr	q6, [x8, :lo12:.LCPI3_1]
    adrp	x8, .LCPI3_3
    dup	v0.2d, x9
    adrp	x9, .LCPI3_2
    ldr	q16, [x8, :lo12:.LCPI3_3]
    ldr	q7, [x9, :lo12:.LCPI3_2]
    dup	v1.2d, x24
    stp	q6, q5, [sp, #192]              // 32-byte Folded Spill
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    stp	q7, q16, [sp, #160]             // 32-byte Folded Spill
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x21, #16]
    str	d1, [x19, x27]
    tbz	w25, #0, .LBB3_20
// %bb.18:                              // %bb.hidden_result
    mov	x0, x23
    bl	asmx_llvm_type
    dup	v1.2d, x0
    ldp	q3, q2, [sp, #192]              // 32-byte Folded Reload
    ldp	q4, q5, [sp, #160]              // 32-byte Folded Reload
    movi	v0.2d, #0000000000000000
    ldr	w8, [sp, #148]                  // 4-byte Reload
    adrp	x1, call_alloc_result
    add	x1, x1, :lo12:call_alloc_result
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v3.2d, v1.2d, v3.2d
    add	x2, x19, x27
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    mov	x0, x19
    mov	v0.b[0], w8
    mov	x3, xzr
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v1.4s, v1.4s, v4.4s
    str	d0, [x19, #8592]
    uzp1	v1.8h, v2.8h, v1.8h
    xtn	v1.8b, v1.8h
    str	d1, [x19, #8584]
    bl	asmx_render
    ldr	x1, [sp, #80]                   // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_43
// %bb.19:                              // %next.588
    ldr	w9, [sp, #20]                   // 4-byte Reload
    adrp	x8, call_void
    add	x8, x8, :lo12:call_void
    ldr	x3, [sp, #24]                   // 8-byte Reload
    add	x2, x19, x27
    mov	x0, x19
    cmp	w9, #37
    adrp	x9, call_indirect_void
    add	x9, x9, :lo12:call_indirect_void
    csel	x1, x9, x8, eq
    bl	asmx_render
    adrp	x1, call_hidden_result
    add	x1, x1, :lo12:call_hidden_result
    add	x2, x19, x27
    mov	x3, xzr
    b	.LBB3_21
.LBB3_20:                               // %next.512
    mov	w8, #8608                       // =0x21a0
    ldp	x2, x3, [sp, #64]               // 16-byte Folded Reload
    add	x20, x19, x8
    mov	w8, #8608                       // =0x21a0
    ldr	x1, [sp, #120]                  // 8-byte Reload
    add	x4, x19, x8
    mov	x0, x23
    bl	asmx_llvm_contract
    ld1r	{ v0.2d }, [x20]
    dup	v1.2d, x0
    ldr	w9, [sp, #20]                   // 4-byte Reload
    ldp	q6, q5, [sp, #192]              // 32-byte Folded Reload
    adrp	x8, call_result
    add	x8, x8, :lo12:call_result
    ldp	q7, q16, [sp, #160]             // 32-byte Folded Reload
    cmp	w9, #37
    adrp	x9, call_indirect_result
    add	x9, x9, :lo12:call_indirect_result
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    ldr	x3, [sp, #24]                   // 8-byte Reload
    uzp1	v2.4s, v3.4s, v2.4s
    csel	x1, x9, x8, eq
    add	x2, x19, x27
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    mov	x0, x19
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8584]
    str	d1, [x19, #8592]
.LBB3_21:                               // %bb.parameters
    bl	asmx_render
.LBB3_22:                               // %bb.parameters
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_43
// %bb.23:                              // %next.604
    ldp	x9, x8, [sp, #128]              // 16-byte Folded Reload
    str	x24, [sp, #24]                  // 8-byte Spill
    strb	wzr, [x9, #2]
    cbz	x8, .LBB3_38
// %bb.24:                              // %next.613.lr.ph
    ldr	x8, [sp, #40]                   // 8-byte Reload
    movi	v0.2d, #0000000000000000
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    mov	x26, xzr
    add	x20, x8, #16
    adrp	x8, .LCPI3_0
    ldr	q1, [x8, :lo12:.LCPI3_0]
    ldr	w8, [sp, #148]                  // 4-byte Reload
    mov	v0.b[0], w8
    adrp	x8, .LCPI3_3
    str	q1, [sp, #208]                  // 16-byte Spill
    str	q0, [sp, #80]                   // 16-byte Spill
    ldr	q0, [x9, :lo12:.LCPI3_1]
    str	q0, [sp, #192]                  // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI3_2]
    str	q0, [sp, #176]                  // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI3_3]
    mov	w8, #8616                       // =0x21a8
    add	x8, x19, x8
    str	q0, [sp, #160]                  // 16-byte Spill
    str	x8, [sp, #48]                   // 8-byte Spill
    b	.LBB3_28
.LBB3_25:                               // %bb.native_parameter
                                        //   in Loop: Header=BB3_28 Depth=1
    ldp	x2, x3, [sp, #64]               // 16-byte Folded Reload
    mov	w8, #8608                       // =0x21a0
    ldr	x1, [sp, #120]                  // 8-byte Reload
    add	x4, x19, x8
    mov	x27, x0
    mov	x0, x24
    bl	asmx_llvm_contract
    ldr	x9, [sp, #48]                   // 8-byte Reload
    mov	x8, x0
    mov	x0, x27
    dup	v1.2d, x8
    ldp	q6, q3, [sp, #192]              // 32-byte Folded Reload
    ld1r	{ v0.2d }, [x9]
    ldp	q16, q7, [sp, #160]             // 32-byte Folded Reload
    mov	w27, #8576                      // =0x2180
    adrp	x1, call_scalar_operand
    add	x1, x1, :lo12:call_scalar_operand
    ushl	v4.2d, v1.2d, v6.2d
    ushl	v2.2d, v0.2d, v3.2d
    ushl	v3.2d, v1.2d, v3.2d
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
    str	d1, [x19, #8584]
    str	d0, [x19, #8592]
.LBB3_26:                               // %bb.render_parameter
                                        //   in Loop: Header=BB3_28 Depth=1
    add	x2, x19, x27
    mov	x3, xzr
    mov	x25, x23
    bl	asmx_render
    mov	x0, x19
    mov	x1, x22
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_43
.LBB3_27:                               // %bb.next_parameter
                                        //   in Loop: Header=BB3_28 Depth=1
    ldr	x8, [sp, #136]                  // 8-byte Reload
    add	x26, x26, #1
    add	x20, x20, #8
    add	x28, x28, #8
    cmp	x8, x26
    b.eq	.LBB3_38
.LBB3_28:                               // %next.613
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [sp, #120]                  // 8-byte Reload
    ldr	x27, [x28]
    ldr	x24, [x20]
    cmp	w8, #3
    b.ne	.LBB3_32
// %bb.29:                              // %next.625
                                        //   in Loop: Header=BB3_28 Depth=1
    cmp	x24, #6
    b.ls	.LBB3_31
// %bb.30:                              // %bb.n64_parameter
                                        //   in Loop: Header=BB3_28 Depth=1
    ldr	x3, [sp, #128]                  // 8-byte Reload
    ldr	x4, [sp, #112]                  // 8-byte Reload
    mov	x0, x22
    mov	x1, x27
    mov	x2, x26
    bl	asmx_n64_argument
    mov	w27, #8576                      // =0x2180
    cbz	w0, .LBB3_27
    b	.LBB3_43
.LBB3_31:                               // %next.629
                                        //   in Loop: Header=BB3_28 Depth=1
    ldr	x9, [sp, #128]                  // 8-byte Reload
    ldrb	w8, [x9, #2]
    add	w8, w8, #1
    strb	w8, [x9, #2]
.LBB3_32:                               // %bb.ordinary
                                        //   in Loop: Header=BB3_28 Depth=1
    mov	x23, x25
    orr	x8, x26, x25
    cbz	x8, .LBB3_34
// %bb.33:                              // %next.642
                                        //   in Loop: Header=BB3_28 Depth=1
    mov	w25, #8576                      // =0x2180
    mov	x0, x19
    adrp	x1, call_comma
    add	x1, x1, :lo12:call_comma
    add	x2, x19, x25
    mov	x3, xzr
    bl	asmx_render
    b	.LBB3_35
.LBB3_34:                               //   in Loop: Header=BB3_28 Depth=1
    mov	x0, x19
    mov	w25, #8576                      // =0x2180
.LBB3_35:                               // %bb.parameter_type
                                        //   in Loop: Header=BB3_28 Depth=1
    dup	v0.2d, x27
    ldp	q2, q1, [sp, #192]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #160]              // 32-byte Folded Reload
    cmp	x24, #13
    mov	w27, #8576                      // =0x2180
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, x25]
    b.lo	.LBB3_25
// %bb.36:                              // %bb.parameter_type
                                        //   in Loop: Header=BB3_28 Depth=1
    ldr	w8, [sp, #148]                  // 4-byte Reload
    cbz	w8, .LBB3_25
// %bb.37:                              // %next.660
                                        //   in Loop: Header=BB3_28 Depth=1
    ldr	q0, [sp, #80]                   // 16-byte Reload
    adrp	x1, call_wide_operand
    add	x1, x1, :lo12:call_wide_operand
    str	d0, [x19, #8584]
    b	.LBB3_26
.LBB3_38:                               // %bb.close
    adrp	x0, call_close
    add	x0, x0, :lo12:call_close
    mov	x1, x22
    bl	fputs
    ldr	x20, [sp, #32]                  // 8-byte Reload
    cmn	w0, #1
    cset	w24, eq
    cmp	x20, #6
    csinc	w8, w24, wzr, ne
    tbnz	w8, #0, .LBB3_44
// %bb.39:                              // %next.724
    ldr	x23, [sp, #24]                  // 8-byte Reload
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    dup	v0.2d, x23
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    mov	w22, #8624                      // =0x21b0
    adrp	x1, call_temporary
    add	x1, x1, :lo12:call_temporary
    add	x0, x19, x22
    add	x2, x19, x27
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, x27]
    bl	asmx_render
    cmp	x20, #6
    b.ls	.LBB3_41
// %bb.40:                              // %bb.receive_vector
    ldr	x8, [sp, #152]                  // 8-byte Reload
    ldr	x1, [sp, #8]                    // 8-byte Reload
    add	x2, x19, x22
    ldr	x6, [sp, #128]                  // 8-byte Reload
    ldr	x7, [sp, #112]                  // 8-byte Reload
    mov	x0, x20
    mov	x3, x23
    mov	x4, xzr
    mov	x5, x21
    str	x8, [sp, #320]
    .seh_startepilogue
    ldr	d8, [sp, #312]                  // 8-byte Reload
    .seh_save_freg	d8, 312
    ldr	x30, [sp, #304]                 // 8-byte Reload
    .seh_save_reg	x30, 304
    ldp	x27, x28, [sp, #288]            // 16-byte Folded Reload
    .seh_save_regp	x27, 288
    ldp	x25, x26, [sp, #272]            // 16-byte Folded Reload
    .seh_save_regp	x25, 272
    ldp	x23, x24, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x23, 256
    ldp	x21, x22, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x21, 240
    ldp	x19, x20, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x19, 224
    add	sp, sp, #320
    .seh_stackalloc	320
    .seh_endepilogue
    b	asmx_receive_vector
.LBB3_41:                               // %next.740
    add	x1, x19, x27
    add	x3, x19, x22
    mov	x0, x19
    mov	x2, x20
    mov	x4, x23
    mov	x5, xzr
    bl	asmx_render_cast
    ldr	x20, [sp, #8]                   // 8-byte Reload
    ldr	x2, [sp, #152]                  // 8-byte Reload
    mov	x24, x0
    mov	x1, x21
    mov	x0, x20
    bl	asmx_write_register
    cbz	x0, .LBB3_43
// %bb.42:                              // %next.761
    adrp	x1, call_assign_result
    add	x1, x1, :lo12:call_assign_result
    add	x2, x19, x27
    mov	x0, x24
    mov	x3, x20
    bl	asmx_render
    ldr	x1, [sp, #104]                  // 8-byte Reload
    mov	x0, x19
    bl	fputs
    cmn	w0, #1
    cset	w24, eq
    b	.LBB3_44
.LBB3_43:
    mov	w24, #1                         // =0x1
.LBB3_44:                               // %common.ret
    mov	w0, w24
    .seh_startepilogue
    ldr	d8, [sp, #312]                  // 8-byte Reload
    .seh_save_freg	d8, 312
    ldr	x30, [sp, #304]                 // 8-byte Reload
    .seh_save_reg	x30, 304
    ldp	x27, x28, [sp, #288]            // 16-byte Folded Reload
    .seh_save_regp	x27, 288
    ldp	x25, x26, [sp, #272]            // 16-byte Folded Reload
    .seh_save_regp	x25, 272
    ldp	x23, x24, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x23, 256
    ldp	x21, x22, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x21, 240
    ldp	x19, x20, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x19, 224
    add	sp, sp, #320
    .seh_stackalloc	320
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	call_result                     // @call_result
call_result:
    .asciz	"  %call.#0 = call #b#c @#s("

    .globl	call_void                       // @call_void
call_void:
    .asciz	"  call void @#s("

    .globl	call_indirect_result            // @call_indirect_result
call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("

    .globl	call_indirect_void              // @call_indirect_void
call_indirect_void:
    .asciz	"  call void #s("

    .globl	call_pointer                    // @call_pointer
call_pointer:
    .asciz	"%out.#0"

    .globl	call_temporary                  // @call_temporary
call_temporary:
    .asciz	"%call.#0"

    .globl	call_scalar_operand             // @call_scalar_operand
call_scalar_operand:
    .asciz	"#b#c %out.#0"

    .globl	call_wide_operand               // @call_wide_operand
call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"

    .globl	call_alloc_argument             // @call_alloc_argument
call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"

    .globl	call_alloc_result               // @call_alloc_result
call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"

    .globl	call_store_argument             // @call_store_argument
call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"

    .globl	call_hidden_result              // @call_hidden_result
call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"

    .globl	call_assign_result              // @call_assign_result
call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	call_comma                      // @call_comma
call_comma:
    .asciz	", "

    .globl	call_close                      // @call_close
call_close:
    .asciz	")\n"

