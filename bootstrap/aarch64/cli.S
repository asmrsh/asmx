    .file	"<stdin>"
    .text
    .globl	asmx_cli_lookup                 // -- Begin function asmx_cli_lookup
    .p2align	2
    .type	asmx_cli_lookup,@function
asmx_cli_lookup:                        // @asmx_cli_lookup
    .cfi_startproc
// %bb.0:                               // %entry
    str	x30, [sp, #-32]!                // 8-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    adrp	x1, :got:cli_extern
    mov	x19, x0
    ldr	x1, [x1, :got_lo12:cli_extern]
    bl	asmx_streq
    cbz	x0, .LBB0_2
// %bb.1:
    mov	w0, #100                        // =0x64
    b	.LBB0_10
.LBB0_2:                                // %next.8
    adrp	x1, :got:cli_extern_data
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:cli_extern_data]
    bl	asmx_streq
    cbz	x0, .LBB0_4
// %bb.3:
    mov	w0, #101                        // =0x65
    b	.LBB0_10
.LBB0_4:                                // %next.16
    adrp	x1, :got:cli_indirect
    mov	x0, x19
    ldr	x1, [x1, :got_lo12:cli_indirect]
    bl	asmx_streq
    cbz	x0, .LBB0_6
// %bb.5:
    mov	w0, #102                        // =0x66
    b	.LBB0_10
.LBB0_6:                                // %next.29.preheader
    adrp	x20, :got:cli_options
    ldr	x20, [x20, :got_lo12:cli_options]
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
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldr	x30, [sp], #32                  // 8-byte Folded Reload
    ret
.Lfunc_end0:
    .size	asmx_cli_lookup, .Lfunc_end0-asmx_cli_lookup
    .cfi_endproc
                                        // -- End function
    .globl	asmx_cli_architecture           // -- Begin function asmx_cli_architecture
    .p2align	2
    .type	asmx_cli_architecture,@function
asmx_cli_architecture:                  // @asmx_cli_architecture
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    adrp	x21, :got:cli_architectures
    mov	x20, x0
    mov	x19, xzr
    ldr	x21, [x21, :got_lo12:cli_architectures]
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
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end1:
    .size	asmx_cli_architecture, .Lfunc_end1-asmx_cli_architecture
    .cfi_endproc
                                        // -- End function
    .globl	asmx_native_triple              // -- Begin function asmx_native_triple
    .p2align	2
    .type	asmx_native_triple,@function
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
.Lfunc_end2:
    .size	asmx_native_triple, .Lfunc_end2-asmx_native_triple
                                        // -- End function
    .globl	asmx_target_triple              // -- Begin function asmx_target_triple
    .p2align	2
    .type	asmx_target_triple,@function
asmx_target_triple:                     // @asmx_target_triple
    .cfi_startproc
