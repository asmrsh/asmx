    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_compile_ir;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_compile_ir
.LCPI0_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI0_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI0_2:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI0_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_compile_ir
    .p2align	2
asmx_compile_ir:                        // @asmx_compile_ir
.seh_proc asmx_compile_ir
// %bb.0:                               // %entry
    sub	sp, sp, #288
    .seh_stackalloc	288
    stp	x19, x20, [sp, #192]            // 16-byte Folded Spill
    .seh_save_regp	x19, 192
    stp	x21, x22, [sp, #208]            // 16-byte Folded Spill
    .seh_save_regp	x21, 208
    stp	x23, x24, [sp, #224]            // 16-byte Folded Spill
    .seh_save_regp	x23, 224
    stp	x25, x26, [sp, #240]            // 16-byte Folded Spill
    .seh_save_regp	x25, 240
    stp	x27, x28, [sp, #256]            // 16-byte Folded Spill
    .seh_save_regp	x27, 256
    str	x30, [sp, #272]                 // 8-byte Spill
    .seh_save_reg	x30, 272
    str	d8, [sp, #280]                  // 8-byte Spill
    .seh_save_freg	d8, 280
    .seh_endprologue
    adrp	x8, compiler_move
    add	x8, x8, :lo12:compiler_move
    adrp	x9, .LCPI0_0
    dup	v0.2d, x8
    ldr	q1, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_1
    ldr	q2, [x9, :lo12:.LCPI0_1]
    ldp	x11, x10, [x2, #16]
    str	q1, [sp, #48]                   // 16-byte Spill
    ldp	x23, x19, [x2]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v2.2d
    str	q2, [sp, #32]                   // 16-byte Spill
    str	x10, [sp, #144]                 // 8-byte Spill
    ldr	x10, [x2, #32]
    fmov	d2, x8
    ldrb	w8, [x1, #74]
    mov	x21, x4
    mov	x22, x3
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    str	x10, [sp, #128]                 // 8-byte Spill
    ldr	x10, [x2, #40]
    mov	x20, x2
    mov	x24, x0
    mov	x25, xzr
    str	x8, [sp, #88]                   // 8-byte Spill
    adrp	x8, compiler_late_declare
    add	x8, x8, :lo12:compiler_late_declare
    stp	x11, x10, [sp, #176]            // 16-byte Folded Spill
    mov	w9, v1.s[1]
    ldp	x11, x10, [x2, #48]
    str	xzr, [sp, #120]                 // 8-byte Spill
    str	x8, [sp, #104]                  // 8-byte Spill
    str	x11, [sp, #136]                 // 8-byte Spill
    mov	v1.b[1], w9
    mov	w9, v0.s[1]
    str	x10, [sp, #168]                 // 8-byte Spill
    ldp	x10, x11, [x2, #64]
    mov	v1.b[2], v0.b[0]
    str	x10, [sp, #96]                  // 8-byte Spill
    mov	x10, x23
    mov	v1.b[3], w9
    ldr	x9, [x1, #8]
    str	x9, [sp, #152]                  // 8-byte Spill
    ldrb	w9, [x1, #72]
    zip1	v8.2s, v2.2s, v1.2s
    str	w9, [sp, #116]                  // 4-byte Spill
    ldr	x9, [x10], #32
    stp	x11, x10, [sp, #72]             // 16-byte Folded Spill
    str	x9, [sp, #160]                  // 8-byte Spill
.LBB0_1:                                // %bb.next_line
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x24
    mov	x1, x19
    mov	x2, xzr
    mov	x3, x22
    mov	x4, x21
    bl	asmx_host_tokenize
    cmn	x0, #1
    b.eq	.LBB0_74
// %bb.2:                               // %bb.next_line
                                        //   in Loop: Header=BB0_1 Depth=1
    cbz	x0, .LBB0_64
// %bb.3:                               // %next.56
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x27, [x19, #24]
    ldr	x26, [x19, #792]
    mov	x0, x27
    bl	asmx_directive_kind
    mov	x28, x0
    cbz	x25, .LBB0_10
// %bb.4:                               // %next.65
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #1
    b.eq	.LBB0_9
// %bb.5:                               // %next.65
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #2
    b.eq	.LBB0_72
// %bb.6:                               // %bb.statement
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #2
    b.ne	.LBB0_23
// %bb.7:                               // %next.158
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #32]
    ldrb	w8, [x8]
    cmp	w8, #58
    b.ne	.LBB0_23
.LBB0_8:                                // %bb.control
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    add	x5, x20, #80
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_control
    b	.LBB0_63
.LBB0_9:                                // %next.73
                                        //   in Loop: Header=BB0_1 Depth=1
    ldurb	w1, [x20, #80]
    ldr	x2, [sp, #128]                  // 8-byte Reload
    mov	x0, x23
    bl	asmx_finish_function
    cbnz	w0, .LBB0_67
.LBB0_10:                               // %bb.read_directive
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #4
    b.lo	.LBB0_74
// %bb.11:                              // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #2
    mov	x27, xzr
    b.le	.LBB0_16
// %bb.12:                              // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #3
    b.eq	.LBB0_29
// %bb.13:                              // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #4
    b.eq	.LBB0_27
// %bb.14:                              // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #5
    b.ne	.LBB0_74
// %bb.15:                              // %bb.reserve
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	w27, #1                         // =0x1
    b	.LBB0_28
.LBB0_16:                               // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #1
    b.eq	.LBB0_19
// %bb.17:                              // %next.88
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x28, #2
    b.ne	.LBB0_74
// %bb.18:                              // %bb.declaration
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	x28, xzr
    mov	w27, #1                         // =0x1
.LBB0_19:                               // %bb.function
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x2, [sp, #176]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    bl	asmx_signature
    cbz	x0, .LBB0_74
// %bb.20:                              // %next.98
                                        //   in Loop: Header=BB0_1 Depth=1
    ldp	x0, x5, [sp, #176]              // 16-byte Folded Reload
    mov	x1, x27
    ldp	x3, x4, [sp, #144]              // 16-byte Folded Reload
    mov	x2, x23
    ldr	x6, [sp, #136]                  // 8-byte Reload
    ldr	x7, [sp, #168]                  // 8-byte Reload
    bl	asmx_begin_function
    cbnz	w0, .LBB0_74
// %bb.21:                              // %next.117
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [sp, #176]                  // 8-byte Reload
    movi	v0.2d, #0000000000000000
    ldr	x8, [x8, #8]
    str	x8, [sp, #120]                  // 8-byte Spill
.LBB0_22:                               // %bb.next_line.backedge.sink.split
                                        //   in Loop: Header=BB0_1 Depth=1
    stur	b0, [x20, #80]
    mov	x25, x28
    b	.LBB0_1
.LBB0_23:                               // %bb.dispatch
                                        //   in Loop: Header=BB0_1 Depth=1
    ldurb	w8, [x20, #80]
    cbnz	w8, .LBB0_69
// %bb.24:                              // %next.174
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	x0, x27
    bl	asmx_statement_kind
    sub	x8, x0, #1
    cmp	x8, #13
    b.hi	.LBB0_56
// %bb.25:                              // %next.174
                                        //   in Loop: Header=BB0_1 Depth=1
    adrp	x11, .LJTI0_0
    add	x11, x11, :lo12:.LJTI0_0
    adr	x9, .LBB0_8
    ldrb	w10, [x11, x8]
    add	x9, x9, x10, lsl #2
    br	x9
.LBB0_26:                               // %bb.call
                                        //   in Loop: Header=BB0_1 Depth=1
    ldp	x6, x4, [sp, #136]              // 16-byte Folded Reload
    cmp	x0, #5
    ldr	x5, [sp, #184]                  // 8-byte Reload
    ldr	x7, [sp, #168]                  // 8-byte Reload
    cset	w2, eq
    ldr	x8, [sp, #152]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x3, x23
    str	x8, [sp]
    bl	asmx_emit_call
    mov	w25, #1                         // =0x1
    cbz	w0, .LBB0_1
    b	.LBB0_80
.LBB0_27:                               // %bb.data
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	x27, xzr
.LBB0_28:                               // %bb.initializer
                                        //   in Loop: Header=BB0_1 Depth=1
    adrp	x28, compiler_global
    add	x28, x28, :lo12:compiler_global
    b	.LBB0_30
.LBB0_29:                               //   in Loop: Header=BB0_1 Depth=1
    adrp	x28, compiler_constant
    add	x28, x28, :lo12:compiler_constant
.LBB0_30:                               // %bb.initializer
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #32]
    add	x3, x23, #104
    add	x4, x23, #120
    mov	w1, #-1                         // =0xffffffff
    mov	w2, #1                          // =0x1
    bl	asmx_reference_function
    cbz	w0, .LBB0_74
// %bb.31:                              // %next.139
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [sp, #160]                  // 8-byte Reload
    ldr	x5, [sp, #184]                  // 8-byte Reload
    add	x3, x19, #24
    mov	x1, x28
    mov	x2, x27
    mov	x4, x26
    bl	asmx_emit_data
    cbz	w0, .LBB0_1
    b	.LBB0_74
.LBB0_32:                               // %bb.address
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbnz	w8, .LBB0_34
// %bb.33:                              // %bb.address
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #12
    b.eq	.LBB0_74
.LBB0_34:                               // %next.381
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x0, #12
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    cset	w5, eq
    add	x0, x19, #24
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_address
    b	.LBB0_63
.LBB0_35:                               // %bb.indirect
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.36:                              // %next.349
                                        //   in Loop: Header=BB0_1 Depth=1
    ldp	x6, x4, [sp, #136]              // 16-byte Folded Reload
    cmp	x0, #11
    ldr	x5, [sp, #184]                  // 8-byte Reload
    ldr	x7, [sp, #168]                  // 8-byte Reload
    cset	w2, eq
    ldr	x8, [sp, #152]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x3, x23
    str	x8, [sp]
    bl	asmx_emit_indirect_call
    b	.LBB0_63
.LBB0_37:                               // %bb.fence
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.38:                              // %next.461
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_fence
    b	.LBB0_63
.LBB0_39:                               // %bb.trap_if
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.40:                              // %next.474
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_trap_if
    b	.LBB0_63
.LBB0_41:                               // %bb.os
                                        //   in Loop: Header=BB0_1 Depth=1
    ldp	x9, x8, [sp, #88]               // 16-byte Folded Reload
    add	x0, x19, #24
    ldp	x5, x3, [sp, #136]              // 16-byte Folded Reload
    mov	x1, x26
    ldr	x4, [sp, #184]                  // 8-byte Reload
    ldr	x6, [sp, #168]                  // 8-byte Reload
    mov	x2, x23
    ldr	x7, [sp, #152]                  // 8-byte Reload
    stp	x8, x9, [sp]
    bl	asmx_emit_os
    mov	w25, #1                         // =0x1
    cbz	w0, .LBB0_1
// %bb.42:                              // %bb.os
                                        //   in Loop: Header=BB0_1 Depth=1
    movi	v0.8b, #2
    cmp	w0, #2
    mov	w28, #1                         // =0x1
    b.eq	.LBB0_22
    b	.LBB0_74
.LBB0_43:                               // %bb.kill
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.44:                              // %bb.kill
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #2
    b.eq	.LBB0_55
    b	.LBB0_74
.LBB0_45:                               // %bb.return
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x2, [sp, #120]                  // 8-byte Reload
    mov	w8, #1                          // =0x1
    sturb	w8, [x20, #80]
    cmp	x2, #6
    b.ls	.LBB0_62
// %bb.46:                              // %bb.vector_return
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #2
    b.ne	.LBB0_74
// %bb.47:                              // %next.255
                                        //   in Loop: Header=BB0_1 Depth=1
    ldp	x3, x4, [sp, #144]              // 16-byte Folded Reload
    mov	x2, x23
    ldr	x0, [x19, #32]
    ldr	x1, [sp, #120]                  // 8-byte Reload
    ldr	x5, [sp, #184]                  // 8-byte Reload
    ldr	x6, [sp, #136]                  // 8-byte Reload
    ldr	x7, [sp, #168]                  // 8-byte Reload
    bl	asmx_emit_vector_return
    b	.LBB0_63
.LBB0_48:                               // %bb.atomic
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.49:                              // %next.446
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_atomic
    b	.LBB0_63
.LBB0_50:                               // %bb.stack_copy
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	w8, [sp, #116]                  // 4-byte Reload
    cbz	w8, .LBB0_74
// %bb.51:                              // %bb.stack_copy
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #4
    b.ne	.LBB0_74
// %bb.52:                              // %next.419
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_74
// %bb.53:                              // %next.427
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #48]
    ldr	x1, [sp, #80]                   // 8-byte Reload
    bl	asmx_symbols_find
    cbz	x0, .LBB0_55
// %bb.54:                              // %next.440
                                        //   in Loop: Header=BB0_1 Depth=1
    stur	d8, [x19, #24]
    b	.LBB0_61
.LBB0_55:                               // %bb.kill_register
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x0, [x19, #32]
    ldr	x2, [sp, #168]                  // 8-byte Reload
    mov	x1, x23
    bl	asmx_kill_register
    mov	w25, #1                         // =0x1
    cbnz	x0, .LBB0_1
    b	.LBB0_74
.LBB0_56:                               // %bb.scalar
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	x26, #4
    b.lo	.LBB0_74
// %bb.57:                              // %next.182
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x8, [x19, #40]
    ldrb	w8, [x8]
    cmp	w8, #44
    b.ne	.LBB0_74
// %bb.58:                              // %next.190
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	x0, x27
    mov	w1, #46                         // =0x2e
    bl	strchr
    cbz	x0, .LBB0_61
// %bb.59:                              // %next.196
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    ldr	x5, [sp, #72]                   // 8-byte Reload
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_float
    mov	w25, #1                         // =0x1
    cbz	w0, .LBB0_1
// %bb.60:                              // %next.196
                                        //   in Loop: Header=BB0_1 Depth=1
    cmp	w0, #2
    b.ne	.LBB0_74
.LBB0_61:                               // %bb.integer
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x3, [sp, #184]                  // 8-byte Reload
    ldr	x4, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    ldr	x5, [sp, #152]                  // 8-byte Reload
    mov	x1, x26
    mov	x2, x23
    bl	asmx_emit_scalar
    b	.LBB0_63
.LBB0_62:                               // %next.236
                                        //   in Loop: Header=BB0_1 Depth=1
    ldr	x4, [sp, #184]                  // 8-byte Reload
    ldr	x5, [sp, #168]                  // 8-byte Reload
    add	x0, x19, #24
    mov	x1, x26
    mov	x3, x23
    bl	asmx_emit_scalar_return
.LBB0_63:                               // %next.461
                                        //   in Loop: Header=BB0_1 Depth=1
    mov	w25, #1                         // =0x1
    cbz	w0, .LBB0_1
    b	.LBB0_74
.LBB0_64:                               // %bb.eof
    cbz	x25, .LBB0_74
// %bb.65:                              // %next.489
    ldur	x8, [x23, #120]
    cbnz	x8, .LBB0_74
// %bb.66:                              // %next.493
    ldurb	w1, [x20, #80]
    ldr	x2, [sp, #128]                  // 8-byte Reload
    mov	x0, x23
    bl	asmx_finish_function
    cbz	w0, .LBB0_75
.LBB0_67:                               // %bb.graph_error
    ldr	x8, [x23, #128]
    cbz	x8, .LBB0_74
// %bb.68:
    adrp	x9, compiler_undefined
    add	x9, x9, :lo12:compiler_undefined
    b	.LBB0_71
.LBB0_69:                               // %bb.dispatch
    cmp	w8, #2
    b.ne	.LBB0_74
// %bb.70:
    mov	x8, xzr
    adrp	x9, compiler_after_exit
    add	x9, x9, :lo12:compiler_after_exit
.LBB0_71:                               // %bb.diagnostic
    str	x9, [sp, #104]                  // 8-byte Spill
    ldr	w9, [sp, #116]                  // 4-byte Reload
    cbnz	w9, .LBB0_74
    b	.LBB0_73
.LBB0_72:
    mov	x8, xzr
    ldr	w9, [sp, #116]                  // 4-byte Reload
    cbnz	w9, .LBB0_74
.LBB0_73:                               // %next.561
    ldr	x10, [sp, #104]                 // 8-byte Reload
    dup	v0.2d, x8
    adrp	x8, .LCPI0_2
    adrp	x9, .LCPI0_3
    ldp	q7, q16, [sp, #32]              // 32-byte Folded Reload
    dup	v1.2d, x10
    ldr	q2, [x8, :lo12:.LCPI0_2]
    ldr	q3, [x9, :lo12:.LCPI0_3]
    ldr	x8, [sp, #96]                   // 8-byte Reload
    ushl	v4.2d, v0.2d, v2.2d
    ushl	v5.2d, v0.2d, v3.2d
    ushl	v6.2d, v0.2d, v7.2d
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v3.2d, v1.2d, v3.2d
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v0.4s, v0.4s, v6.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v1.4s, v1.4s, v7.4s
    uzp1	v0.8h, v4.8h, v0.8h
    uzp1	v1.8h, v2.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x8, #104]
.LBB0_74:                               // %common.ret
    mov	w0, #1                          // =0x1
    .seh_startepilogue
    ldr	d8, [sp, #280]                  // 8-byte Reload
    .seh_save_freg	d8, 280
    ldr	x30, [sp, #272]                 // 8-byte Reload
    .seh_save_reg	x30, 272
    ldp	x27, x28, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x27, 256
    ldp	x25, x26, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x25, 240
    ldp	x23, x24, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x23, 224
    ldp	x21, x22, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x21, 208
    ldp	x19, x20, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x19, 192
    add	sp, sp, #288
    .seh_stackalloc	288
    .seh_endepilogue
    ret
.LBB0_75:                               // %next.504
    ldr	x8, [sp, #72]                   // 8-byte Reload
    ldr	x0, [sp, #160]                  // 8-byte Reload
    ldr	x2, [sp, #184]                  // 8-byte Reload
    ldr	x1, [x8]
    bl	asmx_declare_float
    cbnz	w0, .LBB0_74
// %bb.76:                              // %next.515
    ldr	x1, [x23, #160]
    ldr	x0, [sp, #160]                  // 8-byte Reload
    ldr	x2, [sp, #184]                  // 8-byte Reload
    bl	asmx_declare_atomics
    cbnz	w0, .LBB0_74
// %bb.77:                              // %next.526
    ldr	x8, [x23, #168]
    cbz	x8, .LBB0_79
// %bb.78:                              // %next.530
    ldr	x1, [sp, #160]                  // 8-byte Reload
    adrp	x0, compiler_trap
    add	x0, x0, :lo12:compiler_trap
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB0_74
.LBB0_79:                               // %bb.declare_os
    ldr	x1, [sp, #96]                   // 8-byte Reload
    ldr	x2, [sp, #184]                  // 8-byte Reload
    mov	x0, x23
    .seh_startepilogue
    ldr	d8, [sp, #280]                  // 8-byte Reload
    .seh_save_freg	d8, 280
    ldr	x30, [sp, #272]                 // 8-byte Reload
    .seh_save_reg	x30, 272
    ldp	x27, x28, [sp, #256]            // 16-byte Folded Reload
    .seh_save_regp	x27, 256
    ldp	x25, x26, [sp, #240]            // 16-byte Folded Reload
    .seh_save_regp	x25, 240
    ldp	x23, x24, [sp, #224]            // 16-byte Folded Reload
    .seh_save_regp	x23, 224
    ldp	x21, x22, [sp, #208]            // 16-byte Folded Reload
    .seh_save_regp	x21, 208
    ldp	x19, x20, [sp, #192]            // 16-byte Folded Reload
    .seh_save_regp	x19, 192
    add	sp, sp, #288
    .seh_stackalloc	288
    .seh_endepilogue
    b	asmx_declare_os
.LBB0_80:                               // %bb.call
    cmp	w0, #2
    b.ne	.LBB0_74
// %bb.81:                              // %bb.call_error
    ldr	x8, [x23, #128]
    adrp	x9, compiler_bad_call
    add	x9, x9, :lo12:compiler_bad_call
    b	.LBB0_71
    .seh_endfunclet
    .section	.rdata,"dr"
.LJTI0_0:
    .byte	(.LBB0_45-.LBB0_8)>>2
    .byte	(.LBB0_8-.LBB0_8)>>2
    .byte	(.LBB0_41-.LBB0_8)>>2
    .byte	(.LBB0_26-.LBB0_8)>>2
    .byte	(.LBB0_26-.LBB0_8)>>2
    .byte	(.LBB0_32-.LBB0_8)>>2
    .byte	(.LBB0_43-.LBB0_8)>>2
    .byte	(.LBB0_48-.LBB0_8)>>2
    .byte	(.LBB0_37-.LBB0_8)>>2
    .byte	(.LBB0_35-.LBB0_8)>>2
    .byte	(.LBB0_35-.LBB0_8)>>2
    .byte	(.LBB0_32-.LBB0_8)>>2
    .byte	(.LBB0_39-.LBB0_8)>>2
    .byte	(.LBB0_50-.LBB0_8)>>2
    .text
    .seh_endproc
                                        // -- End function
    .def	asmx_compile_source;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_compile_source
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
    .globl	asmx_compile_source
    .p2align	2
asmx_compile_source:                    // @asmx_compile_source
.seh_proc asmx_compile_source
// %bb.0:                               // %entry
    sub	sp, sp, #192
    .seh_stackalloc	192
    stp	x19, x20, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x19, 96
    stp	x21, x22, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x21, 112
    stp	x23, x24, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x23, 128
    stp	x25, x26, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x25, 144
    stp	x27, x28, [sp, #160]            // 16-byte Folded Spill
    .seh_save_regp	x27, 160
    str	x30, [sp, #176]                 // 8-byte Spill
    .seh_save_reg	x30, 176
    .seh_endprologue
    adrp	x8, .LCPI1_0
    adrp	x9, .LCPI1_1
    dup	v0.2d, x1
    ldr	q5, [x8, :lo12:.LCPI1_0]
    ldr	q6, [x9, :lo12:.LCPI1_1]
    adrp	x8, .LCPI1_2
    adrp	x9, .LCPI1_3
    dup	v1.2d, x3
    ldr	q7, [x8, :lo12:.LCPI1_2]
    ldr	q16, [x9, :lo12:.LCPI1_3]
    ushl	v2.2d, v0.2d, v5.2d
    ushl	v3.2d, v0.2d, v6.2d
    ushl	v4.2d, v0.2d, v7.2d
    stp	q6, q5, [sp, #48]               // 32-byte Folded Spill
    ldr	x26, [x2, #88]
    ushl	v0.2d, v0.2d, v16.2d
    ushl	v5.2d, v1.2d, v5.2d
    ushl	v6.2d, v1.2d, v6.2d
    stp	q16, q7, [sp, #16]              // 32-byte Folded Spill
    ushl	v7.2d, v1.2d, v7.2d
    ushl	v1.2d, v1.2d, v16.2d
    uzp1	v2.4s, v3.4s, v2.4s
    ldp	x20, x28, [x2]
    uzp1	v0.4s, v0.4s, v4.4s
    uzp1	v3.4s, v6.4s, v5.4s
    str	x5, [sp, #184]                  // 8-byte Spill
    uzp1	v1.4s, v1.4s, v7.4s
    ldp	x24, x8, [x2, #16]
    ldp	x25, x19, [x2, #40]
    str	x4, [sp, #88]                   // 8-byte Spill
    mov	x27, x3
    mov	x21, x1
    mov	x22, x2
    uzp1	v0.8h, v2.8h, v0.8h
    mov	x23, x0
    str	x8, [sp]                        // 8-byte Spill
    uzp1	v1.8h, v3.8h, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    stp	d0, d1, [x20, #136]
    bl	tmpfile
    cbz	x0, .LBB1_3
// %bb.1:                               // %next.597
    dup	v0.2d, x0
    ldp	q2, q1, [sp, #48]               // 32-byte Folded Reload
    ldp	q4, q3, [sp, #16]               // 32-byte Folded Reload
    str	x0, [sp, #8]                    // 8-byte Spill
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20]
    ldrb	w8, [x21, #72]
    cbz	w8, .LBB1_4
// %bb.2:                               // %bb.lift
    ldr	x25, [sp, #88]                  // 8-byte Reload
    ldr	x19, [sp, #184]                 // 8-byte Reload
    mov	x0, x23
    mov	x1, x21
    mov	x2, x27
    mov	x3, x22
    mov	x4, x25
    mov	x5, x19
    bl	asmx_lift_native
    b	.LBB1_5
.LBB1_3:                                // %bb.close_input
    mov	x0, x23
    b	.LBB1_10
.LBB1_4:                                // %next.604
    mov	x2, x19
    mov	x3, x25
    ldr	x25, [sp, #88]                  // 8-byte Reload
    ldr	x19, [sp, #184]                 // 8-byte Reload
    mov	x0, x23
    mov	x1, x28
    mov	x4, x25
    mov	x5, x19
    bl	asmx_host_vector_source
.LBB1_5:                                // %bb.prepared
    mov	x27, x0
    mov	x0, x23
    bl	fclose
    cbz	x27, .LBB1_11
// %bb.6:                               // %next.635
    add	x3, x20, #112
    mov	x0, x27
    mov	x1, x28
    mov	x2, x24
    mov	x4, x26
    mov	x5, x25
    mov	x6, x19
    bl	asmx_collect_contracts
    cbnz	w0, .LBB1_9
// %bb.7:                               // %next.654
    ldr	x2, [sp]                        // 8-byte Reload
    mov	x0, x21
    mov	x1, x26
    bl	asmx_configure_vectors
    cbnz	w0, .LBB1_9
// %bb.8:                               // %next.663
    mov	x0, x27
    mov	x1, x21
    mov	x2, x22
    mov	x3, x25
    mov	x4, x19
    bl	asmx_compile_ir
    cbz	w0, .LBB1_13
.LBB1_9:                                // %next.688
    ldr	x0, [sp, #8]                    // 8-byte Reload
    bl	fclose
    movi	v0.2d, #0000000000000000
    mov	x0, x27
    str	d0, [x20]
.LBB1_10:                               // %common.ret
    bl	fclose
    mov	x0, xzr
    b	.LBB1_12
.LBB1_11:                               // %bb.invalid.critedge
    ldr	x0, [sp, #8]                    // 8-byte Reload
    bl	fclose
    movi	v0.2d, #0000000000000000
    mov	x0, xzr
    str	d0, [x20]
.LBB1_12:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #176]                 // 8-byte Reload
    .seh_save_reg	x30, 176
    ldp	x27, x28, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x27, 160
    ldp	x25, x26, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x25, 144
    ldp	x23, x24, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x23, 128
    ldp	x21, x22, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x21, 112
    ldp	x19, x20, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x19, 96
    add	sp, sp, #192
    .seh_stackalloc	192
    .seh_endepilogue
    ret
.LBB1_13:                               // %next.676
    mov	x0, x27
    bl	fclose
    ldr	x0, [sp, #8]                    // 8-byte Reload
    b	.LBB1_12
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	compiler_constant               // @compiler_constant
compiler_constant:
    .asciz	"constant"

    .globl	compiler_global                 // @compiler_global
compiler_global:
    .asciz	"global"

    .globl	compiler_after_exit             // @compiler_after_exit
compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"

    .globl	compiler_late_declare           // @compiler_late_declare
compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"

    .globl	compiler_bad_call               // @compiler_bad_call
compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"

    .globl	compiler_undefined              // @compiler_undefined
compiler_undefined:
    .asciz	"asmx: undefined register #s\n"

    .globl	compiler_trap                   // @compiler_trap
compiler_trap:
    .asciz	"declare void @llvm.trap()\n"

    .globl	compiler_move                   // @compiler_move
compiler_move:
    .asciz	"mov"

