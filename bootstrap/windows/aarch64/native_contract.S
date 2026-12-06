    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_native_indirect_name;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_native_indirect_name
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
    .globl	asmx_native_indirect_name
    .p2align	2
asmx_native_indirect_name:              // @asmx_native_indirect_name
// %bb.0:                               // %entry
    adrp	x9, .LCPI0_0
    adrp	x10, .LCPI0_1
    dup	v0.2d, x2
    adrp	x11, .LCPI0_2
    ldr	q1, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_3
    ldr	q2, [x10, :lo12:.LCPI0_1]
    ldr	q3, [x11, :lo12:.LCPI0_2]
    ldr	q4, [x9, :lo12:.LCPI0_3]
    ushl	v1.2d, v0.2d, v1.2d
    mov	x8, x1
    adrp	x1, native_indirect_name
    add	x1, x1, :lo12:native_indirect_name
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    mov	x2, x8
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x8]
    b	asmx_render
                                        // -- End function
    .def	asmx_register_native_indirect;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_register_native_indirect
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
    .globl	asmx_register_native_indirect
    .p2align	2
asmx_register_native_indirect:          // @asmx_register_native_indirect
.seh_proc asmx_register_native_indirect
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
    mov	x23, x0
    ldrb	w8, [x23]
    cbz	w8, .LBB1_6
.LBB1_1:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w8, #61
    b.eq	.LBB1_3
// %bb.2:                               // %next.28
                                        //   in Loop: Header=BB1_1 Depth=1
    add	x23, x23, #1
    ldrb	w8, [x23]
    cbnz	w8, .LBB1_1
    b	.LBB1_6
.LBB1_3:                                // %bb.parse
    mov	x19, x1
    add	x1, x2, #1, lsl #12             // =4096
    add	x20, x2, #1, lsl #12            // =4096
    strb	wzr, [x23]
    mov	x22, x2
    bl	asmx_literal
    mov	w8, #61                         // =0x3d
    strb	w8, [x23]
    cbz	x0, .LBB1_6
// %bb.4:                               // %next.43
    ldr	x24, [x20]
    cmp	x24, #1
    b.lt	.LBB1_6
// %bb.5:                               // %next.49
    add	x0, x23, #1
    bl	strlen
    cmp	x0, #3999
    b.ls	.LBB1_8
.LBB1_6:                                // %common.ret.loopexit
    mov	w0, #1                          // =0x1
.LBB1_7:                                // %common.ret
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
.LBB1_8:                                // %next.58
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
    mov	x21, x0
    adrp	x1, native_indirect_name
    add	x1, x1, :lo12:native_indirect_name
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x22, #1, lsl #12            // =4096
    mov	x0, x22
    mov	x3, xzr
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22, #4096]
    bl	asmx_render
    mov	w8, #61                         // =0x3d
    add	x1, x23, #1
    add	x2, x21, #1
    strb	w8, [x0], #1
    bl	memcpy
    mov	x0, x22
    mov	w1, #1                          // =0x1
    mov	x2, x19
    mov	x3, x20
    bl	asmx_register_native_signature
    mov	w8, w0
    mov	w0, #1                          // =0x1
    cbnz	w8, .LBB1_7
