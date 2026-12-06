    .file	"<stdin>"
    .text
    .globl	function_write                  // -- Begin function function_write
    .p2align	2
    .type	function_write,@function
function_write:                         // @function_write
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
.Lfunc_end0:
    .size	function_write, .Lfunc_end0-function_write
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_begin_function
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
.LCPI1_4:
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
    .globl	asmx_begin_function
    .p2align	2
    .type	asmx_begin_function,@function
asmx_begin_function:                    // @asmx_begin_function
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #288
    stp	x29, x30, [sp, #192]            // 16-byte Folded Spill
    stp	x28, x27, [sp, #208]            // 16-byte Folded Spill
    stp	x26, x25, [sp, #224]            // 16-byte Folded Spill
    stp	x24, x23, [sp, #240]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #256]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #272]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 288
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
    ldp	x24, x20, [x0]
    mov	x25, x0
    ldr	x28, [x0, #16]
    stp	x1, x6, [sp, #72]               // 16-byte Folded Spill
    mov	x27, x4
    mov	x23, x3
    mov	x21, x2
    add	x3, x2, #104
    add	x4, x2, #120
    mov	x0, x28
    mov	w1, w24
    mov	w2, #1                          // =0x1
    mov	x22, x7
    mov	x19, x5
    mov	w29, #1                         // =0x1
    bl	asmx_reference_function
    cbz	w0, .LBB1_36
// %bb.1:                               // %next.40
    ldr	x26, [x21]
    ldrb	w29, [x23]
    ldrb	w8, [x23, #3]
    str	x21, [sp, #40]                  // 8-byte Spill
    str	w8, [sp, #176]                  // 4-byte Spill
    str	x27, [sp, #96]                  // 8-byte Spill
    cbz	x27, .LBB1_3
// %bb.2:                               // %next.48
    mov	x0, x27
    bl	asmx_target_class
    mov	w8, w0
    str	x8, [sp, #88]                   // 8-byte Spill
    b	.LBB1_4
.LBB1_3:
    str	xzr, [sp, #88]                  // 8-byte Spill
.LBB1_4:                                // %bb.output
    ldr	w8, [sp, #176]                  // 4-byte Reload
    cmp	x20, #12
    ccmp	w8, #0, #4, hi
    mov	w8, #8224                       // =0x2020
    cset	w27, ne
    b.eq	.LBB1_6
// %bb.5:
    adrp	x0, :got:function_void
    adrp	x8, :got:function_empty
    ldr	x0, [x0, :got_lo12:function_void]
    ldr	x8, [x8, :got_lo12:function_empty]
    b	.LBB1_7
.LBB1_6:                                // %next.66
    ldp	x2, x3, [sp, #88]               // 16-byte Folded Reload
    add	x4, x19, x8
    mov	x0, x20
    mov	x1, x29
    mov	w21, #8224                      // =0x2020
    bl	asmx_llvm_contract
    ldr	x8, [x19, x21]
.LBB1_7:                                // %bb.function_header_text
    adrp	x9, :got:function_declare
    adrp	x10, :got:function_define
    dup	v0.2d, x8
    ldr	x9, [x9, :got_lo12:function_declare]
    ldr	x10, [x10, :got_lo12:function_define]
    ldr	x11, [sp, #72]                  // 8-byte Reload
    adrp	x8, .LCPI1_0
    dup	v2.2d, x0
    adrp	x1, :got:function_header
    cmp	x11, #0
    ldr	q17, [x8, :lo12:.LCPI1_0]
    adrp	x8, .LCPI1_3
    csel	x9, x10, x9, eq
    adrp	x10, .LCPI1_1
    ldr	q20, [x8, :lo12:.LCPI1_3]
    dup	v1.2d, x9
    adrp	x9, .LCPI1_2
    ldr	q18, [x10, :lo12:.LCPI1_1]
    ldr	q19, [x9, :lo12:.LCPI1_2]
    ushl	v3.2d, v0.2d, v17.2d
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v4.2d, v0.2d, v18.2d
    stp	q18, q17, [sp, #144]            // 32-byte Folded Spill
    mov	x0, x19
    ushl	v5.2d, v1.2d, v17.2d
    ushl	v6.2d, v1.2d, v18.2d
    ushl	v7.2d, v0.2d, v19.2d
    ushl	v0.2d, v0.2d, v20.2d
    ushl	v16.2d, v1.2d, v19.2d
    ushl	v1.2d, v1.2d, v20.2d
    ushl	v17.2d, v2.2d, v17.2d
    ushl	v18.2d, v2.2d, v18.2d
    stp	q20, q19, [sp, #112]            // 32-byte Folded Spill
    ushl	v19.2d, v2.2d, v19.2d
    ushl	v2.2d, v2.2d, v20.2d
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v4.4s, v6.4s, v5.4s
    uzp1	v5.4s, v18.4s, v17.4s
    mov	x3, x28
    uzp1	v2.4s, v2.4s, v19.4s
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v1.8h, v4.8h, v1.8h
    uzp1	v2.8h, v5.8h, v2.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    str	d0, [x19, #8208]
    str	d1, [x19, #8200]
    str	d2, [x19, #8216]
    ldr	x1, [x1, :got_lo12:function_header]
    bl	asmx_render
    cbz	x27, .LBB1_9
// %bb.8:                               // %next.108
    mov	x21, x0
    mov	x0, x20
    bl	asmx_llvm_type
    dup	v1.2d, x0
    ldp	q3, q2, [sp, #144]              // 32-byte Folded Reload
    ldp	q5, q4, [sp, #112]              // 32-byte Folded Reload
    movi	v0.2d, #0000000000000000
    ldr	w8, [sp, #176]                  // 4-byte Reload
    adrp	x1, :got:function_wide_result
    add	x2, x19, #2, lsl #12            // =8192
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v3.2d, v1.2d, v3.2d
    mov	x0, x21
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    mov	x3, xzr
    mov	v0.b[0], w8
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v1.4s, v1.4s, v4.4s
    str	d0, [x19, #8192]
    uzp1	v1.8h, v2.8h, v1.8h
    xtn	v1.8b, v1.8h
    str	d1, [x19, #8200]
    ldr	x1, [x1, :got_lo12:function_wide_result]
    bl	asmx_render
.LBB1_9:                                // %bb.finish_header
    mov	x0, x19
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB1_35
// %bb.10:                              // %next.133
    stp	x22, x25, [sp, #24]             // 16-byte Folded Spill
    str	x23, [sp, #104]                 // 8-byte Spill
    strb	wzr, [x23, #2]
    cbz	x24, .LBB1_24
// %bb.11:                              // %next.142.lr.ph
    movi	v0.2d, #0000000000000000
    ldr	w8, [sp, #176]                  // 4-byte Reload
    ldr	x9, [sp, #32]                   // 8-byte Reload
    mov	x20, xzr
    add	x22, x9, #24
    mov	v0.b[0], w8
    mov	w8, #8232                       // =0x2028
    add	x25, x19, x8
    str	q0, [sp, #48]                   // 16-byte Spill
    b	.LBB1_15
.LBB1_12:                               // %bb.direct
                                        //   in Loop: Header=BB1_15 Depth=1
    ldp	x2, x3, [sp, #88]               // 16-byte Folded Reload
    mov	w8, #8224                       // =0x2020
    add	x4, x19, x8
    mov	x0, x23
    mov	x1, x29
    bl	asmx_llvm_contract
    ld1r	{ v0.2d }, [x25]
    dup	v1.2d, x0
    adrp	x1, :got:function_parameter
    ldp	q6, q3, [sp, #144]              // 32-byte Folded Reload
    ldp	q16, q7, [sp, #112]             // 32-byte Folded Reload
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
    str	d1, [x19, #8200]
    str	d0, [x19, #8208]
    ldr	x1, [x1, :got_lo12:function_parameter]
.LBB1_13:                               // %bb.parameter_text
                                        //   in Loop: Header=BB1_15 Depth=1
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x21
    mov	x3, x28
    bl	asmx_render
    mov	x0, x19
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB1_35
.LBB1_14:                               // %bb.advance
                                        //   in Loop: Header=BB1_15 Depth=1
    add	x20, x20, #1
    add	x22, x22, #16
    cmp	x24, x20
    b.eq	.LBB1_24
.LBB1_15:                               // %next.142
                                        // =>This Inner Loop Header: Depth=1
    ldp	x28, x23, [x22]
    cmp	w29, #3
    b.ne	.LBB1_19
// %bb.16:                              // %next.155
                                        //   in Loop: Header=BB1_15 Depth=1
    cmp	x23, #6
    b.ls	.LBB1_18
// %bb.17:                              // %bb.n64_parameter
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	x3, [sp, #104]                  // 8-byte Reload
    ldr	x4, [sp, #80]                   // 8-byte Reload
    mov	x0, x26
    mov	x1, x28
    mov	x2, x20
    bl	asmx_n64_parameter
    cbz	w0, .LBB1_14
    b	.LBB1_35
.LBB1_18:                               // %next.159
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	x9, [sp, #104]                  // 8-byte Reload
    ldrb	w8, [x9, #2]
    add	w8, w8, #1
    strb	w8, [x9, #2]
.LBB1_19:                               // %bb.ordinary
                                        //   in Loop: Header=BB1_15 Depth=1
    orr	x8, x20, x27
    cbz	x8, .LBB1_21
// %bb.20:                              // %next.172
                                        //   in Loop: Header=BB1_15 Depth=1
    adrp	x1, :got:function_comma
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:function_comma]
    mov	x3, xzr
    bl	asmx_render
    mov	x21, x0
    cmp	x23, #13
    b.hs	.LBB1_22
    b	.LBB1_12
.LBB1_21:                               //   in Loop: Header=BB1_15 Depth=1
    mov	x21, x19
    cmp	x23, #13
    b.lo	.LBB1_12
.LBB1_22:                               // %bb.parameter_type
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	w8, [sp, #176]                  // 4-byte Reload
    cbz	w8, .LBB1_12
// %bb.23:                              // %next.187
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	q0, [sp, #48]                   // 16-byte Reload
    add	x8, x19, #2, lsl #12            // =8192
    adrp	x1, :got:function_wide_parameter
    str	d0, [x8]
    ldr	x1, [x1, :got_lo12:function_wide_parameter]
    b	.LBB1_13
.LBB1_24:                               // %bb.finish_parameters
    ldr	x8, [sp, #72]                   // 8-byte Reload
    cbz	x8, .LBB1_26
// %bb.25:                              // %bb.finish_declaration
    adrp	x0, :got:function_declaration_end
    mov	x1, x26
    ldr	x0, [x0, :got_lo12:function_declaration_end]
    bl	fputs
    cmn	w0, #1
    cset	w29, eq
    b	.LBB1_36
.LBB1_26:                               // %next.244
    bl	tmpfile
    cbz	x0, .LBB1_35
// %bb.27:                              // %next.247
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #144]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #112]              // 32-byte Folded Reload
    mov	x21, x0
    ldr	x20, [sp, #40]                  // 8-byte Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x0, x20, #48
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    bl	asmx_host_graph_block
    cbz	x0, .LBB1_35
// %bb.28:                              // %next.257
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #144]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #112]              // 32-byte Folded Reload
    adrp	x0, :got:function_entry
    mov	x1, x26
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    stp	d0, d0, [x20, #72]
    ldr	x0, [x0, :got_lo12:function_entry]
    bl	fputs
    cmn	w0, #1
    cset	w29, eq
    cmp	x24, #0
    csinc	w8, w29, wzr, ne
    tbnz	w8, #0, .LBB1_36
// %bb.29:                              // %next.276.lr.ph
    adrp	x8, .LCPI1_4
    adrp	x20, :got:function_argument
    adrp	x26, :got:function_argument_store
    ldr	q0, [x8, :lo12:.LCPI1_4]
    ldr	x20, [x20, :got_lo12:function_argument]
    mov	w22, #8240                      // =0x2030
    str	q0, [sp, #176]                  // 16-byte Spill
    ldr	x26, [x26, :got_lo12:function_argument_store]
    ldr	x8, [sp, #32]                   // 8-byte Reload
    add	x23, x8, #24
    b	.LBB1_32
.LBB1_30:                               // %bb.save_vector
                                        //   in Loop: Header=BB1_32 Depth=1
    ldr	x6, [sp, #104]                  // 8-byte Reload
    ldr	x7, [sp, #80]                   // 8-byte Reload
    add	x2, x19, x22
    ldr	x8, [sp, #24]                   // 8-byte Reload
    mov	x0, x27
    mov	x1, x25
    mov	x3, x28
    mov	w4, #1                          // =0x1
    mov	w29, #1                         // =0x1
    str	x8, [sp]
    bl	asmx_receive_vector
    cbnz	w0, .LBB1_36
.LBB1_31:                               // %bb.advance_save
                                        //   in Loop: Header=BB1_32 Depth=1
    mov	w29, wzr
    subs	x24, x24, #1
    add	x23, x23, #16
    b.eq	.LBB1_36
.LBB1_32:                               // %next.276
                                        // =>This Inner Loop Header: Depth=1
    ldp	x25, x27, [x23]
    add	x0, x19, x22
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x20
    mov	x3, x25
    bl	asmx_render
    ldr	x5, [sp, #40]                   // 8-byte Reload
    ldp	q5, q1, [sp, #112]              // 32-byte Folded Reload
    cmp	x27, #6
    ldr	x28, [x5, #16]
    add	x8, x28, #1
    dup	v0.2d, x8
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #144]              // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp, #176]                  // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	d0, [x5, #16]
    b.hi	.LBB1_30
// %bb.33:                              // %next.308
                                        //   in Loop: Header=BB1_32 Depth=1
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x25
    mov	x1, x5
    bl	asmx_write_register
    cbz	x0, .LBB1_35
// %bb.34:                              // %next.317
                                        //   in Loop: Header=BB1_32 Depth=1
    add	x1, x19, #2, lsl #12            // =8192
    add	x3, x19, x22
    mov	x0, x19
    mov	x2, x27
    mov	x4, x28
    mov	x5, xzr
    bl	asmx_render_cast
    add	x2, x19, #2, lsl #12            // =8192
    mov	x1, x26
    mov	x3, x25
    bl	asmx_render
    mov	x0, x19
    mov	x1, x21
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB1_31
.LBB1_35:
    mov	w29, #1                         // =0x1
.LBB1_36:                               // %common.ret
    mov	w0, w29
    ldp	x20, x19, [sp, #272]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #256]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #240]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #224]            // 16-byte Folded Reload
    ldp	x28, x27, [sp, #208]            // 16-byte Folded Reload
    ldp	x29, x30, [sp, #192]            // 16-byte Folded Reload
    add	sp, sp, #288
    ret
.Lfunc_end1:
    .size	asmx_begin_function, .Lfunc_end1-asmx_begin_function
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_emit_vector_return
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
    .globl	asmx_emit_vector_return
    .p2align	2
    .type	asmx_emit_vector_return,@function
asmx_emit_vector_return:                // @asmx_emit_vector_return
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #128
    stp	x30, x25, [sp, #64]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #80]             // 16-byte Folded Spill
    stp	x22, x21, [sp, #96]             // 16-byte Folded Spill
    stp	x20, x19, [sp, #112]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 128
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w24, -48
    .cfi_offset w25, -56
    .cfi_offset w30, -64
    ldr	x23, [x2, #16]
    adrp	x9, .LCPI2_0
    adrp	x10, .LCPI2_1
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    add	x8, x23, #1
    ldr	q4, [x9, :lo12:.LCPI2_3]
    mov	x21, x2
    dup	v0.2d, x8
    adrp	x8, .LCPI2_2
    stp	q2, q1, [sp, #32]               // 32-byte Folded Spill
    ldr	q3, [x8, :lo12:.LCPI2_2]
    mov	x24, x3
    mov	x20, x1
    mov	x19, x5
    mov	x22, x4
    mov	x1, x0
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    stp	q4, q3, [sp]                    // 32-byte Folded Spill
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x0, x20
    mov	x3, x21
    mov	x4, x24
    mov	x5, x6
    uzp1	v1.4s, v2.4s, v1.4s
    mov	x6, x7
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x2, #16]
    mov	x2, x23
    bl	asmx_send_vector
    cbz	w0, .LBB2_2
// %bb.1:
    mov	w0, #1                          // =0x1
    b	.LBB2_6
.LBB2_2:                                // %next.410
    ldr	x21, [x21, #8]
    ldrb	w25, [x24]
    ldrb	w24, [x24, #3]
    cbz	x22, .LBB2_4
// %bb.3:                               // %next.418
    mov	x0, x22
    bl	asmx_target_class
    mov	w2, w0
    b	.LBB2_5
.LBB2_4:
    mov	x2, xzr
.LBB2_5:                                // %bb.render
    mov	w8, #8224                       // =0x2020
    mov	x0, x20
    mov	x1, x25
    add	x4, x19, x8
    mov	x3, x22
    bl	asmx_llvm_contract
    dup	v0.2d, x23
    dup	v1.2d, x0
    adrp	x8, :got:function_vector_return
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    adrp	x9, :got:function_vector_indirect
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    cmp	w24, #0
    ldr	x8, [x8, :got_lo12:function_vector_return]
    ldr	x9, [x9, :got_lo12:function_vector_indirect]
    ccmp	x20, #12, #0, ne
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v4.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v6.2d, v1.2d, v6.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    csel	x1, x9, x8, hi
    uzp1	v2.4s, v3.4s, v2.4s
    add	x2, x19, #2, lsl #12            // =8192
    mov	x0, x19
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    mov	x3, xzr
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v2.8h, v0.8h
    movi	v2.2d, #0000000000000000
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    mov	v2.b[0], w24
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8192]
    str	d1, [x19, #8200]
    str	d2, [x19, #8208]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x21
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
.LBB2_6:                                // %common.ret
    ldp	x20, x19, [sp, #112]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #96]             // 16-byte Folded Reload
    ldp	x24, x23, [sp, #80]             // 16-byte Folded Reload
    ldp	x30, x25, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #128
    ret
.Lfunc_end2:
    .size	asmx_emit_vector_return, .Lfunc_end2-asmx_emit_vector_return
    .cfi_endproc
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          // -- Begin function asmx_finish_function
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
    .globl	asmx_finish_function
    .p2align	2
    .type	asmx_finish_function,@function
asmx_finish_function:                   // @asmx_finish_function
    .cfi_startproc
// %bb.0:                               // %entry
    cbz	x1, .LBB3_8
// %bb.1:                               // %next.479
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    ldr	x8, [x0, #96]
    cbnz	x8, .LBB3_10
// %bb.2:                               // %next.483
    mov	x21, x0
    add	x0, x0, #48
    mov	x19, x2
    bl	asmx_host_graph_validate
    cmp	x0, #1
    b.ne	.LBB3_9
// %bb.3:                               // %next.492
    ldr	x20, [x21, #8]
    adrp	x0, :got:function_end
    ldr	x0, [x0, :got_lo12:function_end]
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_10
// %bb.4:                               // %next.502
    mov	x0, x20
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbnz	w0, .LBB3_10
// %bb.5:                               // %next.509
    ldr	x1, [x21]
    mov	x0, x20
    mov	x2, x19
    mov	w3, #8192                       // =0x2000
    bl	asmx_host_copy_stream
    cbnz	w0, .LBB3_10
// %bb.6:                               // %next.521
    mov	x0, x20
    bl	fclose
    cbnz	w0, .LBB3_10
// %bb.7:                               // %next.526
    movi	v0.2d, #0000000000000000
    mov	x0, x21
    str	d0, [x21, #8]
    bl	asmx_clear_defined
    add	x0, x21, #24
    mov	w1, #8                          // =0x8
    bl	asmx_symbols_discard
    add	x0, x21, #88
    mov	w1, #16                         // =0x10
    bl	asmx_symbols_discard
    add	x0, x21, #48
    bl	asmx_host_graph_discard
    mov	w0, wzr
    b	.LBB3_11
.LBB3_8:
    mov	w0, #1                          // =0x1
    ret
.LBB3_9:                                // %bb.graph_error
    adrp	x8, .LCPI3_0
    dup	v0.2d, x0
    adrp	x9, .LCPI3_1
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21, #128]
.LBB3_10:
    mov	w0, #1                          // =0x1
.LBB3_11:
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_finish_function, .Lfunc_end3-asmx_finish_function
    .cfi_endproc
                                        // -- End function
    .type	function_define,@object         // @function_define
    .section	.rodata,"a",@progbits
    .globl	function_define
function_define:
    .asciz	"define"
    .size	function_define, 7

    .type	function_declare,@object        // @function_declare
    .globl	function_declare
function_declare:
    .asciz	"declare"
    .size	function_declare, 8

    .type	function_void,@object           // @function_void
    .globl	function_void
function_void:
    .asciz	"void"
    .size	function_void, 5

    .type	function_empty,@object          // @function_empty
    .globl	function_empty
function_empty:
    .zero	1
    .size	function_empty, 1

    .type	function_header,@object         // @function_header
    .globl	function_header
function_header:
    .asciz	"#b #c#d @#s("
    .size	function_header, 13

    .type	function_parameter,@object      // @function_parameter
    .globl	function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"
    .size	function_parameter, 11

    .type	function_wide_parameter,@object // @function_wide_parameter
    .globl	function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"
    .size	function_wide_parameter, 19

    .type	function_wide_result,@object    // @function_wide_result
    .globl	function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"
    .size	function_wide_result, 35

    .type	function_comma,@object          // @function_comma
    .globl	function_comma
function_comma:
    .asciz	", "
    .size	function_comma, 3

    .type	function_declaration_end,@object // @function_declaration_end
    .globl	function_declaration_end
function_declaration_end:
    .asciz	")\n"
    .size	function_declaration_end, 3

    .type	function_entry,@object          // @function_entry
    .globl	function_entry
function_entry:
    .asciz	") {\nentry:\n"
    .size	function_entry, 12

    .type	function_end,@object            // @function_end
    .globl	function_end
function_end:
    .asciz	"}\n"
    .size	function_end, 3

    .type	function_argument,@object       // @function_argument
    .globl	function_argument
function_argument:
    .asciz	"%a.#s"
    .size	function_argument, 6

    .type	function_argument_store,@object // @function_argument_store
    .globl	function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	function_argument_store, 30

    .type	function_vector_return,@object  // @function_vector_return
    .globl	function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"
    .size	function_vector_return, 18

    .type	function_vector_indirect,@object // @function_vector_indirect
    .globl	function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"
    .size	function_vector_indirect, 59

    .section	".note.GNU-stack","",@progbits
