    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_prefix_option;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_prefix_option              // -- Begin function asmx_prefix_option
    .p2align	2
asmx_prefix_option:                     // @asmx_prefix_option
.seh_proc asmx_prefix_option
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x19, x0
    mov	x0, x1
    mov	x20, x1
    bl	strlen
    mov	x21, x0
    mov	x0, x19
    bl	strlen
    add	x22, x0, #1
    adds	x0, x22, x21
    b.lo	.LBB0_2
// %bb.1:
    mov	x0, xzr
    b	.LBB0_4
.LBB0_2:                                // %next.17
    bl	malloc
    cbz	x0, .LBB0_4
// %bb.3:                               // %next.22
    mov	x1, x20
    mov	x2, x21
    mov	x23, x0
    bl	memcpy
    add	x0, x23, x21
    mov	x1, x19
    mov	x2, x22
    bl	memcpy
    mov	x0, x23
.LBB0_4:                                // %common.ret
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
    .def	asmx_host_arch_flag;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_arch_flag             // -- Begin function asmx_host_arch_flag
    .p2align	2
asmx_host_arch_flag:                    // @asmx_host_arch_flag
.seh_proc asmx_host_arch_flag
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    adrp	x8, host_mcpu_prefix
    add	x8, x8, :lo12:host_mcpu_prefix
    cmp	w1, #0
    adrp	x9, host_march_prefix
    add	x9, x9, :lo12:host_march_prefix
    mov	x19, x0
    csel	x20, x9, x8, eq
    mov	x0, x20
    bl	strlen
    mov	x21, x0
    mov	x0, x19
    bl	strlen
    add	x22, x0, #1
    adds	x0, x22, x21
    b.lo	.LBB1_2
// %bb.1:
    mov	x0, xzr
    b	.LBB1_4
.LBB1_2:                                // %next.17.i
    bl	malloc
    cbz	x0, .LBB1_4
// %bb.3:                               // %next.22.i
    mov	x1, x20
    mov	x2, x21
    mov	x23, x0
    bl	memcpy
    add	x0, x23, x21
    mov	x1, x19
    mov	x2, x22
    bl	memcpy
    mov	x0, x23
.LBB1_4:                                // %asmx_prefix_option.exit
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
    .def	asmx_host_stat_paths;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_stat_paths            // -- Begin function asmx_host_stat_paths
    .p2align	2
