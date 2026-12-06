    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	function_write;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	function_write                  // -- Begin function function_write
    .p2align	2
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
                                        // -- End function
    .def	asmx_begin_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_begin_function:                    // @asmx_begin_function
.seh_proc asmx_begin_function
// %bb.0:                               // %entry
    sub	sp, sp, #272
    .seh_stackalloc	272
    stp	x19, x20, [sp, #176]            // 16-byte Folded Spill
    .seh_save_regp	x19, 176
    stp	x21, x22, [sp, #192]            // 16-byte Folded Spill
    .seh_save_regp	x21, 192
    stp	x23, x24, [sp, #208]            // 16-byte Folded Spill
    .seh_save_regp	x23, 208
    stp	x25, x26, [sp, #224]            // 16-byte Folded Spill
    .seh_save_regp	x25, 224
    stp	x27, x28, [sp, #240]            // 16-byte Folded Spill
    .seh_save_regp	x27, 240
    str	x30, [sp, #256]                 // 8-byte Spill
    .seh_save_reg	x30, 256
    .seh_endprologue
    ldp	x24, x28, [x0]
    mov	x22, x0
    ldr	x20, [x0, #16]
    stp	x1, x6, [sp, #64]               // 16-byte Folded Spill
    mov	x21, x4
    mov	x25, x3
    mov	x27, x2
    add	x3, x2, #104
    add	x4, x2, #120
    mov	x0, x20
    mov	w1, w24
    mov	w2, #1                          // =0x1
    mov	x19, x7
    mov	x23, x5
    mov	w26, #1                         // =0x1
    bl	asmx_reference_function
    cbz	w0, .LBB1_36
// %bb.1:                               // %next.40
    stp	x19, x22, [sp, #24]             // 16-byte Folded Spill
    ldr	x26, [x27]
    ldrb	w19, [x25]
    ldrb	w8, [x25, #3]
    str	x21, [sp, #88]                  // 8-byte Spill
    str	w8, [sp, #160]                  // 4-byte Spill
    cbz	x21, .LBB1_3
// %bb.2:                               // %next.48
    mov	x0, x21
    bl	asmx_target_class
    mov	w8, w0
    str	x8, [sp, #80]                   // 8-byte Spill
    b	.LBB1_4
.LBB1_3:
    str	xzr, [sp, #80]                  // 8-byte Spill
.LBB1_4:                                // %bb.output
    ldr	w8, [sp, #160]                  // 4-byte Reload
    cmp	x28, #12
    ccmp	w8, #0, #4, hi
    mov	w8, #8224                       // =0x2020
    cset	w22, ne
    b.eq	.LBB1_6
// %bb.5:
    adrp	x0, function_void
    add	x0, x0, :lo12:function_void
    adrp	x8, function_empty
    add	x8, x8, :lo12:function_empty
    b	.LBB1_7
.LBB1_6:                                // %next.66
    ldp	x2, x3, [sp, #80]               // 16-byte Folded Reload
    add	x4, x23, x8
    mov	x0, x28
    mov	x1, x19
    mov	w21, #8224                      // =0x2020
    bl	asmx_llvm_contract
    ldr	x8, [x23, x21]
.LBB1_7:                                // %bb.function_header_text
    ldr	x11, [sp, #64]                  // 8-byte Reload
    adrp	x9, function_declare
    add	x9, x9, :lo12:function_declare
    adrp	x10, function_define
    add	x10, x10, :lo12:function_define
    dup	v1.2d, x8
    cmp	x11, #0
    adrp	x11, .LCPI1_0
    adrp	x8, .LCPI1_2
    csel	x9, x10, x9, eq
    dup	v2.2d, x0
    ldr	q17, [x11, :lo12:.LCPI1_0]
    dup	v0.2d, x9
    adrp	x9, .LCPI1_1
    ldr	q19, [x8, :lo12:.LCPI1_2]
    ldr	q18, [x9, :lo12:.LCPI1_1]
    adrp	x9, .LCPI1_3
    ushl	v5.2d, v1.2d, v17.2d
    ldr	q20, [x9, :lo12:.LCPI1_3]
    ushl	v7.2d, v1.2d, v19.2d
    adrp	x1, function_header
    add	x1, x1, :lo12:function_header
    ushl	v3.2d, v0.2d, v17.2d
    ushl	v4.2d, v0.2d, v18.2d
    ushl	v6.2d, v1.2d, v18.2d
    ushl	v1.2d, v1.2d, v20.2d
    ushl	v16.2d, v0.2d, v19.2d
    ushl	v0.2d, v0.2d, v20.2d
    stp	q20, q19, [sp, #96]             // 32-byte Folded Spill
    ushl	v19.2d, v2.2d, v19.2d
    stp	q18, q17, [sp, #128]            // 32-byte Folded Spill
    ushl	v17.2d, v2.2d, v17.2d
    ushl	v18.2d, v2.2d, v18.2d
    ushl	v2.2d, v2.2d, v20.2d
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v5.4s, v6.4s, v5.4s
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v3.4s, v4.4s, v3.4s
    add	x2, x23, #2, lsl #12            // =8192
    uzp1	v4.4s, v18.4s, v17.4s
    mov	x0, x23
    mov	x3, x20
    uzp1	v2.4s, v2.4s, v19.4s
    str	x27, [sp, #16]                  // 8-byte Spill
    uzp1	v1.8h, v5.8h, v1.8h
    uzp1	v0.8h, v3.8h, v0.8h
    uzp1	v2.8h, v4.8h, v2.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    str	d1, [x23, #8208]
    str	d0, [x23, #8200]
    str	d2, [x23, #8216]
    bl	asmx_render
    cbz	x22, .LBB1_9
// %bb.8:                               // %next.108
    mov	x20, x0
    mov	x0, x28
    bl	asmx_llvm_type
    dup	v1.2d, x0
    ldp	q3, q2, [sp, #128]              // 32-byte Folded Reload
    ldp	q5, q4, [sp, #96]               // 32-byte Folded Reload
    movi	v0.2d, #0000000000000000
    ldr	w8, [sp, #160]                  // 4-byte Reload
    adrp	x1, function_wide_result
    add	x1, x1, :lo12:function_wide_result
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v3.2d, v1.2d, v3.2d
    add	x2, x23, #2, lsl #12            // =8192
    ushl	v4.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    mov	x0, x20
    mov	v0.b[0], w8
    mov	x3, xzr
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v1.4s, v1.4s, v4.4s
    str	d0, [x23, #8192]
    uzp1	v1.8h, v2.8h, v1.8h
    xtn	v1.8b, v1.8h
    str	d1, [x23, #8200]
    bl	asmx_render
.LBB1_9:                                // %bb.finish_header
    mov	x0, x23
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB1_35
// %bb.10:                              // %next.133
    str	x25, [sp, #264]                 // 8-byte Spill
    strb	wzr, [x25, #2]
    cbz	x24, .LBB1_24
// %bb.11:                              // %next.142.lr.ph
    movi	v0.2d, #0000000000000000
    ldr	w8, [sp, #160]                  // 4-byte Reload
    mov	x20, xzr
    mov	v0.b[0], w8
    ldr	x8, [sp, #32]                   // 8-byte Reload
    add	x27, x8, #24
    mov	w8, #8232                       // =0x2028
    add	x8, x23, x8
    str	q0, [sp, #48]                   // 16-byte Spill
    str	x8, [sp, #40]                   // 8-byte Spill
    b	.LBB1_15
.LBB1_12:                               // %bb.direct
                                        //   in Loop: Header=BB1_15 Depth=1
    ldp	x2, x3, [sp, #80]               // 16-byte Folded Reload
    mov	w8, #8224                       // =0x2020
    add	x4, x23, x8
    mov	x0, x25
    mov	x1, x19
    bl	asmx_llvm_contract
    ldr	x8, [sp, #40]                   // 8-byte Reload
    dup	v1.2d, x0
    adrp	x1, function_parameter
    add	x1, x1, :lo12:function_parameter
    ldp	q6, q3, [sp, #128]              // 32-byte Folded Reload
    ld1r	{ v0.2d }, [x8]
    ldp	q16, q7, [sp, #96]              // 32-byte Folded Reload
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
    str	d1, [x23, #8200]
    str	d0, [x23, #8208]
.LBB1_13:                               // %bb.parameter_text
                                        //   in Loop: Header=BB1_15 Depth=1
    add	x2, x23, #2, lsl #12            // =8192
    mov	x0, x21
    mov	x3, x28
    bl	asmx_render
    mov	x0, x23
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB1_35
.LBB1_14:                               // %bb.advance
                                        //   in Loop: Header=BB1_15 Depth=1
    add	x20, x20, #1
    add	x27, x27, #16
    cmp	x24, x20
    b.eq	.LBB1_24
.LBB1_15:                               // %next.142
                                        // =>This Inner Loop Header: Depth=1
    ldp	x28, x25, [x27]
    cmp	w19, #3
    b.ne	.LBB1_19
// %bb.16:                              // %next.155
                                        //   in Loop: Header=BB1_15 Depth=1
    cmp	x25, #6
    b.ls	.LBB1_18
// %bb.17:                              // %bb.n64_parameter
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	x3, [sp, #264]                  // 8-byte Reload
    ldr	x4, [sp, #72]                   // 8-byte Reload
    mov	x0, x26
    mov	x1, x28
    mov	x2, x20
    bl	asmx_n64_parameter
    cbz	w0, .LBB1_14
    b	.LBB1_35
.LBB1_18:                               // %next.159
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	x9, [sp, #264]                  // 8-byte Reload
    ldrb	w8, [x9, #2]
    add	w8, w8, #1
    strb	w8, [x9, #2]
.LBB1_19:                               // %bb.ordinary
                                        //   in Loop: Header=BB1_15 Depth=1
    orr	x8, x20, x22
    cbz	x8, .LBB1_21
// %bb.20:                              // %next.172
                                        //   in Loop: Header=BB1_15 Depth=1
    add	x2, x23, #2, lsl #12            // =8192
    mov	x0, x23
    adrp	x1, function_comma
    add	x1, x1, :lo12:function_comma
    mov	x3, xzr
    bl	asmx_render
    mov	x21, x0
    cmp	x25, #13
    b.hs	.LBB1_22
    b	.LBB1_12
.LBB1_21:                               //   in Loop: Header=BB1_15 Depth=1
    mov	x21, x23
    cmp	x25, #13
    b.lo	.LBB1_12
.LBB1_22:                               // %bb.parameter_type
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	w8, [sp, #160]                  // 4-byte Reload
    cbz	w8, .LBB1_12
// %bb.23:                              // %next.187
                                        //   in Loop: Header=BB1_15 Depth=1
    ldr	q0, [sp, #48]                   // 16-byte Reload
    add	x8, x23, #2, lsl #12            // =8192
    adrp	x1, function_wide_parameter
    add	x1, x1, :lo12:function_wide_parameter
    str	d0, [x8]
    b	.LBB1_13
.LBB1_24:                               // %bb.finish_parameters
    ldr	x8, [sp, #64]                   // 8-byte Reload
    cbz	x8, .LBB1_26
// %bb.25:                              // %bb.finish_declaration
    adrp	x0, function_declaration_end
    add	x0, x0, :lo12:function_declaration_end
    mov	x1, x26
    bl	fputs
    cmn	w0, #1
    cset	w26, eq
    b	.LBB1_36
.LBB1_26:                               // %next.244
    bl	tmpfile
    cbz	x0, .LBB1_35
// %bb.27:                              // %next.247
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #128]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #96]               // 32-byte Folded Reload
    mov	x19, x0
    ldr	x25, [sp, #16]                  // 8-byte Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x0, x25, #48
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x25, #8]
    bl	asmx_host_graph_block
    cbz	x0, .LBB1_35
// %bb.28:                              // %next.257
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #128]              // 32-byte Folded Reload
    ldp	q4, q3, [sp, #96]               // 32-byte Folded Reload
    adrp	x0, function_entry
    add	x0, x0, :lo12:function_entry
    mov	x1, x26
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    stp	d0, d0, [x25, #72]
    bl	fputs
    cmn	w0, #1
    cset	w26, eq
    cmp	x24, #0
    csinc	w8, w26, wzr, ne
    tbnz	w8, #0, .LBB1_36
// %bb.29:                              // %next.276.lr.ph
    adrp	x8, .LCPI1_4
    mov	w22, #8240                      // =0x2030
    adrp	x20, function_argument
    add	x20, x20, :lo12:function_argument
    ldr	q0, [x8, :lo12:.LCPI1_4]
    ldr	x8, [sp, #32]                   // 8-byte Reload
    add	x28, x8, #24
    str	q0, [sp, #160]                  // 16-byte Spill
    b	.LBB1_32
.LBB1_30:                               // %bb.save_vector
                                        //   in Loop: Header=BB1_32 Depth=1
    ldr	x6, [sp, #264]                  // 8-byte Reload
    ldr	x7, [sp, #72]                   // 8-byte Reload
    add	x2, x23, x22
    ldr	x8, [sp, #24]                   // 8-byte Reload
    mov	x0, x21
    mov	x1, x26
    mov	x3, x27
    mov	w4, #1                          // =0x1
    mov	x5, x25
    str	x8, [sp]
    mov	w26, #1                         // =0x1
    bl	asmx_receive_vector
    cbnz	w0, .LBB1_36
.LBB1_31:                               // %bb.advance_save
                                        //   in Loop: Header=BB1_32 Depth=1
    mov	w26, wzr
    subs	x24, x24, #1
    add	x28, x28, #16
    b.eq	.LBB1_36
.LBB1_32:                               // %next.276
                                        // =>This Inner Loop Header: Depth=1
    ldp	x26, x21, [x28]
    add	x0, x23, x22
    add	x2, x23, #2, lsl #12            // =8192
    mov	x1, x20
    mov	x3, x26
    bl	asmx_render
    ldr	x27, [x25, #16]
    ldp	q5, q1, [sp, #96]               // 32-byte Folded Reload
    cmp	x21, #6
    add	x8, x27, #1
    dup	v0.2d, x8
    ushl	v4.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v5.2d
    ldp	q5, q6, [sp, #128]              // 32-byte Folded Reload
    ushl	v2.2d, v0.2d, v6.2d
    ushl	v1.2d, v0.2d, v5.2d
    ldr	q0, [sp, #160]                  // 16-byte Reload
    tbl	v0.16b, { v1.16b, v2.16b, v3.16b, v4.16b }, v0.16b
    str	d0, [x25, #16]
    b.hi	.LBB1_30
// %bb.33:                              // %next.308
                                        //   in Loop: Header=BB1_32 Depth=1
    ldr	x2, [sp, #24]                   // 8-byte Reload
    mov	x0, x26
    mov	x1, x25
    bl	asmx_write_register
    cbz	x0, .LBB1_35
// %bb.34:                              // %next.317
                                        //   in Loop: Header=BB1_32 Depth=1
    add	x1, x23, #2, lsl #12            // =8192
    add	x3, x23, x22
    mov	x0, x23
    mov	x2, x21
    mov	x4, x27
    mov	x5, xzr
    bl	asmx_render_cast
    add	x2, x23, #2, lsl #12            // =8192
    adrp	x1, function_argument_store
    add	x1, x1, :lo12:function_argument_store
    mov	x3, x26
    bl	asmx_render
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    ldr	x25, [sp, #16]                  // 8-byte Reload
    cmn	w0, #1
    b.ne	.LBB1_31
.LBB1_35:
    mov	w26, #1                         // =0x1
.LBB1_36:                               // %common.ret
    mov	w0, w26
    .seh_startepilogue
    ldr	x30, [sp, #256]                 // 8-byte Reload
    .seh_save_reg	x30, 256
    ldp	x27, x28, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x27, 240
    ldp	x25, x26, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x25, 224
    ldp	x23, x24, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x23, 208
    ldp	x21, x22, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x21, 192
    ldp	x19, x20, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x19, 176
    add	sp, sp, #272
    .seh_stackalloc	272
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_emit_vector_return;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_emit_vector_return:                // @asmx_emit_vector_return
.seh_proc asmx_emit_vector_return
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x30, [sp, #112]            // 16-byte Folded Spill
    .seh_save_lrpair	x25, 112
    .seh_endprologue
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
    cmp	w24, #0
    ldp	q6, q5, [sp, #32]               // 32-byte Folded Reload
    adrp	x8, function_vector_return
    add	x8, x8, :lo12:function_vector_return
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    ccmp	x20, #12, #0, ne
    adrp	x9, function_vector_indirect
    add	x9, x9, :lo12:function_vector_indirect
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
    movi	v4.2d, #0000000000000000
    uzp1	v1.4s, v1.4s, v7.4s
    mov	x3, xzr
    uzp1	v0.8h, v2.8h, v0.8h
    mov	v4.b[0], w24
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    str	d4, [x19, #8208]
    xtn	v1.8b, v1.8h
    str	d0, [x19, #8192]
    str	d1, [x19, #8200]
    bl	asmx_render
    mov	x0, x19
    mov	x1, x21
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
.LBB2_6:                                // %common.ret
    .seh_startepilogue
    ldp	x25, x30, [sp, #112]            // 16-byte Folded Reload
    .seh_save_lrpair	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_finish_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
asmx_finish_function:                   // @asmx_finish_function
.seh_proc asmx_finish_function
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    cbz	x1, .LBB3_9
// %bb.1:                               // %next.479
    ldr	x8, [x0, #96]
    cbnz	x8, .LBB3_9
// %bb.2:                               // %next.483
    mov	x21, x0
    add	x0, x0, #48
    mov	x19, x2
    bl	asmx_host_graph_validate
    cmp	x0, #1
    b.ne	.LBB3_8
// %bb.3:                               // %next.492
    ldr	x20, [x21, #8]
    adrp	x0, function_end
    add	x0, x0, :lo12:function_end
    mov	x1, x20
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB3_9
// %bb.4:                               // %next.502
    mov	x0, x20
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbnz	w0, .LBB3_9
// %bb.5:                               // %next.509
    ldr	x1, [x21]
    mov	x0, x20
    mov	x2, x19
    mov	w3, #8192                       // =0x2000
    bl	asmx_host_copy_stream
    cbnz	w0, .LBB3_9
// %bb.6:                               // %next.521
    mov	x0, x20
    bl	fclose
    cbnz	w0, .LBB3_9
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
    b	.LBB3_10
.LBB3_8:                                // %bb.graph_error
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
.LBB3_9:
    mov	w0, #1                          // =0x1
.LBB3_10:                               // %common.ret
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
    .section	.rdata,"dr"
    .globl	function_define                 // @function_define
function_define:
    .asciz	"define"

    .globl	function_declare                // @function_declare
function_declare:
    .asciz	"declare"

    .globl	function_void                   // @function_void
function_void:
    .asciz	"void"

    .globl	function_empty                  // @function_empty
function_empty:
    .zero	1

    .globl	function_header                 // @function_header
function_header:
    .asciz	"#b #c#d @#s("

    .globl	function_parameter              // @function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"

    .globl	function_wide_parameter         // @function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"

    .globl	function_wide_result            // @function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"

    .globl	function_comma                  // @function_comma
function_comma:
    .asciz	", "

    .globl	function_declaration_end        // @function_declaration_end
function_declaration_end:
    .asciz	")\n"

    .globl	function_entry                  // @function_entry
function_entry:
    .asciz	") {\nentry:\n"

    .globl	function_end                    // @function_end
function_end:
    .asciz	"}\n"

    .globl	function_argument               // @function_argument
function_argument:
    .asciz	"%a.#s"

    .globl	function_argument_store         // @function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	function_vector_return          // @function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"

    .globl	function_vector_indirect        // @function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"

