    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	symbol_hash;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	symbol_hash                     // -- Begin function symbol_hash
    .p2align	2
symbol_hash:                            // @symbol_hash
// %bb.0:                               // %entry
    mov	x8, x0
    ldrb	w9, [x0]
    mov	x0, #8997                       // =0x2325
    movk	x0, #33826, lsl #16
    movk	x0, #40164, lsl #32
    movk	x0, #52210, lsl #48
    cbz	w9, .LBB0_3
// %bb.1:                               // %next.4.preheader
    mov	x10, #435                       // =0x1b3
    add	x8, x8, #1
    movk	x10, #256, lsl #32
.LBB0_2:                                // %next.4
                                        // =>This Inner Loop Header: Depth=1
    mov	w9, w9
    eor	x9, x0, x9
    mul	x0, x9, x10
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB0_2
.LBB0_3:                                // %bb.done
    ret
                                        // -- End function
    .def	symbol_bucket;
    .scl	2;
    .type	32;
    .endef
    .globl	symbol_bucket                   // -- Begin function symbol_bucket
    .p2align	2
symbol_bucket:                          // @symbol_bucket
// %bb.0:                               // %entry
    ldp	x9, x8, [x0]
    and	x8, x8, x1
    add	x0, x9, x8, lsl #3
    ret
                                        // -- End function
    .def	symbol_link;
    .scl	2;
    .type	32;
    .endef
    .globl	symbol_link                     // -- Begin function symbol_link
    .p2align	2
symbol_link:                            // @symbol_link
.seh_proc symbol_link
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    ldp	x9, x8, [x1]
    and	x8, x8, x2
    add	x20, x9, x8, lsl #3
    ldr	x22, [x20]
    cbz	x22, .LBB2_5
// %bb.1:                               // %next.41.preheader
    mov	x19, x2
    mov	x21, x0
    b	.LBB2_3