// %bb.0:                               // %entry
    stp	x30, x21, [sp, #-32]!           // 16-byte Folded Spill
    stp	x20, x19, [sp, #16]             // 16-byte Folded Spill
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    adrp	x20, :got:cli_architectures
    mov	x19, x0
    mov	x21, #-1                        // =0xffffffffffffffff
    ldr	x20, [x20, :got_lo12:cli_architectures]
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
    ldp	x20, x19, [sp, #16]             // 16-byte Folded Reload
    ldp	x30, x21, [sp], #32             // 16-byte Folded Reload
    ret
.Lfunc_end3:
    .size	asmx_target_triple, .Lfunc_end3-asmx_target_triple
    .cfi_endproc
                                        // -- End function
    .globl	cli_has_prefix                  // -- Begin function cli_has_prefix
    .p2align	2
    .type	cli_has_prefix,@function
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
.Lfunc_end4:
    .size	cli_has_prefix, .Lfunc_end4-cli_has_prefix
                                        // -- End function
    .globl	asmx_target_class               // -- Begin function asmx_target_class
    .p2align	2
    .type	asmx_target_class,@function
asmx_target_class:                      // @asmx_target_class
// %bb.0:                               // %entry
    adrp	x8, :got:prefix_powerpc
    mov	w10, #112                       // =0x70
    mov	x9, x0
    ldr	x8, [x8, :got_lo12:prefix_powerpc]
    add	x8, x8, #1
.LBB5_1:                                // %next.136.i
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x9], #1
    cmp	w11, w10
    b.ne	.LBB5_4
// %bb.2:                               // %next.143.i
                                        //   in Loop: Header=BB5_1 Depth=1
    ldrb	w10, [x8], #1
    cbnz	w10, .LBB5_1
// %bb.3:
    mov	w0, #1                          // =0x1
    ret
.LBB5_4:                                // %next.136.i10.preheader
    adrp	x8, :got:prefix_mips64
    mov	w10, #109                       // =0x6d
    mov	x9, x0
    ldr	x8, [x8, :got_lo12:prefix_mips64]
    add	x8, x8, #1
.LBB5_5:                                // %next.136.i10
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x9], #1
    cmp	w11, w10
    b.ne	.LBB5_8
// %bb.6:                               // %next.143.i18
                                        //   in Loop: Header=BB5_5 Depth=1
    ldrb	w10, [x8], #1
    cbnz	w10, .LBB5_5
// %bb.7:
    mov	w0, #2                          // =0x2
    ret
.LBB5_8:                                // %next.136.i25.preheader
    adrp	x8, :got:prefix_thumb
    mov	w10, #116                       // =0x74
    mov	x9, x0
    ldr	x8, [x8, :got_lo12:prefix_thumb]
    add	x8, x8, #1
.LBB5_9:                                // %next.136.i25
                                        // =>This Inner Loop Header: Depth=1
    ldrb	w11, [x9], #1
    cmp	w11, w10
    b.ne	.LBB5_12
// %bb.10:                              // %next.143.i33
                                        //   in Loop: Header=BB5_9 Depth=1
    ldrb	w10, [x8], #1
    cbnz	w10, .LBB5_9
// %bb.11:
    mov	w0, #3                          // =0x3
    ret
.LBB5_12:                               // %next.136.i40.preheader
    adrp	x8, :got:prefix_sparc
    mov	w9, #115                        // =0x73
    ldr	x8, [x8, :got_lo12:prefix_sparc]
    add	x8, x8, #1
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
.Lfunc_end5:
    .size	asmx_target_class, .Lfunc_end5-asmx_target_class
                                        // -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_cli,@function
asmx_cli:                               // @asmx_cli
    .cfi_startproc
// %bb.0:                               // %entry
    sub	sp, sp, #160
    stp	x29, x30, [sp, #64]             // 16-byte Folded Spill
    stp	x28, x27, [sp, #80]             // 16-byte Folded Spill
    stp	x26, x25, [sp, #96]             // 16-byte Folded Spill
    stp	x24, x23, [sp, #112]            // 16-byte Folded Spill
    stp	x22, x21, [sp, #128]            // 16-byte Folded Spill
    stp	x20, x19, [sp, #144]            // 16-byte Folded Spill
    .cfi_def_cfa_offset 160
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
    adrp	x8, :got:cli_clang_default
    adrp	x9, .LCPI6_0
    adrp	x10, :got:cli_emit_default
    ldr	x8, [x8, :got_lo12:cli_clang_default]
    ldr	x10, [x10, :got_lo12:cli_emit_default]
    ldr	q3, [x9, :lo12:.LCPI6_0]
    adrp	x9, .LCPI6_1
    mov	x19, x4
    mov	x20, x3
    dup	v0.2d, x8
    dup	v1.2d, x10
    str	q3, [sp, #48]                   // 16-byte Spill
    ldr	q4, [x9, :lo12:.LCPI6_1]
    mov	x21, x2
    mov	x22, x1
    cmp	w0, #2
    ushl	v2.2d, v0.2d, v3.2d
    ushl	v3.2d, v1.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    ushl	v1.2d, v1.2d, v4.2d
    str	q4, [sp, #32]                   // 16-byte Spill
    fmov	d4, x8
    xtn	v2.2s, v2.2d
    xtn	v3.2s, v3.2d
    xtn	v0.2s, v0.2d
    xtn	v1.2s, v1.2d
    mov	w9, v2.s[1]
    mov	w11, v3.s[1]
    mov	v2.b[1], w9
    mov	v3.b[1], w11
    mov	w9, v0.s[1]
    mov	w11, v1.s[1]
    mov	v2.b[2], v0.b[0]
    mov	v3.b[2], v1.b[0]
    mov	v2.b[3], w9
    mov	v3.b[3], w11
    zip1	v2.2s, v4.2s, v2.2s
    fmov	d4, x10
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
    adrp	x1, :got:cli_help
    mov	x23, x0
    ldr	x1, [x1, :got_lo12:cli_help]
    bl	asmx_streq
    cbnz	x0, .LBB6_3
// %bb.2:                               // %next.221
    adrp	x1, :got:cli_help_short
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:cli_help_short]
    bl	asmx_streq
    cbz	x0, .LBB6_68
.LBB6_3:
    mov	w0, #2                          // =0x2
    b	.LBB6_70
.LBB6_4:                                // %bb.argument.preheader
    b.lo	.LBB6_66
.LBB6_5:                                // %next.242.lr.ph
    adrp	x8, .LCPI6_2
    adrp	x23, :got:cli_stop
    adrp	x24, :got:cli_extern
    ldr	q0, [x8, :lo12:.LCPI6_2]
    adrp	x8, .LCPI6_3
    ldr	x23, [x23, :got_lo12:cli_stop]
    ldr	x24, [x24, :got_lo12:cli_extern]
    mov	w26, w0
    mov	w25, #1                         // =0x1
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI6_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB6_6:                                // %next.242
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB6_15 Depth 2
                                        //     Child Loop BB6_31 Depth 2
                                        //     Child Loop BB6_34 Depth 2
                                        //     Child Loop BB6_53 Depth 2
    mul	x1, x25, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	asmx_elf_word
    ldrb	w8, [x0]
    mov	x28, x0
    cmp	w8, #45
    b.ne	.LBB6_10
// %bb.7:                               // %next.260
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x23
    mov	x1, x28
    bl	asmx_streq
    cbz	x0, .LBB6_13
// %bb.8:                               // %bb.last_input
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x8, x25, #2
    cmp	x8, x26
    b.ne	.LBB6_67
// %bb.9:                               // %next.429
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x25, x25, #1
    mov	x0, x22
    mov	x2, x20
    mul	x1, x25, x20
    mov	x3, x19
    bl	asmx_elf_word
    mov	x28, x0
.LBB6_10:                               // %bb.input
                                        //   in Loop: Header=BB6_6 Depth=1
    ldr	x8, [x21]
    cbnz	x8, .LBB6_67
// %bb.11:                              // %next.445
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
    str	d0, [x21]
.LBB6_12:                               // %bb.next
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x25, x25, #1
    cmp	x25, x26
    b.lo	.LBB6_6
    b	.LBB6_66
.LBB6_13:                               // %next.268
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w8, [x28, #1]
    cbz	w8, .LBB6_10
// %bb.14:                              // %bb.split.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x29, x28
    ldrb	w8, [x29]
    cbz	w8, .LBB6_17
.LBB6_15:                               // %bb.split
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    cmp	w8, #61
    b.eq	.LBB6_19
// %bb.16:                              // %next.281
                                        //   in Loop: Header=BB6_15 Depth=2
    add	x29, x29, #1
    ldrb	w8, [x29]
    cbnz	w8, .LBB6_15
.LBB6_17:                               // %bb.separate
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    mov	x1, x24
    bl	asmx_streq
    cbz	x0, .LBB6_23
// %bb.18:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #100                       // =0x64
    b	.LBB6_38
.LBB6_19:                               // %bb.attached
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x28
    mov	x1, x24
    strb	wzr, [x29]
    bl	asmx_streq
    cbz	x0, .LBB6_21
// %bb.20:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #100                       // =0x64
    b	.LBB6_27
.LBB6_21:                               // %next.8.i
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x1, :got:cli_extern_data
    mov	x0, x28
    ldr	x1, [x1, :got_lo12:cli_extern_data]
    bl	asmx_streq
    cbz	x0, .LBB6_25
// %bb.22:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #101                       // =0x65
    b	.LBB6_27
.LBB6_23:                               // %next.8.i90
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x1, :got:cli_extern_data
    mov	x0, x28
    ldr	x1, [x1, :got_lo12:cli_extern_data]
    bl	asmx_streq
    cbz	x0, .LBB6_28
// %bb.24:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #101                       // =0x65
    b	.LBB6_38
.LBB6_25:                               // %next.16.i
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x1, :got:cli_indirect
    mov	x0, x28
    ldr	x1, [x1, :got_lo12:cli_indirect]
    bl	asmx_streq
    cbz	x0, .LBB6_30
// %bb.26:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #102                       // =0x66
.LBB6_27:                               // %asmx_cli_lookup.exit.thread
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	w8, #61                         // =0x3d
    strb	w8, [x29], #1
    b	.LBB6_41
.LBB6_28:                               // %next.16.i93
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x1, :got:cli_indirect
    mov	x0, x28
    ldr	x1, [x1, :got_lo12:cli_indirect]
    bl	asmx_streq
    cbz	x0, .LBB6_33
// %bb.29:                              //   in Loop: Header=BB6_6 Depth=1
    mov	w27, #102                       // =0x66
    b	.LBB6_38
.LBB6_30:                               // %next.29.i.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x27, :got:cli_options
    ldr	x27, [x27, :got_lo12:cli_options]
.LBB6_31:                               // %next.29.i
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x28
    mov	x1, x27
    bl	asmx_streq
    cbnz	x0, .LBB6_36
// %bb.32:                              // %next.36.i
                                        //   in Loop: Header=BB6_31 Depth=2
    ldrb	w8, [x27, #24]!
    cbnz	w8, .LBB6_31
    b	.LBB6_71
.LBB6_33:                               // %next.29.i96.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x29, :got:cli_options
    ldr	x29, [x29, :got_lo12:cli_options]
.LBB6_34:                               // %next.29.i96
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x28
    mov	x1, x29
    bl	asmx_streq
    cbnz	x0, .LBB6_37
// %bb.35:                              // %next.36.i105
                                        //   in Loop: Header=BB6_34 Depth=2
    ldrb	w8, [x29, #24]!
    mov	x27, xzr
    cbnz	w8, .LBB6_34
    b	.LBB6_38
.LBB6_36:                               // %asmx_cli_lookup.exit
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w27, [x27, #16]
    mov	w8, #61                         // =0x3d
    strb	w8, [x29], #1
    cbnz	x27, .LBB6_41
    b	.LBB6_67
.LBB6_37:                               // %bb.found.i100
                                        //   in Loop: Header=BB6_6 Depth=1
    ldrb	w27, [x29, #16]
.LBB6_38:                               // %asmx_cli_lookup.exit110
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x25, x25, #1
    cmp	x25, x26
    b.hs	.LBB6_67
// %bb.39:                              // %next.302
                                        //   in Loop: Header=BB6_6 Depth=1
    mul	x1, x25, x20
    mov	x0, x22
    mov	x2, x20
    mov	x3, x19
    bl	asmx_elf_word
    ldrb	w8, [x0]
    mov	x29, x0
    mov	x0, xzr
    cmp	w8, #45
    b.eq	.LBB6_70
// %bb.40:                              // %next.302
                                        //   in Loop: Header=BB6_6 Depth=1
    cbz	x27, .LBB6_70
.LBB6_41:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #98
    b.le	.LBB6_45
// %bb.42:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #100
    b.gt	.LBB6_49
// %bb.43:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #99
    b.eq	.LBB6_56
// %bb.44:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #100
    b.eq	.LBB6_48
    b	.LBB6_55
.LBB6_45:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #96
    b.eq	.LBB6_52
// %bb.46:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #97
    b.eq	.LBB6_59
// %bb.47:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #98
    b.ne	.LBB6_55
.LBB6_48:                               // %bb.source_signature
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #100
    mov	x0, x29
    cset	w1, eq
    bl	asmx_native_signature_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_49:                               // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #101
    b.eq	.LBB6_58
// %bb.50:                              // %next.322
                                        //   in Loop: Header=BB6_6 Depth=1
    cmp	x27, #102
    b.ne	.LBB6_55
// %bb.51:                              // %bb.indirect_signature
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x29
    bl	asmx_native_indirect_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_52:                               // %next.52.i.preheader
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x28, :got:cli_architectures
    mov	x27, xzr
    ldr	x28, [x28, :got_lo12:cli_architectures]
.LBB6_53:                               // %next.52.i
                                        //   Parent Loop BB6_6 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x29
    mov	x1, x28
    bl	asmx_streq
    cbnz	x0, .LBB6_62
// %bb.54:                              // %next.59.i
                                        //   in Loop: Header=BB6_53 Depth=2
    ldrb	w8, [x28, #16]!
    sub	x27, x27, #1
    cbnz	w8, .LBB6_53
    b	.LBB6_70
.LBB6_55:                               // %next.350
                                        //   in Loop: Header=BB6_6 Depth=1
    dup	v0.2d, x29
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
    str	d0, [x27, x21]
    b	.LBB6_12
.LBB6_56:                               // %bb.os_runtime
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x0, :got:cli_system
    mov	x1, x29
    ldr	x0, [x0, :got_lo12:cli_system]
    bl	asmx_streq
    cbz	x0, .LBB6_64
// %bb.57:                              // %bb.system_runtime
                                        //   in Loop: Header=BB6_6 Depth=1
    strb	wzr, [x21, #74]
    b	.LBB6_12
.LBB6_58:                               // %bb.source_data
                                        //   in Loop: Header=BB6_6 Depth=1
    mov	x0, x29
    bl	asmx_native_external_data_cli
    cbz	w0, .LBB6_12
    b	.LBB6_67
.LBB6_59:                               // %bb.source_arity
                                        //   in Loop: Header=BB6_6 Depth=1
    add	x1, x21, #64
    mov	x0, x29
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
    cmp	x27, #1
    b.eq	.LBB6_67
// %bb.63:                              // %next.361
                                        //   in Loop: Header=BB6_6 Depth=1
    neg	x8, x27
    strb	w8, [x21, #72]
    b	.LBB6_12
.LBB6_64:                               // %next.408
                                        //   in Loop: Header=BB6_6 Depth=1
    adrp	x0, :got:cli_external
    mov	x1, x29
    ldr	x0, [x0, :got_lo12:cli_external]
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
    adrp	x1, :got:cli_version
    mov	x0, x23
    ldr	x1, [x1, :got_lo12:cli_version]
    bl	asmx_streq
    mov	x8, x0
    mov	w0, w24
    cbz	x8, .LBB6_5
// %bb.69:
    mov	w0, #3                          // =0x3
.LBB6_70:                               // %common.ret
    ldp	x20, x19, [sp, #144]            // 16-byte Folded Reload
    ldp	x22, x21, [sp, #128]            // 16-byte Folded Reload
    ldp	x24, x23, [sp, #112]            // 16-byte Folded Reload
    ldp	x26, x25, [sp, #96]             // 16-byte Folded Reload
    ldp	x28, x27, [sp, #80]             // 16-byte Folded Reload
    ldp	x29, x30, [sp, #64]             // 16-byte Folded Reload
    add	sp, sp, #160
    ret
.LBB6_71:                               // %asmx_cli_lookup.exit.thread115
    mov	w8, #61                         // =0x3d
    mov	x0, xzr
    strb	w8, [x29]
    b	.LBB6_70
.Lfunc_end6:
    .size	asmx_cli, .Lfunc_end6-asmx_cli
    .cfi_endproc
                                        // -- End function
    .type	cli_options,@object             // @cli_options
    .section	.rodata,"a",@progbits
    .globl	cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	cli_options, 288

    .type	cli_architectures,@object       // @cli_architectures
    .globl	cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"
    .size	cli_architectures, 273

    .type	cli_help,@object                // @cli_help
    .globl	cli_help
cli_help:
    .asciz	"--help"
    .size	cli_help, 7

    .type	cli_help_short,@object          // @cli_help_short
    .globl	cli_help_short
cli_help_short:
    .asciz	"-h"
    .size	cli_help_short, 3

    .type	cli_version,@object             // @cli_version
    .globl	cli_version
cli_version:
    .asciz	"--version"
    .size	cli_version, 10

    .type	cli_stop,@object                // @cli_stop
    .globl	cli_stop
cli_stop:
    .asciz	"--"
    .size	cli_stop, 3

    .type	cli_clang_default,@object       // @cli_clang_default
    .globl	cli_clang_default
cli_clang_default:
    .asciz	"clang"
    .size	cli_clang_default, 6

    .type	cli_emit_default,@object        // @cli_emit_default
    .globl	cli_emit_default
cli_emit_default:
    .asciz	"asm"
    .size	cli_emit_default, 4

    .type	cli_system,@object              // @cli_system
    .globl	cli_system
cli_system:
    .asciz	"system"
    .size	cli_system, 7

    .type	cli_external,@object            // @cli_external
    .globl	cli_external
cli_external:
    .asciz	"external"
    .size	cli_external, 9

    .type	cli_extern,@object              // @cli_extern
    .globl	cli_extern
cli_extern:
    .asciz	"--extern"
    .size	cli_extern, 9

    .type	cli_extern_data,@object         // @cli_extern_data
    .globl	cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"
    .size	cli_extern_data, 14

    .type	cli_indirect,@object            // @cli_indirect
    .globl	cli_indirect
cli_indirect:
    .asciz	"--indirect"
    .size	cli_indirect, 11

    .type	triple_x86_64,@object           // @triple_x86_64
    .globl	triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"
    .size	triple_x86_64, 17

    .type	triple_aarch64,@object          // @triple_aarch64
    .globl	triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"
    .size	triple_aarch64, 18

    .type	triple_riscv64,@object          // @triple_riscv64
    .globl	triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"
    .size	triple_riscv64, 18

    .type	triple_armv7,@object            // @triple_armv7
    .globl	triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"
    .size	triple_armv7, 22

    .type	triple_thumbv7,@object          // @triple_thumbv7
    .globl	triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"
    .size	triple_thumbv7, 24

    .type	triple_powerpc64le,@object      // @triple_powerpc64le
    .globl	triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"
    .size	triple_powerpc64le, 22

    .type	triple_powerpc64,@object        // @triple_powerpc64
    .globl	triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"
    .size	triple_powerpc64, 20

    .type	triple_s390x,@object            // @triple_s390x
    .globl	triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"
    .size	triple_s390x, 16

    .type	triple_loongarch64,@object      // @triple_loongarch64
    .globl	triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"
    .size	triple_loongarch64, 22

    .type	triple_i386,@object             // @triple_i386
    .globl	triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"
    .size	triple_i386, 15

    .type	triple_riscv32,@object          // @triple_riscv32
    .globl	triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"
    .size	triple_riscv32, 18

    .type	triple_mips64,@object           // @triple_mips64
    .globl	triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"
    .size	triple_mips64, 22

    .type	triple_mips64el,@object         // @triple_mips64el
    .globl	triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"
    .size	triple_mips64el, 24

    .type	triple_mips,@object             // @triple_mips
    .globl	triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"
    .size	triple_mips, 15

    .type	triple_mipsel,@object           // @triple_mipsel
    .globl	triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"
    .size	triple_mipsel, 17

    .type	triple_sparc,@object            // @triple_sparc
    .globl	triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"
    .size	triple_sparc, 18

    .type	prefix_powerpc,@object          // @prefix_powerpc
    .globl	prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"
    .size	prefix_powerpc, 10

    .type	prefix_mips64,@object           // @prefix_mips64
    .globl	prefix_mips64
prefix_mips64:
    .asciz	"mips64"
    .size	prefix_mips64, 7

    .type	prefix_thumb,@object            // @prefix_thumb
    .globl	prefix_thumb
prefix_thumb:
    .asciz	"thumb"
    .size	prefix_thumb, 6

    .type	prefix_sparc,@object            // @prefix_sparc
    .globl	prefix_sparc
prefix_sparc:
    .asciz	"sparc"
    .size	prefix_sparc, 6

    .type	.Lswitch.table.asmx_target_triple,@object // @switch.table.asmx_target_triple
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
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
    .size	.Lswitch.table.asmx_target_triple, 128

    .section	".note.GNU-stack","",@progbits