// %bb.9:                               // %next.88
    ldr	x8, [x19, #16]
    mov	w9, #3                          // =0x3
    mov	w0, wzr
    str	x9, [x8, #8]
    b	.LBB1_7
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_find_native_external_data;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_find_native_external_data  // -- Begin function asmx_find_native_external_data
    .p2align	2
asmx_find_native_external_data:         // @asmx_find_native_external_data
.seh_proc asmx_find_native_external_data
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x20, x0
    add	x19, x1, #56
.LBB2_1:                                // %bb.next
                                        // =>This Inner Loop Header: Depth=1
    ldr	x19, [x19]
    cbz	x19, .LBB2_3
// %bb.2:                               // %next.100
                                        //   in Loop: Header=BB2_1 Depth=1
    ldr	x0, [x19, #8]
    mov	x1, x20
    bl	asmx_streq
    cbz	x0, .LBB2_1
.LBB2_3:                                // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldr	x30, [sp, #16]                  // 8-byte Reload
    .seh_save_reg	x30, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_register_native_external_data;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_register_native_external_data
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
    .globl	asmx_register_native_external_data
    .p2align	2
asmx_register_native_external_data:     // @asmx_register_native_external_data
.seh_proc asmx_register_native_external_data
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x1
    mov	x19, x0
    bl	asmx_is_identifier
    cbz	x0, .LBB3_6
// %bb.1:                               // %next.121
    add	x20, x20, #56
    mov	x21, x20
.LBB3_2:                                // %bb.next.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x21, [x21]
    cbz	x21, .LBB3_4
// %bb.3:                               // %next.100.i
                                        //   in Loop: Header=BB3_2 Depth=1
    ldr	x0, [x21, #8]
    mov	x1, x19
    bl	asmx_streq
    cbz	x0, .LBB3_2
    b	.LBB3_6
.LBB3_4:                                // %next.128
    mov	w0, #24                         // =0x18
    bl	malloc
    cbz	x0, .LBB3_6
// %bb.5:                               // %next.132
    adrp	x9, .LCPI3_0
    mov	x8, x0
    ld1r	{ v1.2d }, [x20]
    ldr	q0, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_1
    dup	v4.2d, x19
    ldr	q2, [x9, :lo12:.LCPI3_1]
    adrp	x9, .LCPI3_2
    dup	v6.2d, x8
    ldr	q3, [x9, :lo12:.LCPI3_2]
    adrp	x9, .LCPI3_3
    ushl	v7.2d, v1.2d, v0.2d
    ldr	q5, [x9, :lo12:.LCPI3_3]
    ushl	v16.2d, v1.2d, v2.2d
    ushl	v18.2d, v4.2d, v0.2d
    ushl	v17.2d, v1.2d, v3.2d
    ushl	v19.2d, v4.2d, v2.2d
    ushl	v20.2d, v4.2d, v3.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v4.2d, v4.2d, v5.2d
    ushl	v0.2d, v6.2d, v0.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v16.4s, v7.4s
    uzp1	v7.4s, v19.4s, v18.4s
    mov	w0, wzr
    uzp1	v1.4s, v1.4s, v17.4s
    uzp1	v4.4s, v4.4s, v20.4s
    uzp1	v3.4s, v5.4s, v3.4s
    uzp1	v0.4s, v2.4s, v0.4s
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v2.8h, v7.8h, v4.8h
    uzp1	v0.8h, v0.8h, v3.8h
    movi	v3.2d, #0000000000000000
    xtn	v1.8b, v1.8h
    xtn	v2.8b, v2.8h
    xtn	v0.8b, v0.8h
    stp	d2, d3, [x8, #8]
    str	d1, [x8]
    str	d0, [x20]
    b	.LBB3_7
.LBB3_6:
    mov	w0, #1                          // =0x1
.LBB3_7:                                // %common.ret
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
    .def	asmx_get_native_signature;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_get_native_signature       // -- Begin function asmx_get_native_signature
    .p2align	2
asmx_get_native_signature:              // @asmx_get_native_signature
.seh_proc asmx_get_native_signature
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
    bl	asmx_symbols_find
    cbz	x0, .LBB4_2
// %bb.1:                               // %next.156
    ldr	x8, [x0]
    sub	x0, x8, #40
.LBB4_2:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_register_native_signature;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_register_native_signature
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
    .globl	asmx_register_native_signature
    .p2align	2
asmx_register_native_signature:         // @asmx_register_native_signature
.seh_proc asmx_register_native_signature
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
    mov	x21, x0
    mov	x22, xzr
.LBB5_1:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w8, [x21, x22]
    cbz	w8, .LBB5_15
// %bb.2:                               // %bb.scan
                                        //   in Loop: Header=BB5_1 Depth=1
    cmp	w8, #61
    b.eq	.LBB5_4
// %bb.3:                               // %next.176
                                        //   in Loop: Header=BB5_1 Depth=1
    add	x22, x22, #1
    cmp	x22, #3801
    b.ne	.LBB5_1
    b	.LBB5_15
.LBB5_4:                                // %bb.allocate
    mov	w24, w1
    add	x1, x22, #41
    mov	w0, #1                          // =0x1
    mov	x23, x3
    mov	x20, x2
    bl	calloc
    cbz	x0, .LBB5_15
// %bb.5:                               // %next.190
    mov	x19, x0
    add	x25, x21, x22
    add	x0, x25, #1
    mov	x1, x19
    bl	asmx_literal
    cbz	x0, .LBB5_7
// %bb.6:                               // %next.202
    ldr	x8, [x19]
    cmp	x8, #8
    b.ls	.LBB5_8
    b	.LBB5_14
.LBB5_7:                                // %bb.typed
    add	x0, x25, #1
    mov	x1, x19
    mov	x2, x23
    bl	asmx_parse_native_contract
    cbz	x0, .LBB5_14
.LBB5_8:                                // %bb.name
    add	x0, x19, #40
    mov	x1, x21
    mov	x2, x22
    bl	memcpy
    add	x0, x19, #40
    bl	asmx_is_identifier
    cbz	x0, .LBB5_14
// %bb.9:                               // %next.231
    add	x0, x19, #40
    mov	x1, x20
    bl	asmx_symbols_find
    cbz	x0, .LBB5_11
// %bb.10:                              // %asmx_get_native_signature.exit
    ldr	x8, [x0]
    cmp	x8, #40
    b.ne	.LBB5_14
.LBB5_11:                               // %next.238
    add	x0, x19, #40
    mov	x1, x20
    bl	asmx_symbols_insert
    cbz	x0, .LBB5_14
// %bb.12:                              // %next.245
    mov	w0, wzr
    cbz	w24, .LBB5_17
// %bb.13:                              // %bb.declaration
    mov	w8, #2                          // =0x2
    adrp	x9, .LCPI5_0
    dup	v3.2d, x19
    str	x8, [x19, #8]
    add	x8, x20, #16
    ldr	q0, [x9, :lo12:.LCPI5_0]
    adrp	x9, .LCPI5_1
    ld1r	{ v1.2d }, [x8]
    adrp	x8, .LCPI5_2
    ldr	q2, [x9, :lo12:.LCPI5_1]
    adrp	x9, .LCPI5_3
    ldr	q4, [x8, :lo12:.LCPI5_2]
    ldr	q5, [x9, :lo12:.LCPI5_3]
    ushl	v6.2d, v1.2d, v0.2d
    ushl	v7.2d, v1.2d, v2.2d
    ushl	v16.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v0.2d, v3.2d, v0.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    uzp1	v1.4s, v1.4s, v16.4s
    uzp1	v0.4s, v2.4s, v0.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v1.8h, v5.8h, v1.8h
    uzp1	v0.8h, v0.8h, v3.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    str	d1, [x19, #32]
    str	d0, [x20, #16]
    b	.LBB5_16
.LBB5_14:                               // %bb.release
    mov	x0, x19
    bl	free
.LBB5_15:                               // %common.ret
    mov	w0, #1                          // =0x1
.LBB5_16:                               // %common.ret
                                        // kill: def $w0 killed $w0 killed $x0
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
.LBB5_17:                               // %next.247
    ldr	x8, [x20, #8]
    adrp	x9, .LCPI5_0
    adrp	x10, .LCPI5_1
    ldr	q1, [x9, :lo12:.LCPI5_0]
    adrp	x9, .LCPI5_3
    ldr	q2, [x10, :lo12:.LCPI5_1]
    add	x8, x8, #1
    ldr	q4, [x9, :lo12:.LCPI5_3]
    dup	v0.2d, x8
    adrp	x8, .LCPI5_2
    ldr	q3, [x8, :lo12:.LCPI5_2]
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8]
    b	.LBB5_16
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_native_call_symbol;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_call_symbol         // -- Begin function asmx_native_call_symbol
    .p2align	2
asmx_native_call_symbol:                // @asmx_native_call_symbol
// %bb.0:                               // %entry
    mov	x8, x0
    ldrb	w9, [x8]
    cbz	w9, .LBB6_3
.LBB6_1:                                // %bb.scan
                                        // =>This Inner Loop Header: Depth=1
    cmp	w9, #64
    b.eq	.LBB6_4
// %bb.2:                               // %next.279
                                        //   in Loop: Header=BB6_1 Depth=1
    add	x8, x8, #1
    ldrb	w9, [x8]
    cbnz	w9, .LBB6_1
.LBB6_3:                                // %common.ret
    ret
.LBB6_4:                                // %bb.check_p
    ldrb	w9, [x8, #1]
    and	w9, w9, #0xffffffdf
    cmp	w9, #80
    b.ne	.LBB6_8
// %bb.5:                               // %next.289
    ldrb	w9, [x8, #2]
    and	w9, w9, #0xffffffdf
    cmp	w9, #76
    b.ne	.LBB6_8
// %bb.6:                               // %next.297
    ldrb	w9, [x8, #3]
    and	w9, w9, #0xffffffdf
    cmp	w9, #84
    b.ne	.LBB6_8
// %bb.7:                               // %next.305
    ldrb	w9, [x8, #4]
    cbz	w9, .LBB6_9
.LBB6_8:
    mov	x0, xzr
    ret
.LBB6_9:                                // %next.309
    strb	wzr, [x8]
    ret
                                        // -- End function
    .def	asmx_get_native_call_signature;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_get_native_call_signature  // -- Begin function asmx_get_native_call_signature
    .p2align	2
asmx_get_native_call_signature:         // @asmx_get_native_call_signature
.seh_proc asmx_get_native_call_signature
// %bb.0:                               // %entry
    str	x30, [sp, #-16]!                // 8-byte Folded Spill
    .seh_save_reg_x	x30, 16
    .seh_endprologue
    mov	x8, x0
    ldrb	w9, [x8]
    cbz	w9, .LBB7_3
.LBB7_1:                                // %bb.scan.i
                                        // =>This Inner Loop Header: Depth=1
    cmp	w9, #64
    b.eq	.LBB7_6
// %bb.2:                               // %next.279.i
                                        //   in Loop: Header=BB7_1 Depth=1
    add	x8, x8, #1
    ldrb	w9, [x8]
    cbnz	w9, .LBB7_1
.LBB7_3:                                // %asmx_native_call_symbol.exit
    cbz	x0, .LBB7_11
.LBB7_4:                                // %next.321
    bl	asmx_symbols_find
    cbz	x0, .LBB7_11
// %bb.5:                               // %next.156.i
    ldr	x8, [x0]
    sub	x0, x8, #40
    b	.LBB7_11
.LBB7_6:                                // %bb.check_p.i
    ldrb	w9, [x8, #1]
    and	w9, w9, #0xffffffdf
    cmp	w9, #80
    b.ne	.LBB7_10
// %bb.7:                               // %next.289.i
    ldrb	w9, [x8, #2]
    and	w9, w9, #0xffffffdf
    cmp	w9, #76
    b.ne	.LBB7_10
// %bb.8:                               // %next.297.i
    ldrb	w9, [x8, #3]
    and	w9, w9, #0xffffffdf
    cmp	w9, #84
    b.ne	.LBB7_10
// %bb.9:                               // %next.305.i
    ldrb	w9, [x8, #4]
    cbz	w9, .LBB7_12
.LBB7_10:
    mov	x0, xzr
.LBB7_11:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp], #16                  // 8-byte Folded Reload
    .seh_save_reg_x	x30, 16
    .seh_endepilogue
    ret
.LBB7_12:                               // %next.309.i
    strb	wzr, [x8]
    cbnz	x0, .LBB7_4
    b	.LBB7_11
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	native_indirect_name            // @native_indirect_name
native_indirect_name:
    .asciz	"__asmx_indirect_#0"