.LBB2_2:                                // %bb.advance
                                        //   in Loop: Header=BB2_3 Depth=1
    ldr	x8, [x22, #8]!
    mov	x20, x22
    mov	x22, x8
    cbz	x8, .LBB2_5
.LBB2_3:                                // %next.41
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x22, #16]
    cmp	x8, x19
    b.ne	.LBB2_2
// %bb.4:                               // %next.48
                                        //   in Loop: Header=BB2_3 Depth=1
    ldr	x0, [x22]
    mov	x1, x21
    bl	asmx_streq
    cbz	x0, .LBB2_2
.LBB2_5:                                // %bb.found
    mov	x0, x20
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_symbols_find;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_symbols_find               // -- Begin function asmx_symbols_find
    .p2align	2
asmx_symbols_find:                      // @asmx_symbols_find
.seh_proc asmx_symbols_find
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    ldr	x8, [x1]
    cbz	x8, .LBB3_5
// %bb.1:                               // %next.67
    mov	x20, #8997                      // =0x2325
    ldrb	w10, [x0]
    mov	x19, x0
    movk	x20, #33826, lsl #16
    movk	x20, #40164, lsl #32
    movk	x20, #52210, lsl #48
    cbz	w10, .LBB3_4
// %bb.2:                               // %next.4.i.preheader
    mov	x11, #435                       // =0x1b3
    add	x9, x19, #1
    movk	x11, #256, lsl #32
.LBB3_3:                                // %next.4.i
                                        // =>This Inner Loop Header: Depth=1
    mov	w10, w10
    eor	x10, x20, x10
    mul	x20, x10, x11
    ldrb	w10, [x9], #1
    cbnz	w10, .LBB3_3
.LBB3_4:                                // %symbol_hash.exit
    ldp	x8, x9, [x8]
    and	x9, x9, x20
    add	x21, x8, x9, lsl #3
    ldr	x22, [x21]
    cbnz	x22, .LBB3_8
.LBB3_5:
    mov	x0, xzr
.LBB3_6:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #32]                  // 8-byte Reload
    .seh_save_reg	x30, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB3_7:                                // %bb.advance.i
                                        //   in Loop: Header=BB3_8 Depth=1
    ldr	x8, [x22, #8]!
    mov	x21, x22
    mov	x22, x8
    cbz	x8, .LBB3_5
.LBB3_8:                                // %next.41.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x22, #16]
    cmp	x8, x20
    b.ne	.LBB3_7
// %bb.9:                               // %next.48.i
                                        //   in Loop: Header=BB3_8 Depth=1
    ldr	x0, [x22]
    mov	x1, x19
    bl	asmx_streq
    cbz	x0, .LBB3_7
// %bb.10:                              // %next.48.i.symbol_link.exit.loopexit_crit_edge
    ldr	x0, [x21]
    b	.LBB3_6
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	symbol_table;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function symbol_table
.LCPI4_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI4_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	symbol_table
    .p2align	2
symbol_table:                           // @symbol_table
.seh_proc symbol_table
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    mov	x19, x0
    mov	w0, #1                          // =0x1
    mov	w1, #24                         // =0x18
    bl	calloc
    cbz	x0, .LBB4_4
// %bb.1:                               // %next.88
    mov	x20, x0
    mov	w0, #8                          // =0x8
    mov	w1, #8                          // =0x8
    bl	calloc
    cbz	x0, .LBB4_3
// %bb.2:                               // %next.93
    adrp	x8, .LCPI4_0
    adrp	x9, .LCPI4_1
    dup	v0.2d, x0
    ldr	q1, [x8, :lo12:.LCPI4_0]
    adrp	x8, .LCPI4_2
    ldr	q2, [x9, :lo12:.LCPI4_1]
    adrp	x9, .LCPI4_3
    dup	v3.2d, x20
    ldr	q4, [x8, :lo12:.LCPI4_2]
    ldr	q5, [x9, :lo12:.LCPI4_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	x0, x20
    mov	w8, #7                          // =0x7
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    str	x8, [x20, #8]
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x20]
    str	d1, [x19]
    b	.LBB4_4
.LBB4_3:                                // %bb.release
    mov	x0, x20
    bl	free
    mov	x0, xzr
.LBB4_4:                                // %common.ret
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
    .def	symbol_grow;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function symbol_grow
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
    .globl	symbol_grow
    .p2align	2
symbol_grow:                            // @symbol_grow
.seh_proc symbol_grow
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	w8, #536870910                  // =0x1ffffffe
    cmp	x1, x8
    b.hi	.LBB5_6
// %bb.1:                               // %next.112
    lsl	x21, x1, #1
    mov	x19, x1
    mov	x20, x0
    mov	w1, #8                          // =0x8
    add	x0, x21, #2
    bl	calloc
    cbz	x0, .LBB5_6
// %bb.2:                               // %next.122
    movi	v5.2d, #0000000000000000
    adrp	x9, .LCPI5_0
    adrp	x10, .LCPI5_1
    dup	v4.2d, x0
    ldr	q0, [x9, :lo12:.LCPI5_0]
    ldr	q1, [x10, :lo12:.LCPI5_1]
    adrp	x9, .LCPI5_2
    adrp	x10, .LCPI5_3
    ldr	x0, [x20]
    ldr	q2, [x9, :lo12:.LCPI5_2]
    ldr	q3, [x10, :lo12:.LCPI5_3]
    orr	w9, w21, #0x1
    mov	v5.b[0], w9
    ushl	v6.2d, v4.2d, v0.2d
    ushl	v7.2d, v4.2d, v1.2d
    ushl	v16.2d, v4.2d, v2.2d
    ushl	v4.2d, v4.2d, v3.2d
    lsr	x9, x19, #7
    mov	x8, xzr
    uzp1	v6.4s, v7.4s, v6.4s
    uzp1	v4.4s, v4.4s, v16.4s
    mov	v5.b[1], w9
    lsr	x9, x19, #15
    uzp1	v4.8h, v6.8h, v4.8h
    mov	v5.b[2], w9
    lsr	x9, x19, #23
    xtn	v6.8b, v4.8h
    mov	v5.b[3], w9
    adrp	x9, .LCPI5_4
    ldr	q4, [x9, :lo12:.LCPI5_4]
    stp	d6, d5, [x20]
    b	.LBB5_4
.LBB5_3:                                // %bb.advance
                                        //   in Loop: Header=BB5_4 Depth=1
    cmp	x8, x19
    add	x8, x8, #1
    b.eq	.LBB5_7
.LBB5_4:                                // %next.137
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB5_5 Depth 2
    ldr	x9, [x0, x8, lsl #3]
    cbz	x9, .LBB5_3
.LBB5_5:                                // %next.144
                                        //   Parent Loop BB5_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldp	x12, x11, [x20]
    mov	x10, x9
    ldr	x9, [x9, #16]
    dup	v6.2d, x10
    and	x11, x11, x9
    add	x9, x12, x11, lsl #3
    ushl	v23.2d, v6.2d, v2.2d
    ushl	v22.2d, v6.2d, v3.2d
    ld1r	{ v5.2d }, [x9]
    ushl	v21.2d, v6.2d, v0.2d
    ldr	x9, [x10, #8]
    ushl	v20.2d, v6.2d, v1.2d
    ushl	v19.2d, v5.2d, v2.2d
    ushl	v18.2d, v5.2d, v3.2d
    tbl	v6.16b, { v20.16b, v21.16b, v22.16b, v23.16b }, v4.16b
    ushl	v17.2d, v5.2d, v0.2d
    ushl	v16.2d, v5.2d, v1.2d
    tbl	v5.16b, { v16.16b, v17.16b, v18.16b, v19.16b }, v4.16b
    str	d5, [x10, #8]
    str	d6, [x12, x11, lsl #3]
    cbnz	x9, .LBB5_5
    b	.LBB5_3
.LBB5_6:                                // %bb.done
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB5_7:                                // %bb.release
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    b	free
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_symbols_insert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_symbols_insert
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
    .globl	asmx_symbols_insert
    .p2align	2
asmx_symbols_insert:                    // @asmx_symbols_insert
.seh_proc asmx_symbols_insert
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldr	x19, [x1]
    mov	x20, x0
    cbz	x19, .LBB6_13
.LBB6_1:                                // %bb.search
    mov	x21, #8997                      // =0x2325
    ldrb	w9, [x20]
    movk	x21, #33826, lsl #16
    movk	x21, #40164, lsl #32
    movk	x21, #52210, lsl #48
    cbz	w9, .LBB6_4
// %bb.2:                               // %next.4.i.preheader
    mov	x10, #435                       // =0x1b3
    add	x8, x20, #1
    movk	x10, #256, lsl #32
.LBB6_3:                                // %next.4.i
                                        // =>This Inner Loop Header: Depth=1
    mov	w9, w9
    eor	x9, x21, x9
    mul	x21, x9, x10
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB6_3
.LBB6_4:                                // %symbol_hash.exit
    ldp	x9, x8, [x19]
    and	x8, x8, x21
    add	x22, x9, x8, lsl #3
    ldr	x23, [x22]
    cbnz	x23, .LBB6_10
.LBB6_5:                                // %next.191
    mov	w0, #24                         // =0x18
    bl	malloc
    cbz	x0, .LBB6_17
// %bb.6:                               // %next.195
    ldp	x1, x22, [x19, #8]
    cmp	x22, x1
    b.ls	.LBB6_8
// %bb.7:                               // %next.204
    mov	x23, x0
    mov	x0, x19
    bl	symbol_grow
    ldr	x1, [x19, #8]
    mov	x0, x23
.LBB6_8:                                // %bb.place
    adrp	x10, .LCPI6_3
    adrp	x9, .LCPI6_2
    dup	v1.2d, x20
    adrp	x11, .LCPI6_0
    ldr	q2, [x10, :lo12:.LCPI6_3]
    adrp	x10, .LCPI6_1
    ldr	x8, [x19]
    ldr	q0, [x9, :lo12:.LCPI6_2]
    ldr	q3, [x11, :lo12:.LCPI6_0]
    ldr	q4, [x10, :lo12:.LCPI6_1]
    and	x9, x1, x21
    ushl	v6.2d, v1.2d, v2.2d
    ushl	v5.2d, v1.2d, v0.2d
    dup	v7.2d, x21
    add	x10, x8, x9, lsl #3
    ushl	v16.2d, v1.2d, v3.2d
    ushl	v1.2d, v1.2d, v4.2d
    dup	v19.2d, x0
    ld1r	{ v18.2d }, [x10]
    add	x10, x22, #1
    ushl	v17.2d, v7.2d, v3.2d
    uzp1	v5.4s, v6.4s, v5.4s
    ushl	v6.2d, v7.2d, v0.2d
    uzp1	v1.4s, v1.4s, v16.4s
    ushl	v16.2d, v7.2d, v2.2d
    ushl	v7.2d, v7.2d, v4.2d
    dup	v22.2d, x10
    ushl	v20.2d, v18.2d, v3.2d
    ushl	v21.2d, v18.2d, v4.2d
    ushl	v23.2d, v18.2d, v0.2d
    ushl	v18.2d, v18.2d, v2.2d
    ushl	v24.2d, v19.2d, v0.2d
    uzp1	v6.4s, v16.4s, v6.4s
    uzp1	v7.4s, v7.4s, v17.4s
    ushl	v16.2d, v19.2d, v3.2d
    ushl	v17.2d, v19.2d, v4.2d
    ushl	v19.2d, v19.2d, v2.2d
    ushl	v3.2d, v22.2d, v3.2d
    ushl	v4.2d, v22.2d, v4.2d
    ushl	v0.2d, v22.2d, v0.2d
    ushl	v2.2d, v22.2d, v2.2d
    uzp1	v18.4s, v18.4s, v23.4s
    uzp1	v20.4s, v21.4s, v20.4s
    uzp1	v1.8h, v1.8h, v5.8h
    uzp1	v6.8h, v7.8h, v6.8h
    uzp1	v7.4s, v19.4s, v24.4s
    uzp1	v16.4s, v17.4s, v16.4s
    uzp1	v0.4s, v2.4s, v0.4s
    uzp1	v2.4s, v4.4s, v3.4s
    uzp1	v3.8h, v20.8h, v18.8h
    xtn	v1.8b, v1.8h
    uzp1	v5.8h, v16.8h, v7.8h
    xtn	v4.8b, v6.8h
    uzp1	v0.8h, v2.8h, v0.8h
    xtn	v2.8b, v3.8h
    str	d1, [x0]
    xtn	v3.8b, v5.8h
    xtn	v0.8b, v0.8h
    stp	d2, d4, [x0, #8]
    str	d3, [x8, x9, lsl #3]
    str	d0, [x19, #16]
    b	.LBB6_17
.LBB6_9:                                // %bb.advance.i
                                        //   in Loop: Header=BB6_10 Depth=1
    ldr	x8, [x23, #8]!
    mov	x22, x23
    mov	x23, x8
    cbz	x8, .LBB6_5
.LBB6_10:                               // %next.41.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x23, #16]
    cmp	x8, x21
    b.ne	.LBB6_9
// %bb.11:                              // %next.48.i
                                        //   in Loop: Header=BB6_10 Depth=1
    ldr	x0, [x23]
    mov	x1, x20
    bl	asmx_streq
    cbz	x0, .LBB6_9
// %bb.12:                              // %symbol_link.exit
    ldr	x0, [x22]
    cbnz	x0, .LBB6_17
    b	.LBB6_5
.LBB6_13:                               // %next.172
    mov	x21, x1
    mov	w0, #1                          // =0x1
    mov	w1, #24                         // =0x18
    bl	calloc
    cbz	x0, .LBB6_17
// %bb.14:                              // %next.88.i
    mov	x19, x0
    mov	w0, #8                          // =0x8
    mov	w1, #8                          // =0x8
    bl	calloc
    cbz	x0, .LBB6_16
// %bb.15:                              // %symbol_table.exit
    adrp	x8, .LCPI6_0
    adrp	x9, .LCPI6_1
    dup	v0.2d, x0
    ldr	q1, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_2
    ldr	q2, [x9, :lo12:.LCPI6_1]
    adrp	x9, .LCPI6_3
    dup	v3.2d, x19
    ldr	q4, [x8, :lo12:.LCPI6_2]
    ldr	q5, [x9, :lo12:.LCPI6_3]
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v4.2d
    mov	w8, #7                          // =0x7
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v1.2d, v3.2d, v1.2d
    ushl	v2.2d, v3.2d, v2.2d
    ushl	v4.2d, v3.2d, v4.2d
    ushl	v3.2d, v3.2d, v5.2d
    uzp1	v5.4s, v7.4s, v6.4s
    str	x8, [x19, #8]
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v3.4s, v4.4s
    uzp1	v0.8h, v5.8h, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v0.8b, v0.8h
    xtn	v1.8b, v1.8h
    str	d0, [x19]
    str	d1, [x21]
    b	.LBB6_1
.LBB6_16:                               // %bb.release.i
    mov	x0, x19
    bl	free
    mov	x0, xzr
.LBB6_17:                               // %common.ret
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
    .def	asmx_symbols_remove;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_symbols_remove
.LCPI7_0:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI7_1:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
.LCPI7_2:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI7_3:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
    .text
    .globl	asmx_symbols_remove
    .p2align	2
asmx_symbols_remove:                    // @asmx_symbols_remove
.seh_proc asmx_symbols_remove
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    ldr	x20, [x1]
    cbz	x20, .LBB7_5
// %bb.1:                               // %next.241
    mov	x21, #8997                      // =0x2325
    ldrb	w9, [x0]
    mov	x19, x0
    movk	x21, #33826, lsl #16
    movk	x21, #40164, lsl #32
    movk	x21, #52210, lsl #48
    cbz	w9, .LBB7_4
// %bb.2:                               // %next.4.i.preheader
    mov	x10, #435                       // =0x1b3
    add	x8, x19, #1
    movk	x10, #256, lsl #32
.LBB7_3:                                // %next.4.i
                                        // =>This Inner Loop Header: Depth=1
    mov	w9, w9
    eor	x9, x21, x9
    mul	x21, x9, x10
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB7_3
.LBB7_4:                                // %symbol_hash.exit
    ldp	x9, x8, [x20]
    and	x8, x8, x21
    add	x22, x9, x8, lsl #3
    ldr	x23, [x22]
    cbnz	x23, .LBB7_7
.LBB7_5:                                // %bb.done
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB7_6:                                // %bb.advance.i
                                        //   in Loop: Header=BB7_7 Depth=1
    ldr	x8, [x23, #8]!
    mov	x22, x23
    mov	x23, x8
    cbz	x8, .LBB7_5
.LBB7_7:                                // %next.41.i
                                        // =>This Inner Loop Header: Depth=1
    ldr	x8, [x23, #16]
    cmp	x8, x21
    b.ne	.LBB7_6
// %bb.8:                               // %next.48.i
                                        //   in Loop: Header=BB7_7 Depth=1
    ldr	x0, [x23]
    mov	x1, x19
    bl	asmx_streq
    cbz	x0, .LBB7_6
// %bb.9:                               // %symbol_link.exit
    ldr	x0, [x22]
    cbz	x0, .LBB7_5
// %bb.10:                              // %next.255
    add	x8, x0, #8
    adrp	x9, .LCPI7_0
    adrp	x10, .LCPI7_1
    ld1r	{ v0.2d }, [x8]
    adrp	x8, .LCPI7_2
    ldr	q1, [x9, :lo12:.LCPI7_0]
    adrp	x9, .LCPI7_3
    ldr	q2, [x10, :lo12:.LCPI7_1]
    ldr	q3, [x8, :lo12:.LCPI7_2]
    ldr	q4, [x9, :lo12:.LCPI7_3]
    ushl	v5.2d, v0.2d, v1.2d
    ushl	v6.2d, v0.2d, v2.2d
    ushl	v7.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v5.4s, v6.4s, v5.4s
    uzp1	v0.4s, v0.4s, v7.4s
    uzp1	v0.8h, v5.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x22]
    ldr	x8, [x20, #16]
    sub	x8, x8, #1
    dup	v0.2d, x8
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #16]
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	free
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_symbols_discard;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_symbols_discard            // -- Begin function asmx_symbols_discard
    .p2align	2
asmx_symbols_discard:                   // @asmx_symbols_discard
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    ldr	x19, [x0]
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    stp	x25, x30, [sp, #48]             // 16-byte Folded Spill
    cbz	x19, .LBB8_8
// %bb.1:                               // %next.275
    movi	v0.2d, #0000000000000000
    mov	x20, x1
    mov	x24, xzr
    str	d0, [x0]
    ldp	x21, x23, [x19]
    b	.LBB8_3
.LBB8_2:                                // %bb.advance
                                        //   in Loop: Header=BB8_3 Depth=1
    add	x24, x24, #1
    cmp	x24, x23
    b.hi	.LBB8_7
.LBB8_3:                                // %next.288
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB8_5 Depth 2
    ldr	x22, [x21, x24, lsl #3]
    cbnz	x22, .LBB8_5
    b	.LBB8_2
.LBB8_4:                                // %bb.release_entry
                                        //   in Loop: Header=BB8_5 Depth=2
    mov	x0, x22
    bl	free
    mov	x22, x25
    cbz	x25, .LBB8_2
.LBB8_5:                                // %next.295
                                        //   Parent Loop BB8_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x25, [x22, #8]
    cmn	x20, #1
    b.eq	.LBB8_4
// %bb.6:                               // %next.299
                                        //   in Loop: Header=BB8_5 Depth=2
    ldr	x8, [x22]
    sub	x0, x8, x20
    bl	free
    b	.LBB8_4
.LBB8_7:                                // %bb.release
    mov	x0, x21
    bl	free
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    mov	x0, x19
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    b	free
.LBB8_8:                                // %bb.done
    ldp	x25, x30, [sp, #48]             // 16-byte Folded Reload
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    ret
                                        // -- End function
