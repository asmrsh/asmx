    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_find_contract;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_find_contract              // -- Begin function asmx_find_contract
    .p2align	2
asmx_find_contract:                     // @asmx_find_contract
.seh_proc asmx_find_contract
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
    bl	asmx_symbols_find
    cbz	x0, .LBB0_2
// %bb.1:                               // %next.8
    ldr	x8, [x0]
    ldur	x0, [x8, #-8]
.LBB0_2:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	compiler_note_type;
    .scl	2;
    .type	32;
    .endef
    .globl	compiler_note_type              // -- Begin function compiler_note_type
    .p2align	2
compiler_note_type:                     // @compiler_note_type
// %bb.0:                               // %entry
    cmp	x0, #7
    b.lo	.LBB1_3
// %bb.1:                               // %next.23
    mov	w8, #1                          // =0x1
    cmp	x0, #13
    strb	w8, [x1]
    b.lo	.LBB1_3
// %bb.2:                               // %next.29
    strb	w8, [x1, #1]
.LBB1_3:                                // %bb.done
    ret
                                        // -- End function
    .def	compiler_remember_contract;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function compiler_remember_contract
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
.LCPI2_4:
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
    .globl	compiler_remember_contract
    .p2align	2
compiler_remember_contract:             // @compiler_remember_contract
.seh_proc compiler_remember_contract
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
    ldr	x20, [x0, #16]
    mov	x23, x0
    mov	x21, x2
    mov	x19, x1
    mov	x0, x20
    bl	asmx_symbols_find
    cbz	x0, .LBB2_2
// %bb.1:                               // %asmx_find_contract.exit
    ldr	x8, [x0]
    ldur	x8, [x8, #-8]
    cbnz	x8, .LBB2_15
.LBB2_2:                                // %next.43
    ldr	x25, [x23]
    mov	x0, x20
    lsl	x22, x25, #3
    bl	strlen
    add	x24, x22, #24
    add	x22, x0, #1
    add	x0, x22, x24
    bl	malloc
    cbz	x0, .LBB2_15
// %bb.3:                               // %next.62
    ldr	x8, [x23, #8]
    adrp	x9, .LCPI2_0
    adrp	x10, .LCPI2_1
    dup	v4.2d, x25
    adrp	x11, .LCPI2_2
    ldr	q0, [x9, :lo12:.LCPI2_0]
    dup	v5.2d, x8
    adrp	x9, .LCPI2_3
    ldr	q1, [x10, :lo12:.LCPI2_1]
    ldr	q2, [x11, :lo12:.LCPI2_2]
    ldr	q3, [x9, :lo12:.LCPI2_3]
    cmp	x8, #7
    ushl	v6.2d, v4.2d, v0.2d
    ushl	v18.2d, v4.2d, v1.2d
    ushl	v7.2d, v5.2d, v0.2d
    ushl	v16.2d, v5.2d, v1.2d
    ushl	v17.2d, v5.2d, v2.2d
    ushl	v5.2d, v5.2d, v3.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    uzp1	v6.4s, v18.4s, v6.4s
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v5.4s, v5.4s, v17.4s
    uzp1	v4.4s, v4.4s, v19.4s
    uzp1	v5.8h, v7.8h, v5.8h
    uzp1	v4.8h, v6.8h, v4.8h
    xtn	v5.8b, v5.8h
    xtn	v4.8b, v4.8h
    stp	d5, d4, [x0]
    b.lo	.LBB2_6
// %bb.4:                               // %next.23.i
    mov	w9, #1                          // =0x1
    cmp	x8, #13
    strb	w9, [x21]
    b.lo	.LBB2_6
// %bb.5:                               // %next.29.i
    strb	w9, [x21, #1]
.LBB2_6:                                // %compiler_note_type.exit
    cbz	x25, .LBB2_12
// %bb.7:                               // %next.79.lr.ph
    adrp	x8, .LCPI2_4
    add	x9, x0, #16
    mov	w10, #1                         // =0x1
    ldr	q4, [x8, :lo12:.LCPI2_4]
    add	x8, x23, #32
    b	.LBB2_9
.LBB2_8:                                // %compiler_note_type.exit44
                                        //   in Loop: Header=BB2_9 Depth=1
    subs	x25, x25, #1
    add	x9, x9, #8
    add	x8, x8, #16
    b.eq	.LBB2_12
.LBB2_9:                                // %next.79
                                        // =>This Inner Loop Header: Depth=1
    ldr	x11, [x8]
    dup	v5.2d, x11
    cmp	x11, #7
    ushl	v19.2d, v5.2d, v2.2d
    ushl	v18.2d, v5.2d, v3.2d
    ushl	v17.2d, v5.2d, v0.2d
    ushl	v16.2d, v5.2d, v1.2d
    tbl	v5.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v4.16b
    str	d5, [x9]
    b.lo	.LBB2_8
// %bb.10:                              // %next.23.i38
                                        //   in Loop: Header=BB2_9 Depth=1
    cmp	x11, #13
    strb	w10, [x21]
    b.lo	.LBB2_8
// %bb.11:                              // %next.29.i41
                                        //   in Loop: Header=BB2_9 Depth=1
    strb	w10, [x21, #1]
    b	.LBB2_8
.LBB2_12:                               // %bb.insert
    dup	v4.2d, x0
    add	x23, x24, x0
    mov	x21, x0
    mov	x0, x23
    mov	x1, x20
    mov	x2, x22
    ushl	v0.2d, v4.2d, v0.2d
    ushl	v1.2d, v4.2d, v1.2d
    ushl	v2.2d, v4.2d, v2.2d
    ushl	v3.2d, v4.2d, v3.2d
    uzp1	v0.4s, v1.4s, v0.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v0.8h, v0.8h, v2.8h
    xtn	v0.8b, v0.8h
    stur	d0, [x23, #-8]
    bl	memcpy
    mov	x0, x23
    mov	x1, x19
    bl	asmx_symbols_insert
    cbz	x0, .LBB2_14
// %bb.13:
    mov	w0, wzr
    b	.LBB2_16
.LBB2_14:                               // %next.122
    mov	x0, x21
    bl	free
.LBB2_15:                               // %common.ret
    mov	w0, #1                          // =0x1
.LBB2_16:                               // %common.ret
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
    .def	asmx_collect_contracts;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_collect_contracts          // -- Begin function asmx_collect_contracts
    .p2align	2
asmx_collect_contracts:                 // @asmx_collect_contracts
.seh_proc asmx_collect_contracts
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
    mov	x19, x6
    mov	x20, x5
    mov	x21, x4
    mov	x23, x3
    mov	x24, x2
    mov	x25, x1
    mov	x22, x0
.LBB3_1:                                // %bb.next_line
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	x1, x25
    mov	x2, xzr
    mov	x3, x20
    mov	x4, x19
    bl	asmx_host_tokenize
    cmn	x0, #1
    b.eq	.LBB3_6
// %bb.2:                               // %bb.next_line
                                        //   in Loop: Header=BB3_1 Depth=1
    cbz	x0, .LBB3_7
// %bb.3:                               // %next.151
                                        //   in Loop: Header=BB3_1 Depth=1
    ldur	x0, [x25, #24]
    bl	asmx_directive_kind
    sub	x8, x0, #3
    cmn	x8, #2
    b.lo	.LBB3_1
// %bb.4:                               // %bb.parse
                                        //   in Loop: Header=BB3_1 Depth=1
    ldr	x1, [x25, #792]
    add	x0, x25, #24
    mov	x2, x24
    bl	asmx_signature
    cbz	x0, .LBB3_6
// %bb.5:                               // %next.173
                                        //   in Loop: Header=BB3_1 Depth=1
    mov	x0, x24
    mov	x1, x23
    mov	x2, x21
    bl	compiler_remember_contract
    cbz	w0, .LBB3_1
.LBB3_6:                                // %common.ret
    mov	w0, #1                          // =0x1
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
.LBB3_7:                                // %bb.rewind
    mov	x0, x22
    mov	x1, xzr
    mov	w2, wzr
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
    b	fseek
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_reference_label;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_reference_label
.LCPI4_0:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
.LCPI4_1:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_2:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_3:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_4:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_reference_label
    .p2align	2
asmx_reference_label:                   // @asmx_reference_label
.seh_proc asmx_reference_label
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
    mov	x23, x4
    mov	x19, x3
    mov	x21, x2
    mov	w20, w1
    mov	x22, x0
    bl	asmx_is_identifier
    cbz	x0, .LBB4_12
// %bb.1:                               // %next.200
    mov	x0, x22
    mov	x1, x21
    bl	asmx_symbols_find
    cbz	x0, .LBB4_5
// %bb.2:                               // %bb.found
    ldr	x8, [x0]
    ldur	x0, [x8, #-8]
    cbz	w20, .LBB4_12
// %bb.3:                               // %next.263
    ldur	x9, [x8, #-16]
    cbz	x9, .LBB4_10
.LBB4_4:
    mov	x0, xzr
    b	.LBB4_12
.LBB4_5:                                // %next.207
    mov	x0, x23
    bl	asmx_host_graph_block
    cbz	x0, .LBB4_12
// %bb.6:                               // %next.212
    mov	x25, x0
    mov	x0, x22
    bl	strlen
    mov	x24, x0
    add	x0, x0, #17
    bl	malloc
    cbz	x0, .LBB4_12
// %bb.7:                               // %next.224
    dup	v0.4s, w20
    adrp	x8, .LCPI4_0
    adrp	x9, .LCPI4_1
    ldr	q1, [x8, :lo12:.LCPI4_0]
    dup	v2.2d, x25
    adrp	x10, .LCPI4_2
    adrp	x11, .LCPI4_3
    ldr	q3, [x9, :lo12:.LCPI4_1]
    adrp	x9, .LCPI4_4
    ushl	v0.4s, v0.4s, v1.4s
    movi	v1.2d, #0000000000000000
    ldr	q4, [x10, :lo12:.LCPI4_2]
    ldr	q5, [x11, :lo12:.LCPI4_3]
    ldr	q6, [x9, :lo12:.LCPI4_4]
    ushl	v3.2d, v2.2d, v3.2d
    ushl	v4.2d, v2.2d, v4.2d
    add	x2, x24, #1
    mov	x1, x22
    xtn	v0.4h, v0.4s
    ushl	v5.2d, v2.2d, v5.2d
    ushl	v2.2d, v2.2d, v6.2d
    mov	x23, x0
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v2.4s, v2.4s, v5.4s
    umov	w8, v0.h[0]
    umov	w9, v0.h[1]
    mov	v1.b[0], w8
    umov	w8, v0.h[2]
    mov	v1.b[1], w9
    umov	w9, v0.h[3]
    uzp1	v0.8h, v3.8h, v2.8h
    mov	v1.b[2], w8
    xtn	v0.8b, v0.8h
    mov	v1.b[3], w9
    stp	d1, d0, [x0], #16
    bl	memcpy
    add	x0, x23, #16
    mov	x1, x21
    bl	asmx_symbols_insert
    cbz	x0, .LBB4_13
// %bb.8:                               // %next.246
    cbz	w20, .LBB4_14
// %bb.9:
    mov	x0, x25
    b	.LBB4_12
.LBB4_10:                               // %next.267
    mov	w9, #1                          // =0x1
    stur	x9, [x8, #-16]
    mov	x8, #-1                         // =0xffffffffffffffff
.LBB4_11:                               // %bb.success.sink.split
    ldr	x9, [x19]
    adrp	x10, .LCPI4_2
    ldr	q2, [x10, :lo12:.LCPI4_2]
    add	x8, x9, x8
    adrp	x9, .LCPI4_1
    dup	v0.2d, x8
    adrp	x8, .LCPI4_3
    ldr	q1, [x9, :lo12:.LCPI4_1]
    adrp	x9, .LCPI4_4
    ldr	q3, [x8, :lo12:.LCPI4_3]
    ldr	q4, [x9, :lo12:.LCPI4_4]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
.LBB4_12:                               // %common.ret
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
.LBB4_13:                               // %bb.release
    mov	x0, x23
    bl	free
    b	.LBB4_4
.LBB4_14:
    mov	w8, #1                          // =0x1
    mov	x0, x25
    b	.LBB4_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_reference_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_reference_function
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
.LCPI5_4:
    .word	0                               // 0x0
    .word	4294967288                      // 0xfffffff8
    .word	4294967280                      // 0xfffffff0
    .word	4294967272                      // 0xffffffe8
    .text
    .globl	asmx_reference_function
    .p2align	2
asmx_reference_function:                // @asmx_reference_function
.seh_proc asmx_reference_function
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
    mov	x19, x4
    mov	x21, x3
    mov	w20, w2
    mov	w23, w1
    cmn	w1, #3
    mov	x22, x0
    b.ls	.LBB5_2
// %bb.1:                               // %bb.data_symbol
    bl	asmx_is_data_name
    cbnz	x0, .LBB5_3
    b	.LBB5_16
.LBB5_2:                                // %next.290
    bl	asmx_is_identifier
    cbz	x0, .LBB5_16
.LBB5_3:                                // %next.298
    mov	x0, x22
    mov	x1, x21
    bl	asmx_symbols_find
    cbz	x0, .LBB5_8
// %bb.4:                               // %bb.found
    ldr	x8, [x0]
    movi	d0, #0x000000ffffffff
    mov	w9, w23
    ldur	s1, [x8, #-8]
    and	v0.8b, v1.8b, v0.8b
    fmov	x10, d0
    cmp	x9, x10
    b.ne	.LBB5_7
// %bb.5:                               // %next.359
    cbz	w20, .LBB5_15
// %bb.6:                               // %next.361
    movi	d0, #0x000000ffffffff
    ldur	s1, [x8, #-4]
    and	v0.8b, v1.8b, v0.8b
    fmov	x9, d0
    cbz	x9, .LBB5_13
.LBB5_7:
    mov	w0, wzr
    b	.LBB5_16
.LBB5_8:                                // %next.305
    mov	x0, x22
    bl	strlen
    mov	x24, x0
    add	x0, x0, #9
    bl	malloc
    cbz	x0, .LBB5_16
// %bb.9:                               // %next.317
    dup	v0.4s, w23
    adrp	x8, .LCPI5_4
    dup	v1.4s, w20
    ldr	q2, [x8, :lo12:.LCPI5_4]
    mov	x25, x0
    mov	x23, x0
    add	x2, x24, #1
    mov	x1, x22
    ushl	v0.4s, v0.4s, v2.4s
    ushl	v1.4s, v1.4s, v2.4s
    xtn	v0.4h, v0.4s
    xtn	v1.4h, v1.4s
    uzp1	v0.8b, v0.8b, v0.8b
    uzp1	v1.8b, v1.8b, v0.8b
    mov	v0.s[1], v1.s[0]
    str	d0, [x25], #8
    mov	x0, x25
    bl	memcpy
    mov	x0, x25
    mov	x1, x21
    bl	asmx_symbols_insert
    cbz	x0, .LBB5_12
// %bb.10:                              // %next.339
    cbnz	w20, .LBB5_15
// %bb.11:                              // %next.341
    ldr	x8, [x19]
    add	x8, x8, #1
    b	.LBB5_14
.LBB5_12:                               // %bb.release
    mov	x0, x23
    bl	free
    mov	w0, wzr
    b	.LBB5_16
.LBB5_13:                               // %next.365
    movi	v0.2s, #1
    stur	s0, [x8, #-4]
    ldr	x8, [x19]
    sub	x8, x8, #1
.LBB5_14:                               // %common.ret
    adrp	x9, .LCPI5_0
    adrp	x10, .LCPI5_1
    dup	v0.2d, x8
    adrp	x8, .LCPI5_2
    ldr	q1, [x9, :lo12:.LCPI5_0]
    adrp	x9, .LCPI5_3
    ldr	q2, [x10, :lo12:.LCPI5_1]
    ldr	q3, [x8, :lo12:.LCPI5_2]
    ldr	q4, [x9, :lo12:.LCPI5_3]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19]
.LBB5_15:                               // %common.ret
    mov	w0, #1                          // =0x1
.LBB5_16:                               // %common.ret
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
