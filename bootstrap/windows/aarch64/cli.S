    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_cli_lookup;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_cli_lookup                 // -- Begin function asmx_cli_lookup
    .p2align	2
asmx_cli_lookup:                        // @asmx_cli_lookup
.seh_proc asmx_cli_lookup
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    adrp	x1, cli_extern
    add	x1, x1, :lo12:cli_extern
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB0_2
// %bb.1:
    mov	w0, #100                        // =0x64
    b	.LBB0_10
.LBB0_2:                                // %next.8
    adrp	x1, cli_extern_data
    add	x1, x1, :lo12:cli_extern_data
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_4
// %bb.3:
    mov	w0, #101                        // =0x65
    b	.LBB0_10
.LBB0_4:                                // %next.16
    adrp	x1, cli_indirect
    add	x1, x1, :lo12:cli_indirect
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_6
// %bb.5:
    mov	w0, #102                        // =0x66
    b	.LBB0_10
.LBB0_6:                                // %next.29.preheader
    adrp	x20, cli_options
    add	x20, x20, :lo12:cli_options
.LBB0_7:                                // %next.29
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_9
// %bb.8:                               // %next.36
                                        //   in Loop: Header=BB0_7 Depth=1
    ldrb	w8, [x20, #24]!
    cbnz	w8, .LBB0_7
    b	.LBB0_10
.LBB0_9:                                // %bb.found
    ldrb	w0, [x20, #16]
.LBB0_10:                               // %common.ret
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
    .def	asmx_cli_architecture;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_cli_architecture           // -- Begin function asmx_cli_architecture
    .p2align	2
asmx_cli_architecture:                  // @asmx_cli_architecture
.seh_proc asmx_cli_architecture
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x0
    mov	x19, xzr
    adrp	x21, cli_architectures
    add	x21, x21, :lo12:cli_architectures
.LBB1_1:                                // %next.52
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB1_4
// %bb.2:                               // %next.59
                                        //   in Loop: Header=BB1_1 Depth=1
    ldrb	w8, [x21, #16]!
    add	x19, x19, #1
    cbnz	w8, .LBB1_1
// %bb.3:
    mov	x19, #-1                        // =0xffffffffffffffff
.LBB1_4:                                // %common.ret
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
    .def	asmx_native_triple;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_triple              // -- Begin function asmx_native_triple
    .p2align	2
asmx_native_triple:                     // @asmx_native_triple
// %bb.0:                               // %entry
    sub	x8, x0, #1
    cmp	x8, #15
    b.hi	.LBB2_2
// %bb.1:                               // %switch.lookup
    adrp	x9, .Lswitch.table.asmx_target_triple
    add	x9, x9, :lo12:.Lswitch.table.asmx_target_triple
    ldr	x0, [x9, x8, lsl #3]
    ret
.LBB2_2:
    mov	x0, xzr
    ret
                                        // -- End function
    .def	asmx_target_triple;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_target_triple              // -- Begin function asmx_target_triple
    .p2align	2
asmx_target_triple:                     // @asmx_target_triple
.seh_proc asmx_target_triple
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x19, x0
    adrp	x20, cli_architectures
    add	x20, x20, :lo12:cli_architectures
    mov	x21, #-1                        // =0xffffffffffffffff
.LBB3_1:                                // %next.52.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB3_3
// %bb.2:                               // %next.59.i
                                        //   in Loop: Header=BB3_1 Depth=1
    ldrb	w8, [x20, #16]!
    add	x21, x21, #1
    cbnz	w8, .LBB3_1
    b	.LBB3_5
.LBB3_3:                                // %asmx_cli_architecture.exit
    cmp	x21, #15
    b.hi	.LBB3_5
// %bb.4:                               // %switch.lookup
    adrp	x8, .Lswitch.table.asmx_target_triple
    add	x8, x8, :lo12:.Lswitch.table.asmx_target_triple
    ldr	x19, [x8, x21, lsl #3]
.LBB3_5:                                // %asmx_native_triple.exit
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
    .def	cli_has_prefix;
    .scl	2;
    .type	32;
    .endef
    .globl	cli_has_prefix                  // -- Begin function cli_has_prefix
    .p2align	2
cli_has_prefix:                         // @cli_has_prefix
// %bb.0:                               // %entry
    ldrb	w10, [x1]
    cbz	w10, .LBB4_5
// %bb.1:                               // %next.136.preheader
    mov	x8, x0
    add	x9, x1, #1
    mov	w0, #1                          // =0x1
.LBB4_2:                                // %next.136
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x8], #1
    cmp	w11, w10
    b.ne	.LBB4_6
// %bb.3:                               // %next.143
                                        //   in Loop: Header=BB4_2 Depth=1
    ldrb	w10, [x9], #1
    cbnz	w10, .LBB4_2
// %bb.4:                               // %common.ret
    ret
.LBB4_5:
    mov	w0, #1                          // =0x1
    ret
.LBB4_6:
    mov	x0, xzr
    ret
                                        // -- End function
    .def	asmx_target_class;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_target_class               // -- Begin function asmx_target_class
    .p2align	2
asmx_target_class:                      // @asmx_target_class
// %bb.0:                               // %entry
    mov	w9, #112                        // =0x70
    adrp	x8, prefix_powerpc+1
    add	x8, x8, :lo12:prefix_powerpc+1
    mov	x10, x0
.LBB5_1:                                // %next.136.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	.LBB5_4
// %bb.2:                               // %next.143.i
                                        //   in Loop: Header=BB5_1 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB5_1
// %bb.3:
    mov	w0, #1                          // =0x1
    ret
.LBB5_4:                                // %next.136.i10.preheader
    mov	w9, #109                        // =0x6d
    adrp	x8, prefix_mips64+1
    add	x8, x8, :lo12:prefix_mips64+1
    mov	x10, x0
.LBB5_5:                                // %next.136.i10
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	.LBB5_8
// %bb.6:                               // %next.143.i18
                                        //   in Loop: Header=BB5_5 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB5_5
// %bb.7:
    mov	w0, #2                          // =0x2
    ret
.LBB5_8:                                // %next.136.i25.preheader
    mov	w9, #116                        // =0x74
    adrp	x8, prefix_thumb+1
    add	x8, x8, :lo12:prefix_thumb+1
    mov	x10, x0
.LBB5_9:                                // %next.136.i25
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x10], #1
    cmp	w11, w9
    b.ne	.LBB5_12
// %bb.10:                              // %next.143.i33
                                        //   in Loop: Header=BB5_9 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB5_9
// %bb.11:
    mov	w0, #3                          // =0x3
    ret
.LBB5_12:                               // %next.136.i40.preheader
    mov	w9, #115                        // =0x73
    adrp	x8, prefix_sparc+1
    add	x8, x8, :lo12:prefix_sparc+1
.LBB5_13:                               // %next.136.i40
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w10, [x0], #1
    cmp	w10, w9
    b.ne	.LBB5_16
// %bb.14:                              // %next.143.i48
                                        //   in Loop: Header=BB5_13 Depth=1
    ldrb	w9, [x8], #1
    cbnz	w9, .LBB5_13
// %bb.15:
    mov	w0, #4                          // =0x4
    ret
.LBB5_16:
    mov	w0, wzr
    ret
                                        // -- End function
    .def	asmx_cli;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_cli
.LCPI6_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI6_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI6_2:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI6_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_cli
    .p2align	2
asmx_cli:                               // @asmx_cli
.seh_proc asmx_cli
// %bb.0:                               // %entry
    sub	sp, sp, #160
    .seh_stackalloc	160
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x28, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x27, 128
    str	x30, [sp, #144]                 // 8-byte Spill
    .seh_save_reg	x30, 144
    .seh_endprologue
    adrp	x8, cli_clang_default
    add	x8, x8, :lo12:cli_clang_default
    adrp	x9, .LCPI6_0
    dup	v0.2d, x8
    ldr	q3, [x9, :lo12:.LCPI6_0]
    adrp	x9, cli_emit_default
    add	x9, x9, :lo12:cli_emit_default
    adrp	x10, .LCPI6_1
    mov	x19, x4
    dup	v1.2d, x9
    str	q3, [sp, #48]                   // 16-byte Spill
    ldr	q4, [x10, :lo12:.LCPI6_1]
    ushl	v2.2d, v0.2d, v3.2d
    mov	x20, x3
    mov	x21, x2
    ushl	v0.2d, v0.2d, v4.2d
    str	q4, [sp, #32]                   // 16-byte Spill
    mov	x22, x1
    ushl	v3.2d, v1.2d, v3.2d
    ushl	v1.2d, v1.2d, v4.2d
    fmov	d4, x8
    xtn	v2.2s, v2.2d
    cmp	w0, #2
    xtn	v0.2s, v0.2d
    xtn	v3.2s, v3.2d
    xtn	v1.2s, v1.2d
    mov	w10, v2.s[1]
    mov	w11, v3.s[1]
    mov	v2.b[1], w10
    mov	w10, v0.s[1]
    mov	v3.b[1], w11
    mov	w11, v1.s[1]
    mov	v2.b[2], v0.b[0]
    mov	v3.b[2], v1.b[0]
    mov	v2.b[3], w10
    mov	v3.b[3], w11
    zip1	v2.2s, v4.2s, v2.2s
    fmov	d4, x9
    zip1	v3.2s, v4.2s, v3.2s
    str	d2, [x2, #16]
    str	d3, [x2, #56]
    b.ne	.LBB6_4
// %bb.1:                               // %next.204
    mov	w24, w0
    mov	x0, x22
    mov	x1, x20
    mov	x2, x20
    mov	x3, x19
    bl	asmx_elf_word
    adrp	x1, cli_help
    add	x1, x1, :lo12:cli_help
    mov	x23, x0
    bl	asmx_streq
    cbnz	x0, .LBB6_3
// %bb.2:                               // %next.221
    adrp	x1, cli_help_short
    add	x1, x1, :lo12:cli_help_short
    mov	x0, x23
    bl	asmx_streq
    cbz	x0, .LBB6_68
.LBB6_3:
    mov	w0, #2                          // =0x2
    b	.LBB6_70
.LBB6_4:                                // %bb.argument.preheader
    b.lo	.LBB6_66
.LBB6_5:                                // %next.242.lr.ph
    adrp	x8, .LCPI6_2
    adrp	x23, cli_stop
    add	x23, x23, :lo12:cli_stop
    ldr	q0, [x8, :lo12:.LCPI6_2]
    adrp	x8, .LCPI6_3
    mov	w25, w0
    mov	w24, #1                         // =0x1
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI6_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB6_6:                                // %next.242
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB6_15 Depth 2
                                        //     Child Loop BB6_31 Depth 2
                                        //     Child Loop BB6_34 Depth 2
                                        //     Child Loop BB6_53 Depth 2
    mul	x1, x24, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	asmx_elf_word
    ldrb	w8, [x0]
    mov	x27, x0
    cmp	w8, #45
    b.ne	.LBB6_10
// %bb.7:                               // %next.260
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x23
    mov	x1, x27
    bl	asmx_streq
    cbz	x0, .LBB6_13
// %bb.8:                               // %bb.last_input
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x8, x24, #2
    cmp	x8, x25
    b.ne	.LBB6_67
// %bb.9:                               // %next.429
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    mov	x0, x22
    mov	x2, x20
    mul	x1, x24, x20
    mov	x3, x19
    bl	asmx_elf_word
    mov	x27, x0
.LBB6_10:                               // %bb.input
                                        //   in Loop: Header=BB6_6 Depth=1
    ldr	x8, [x21]
    cbnz	x8, .LBB6_67
// %bb.11:                              // %next.445
                                        //   in Loop: Header=BB6_6 Depth=1
    dup	v0.2d, x27
    ldp	q2, q1, [sp]                    // 32-byte Folded Reload
    ldp	q3, q4, [sp, #32]               // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x21]
.LBB6_12:                               // %bb.next
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    cmp	x24, x25
    b.lo	.LBB6_6
    b	.LBB6_66
.LBB6_13:                               // %next.268
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w8, [x27, #1]
    cbz	w8, .LBB6_10
// %bb.14:                              // %bb.split.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x28, x27
    ldrb	w8, [x28]
    cbz	w8, .LBB6_17
.LBB6_15:                               // %bb.split
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cmp	w8, #61
    b.eq	.LBB6_19
// %bb.16:                              // %next.281
                                        //   in Loop: Header=BB6_15 Depth=2
    add	x28, x28, #1
    ldrb	w8, [x28]
    cbnz	w8, .LBB6_15
.LBB6_17:                               // %bb.separate
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_extern
    add	x1, x1, :lo12:cli_extern
    bl	asmx_streq
    cbz	x0, .LBB6_23
// %bb.18:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #100                       // =0x64
    b	.LBB6_38
.LBB6_19:                               // %bb.attached
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_extern
    add	x1, x1, :lo12:cli_extern
    strb	wzr, [x28]
    bl	asmx_streq
    cbz	x0, .LBB6_21
// %bb.20:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #100                       // =0x64
    b	.LBB6_27
.LBB6_21:                               // %next.8.i
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_extern_data
    add	x1, x1, :lo12:cli_extern_data
    bl	asmx_streq
    cbz	x0, .LBB6_25
// %bb.22:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #101                       // =0x65
    b	.LBB6_27
.LBB6_23:                               // %next.8.i90
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_extern_data
    add	x1, x1, :lo12:cli_extern_data
    bl	asmx_streq
    cbz	x0, .LBB6_28
// %bb.24:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #101                       // =0x65
    b	.LBB6_38
.LBB6_25:                               // %next.16.i
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_indirect
    add	x1, x1, :lo12:cli_indirect
    bl	asmx_streq
    cbz	x0, .LBB6_30
// %bb.26:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #102                       // =0x66
.LBB6_27:                               // %asmx_cli_lookup.exit.thread
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	w8, #61                         // =0x3d
    strb	w8, [x28], #1
    b	.LBB6_41
.LBB6_28:                               // %next.16.i93
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x27
    adrp	x1, cli_indirect
    add	x1, x1, :lo12:cli_indirect
    bl	asmx_streq
    cbz	x0, .LBB6_33
// %bb.29:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w26, #102                       // =0x66
    b	.LBB6_38
.LBB6_30:                               // %next.29.i.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x26, cli_options
    add	x26, x26, :lo12:cli_options
.LBB6_31:                               // %next.29.i
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, x26
    bl	asmx_streq
    cbnz	x0, .LBB6_36
// %bb.32:                              // %next.36.i
                                        //   in Loop: Header=BB6_31 Depth=2
    ldrb	w8, [x26, #24]!
    cbnz	w8, .LBB6_31
    b	.LBB6_71
.LBB6_33:                               // %next.29.i96.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x28, cli_options
    add	x28, x28, :lo12:cli_options
.LBB6_34:                               // %next.29.i96
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB6_37
// %bb.35:                              // %next.36.i105
                                        //   in Loop: Header=BB6_34 Depth=2
    ldrb	w8, [x28, #24]!
    mov	x26, xzr
    cbnz	w8, .LBB6_34
    b	.LBB6_38
.LBB6_36:                               // %asmx_cli_lookup.exit
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w26, [x26, #16]
    mov	w8, #61                         // =0x3d
    strb	w8, [x28], #1
    cbnz	x26, .LBB6_41
    b	.LBB6_67
.LBB6_37:                               // %bb.found.i100
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w26, [x28, #16]
.LBB6_38:                               // %asmx_cli_lookup.exit110
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x24, x24, #1
    cmp	x24, x25
    b.hs	.LBB6_67
// %bb.39:                              // %next.302
                                        //   in Loop: Header=BB6_6 Depth=1
    mul	x1, x24, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	asmx_elf_word
    ldrb	w8, [x0]
    mov	x28, x0
    mov	x0, xzr
    cmp	w8, #45
    b.eq	.LBB6_70
// %bb.40:                              // %next.302
                                        //   in Loop: Header=BB6_6 Depth=1
    cbz	x26, .LBB6_70
.LBB6_41:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #98
    b.le	.LBB6_45
// %bb.42:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    b.gt	.LBB6_49
// %bb.43:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #99
    b.eq	.LBB6_56
// %bb.44:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    b.eq	.LBB6_48
    b	.LBB6_55
.LBB6_45:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #96
    b.eq	.LBB6_52
// %bb.46:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #97
    b.eq	.LBB6_59
// %bb.47:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #98
    b.ne	.LBB6_55
.LBB6_48:                               // %bb.source_signature
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #100
    mov	x0, x28
    cset	w1, eq
    bl	asmx_native_signature_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_49:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #101
    b.eq	.LBB6_58
// %bb.50:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #102
    b.ne	.LBB6_55
// %bb.51:                              // %bb.indirect_signature
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    bl	asmx_native_indirect_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_52:                               // %next.52.i.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x26, xzr
    adrp	x27, cli_architectures
    add	x27, x27, :lo12:cli_architectures
.LBB6_53:                               // %next.52.i
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x28
    mov	x1, x27
    bl	asmx_streq
    cbnz	x0, .LBB6_62
// %bb.54:                              // %next.59.i
                                        //   in Loop: Header=BB6_53 Depth=2
    ldrb	w8, [x27, #16]!
    sub	x26, x26, #1
    cbnz	w8, .LBB6_53
    b	.LBB6_70
.LBB6_55:                               // %next.350
                                        //   in Loop: Header=BB6_6 Depth=1
    dup	v0.2d, x28
    ldp	q2, q1, [sp]                    // 32-byte Folded Reload
    ldp	q3, q4, [sp, #32]               // 32-byte Folded Reload
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x26, x21]
    b	.LBB6_12
.LBB6_56:                               // %bb.os_runtime
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x0, cli_system
    add	x0, x0, :lo12:cli_system
    mov	x1, x28
    bl	asmx_streq
    cbz	x0, .LBB6_64
// %bb.57:                              // %bb.system_runtime
                                        //   in Loop: Header=BB6_6 Depth=1
    strb	wzr, [x21, #74]
    b	.LBB6_12
.LBB6_58:                               // %bb.source_data
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    bl	asmx_native_external_data_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_59:                               // %bb.source_arity
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x1, x21, #64
    mov	x0, x28
    bl	asmx_literal
    cbz	x0, .LBB6_70
// %bb.60:                              // %next.373
                                        //   in Loop: Header=BB6_6 Depth=1
    ldur	x8, [x21, #64]
    cmp	x8, #8
    b.hi	.LBB6_67
// %bb.61:                              // %next.379
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	w8, #1                          // =0x1
    strb	w8, [x21, #73]
    b	.LBB6_12
.LBB6_62:                               // %asmx_cli_architecture.exit
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x26, #1
    b.eq	.LBB6_67
// %bb.63:                              // %next.361
                                        //   in Loop: Header=BB6_6 Depth=1
    neg	x8, x26
    strb	w8, [x21, #72]
    b	.LBB6_12
.LBB6_64:                               // %next.408
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x0, cli_external
    add	x0, x0, :lo12:cli_external
    mov	x1, x28
    bl	asmx_streq
    cbz	x0, .LBB6_70
// %bb.65:                              // %next.416
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	w8, #1                          // =0x1
    strb	w8, [x21, #74]
    b	.LBB6_12
.LBB6_66:
    mov	w0, #1                          // =0x1
    b	.LBB6_70
.LBB6_67:
    mov	x0, xzr
    b	.LBB6_70
.LBB6_68:                               // %next.229
    adrp	x1, cli_version
    add	x1, x1, :lo12:cli_version
    mov	x0, x23
    bl	asmx_streq
    mov	x8, x0
    mov	w0, w24
    cbz	x8, .LBB6_5
// %bb.69:
    mov	w0, #3                          // =0x3
.LBB6_70:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #144]                 // 8-byte Reload
    .seh_save_reg	x30, 144
    ldp	x27, x28, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #160
    .seh_stackalloc	160
    .seh_endepilogue
    ret
.LBB6_71:                               // %asmx_cli_lookup.exit.thread115
    mov	w8, #61                         // =0x3d
    mov	x0, xzr
    strb	w8, [x28]
    b	.LBB6_70
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	cli_options                     // @cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	cli_architectures               // @cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"

    .globl	cli_help                        // @cli_help
cli_help:
    .asciz	"--help"

    .globl	cli_help_short                  // @cli_help_short
cli_help_short:
    .asciz	"-h"

    .globl	cli_version                     // @cli_version
cli_version:
    .asciz	"--version"

    .globl	cli_stop                        // @cli_stop
cli_stop:
    .asciz	"--"

    .globl	cli_clang_default               // @cli_clang_default
cli_clang_default:
    .asciz	"clang"

    .globl	cli_emit_default                // @cli_emit_default
cli_emit_default:
    .asciz	"asm"

    .globl	cli_system                      // @cli_system
cli_system:
    .asciz	"system"

    .globl	cli_external                    // @cli_external
cli_external:
    .asciz	"external"

    .globl	cli_extern                      // @cli_extern
cli_extern:
    .asciz	"--extern"

    .globl	cli_extern_data                 // @cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"

    .globl	cli_indirect                    // @cli_indirect
cli_indirect:
    .asciz	"--indirect"

    .globl	triple_x86_64                   // @triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"

    .globl	triple_aarch64                  // @triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"

    .globl	triple_riscv64                  // @triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"

    .globl	triple_armv7                    // @triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"

    .globl	triple_thumbv7                  // @triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"

    .globl	triple_powerpc64le              // @triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"

    .globl	triple_powerpc64                // @triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"

    .globl	triple_s390x                    // @triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"

    .globl	triple_loongarch64              // @triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"

    .globl	triple_i386                     // @triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"

    .globl	triple_riscv32                  // @triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"

    .globl	triple_mips64                   // @triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"

    .globl	triple_mips64el                 // @triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"

    .globl	triple_mips                     // @triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"

    .globl	triple_mipsel                   // @triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"

    .globl	triple_sparc                    // @triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"

    .globl	prefix_powerpc                  // @prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"

    .globl	prefix_mips64                   // @prefix_mips64
prefix_mips64:
    .asciz	"mips64"

    .globl	prefix_thumb                    // @prefix_thumb
prefix_thumb:
    .asciz	"thumb"

    .globl	prefix_sparc                    // @prefix_sparc
prefix_sparc:
    .asciz	"sparc"

    .p2align	3, 0x0                          // @switch.table.asmx_target_triple
.Lswitch.table.asmx_target_triple:
    .xword	triple_x86_64
    .xword	triple_aarch64
    .xword	triple_riscv64
    .xword	triple_armv7
    .xword	triple_thumbv7
    .xword	triple_powerpc64le
    .xword	triple_powerpc64
    .xword	triple_s390x
    .xword	triple_loongarch64
    .xword	triple_i386
    .xword	triple_riscv32
    .xword	triple_mips64
    .xword	triple_mips64el
    .xword	triple_mips
    .xword	triple_mipsel
    .xword	triple_sparc

