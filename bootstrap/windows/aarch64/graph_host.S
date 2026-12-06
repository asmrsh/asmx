    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_host_graph_block;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_graph_block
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
    .globl	asmx_host_graph_block
    .p2align	2
asmx_host_graph_block:                  // @asmx_host_graph_block
.seh_proc asmx_host_graph_block
// %bb.0:                               // %entry
    sub	sp, sp, #16
    .seh_stackalloc	16
    stp	x19, x30, [sp]                  // 16-byte Folded Spill
    .seh_save_lrpair	x19, 0
    .seh_endprologue
    mov	x19, x0
    mov	w0, #1                          // =0x1
    mov	w1, #56                         // =0x38
    bl	calloc
    cbz	x0, .LBB0_2
// %bb.1:                               // %next.5
    add	x8, x19, #16
    adrp	x9, .LCPI0_0
    adrp	x10, .LCPI0_1
    ld1r	{ v0.2d }, [x8]
    adrp	x8, .LCPI0_2
    ldr	q1, [x9, :lo12:.LCPI0_0]
    adrp	x9, .LCPI0_3
    ldr	q2, [x10, :lo12:.LCPI0_1]
    ldr	x10, [x19, #8]
    ldr	q3, [x8, :lo12:.LCPI0_2]
    ldr	q4, [x9, :lo12:.LCPI0_3]
    dup	v18.2d, x0
    add	x8, x10, #1
    dup	v5.2d, x10
    ushl	v6.2d, v0.2d, v1.2d
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v17.2d, x8
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v21.2d, v5.2d, v3.2d
    uzp1	v0.4s, v0.4s, v16.4s
    uzp1	v6.4s, v7.4s, v6.4s
    ushl	v5.2d, v5.2d, v4.2d
    ushl	v7.2d, v17.2d, v1.2d
    ushl	v16.2d, v17.2d, v2.2d
    ushl	v22.2d, v17.2d, v3.2d
    ushl	v17.2d, v17.2d, v4.2d
    ushl	v1.2d, v18.2d, v1.2d
    ushl	v2.2d, v18.2d, v2.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    uzp1	v5.4s, v5.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v0.8h, v6.8h, v0.8h
    uzp1	v17.4s, v17.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v2.8h, v18.8h, v5.8h
    xtn	v0.8b, v0.8h
    uzp1	v4.8h, v7.8h, v17.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    stp	d0, d2, [x0]
    stp	d3, d1, [x19, #8]
.LBB0_2:                                // %bb.done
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
    .def	asmx_host_graph_item;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_graph_item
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
    .globl	asmx_host_graph_item
    .p2align	2
asmx_host_graph_item:                   // @asmx_host_graph_item
.seh_proc asmx_host_graph_item
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x0
    mov	w0, #16                         // =0x10
    mov	x21, x2
    mov	x19, x1
    bl	malloc
    cbz	x0, .LBB1_2
// %bb.1:                               // %next.32
    ldr	x8, [x21, #32]
    adrp	x9, .LCPI1_0
    dup	v0.2d, x20
    adrp	x11, .LCPI1_1
    ldr	q2, [x9, :lo12:.LCPI1_0]
    adrp	x9, .LCPI1_3
    add	x10, x8, x19
    ldr	q3, [x11, :lo12:.LCPI1_1]
    ldr	q5, [x9, :lo12:.LCPI1_3]
    ld1r	{ v1.2d }, [x10]
    adrp	x10, .LCPI1_2
    dup	v6.2d, x0
    ldr	q4, [x10, :lo12:.LCPI1_2]
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v19.2d, v0.2d, v3.2d
    ushl	v16.2d, v1.2d, v2.2d
    ushl	v17.2d, v1.2d, v3.2d
    ushl	v18.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v20.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v4.2d, v6.2d, v4.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v17.4s, v16.4s
    uzp1	v7.4s, v19.4s, v7.4s
    uzp1	v1.4s, v1.4s, v18.4s
    uzp1	v0.4s, v0.4s, v20.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v2.8h, v2.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    stp	d1, d0, [x0]
    str	d2, [x8, x19]
.LBB1_2:                                // %bb.done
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
    .def	asmx_host_graph_read;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_graph_read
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
    .globl	asmx_host_graph_read
    .p2align	2
asmx_host_graph_read:                   // @asmx_host_graph_read
.seh_proc asmx_host_graph_read
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    mov	w0, #24                         // =0x18
    mov	x21, x2
    mov	x20, x1
    bl	malloc
    cbz	x0, .LBB2_2
// %bb.1:                               // %next.56
    adrp	x9, .LCPI2_0
    ldr	x8, [x21, #32]
    adrp	x10, .LCPI2_1
    dup	v0.2d, x20
    adrp	x11, .LCPI2_2
    ldr	q1, [x9, :lo12:.LCPI2_0]
    adrp	x9, .LCPI2_3
    ldr	q2, [x10, :lo12:.LCPI2_1]
    ldr	q3, [x11, :lo12:.LCPI2_2]
    ldr	q4, [x9, :lo12:.LCPI2_3]
    add	x10, x8, #32
    dup	v6.2d, x19
    ld1r	{ v5.2d }, [x10]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v18.2d, x0
    ushl	v22.2d, v6.2d, v1.2d
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v21.2d, v5.2d, v3.2d
    ushl	v5.2d, v5.2d, v4.2d
    uzp1	v0.4s, v0.4s, v17.4s
    ushl	v17.2d, v6.2d, v2.2d
    uzp1	v7.4s, v16.4s, v7.4s
    ushl	v16.2d, v6.2d, v3.2d
    ushl	v6.2d, v6.2d, v4.2d
    ushl	v1.2d, v18.2d, v1.2d
    ushl	v2.2d, v18.2d, v2.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    uzp1	v5.4s, v5.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    uzp1	v6.4s, v6.4s, v16.4s
    uzp1	v16.4s, v17.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v2.8h, v18.8h, v5.8h
    uzp1	v4.8h, v16.8h, v6.8h
    xtn	v0.8b, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    str	d2, [x0]
    stp	d3, d0, [x0, #8]
    str	d1, [x8, #32]
.LBB2_2:                                // %bb.done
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
    .def	asmx_host_graph_effect;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_graph_effect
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
    .globl	asmx_host_graph_effect
    .p2align	2
asmx_host_graph_effect:                 // @asmx_host_graph_effect
.seh_proc asmx_host_graph_effect
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    mov	w0, #24                         // =0x18
    mov	x21, x2
    mov	x20, x1
    bl	malloc
    cbz	x0, .LBB3_2
// %bb.1:                               // %next.81
    adrp	x9, .LCPI3_0
    ldr	x8, [x21, #32]
    adrp	x10, .LCPI3_1
    dup	v0.2d, x20
    adrp	x11, .LCPI3_2
    ldr	q1, [x9, :lo12:.LCPI3_0]
    adrp	x9, .LCPI3_3
    ldr	q2, [x10, :lo12:.LCPI3_1]
    ldr	q3, [x11, :lo12:.LCPI3_2]
    ldr	q4, [x9, :lo12:.LCPI3_3]
    add	x10, x8, #24
    dup	v6.2d, x19
    ld1r	{ v5.2d }, [x10]
    ushl	v7.2d, v0.2d, v1.2d
    ushl	v16.2d, v0.2d, v2.2d
    ushl	v17.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    dup	v18.2d, x0
    ushl	v22.2d, v6.2d, v1.2d
    ushl	v19.2d, v5.2d, v1.2d
    ushl	v20.2d, v5.2d, v2.2d
    ushl	v21.2d, v5.2d, v3.2d
    ushl	v5.2d, v5.2d, v4.2d
    uzp1	v0.4s, v0.4s, v17.4s
    ushl	v17.2d, v6.2d, v2.2d
    uzp1	v7.4s, v16.4s, v7.4s
    ushl	v16.2d, v6.2d, v3.2d
    ushl	v6.2d, v6.2d, v4.2d
    ushl	v1.2d, v18.2d, v1.2d
    ushl	v2.2d, v18.2d, v2.2d
    ushl	v3.2d, v18.2d, v3.2d
    ushl	v4.2d, v18.2d, v4.2d
    uzp1	v5.4s, v5.4s, v21.4s
    uzp1	v18.4s, v20.4s, v19.4s
    uzp1	v6.4s, v6.4s, v16.4s
    uzp1	v16.4s, v17.4s, v22.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v3.4s, v4.4s, v3.4s
    uzp1	v2.8h, v18.8h, v5.8h
    uzp1	v4.8h, v16.8h, v6.8h
    xtn	v0.8b, v0.8h
    uzp1	v1.8h, v1.8h, v3.8h
    xtn	v2.8b, v2.8h
    xtn	v3.8b, v4.8h
    xtn	v1.8b, v1.8h
    str	d2, [x0]
    stp	d3, d0, [x0, #8]
    str	d1, [x8, #24]
.LBB3_2:                                // %bb.done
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
    .def	asmx_host_graph_validate;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_graph_validate        // -- Begin function asmx_host_graph_validate
    .p2align	2
asmx_host_graph_validate:               // @asmx_host_graph_validate
.seh_proc asmx_host_graph_validate
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    ldp	x8, x0, [x0]
    add	x8, x8, #63
    lsr	x8, x8, #6
    cmp	x8, #1
    csinc	x20, x8, xzr, hi
    lsl	x1, x20, #5
    bl	calloc
    cbz	x0, .LBB4_2
// %bb.1:                               // %next.122
    mov	x21, x0
    ldp	x1, x0, [x19, #16]
    mov	x2, x20
    mov	x3, x21
    bl	asmx_graph_validate
    mov	x19, x0
    mov	x0, x21
    bl	free
    mov	x0, x19
.LBB4_2:                                // %common.ret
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
    .def	asmx_host_graph_free_list;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_graph_free_list       // -- Begin function asmx_host_graph_free_list
    .p2align	2
asmx_host_graph_free_list:              // @asmx_host_graph_free_list
// %bb.0:                               // %entry
    stp	x19, x30, [sp, #-16]!           // 16-byte Folded Spill
    cbz	x0, .LBB5_2
.LBB5_1:                                // %next.143
                                        // =>This Inner Loop Header: Depth=1
    ldr	x19, [x0]
    bl	free
    mov	x0, x19
    cbnz	x19, .LBB5_1
.LBB5_2:                                // %bb.done
    ldp	x19, x30, [sp], #16             // 16-byte Folded Reload
    ret
                                        // -- End function
    .def	asmx_host_graph_discard;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_graph_discard         // -- Begin function asmx_host_graph_discard
    .p2align	2
asmx_host_graph_discard:                // @asmx_host_graph_discard
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-64]!           // 16-byte Folded Spill
    ldr	x20, [x0, #16]
    mov	x19, x0
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    str	x30, [sp, #48]                  // 8-byte Spill
    cbnz	x20, .LBB6_3
.LBB6_1:                                // %bb.done
    movi	v0.2d, #0000000000000000
    movi	v1.2d, #0000000000000000
    stp	q0, q0, [x19]
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    ldr	x30, [sp, #48]                  // 8-byte Reload
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    str	d1, [x19, #32]
    ldp	x19, x20, [sp], #64             // 16-byte Folded Reload
    ret
.LBB6_2:                                // %asmx_host_graph_free_list.exit36
                                        //   in Loop: Header=BB6_3 Depth=1
    mov	x0, x20
    bl	free
    mov	x20, x21
    cbz	x21, .LBB6_1
.LBB6_3:                                // %next.153
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB6_4 Depth 2
                                        //     Child Loop BB6_7 Depth 2
                                        //     Child Loop BB6_10 Depth 2
    ldp	x0, x23, [x20, #16]
    ldr	x21, [x20]
    ldr	x22, [x20, #32]
    cbz	x0, .LBB6_5
.LBB6_4:                                // %next.143.i
                                        //   Parent Loop BB6_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x24, [x0]
    bl	free
    mov	x0, x24
    cbnz	x24, .LBB6_4
.LBB6_5:                                // %asmx_host_graph_free_list.exit
                                        //   in Loop: Header=BB6_3 Depth=1
    cbz	x23, .LBB6_8
// %bb.6:                               // %next.143.i23.preheader
                                        //   in Loop: Header=BB6_3 Depth=1
    mov	x0, x23
.LBB6_7:                                // %next.143.i23
                                        //   Parent Loop BB6_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x23, [x0]
    bl	free
    mov	x0, x23
    cbnz	x23, .LBB6_7
.LBB6_8:                                // %asmx_host_graph_free_list.exit28
                                        //   in Loop: Header=BB6_3 Depth=1
    cbz	x22, .LBB6_2
// %bb.9:                               // %next.143.i31.preheader
                                        //   in Loop: Header=BB6_3 Depth=1
    mov	x0, x22
.LBB6_10:                               // %next.143.i31
                                        //   Parent Loop BB6_3 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x22, [x0]
    bl	free
    mov	x0, x22
    cbnz	x22, .LBB6_10
    b	.LBB6_2
                                        // -- End function