asmx_host_stat_paths:                   // @asmx_host_stat_paths
.seh_proc asmx_host_stat_paths
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-80]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 80
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x30, [sp, #64]             // 16-byte Folded Spill
    .seh_save_lrpair	x27, 64
    .seh_endprologue
    mov	x23, x1
    mov	x1, x2
    mov	x22, x3
    mov	x19, x2
    bl	stat
    cbz	w0, .LBB2_2
// %bb.1:
    mov	w0, #-1                         // =0xffffffff
    b	.LBB2_6
.LBB2_2:                                // %next.68
    ldrb	w24, [x22]
    ldrb	w25, [x22, #1]
    mov	x0, x19
    ldrb	w20, [x22, #2]
    ldrb	w21, [x22, #3]
    ldrb	w22, [x22, #4]
    mov	x1, x24
    mov	x2, x25
    mov	x3, x22
    bl	asmx_elf_word
    mov	x27, x0
    mov	x0, x19
    mov	x1, x20
    mov	x2, x21
    mov	x3, x22
    bl	asmx_elf_word
    mov	x26, x0
    mov	x0, x23
    mov	x1, x19
    bl	stat
    cbnz	w0, .LBB2_5
// %bb.3:                               // %next.103
    mov	x0, x19
    mov	x1, x24
    mov	x2, x25
    mov	x3, x22
    bl	asmx_elf_word
    cmp	x0, x27
    b.ne	.LBB2_5
// %bb.4:                               // %next.117
    mov	x0, x19
    mov	x1, x20
    mov	x2, x21
    mov	x3, x22
    bl	asmx_elf_word
    cmp	x26, x0
    cset	w0, eq
    b	.LBB2_6
.LBB2_5:
    mov	w0, wzr
.LBB2_6:                                // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #64]             // 16-byte Folded Reload
    .seh_save_lrpair	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #80             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 80
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_copy_stream;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_copy_stream           // -- Begin function asmx_host_copy_stream
    .p2align	2
asmx_host_copy_stream:                  // @asmx_host_copy_stream
.seh_proc asmx_host_copy_stream
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x19, x3
    mov	x20, x2
    mov	x22, x1
    mov	x21, x0
.LBB3_1:                                // %bb.read
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	w1, #1                          // =0x1
    mov	x2, x19
    mov	x3, x21
    bl	fread
    cbz	x0, .LBB3_4
// %bb.2:                               // %next.147
                                        //   in Loop: Header=BB3_1 Depth=1
    mov	x23, x0
    mov	x0, x20
    mov	w1, #1                          // =0x1
    mov	x2, x23
    mov	x3, x22
    bl	fwrite
    cmp	x0, x23
    b.eq	.LBB3_1
// %bb.3:                               // %common.ret
    mov	w0, #1                          // =0x1
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    ret
.LBB3_4:                                // %bb.finished
    mov	x0, x21
    .seh_startepilogue
    ldp	x23, x30, [sp, #32]             // 16-byte Folded Reload
    .seh_save_lrpair	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #48             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 48
    .seh_endepilogue
    b	ferror
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_snapshot;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_snapshot              // -- Begin function asmx_host_snapshot
    .p2align	2
asmx_host_snapshot:                     // @asmx_host_snapshot
.seh_proc asmx_host_snapshot
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x30, [sp, #32]             // 16-byte Folded Spill
    .seh_save_lrpair	x23, 32
    .seh_endprologue
    mov	x21, x2
    mov	x22, x1
    mov	x20, x0
    bl	tmpfile
    mov	x19, x0
    cbz	x0, .LBB4_6
.LBB4_1:                                // %bb.read.i
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x22
    mov	w1, #1                          // =0x1
    mov	x2, x21
    mov	x3, x20
    bl	fread
    cbz	x0, .LBB4_3
// %bb.2:                               // %next.147.i
                                        //   in Loop: Header=BB4_1 Depth=1
    mov	x23, x0
    mov	x0, x22
    mov	w1, #1                          // =0x1
    mov	x2, x23
    mov	x3, x19
    bl	fwrite
    cmp	x0, x23
    b.eq	.LBB4_1
    b	.LBB4_5
.LBB4_3:                                // %asmx_host_copy_stream.exit
    mov	x0, x20
    bl	ferror
    cbnz	w0, .LBB4_5
// %bb.4:                               // %next.183
    mov	x0, x19
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbz	w0, .LBB4_6
.LBB4_5:                                // %bb.close_output
    mov	x0, x19
    bl	fclose
    mov	x19, xzr
.LBB4_6:                                // %common.ret
    mov	x0, x19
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
    .def	asmx_host_validate_object;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_validate_object       // -- Begin function asmx_host_validate_object
    .p2align	2
asmx_host_validate_object:              // @asmx_host_validate_object
.seh_proc asmx_host_validate_object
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
    mov	x21, x2
    mov	x22, x1
    mov	x1, xzr
    mov	w2, #2                          // =0x2
    mov	x20, x4
    mov	x19, x3
    mov	x25, x0
    bl	fseek
    cbnz	w0, .LBB5_3
// %bb.1:                               // %next.208
    mov	x0, x25
    bl	ftell
    cmp	x0, #64
    b.lt	.LBB5_3
// %bb.2:                               // %next.215
    mov	x23, x0
    mov	x0, x25
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbz	w0, .LBB5_5
.LBB5_3:
    mov	w0, #1                          // =0x1
.LBB5_4:                                // %common.ret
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
.LBB5_5:                                // %next.222
    mov	x0, x23
    bl	malloc
    cbz	x0, .LBB5_3
// %bb.6:                               // %next.227
    mov	w1, #1                          // =0x1
    mov	x2, x23
    mov	x3, x25
    mov	x24, x0
    mov	w25, #1                         // =0x1
    bl	fread
    cmp	x0, x23
    b.ne	.LBB5_10
// %bb.7:                               // %next.240
    mov	x0, x24
    mov	x1, x23
    mov	x2, x22
    mov	x3, x21
    mov	x4, x19
    bl	asmx_validate_native_elf
    cbz	x0, .LBB5_9
// %bb.8:                               // %next.253
    mov	x0, x24
    mov	x1, x23
    mov	x2, x21
    mov	x3, x20
    mov	x4, x19
    bl	asmx_emit_native_elf_data
    mov	w25, w0
    b	.LBB5_10
.LBB5_9:
    mov	w25, #1                         // =0x1
.LBB5_10:                               // %bb.release
    mov	x0, x24
    bl	free
    mov	x0, x25
    b	.LBB5_4
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_tokenize;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_host_tokenize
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
.LCPI6_4:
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
    .globl	asmx_host_tokenize
    .p2align	2
asmx_host_tokenize:                     // @asmx_host_tokenize
.seh_proc asmx_host_tokenize
// %bb.0:                               // %entry
    sub	sp, sp, #144
    .seh_stackalloc	144
    stp	x19, x20, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x19, 64
    stp	x21, x22, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x21, 80
    stp	x23, x24, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x23, 96
    stp	x25, x26, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x25, 112
    stp	x27, x30, [sp, #128]            // 16-byte Folded Spill
    .seh_save_lrpair	x27, 128
    .seh_endprologue
    adrp	x8, .LCPI6_0
    adrp	x10, .LCPI6_2
    adrp	x11, .LCPI6_3
    ldr	q0, [x8, :lo12:.LCPI6_0]
    adrp	x8, .LCPI6_1
    cmp	x3, #4
    mov	w9, #-1                         // =0xffffffff
    mov	x20, x4
    mov	x21, x3
    str	q0, [sp, #48]                   // 16-byte Spill
    ldr	q0, [x8, :lo12:.LCPI6_1]
    mov	x23, x2
    mov	x19, x1
    mov	x22, x0
    add	x25, x1, #800
    str	q0, [sp, #32]                   // 16-byte Spill
    ldr	q0, [x10, :lo12:.LCPI6_2]
    add	x26, x1, #992
    csinv	x27, x9, xzr, eq
    str	q0, [sp, #16]                   // 16-byte Spill
    ldr	q0, [x11, :lo12:.LCPI6_3]
    str	q0, [sp]                        // 16-byte Spill
.LBB6_1:                                // %bb.read
                                        // =>This Inner Loop Header: Depth=1
    add	x1, x19, #8
    mov	x0, x19
    mov	x2, x22
    bl	getline
    cmp	x27, x0
    b.eq	.LBB6_7
// %bb.2:                               // %next.296
                                        //   in Loop: Header=BB6_1 Depth=1
    ldr	x8, [x19, #9184]
    dup	v0.2d, x0
    mov	x24, x0
    ldp	q6, q3, [sp, #32]               // 32-byte Folded Reload
    mov	x0, x19
    add	x8, x8, #1
    ldp	q16, q7, [sp]                   // 32-byte Folded Reload
    dup	v1.2d, x8
    mov	x1, xzr
    mov	x2, x21
    ushl	v2.2d, v0.2d, v3.2d
    mov	x3, x20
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
    str	d1, [x19, #9184]
    str	d0, [x19, #16]
    bl	asmx_elf_word
    add	x2, x19, #992
    add	x3, x19, #800
    mov	x1, x24
    mov	x4, x23
    bl	asmx_scan_mode
    cbz	x0, .LBB6_1
// %bb.3:                               // %next.296
    cmn	x0, #1
    b.eq	.LBB6_8
// %bb.4:                               // %next.331
    dup	v0.2d, x0
    ldp	q16, q7, [sp, #32]              // 32-byte Folded Reload
    ldp	q18, q17, [sp]                  // 32-byte Folded Reload
    adrp	x8, .LCPI6_4
    ushl	v1.2d, v0.2d, v7.2d
    ushl	v2.2d, v0.2d, v16.2d
    ushl	v3.2d, v0.2d, v17.2d
    ushl	v0.2d, v0.2d, v18.2d
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    ldr	q1, [x8, :lo12:.LCPI6_4]
    add	x8, x19, #24
    xtn	v2.8b, v0.8h
    movi	d0, #0x0000000000ffff
    str	d2, [x19, #792]
.LBB6_5:                                // %bb.resolve
                                        // =>This Inner Loop Header: Depth=1
    ldr	h2, [x25], #2
    subs	x0, x0, #1
    and	v2.8b, v2.8b, v0.8b
    fmov	x9, d2
    add	x9, x26, x9
    dup	v2.2d, x9
    ushl	v6.2d, v2.2d, v17.2d
    ushl	v5.2d, v2.2d, v18.2d
    ushl	v4.2d, v2.2d, v7.2d
    ushl	v3.2d, v2.2d, v16.2d
    tbl	v2.16b, { v3.16b, v4.16b, v5.16b, v6.16b }, v1.16b
    str	d2, [x8], #8
    b.ne	.LBB6_5
// %bb.6:
    mov	w0, #1                          // =0x1
    b	.LBB6_9
.LBB6_7:                                // %bb.eof
    mov	x0, x22
    bl	ferror
    cbz	w0, .LBB6_10
.LBB6_8:                                // %bb.error
    mov	x0, #-1                         // =0xffffffffffffffff
.LBB6_9:                                // %common.ret
    .seh_startepilogue
    ldp	x27, x30, [sp, #128]            // 16-byte Folded Reload
    .seh_save_lrpair	x27, 128
    ldp	x25, x26, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x25, 112
    ldp	x23, x24, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x23, 96
    ldp	x21, x22, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x21, 80
    ldp	x19, x20, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x19, 64
    add	sp, sp, #144
    .seh_stackalloc	144
    .seh_endepilogue
    ret
.LBB6_10:
    mov	x0, xzr
    b	.LBB6_9
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_host_vector_source;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_host_vector_source         // -- Begin function asmx_host_vector_source
    .p2align	2
asmx_host_vector_source:                // @asmx_host_vector_source
.seh_proc asmx_host_vector_source
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-96]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 96
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    stp	x23, x24, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x23, 32
    stp	x25, x26, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x25, 48
    stp	x27, x28, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x27, 64
    str	x30, [sp, #80]                  // 8-byte Spill
    .seh_save_reg	x30, 80
    .seh_endprologue
    mov	x20, x5
    mov	x21, x4
    mov	x22, x3
    mov	x23, x2
    mov	x24, x1
    mov	x25, x0
    bl	tmpfile
    mov	x19, x0
    cbz	x0, .LBB7_13
// %bb.1:                               // %next.374
    adrp	x26, reserved_vector_name
    add	x26, x26, :lo12:reserved_vector_name
    str	x22, [sp, #88]                  // 8-byte Spill
.LBB7_2:                                // %bb.next_line
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB7_5 Depth 2
    mov	x0, x25
    mov	x1, x24
    mov	x2, xzr
    mov	x3, x21
    mov	x4, x20
    bl	asmx_host_tokenize
    cmn	x0, #1
    b.eq	.LBB7_12
// %bb.3:                               // %bb.next_line
                                        //   in Loop: Header=BB7_2 Depth=1
    cbz	x0, .LBB7_11
// %bb.4:                               // %next.393
                                        //   in Loop: Header=BB7_2 Depth=1
    ldr	x27, [x24, #792]
    add	x22, x24, #24
    cmp	x27, #1
    csinc	x28, x27, xzr, hi
.LBB7_5:                                // %bb.scan_names
                                        //   Parent Loop BB7_2 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    ldr	x0, [x22], #8
    mov	x1, x26
    mov	w2, #7                          // =0x7
    bl	strncmp
    cbz	w0, .LBB7_12
// %bb.6:                               // %next.408
                                        //   in Loop: Header=BB7_5 Depth=2
    subs	x28, x28, #1
    b.ne	.LBB7_5
// %bb.7:                               // %next.415
                                        //   in Loop: Header=BB7_2 Depth=1
    add	x8, x24, #24
    ldr	x8, [x8]
    ldrb	w8, [x8]
    cmp	w8, #118
    b.ne	.LBB7_10
// %bb.8:                               // %next.423
                                        //   in Loop: Header=BB7_2 Depth=1
    ldr	x1, [sp, #88]                   // 8-byte Reload
    add	x2, x24, #24
    mov	x0, x23
    mov	x3, x27
    bl	asmx_vector_expand
    cbz	x0, .LBB7_10
// %bb.9:                               // %next.434
                                        //   in Loop: Header=BB7_2 Depth=1
    mov	x0, x23
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB7_2
    b	.LBB7_12
.LBB7_10:                               // %bb.copy
                                        //   in Loop: Header=BB7_2 Depth=1
    mov	x0, x24
    mov	x1, xzr
    mov	x2, x21
    mov	x3, x20
    bl	asmx_elf_word
    ldr	x27, [x24, #16]
    mov	w1, #1                          // =0x1
    mov	x3, x19
    mov	x2, x27
    bl	fwrite
    cmp	x27, x0
    b.eq	.LBB7_2
    b	.LBB7_12
.LBB7_11:                               // %bb.finish
    mov	x0, x19
    mov	x1, xzr
    mov	w2, wzr
    bl	fseek
    cbz	w0, .LBB7_13
.LBB7_12:                               // %bb.close_output
    mov	x0, x19
    bl	fclose
    mov	x19, xzr
.LBB7_13:                               // %common.ret
    mov	x0, x19
    .seh_startepilogue
    ldr	x30, [sp, #80]                  // 8-byte Reload
    .seh_save_reg	x30, 80
    ldp	x27, x28, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x27, 64
    ldp	x25, x26, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x25, 48
    ldp	x23, x24, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x23, 32
    ldp	x21, x22, [sp, #16]             // 16-byte Folded Reload
    .seh_save_regp	x21, 16
    ldp	x19, x20, [sp], #96             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 96
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	reserved_vector_name            // @reserved_vector_name
reserved_vector_name:
    .asciz	"__asmx_"

    .globl	host_march_prefix               // @host_march_prefix
host_march_prefix:
    .asciz	"-march="

    .globl	host_mcpu_prefix                // @host_mcpu_prefix
host_mcpu_prefix:
    .asciz	"-mcpu="

