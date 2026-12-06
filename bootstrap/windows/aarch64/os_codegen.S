    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_choose_os_pack;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_choose_os_pack             // -- Begin function asmx_choose_os_pack
    .p2align	2
asmx_choose_os_pack:                    // @asmx_choose_os_pack
.seh_proc asmx_choose_os_pack
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    mov	x20, x3
    mov	x19, x2
    mov	x21, x1
    mov	x22, x0
    mov	x0, x1
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    bl	asmx_elf_word
    cbz	x0, .LBB0_4
.LBB0_1:                                // %next.12
                                        // =>This Inner Loop Header: Depth=1
    add	x1, x0, x19
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB0_3
// %bb.2:                               // %next.22
                                        //   in Loop: Header=BB0_1 Depth=1
    add	x21, x21, #8
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x0, x21
    mov	x3, x20
    bl	asmx_elf_word
    cbnz	x0, .LBB0_1
    b	.LBB0_4
.LBB0_3:                                // %bb.found
    mov	x0, x21
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x20
    bl	asmx_elf_word
    add	x0, x0, x19
.LBB0_4:                                // %common.ret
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
    .def	codegen_os_literal;
    .scl	2;
    .type	32;
    .endef
    .globl	codegen_os_literal              // -- Begin function codegen_os_literal
    .p2align	2
codegen_os_literal:                     // @codegen_os_literal
.seh_proc codegen_os_literal
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-48]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 48
    stp	x21, x22, [sp, #16]             // 16-byte Folded Spill
    .seh_save_regp	x21, 16
    str	x30, [sp, #32]                  // 8-byte Spill
    .seh_save_reg	x30, 32
    .seh_endprologue
    add	x8, x1, x1, lsl #3
    adrp	x21, os_codegen_literals
    add	x21, x21, :lo12:os_codegen_literals
    mov	x19, x0
    lsl	x20, x8, #2
    add	x22, x21, x20
    sub	x1, x22, #36
    bl	asmx_streq
    cbz	x0, .LBB1_2
// %bb.1:
    mov	x8, xzr
    b	.LBB1_6
.LBB1_2:                                // %next.54
    sub	x1, x22, #24
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB1_4
// %bb.3:
    mov	w8, #2                          // =0x2
    b	.LBB1_6
.LBB1_4:                                // %next.54.1
    add	x8, x21, x20
    mov	x0, x19
    sub	x1, x8, #12
    bl	asmx_streq
    cbz	x0, .LBB1_7
// %bb.5:
    mov	w8, #4                          // =0x4
.LBB1_6:                                // %bb.found
    adrp	x9, os_codegen_digits
    add	x9, x9, :lo12:os_codegen_digits
    add	x0, x8, x9
.LBB1_7:                                // %common.ret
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
    .def	asmx_emit_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_emit_os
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
    .globl	asmx_emit_os
    .p2align	2
asmx_emit_os:                           // @asmx_emit_os
.seh_proc asmx_emit_os
// %bb.0:                               // %entry
    sub	sp, sp, #208
    .seh_stackalloc	208
    stp	x19, x20, [sp, #112]            // 16-byte Folded Spill
    .seh_save_regp	x19, 112
    stp	x21, x22, [sp, #128]            // 16-byte Folded Spill
    .seh_save_regp	x21, 128
    stp	x23, x24, [sp, #144]            // 16-byte Folded Spill
    .seh_save_regp	x23, 144
    stp	x25, x26, [sp, #160]            // 16-byte Folded Spill
    .seh_save_regp	x25, 160
    stp	x27, x28, [sp, #176]            // 16-byte Folded Spill
    .seh_save_regp	x27, 176
    str	x30, [sp, #192]                 // 8-byte Spill
    .seh_save_reg	x30, 192
    .seh_endprologue
    ldr	x19, [sp, #208]
    mov	x26, x0
    str	x3, [sp, #72]                   // 8-byte Spill
    str	x2, [sp, #200]                  // 8-byte Spill
    ldr	x22, [x0]
    mov	x28, x1
    ldrb	w23, [x19, #40]
    ldr	x27, [x19, #24]
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    stp	x6, x7, [sp, #96]               // 16-byte Folded Spill
    mov	x0, x27
    mov	x3, x23
    stp	x4, x5, [sp, #80]               // 16-byte Folded Spill
    bl	asmx_elf_word
    cbz	x0, .LBB2_8
// %bb.1:                               // %next.97.preheader
    ldr	x21, [sp, #216]
    mov	x25, xzr
    mov	x24, #-16                       // =0xfffffffffffffff0
    mov	x20, x27
.LBB2_2:                                // %next.97
                                        // =>This Inner Loop Header: Depth=1
    add	x1, x0, x27
    mov	x0, x22
    bl	asmx_streq
    cbnz	x0, .LBB2_4
// %bb.3:                               // %next.107
                                        //   in Loop: Header=BB2_2 Depth=1
    add	x20, x20, #16
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x0, x20
    mov	x3, x23
    bl	asmx_elf_word
    add	x24, x24, #1
    add	x25, x25, #12
    cbnz	x0, .LBB2_2
    b	.LBB2_8
.LBB2_4:                                // %bb.found
    mov	x0, x20
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x23
    str	x21, [sp, #48]                  // 8-byte Spill
    mov	x21, x26
    mov	x26, x28
    bl	asmx_elf_word
    ldr	x28, [sp, #200]                 // 8-byte Reload
    add	x27, x0, x27
    mov	x0, x27
    add	x1, x28, #112
    bl	asmx_find_contract
    cbnz	x0, .LBB2_6
// %bb.5:                               // %next.130
    add	x1, x28, #104
    mov	x0, x27
    bl	asmx_symbols_find
    cbz	x0, .LBB2_10
.LBB2_6:
    adrp	x8, os_codegen_conflict
    add	x8, x8, :lo12:os_codegen_conflict
.LBB2_7:                                // %bb.diagnostic
    dup	v0.2d, x8
    adrp	x8, .LCPI2_0
    adrp	x9, .LCPI2_1
    dup	v1.2d, x22
    ldr	q2, [x8, :lo12:.LCPI2_0]
    ldr	q3, [x9, :lo12:.LCPI2_1]
    adrp	x8, .LCPI2_2
    adrp	x9, .LCPI2_3
    dup	v6.2d, x27
    ldr	q4, [x8, :lo12:.LCPI2_2]
    ldr	q5, [x9, :lo12:.LCPI2_3]
    ushl	v7.2d, v0.2d, v2.2d
    ushl	v16.2d, v0.2d, v3.2d
    ushl	v17.2d, v1.2d, v2.2d
    ushl	v18.2d, v1.2d, v3.2d
    ushl	v19.2d, v1.2d, v4.2d
    ushl	v1.2d, v1.2d, v5.2d
    ushl	v20.2d, v0.2d, v4.2d
    ushl	v0.2d, v0.2d, v5.2d
    ushl	v2.2d, v6.2d, v2.2d
    ushl	v3.2d, v6.2d, v3.2d
    ushl	v4.2d, v6.2d, v4.2d
    ushl	v5.2d, v6.2d, v5.2d
    uzp1	v6.4s, v18.4s, v17.4s
    uzp1	v1.4s, v1.4s, v19.4s
    uzp1	v7.4s, v16.4s, v7.4s
    uzp1	v0.4s, v0.4s, v20.4s
    uzp1	v2.4s, v3.4s, v2.4s
    uzp1	v4.4s, v5.4s, v4.4s
    uzp1	v1.8h, v6.8h, v1.8h
    uzp1	v0.8h, v7.8h, v0.8h
    uzp1	v2.8h, v2.8h, v4.8h
    xtn	v1.8b, v1.8h
    xtn	v0.8b, v0.8h
    xtn	v2.8b, v2.8h
    stp	d0, d1, [x19, #112]
    str	d2, [x19, #104]
.LBB2_8:                                // %bb.invalid
    mov	w0, #1                          // =0x1
.LBB2_9:                                // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #192]                 // 8-byte Reload
    .seh_save_reg	x30, 192
    ldp	x27, x28, [sp, #176]            // 16-byte Folded Reload
    .seh_save_regp	x27, 176
    ldp	x25, x26, [sp, #160]            // 16-byte Folded Reload
    .seh_save_regp	x25, 160
    ldp	x23, x24, [sp, #144]            // 16-byte Folded Reload
    .seh_save_regp	x23, 144
    ldp	x21, x22, [sp, #128]            // 16-byte Folded Reload
    .seh_save_regp	x21, 128
    ldp	x19, x20, [sp, #112]            // 16-byte Folded Reload
    .seh_save_regp	x19, 112
    add	sp, sp, #208
    .seh_stackalloc	208
    .seh_endepilogue
    ret
.LBB2_10:                               // %next.139
    ldr	x8, [sp, #104]                  // 8-byte Reload
    add	x10, x24, #16
    mov	x28, x26
    mov	x26, x21
    cbz	x8, .LBB2_14
// %bb.11:                              // %next.139
    ldr	x8, [sp, #48]                   // 8-byte Reload
    cbnz	x8, .LBB2_14
// %bb.12:                              // %next.143
    ldr	x0, [x19, #8]
    cbz	x0, .LBB2_25
// %bb.13:                              // %next.147
    mov	x1, x25
    mov	w2, #4                          // =0x4
    mov	x3, x23
    bl	asmx_elf_word
    add	x10, x24, #16
    cbz	x0, .LBB2_26
.LBB2_14:                               // %bb.contract
    mov	w8, #1                          // =0x1
    ldr	x9, [x19]
    adrp	x11, .LCPI2_0
    lsl	x10, x8, x10
    adrp	x12, .LCPI2_3
    ldr	q4, [x11, :lo12:.LCPI2_0]
    ldr	q5, [x12, :lo12:.LCPI2_3]
    mov	x1, x19
    orr	x9, x9, x10
    adrp	x10, .LCPI2_2
    fmov	s1, w9
    dup	v0.2d, x9
    lsr	w11, w9, #8
    ldr	q6, [x10, :lo12:.LCPI2_2]
    mov	v1.s[1], w11
    ushl	v2.2d, v0.2d, v4.2d
    ushl	v3.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    uzp1	v0.4s, v3.4s, v0.4s
    xtn2	v1.4s, v2.2d
    movi	v2.2d, #0000000000000000
    uzp1	v0.8h, v1.8h, v0.8h
    movi	v1.2d, #0000000000000000
    xtn	v0.8b, v0.8h
    str	d0, [x19]
    ldrb	w10, [x20, #11]
    ldrb	w9, [x20, #8]
    mov	v1.b[0], w10
    mov	v2.b[0], w9
    cmp	w10, #6
    stp	d1, d2, [x1, #48]!
    stp	x8, x8, [x1, #16]
    stp	x8, x8, [x1, #32]
    b.ne	.LBB2_19
// %bb.15:                              // %bb.exit_call
    cmp	x28, #2
    b.ne	.LBB2_8
// %bb.16:                              // %bb.emit.thread
    adrp	x8, os_codegen_comma
    add	x8, x8, :lo12:os_codegen_comma
    ldr	x4, [sp, #200]                  // 8-byte Reload
    dup	v0.2d, x8
    fmov	d2, x8
    add	x8, x26, #8
    ldp	x5, x6, [sp, #72]               // 16-byte Folded Reload
    ldr	x7, [sp, #88]                   // 8-byte Reload
    mov	x3, xzr
    mov	x2, x27
    ushl	v1.2d, v0.2d, v5.2d
    ushl	v0.2d, v0.2d, v6.2d
    xtn	v1.2s, v1.2d
    xtn	v0.2s, v0.2d
    mov	w9, v1.s[1]
    mov	v1.b[1], w9
    mov	w9, v0.s[1]
    mov	v1.b[2], v0.b[0]
    mov	v1.b[3], w9
    zip1	v1.2s, v2.2s, v1.2s
    str	d1, [x19, #96]!
    mov	x0, x19
    ld1r	{ v1.2d }, [x8]
    adrp	x8, .LCPI2_1
    ldr	q2, [x8, :lo12:.LCPI2_1]
    ldp	x8, x9, [sp, #96]               // 16-byte Folded Reload
    ushl	v3.2d, v1.2d, v4.2d
    ushl	v2.2d, v1.2d, v2.2d
    ushl	v4.2d, v1.2d, v6.2d
    ushl	v1.2d, v1.2d, v5.2d
    uzp1	v2.4s, v2.4s, v3.4s
    uzp1	v1.4s, v1.4s, v4.4s
    uzp1	v1.8h, v2.8h, v1.8h
    xtn	v1.8b, v1.8h
    str	d1, [x19, #8]
    stp	x8, x9, [sp]
    bl	asmx_emit_bound_call
    cbnz	w0, .LBB2_8
// %bb.17:                              // %next.297
    ldr	x8, [sp, #200]                  // 8-byte Reload
    adrp	x0, os_codegen_unreachable
    add	x0, x0, :lo12:os_codegen_unreachable
    ldr	x1, [x8, #8]
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB2_8
// %bb.18:
    mov	w0, #2                          // =0x2
    b	.LBB2_9
.LBB2_19:                               // %next.214
    fmov	s0, w9
    umov	w8, v0.b[0]
    lsl	x8, x8, #1
    add	x8, x8, #2
    cmp	x28, x8
    b.ne	.LBB2_8
// %bb.20:                              // %next.223
    ldrb	w8, [x20, #9]
    ldr	x3, [x26, #8]
    cbz	x8, .LBB2_24
// %bb.21:                              // %next.231
    ldrb	w9, [x20, #10]
    add	x20, x26, #24
    lsl	x19, x9, #4
    ldr	x0, [x20, x19]
    ldrb	w9, [x0]
    cmp	w9, #64
    b.ne	.LBB2_24
// %bb.22:                              // %next.246
    mov	x22, x1
    mov	x1, x8
    mov	x21, x3
    stp	q5, q4, [sp, #32]               // 32-byte Folded Spill
    str	q6, [sp, #16]                   // 16-byte Spill
    bl	codegen_os_literal
    ldp	q3, q4, [sp, #16]               // 32-byte Folded Reload
    ldr	q2, [sp, #48]                   // 16-byte Reload
    cbz	x0, .LBB2_8
// %bb.23:                              // %next.253
    dup	v0.2d, x0
    adrp	x8, .LCPI2_1
    mov	x1, x22
    ldr	q1, [x8, :lo12:.LCPI2_1]
    mov	x3, x21
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v1.2d, v0.2d, v1.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    uzp1	v1.4s, v1.4s, v2.4s
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x19, x20]
.LBB2_24:                               // %bb.emit
    ldp	x8, x9, [sp, #96]               // 16-byte Folded Reload
    add	x0, x26, #16
    ldp	x5, x6, [sp, #72]               // 16-byte Folded Reload
    mov	x2, x27
    ldr	x4, [sp, #200]                  // 8-byte Reload
    ldr	x7, [sp, #88]                   // 8-byte Reload
    stp	x8, x9, [sp]
    bl	asmx_emit_bound_call
    cbnz	w0, .LBB2_8
    b	.LBB2_9
.LBB2_25:
    ldr	x27, [sp, #104]                 // 8-byte Reload
    adrp	x8, os_codegen_missing
    add	x8, x8, :lo12:os_codegen_missing
    b	.LBB2_7
.LBB2_26:                               // %next.159
    mov	w8, #67100672                   // =0x3ffe000
    lsr	x8, x8, x10
    tbz	w8, #0, .LBB2_29
// %bb.27:                              // %next.165
    cmn	x24, #3
    b.lo	.LBB2_14
// %bb.28:                              // %next.171
    ldr	x0, [sp, #104]                  // 8-byte Reload
    adrp	x1, os_codegen_wasm
    add	x1, x1, :lo12:os_codegen_wasm
    mov	w2, #4                          // =0x4
    mov	x21, x10
    bl	strncmp
    mov	x10, x21
    cbnz	w0, .LBB2_14
.LBB2_29:
    ldr	x27, [sp, #104]                 // 8-byte Reload
    adrp	x8, os_codegen_unavailable
    add	x8, x8, :lo12:os_codegen_unavailable
    b	.LBB2_7
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	emit_os_declaration;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function emit_os_declaration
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
    .globl	emit_os_declaration
    .p2align	2
emit_os_declaration:                    // @emit_os_declaration
.seh_proc emit_os_declaration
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
    mov	x0, x1
    mov	x20, x4
    mov	x19, x3
    mov	x22, x2
    mov	x21, x1
    bl	asmx_llvm_type
    adrp	x8, .LCPI3_0
    adrp	x9, .LCPI3_1
    dup	v0.2d, x0
    adrp	x10, .LCPI3_2
    ldr	q1, [x8, :lo12:.LCPI3_0]
    adrp	x8, .LCPI3_3
    ldr	q2, [x9, :lo12:.LCPI3_1]
    ldr	q3, [x10, :lo12:.LCPI3_2]
    ldr	q4, [x8, :lo12:.LCPI3_3]
    ushl	v1.2d, v0.2d, v1.2d
    adrp	x1, os_codegen_declare
    add	x1, x1, :lo12:os_codegen_declare
    ushl	v2.2d, v0.2d, v2.2d
    ushl	v3.2d, v0.2d, v3.2d
    ushl	v0.2d, v0.2d, v4.2d
    add	x2, x20, #2, lsl #12            // =8192
    mov	x0, x20
    mov	x3, x23
    uzp1	v0.4s, v0.4s, v3.4s
    uzp1	v1.4s, v2.4s, v1.4s
    uzp1	v0.8h, v1.8h, v0.8h
    xtn	v0.8b, v0.8h
    str	d0, [x20, #8200]
    bl	asmx_render
    cbz	x22, .LBB3_4
// %bb.1:                               // %bb.parameter_type.peel
    adrp	x1, os_codegen_i64
    add	x1, x1, :lo12:os_codegen_i64
    add	x2, x20, #2, lsl #12            // =8192
    mov	x3, xzr
    bl	asmx_render
    subs	x24, x22, #1
    b.eq	.LBB3_4
// %bb.2:                               // %bb.parameter_type.preheader
    adrp	x22, os_codegen_separator
    add	x22, x22, :lo12:os_codegen_separator
    adrp	x23, os_codegen_i64
    add	x23, x23, :lo12:os_codegen_i64
.LBB3_3:                                // %bb.parameter_type
                                        // =>This Inner Loop Header: Depth=1
    add	x2, x20, #2, lsl #12            // =8192
    mov	x1, x22
    mov	x3, xzr
    bl	asmx_render
    add	x2, x20, #2, lsl #12            // =8192
    mov	x1, x23
    mov	x3, xzr
    bl	asmx_render
    subs	x24, x24, #1
    b.ne	.LBB3_3
.LBB3_4:                                // %bb.close
    adrp	x8, os_codegen_close
    add	x8, x8, :lo12:os_codegen_close
    cmp	x21, #6
    adrp	x9, os_codegen_exit
    add	x9, x9, :lo12:os_codegen_exit
    add	x2, x20, #2, lsl #12            // =8192
    csel	x1, x9, x8, eq
    mov	x3, xzr
    bl	asmx_render
    mov	x0, x20
    mov	x1, x19
    bl	fputs
    cmn	w0, #1
    cset	w0, eq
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
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .def	asmx_declare_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          // -- Begin function asmx_declare_os
.LCPI4_0:
    .xword	-32                             // 0xffffffffffffffe0
    .xword	-40                             // 0xffffffffffffffd8
.LCPI4_1:
    .xword	-48                             // 0xffffffffffffffd0
    .xword	-56                             // 0xffffffffffffffc8
.LCPI4_2:
    .xword	-16                             // 0xfffffffffffffff0
    .xword	-24                             // 0xffffffffffffffe8
.LCPI4_3:
    .xword	0                               // 0x0
    .xword	-8                              // 0xfffffffffffffff8
    .text
    .globl	asmx_declare_os
    .p2align	2
asmx_declare_os:                        // @asmx_declare_os
.seh_proc asmx_declare_os
// %bb.0:                               // %entry
    sub	sp, sp, #128
    .seh_stackalloc	128
    stp	x19, x20, [sp, #32]             // 16-byte Folded Spill
    .seh_save_regp	x19, 32
    stp	x21, x22, [sp, #48]             // 16-byte Folded Spill
    .seh_save_regp	x21, 48
    stp	x23, x24, [sp, #64]             // 16-byte Folded Spill
    .seh_save_regp	x23, 64
    stp	x25, x26, [sp, #80]             // 16-byte Folded Spill
    .seh_save_regp	x25, 80
    stp	x27, x28, [sp, #96]             // 16-byte Folded Spill
    .seh_save_regp	x27, 96
    str	x30, [sp, #112]                 // 8-byte Spill
    .seh_save_reg	x30, 112
    .seh_endprologue
    ldr	x20, [x1]
    cbz	x20, .LBB4_19
// %bb.1:                               // %next.422.lr.ph
    ldp	x24, x21, [x1, #24]
    mov	x27, x2
    ldr	x28, [x1, #8]
    ldrb	w22, [x1, #40]
    mov	x19, x1
    ldr	x25, [x0]
    mov	x23, xzr
    str	x0, [sp, #120]                  // 8-byte Spill
    str	x24, [sp, #24]                  // 8-byte Spill
    stp	x28, x2, [sp]                   // 16-byte Folded Spill
    b	.LBB4_4
.LBB4_2:                                // %bb.declaration
                                        //   in Loop: Header=BB4_4 Depth=1
    mov	x0, x24
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x22
    bl	asmx_elf_word
    ldr	x8, [sp, #24]                   // 8-byte Reload
    ldrb	w2, [x24, #8]
    mov	x3, x25
    ldrb	w1, [x24, #11]
    mov	x4, x27
    add	x0, x0, x8
    bl	emit_os_declaration
    cbnz	w0, .LBB4_18
.LBB4_3:                                // %bb.advance
                                        //   in Loop: Header=BB4_4 Depth=1
    lsr	x20, x20, #1
    add	x24, x24, #16
    add	x23, x23, #1
    cbz	x20, .LBB4_19
.LBB4_4:                                // %next.422
                                        // =>This Loop Header: Depth=1
                                        //     Child Loop BB4_10 Depth 2
    tbz	w20, #0, .LBB4_3
// %bb.5:                               // %next.426
                                        //   in Loop: Header=BB4_4 Depth=1
    cbz	x28, .LBB4_2
// %bb.6:                               // %next.428
                                        //   in Loop: Header=BB4_4 Depth=1
    mov	w8, #12                         // =0xc
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    madd	x26, x23, x8, x28
    mov	x3, x22
    mov	x0, x26
    bl	asmx_elf_word
    cbz	x0, .LBB4_2
// %bb.7:                               // %next.442
                                        //   in Loop: Header=BB4_4 Depth=1
    str	x0, [sp, #16]                   // 8-byte Spill
    mov	x0, x26
    mov	w1, #8                          // =0x8
    mov	w2, #4                          // =0x4
    mov	x3, x22
    bl	asmx_elf_word
    cbz	x0, .LBB4_15
// %bb.8:                               // %next.451
                                        //   in Loop: Header=BB4_4 Depth=1
    add	x27, x0, x21
    b	.LBB4_10
.LBB4_9:                                // %bb.next_dependency
                                        //   in Loop: Header=BB4_10 Depth=2
    add	x27, x27, #8
.LBB4_10:                               // %next.451
                                        //   Parent Loop BB4_4 Depth=1
                                        // =>  This Inner Loop Header: Depth=2
    mov	x0, x27
    mov	x1, xzr
    mov	w2, #4                          // =0x4
    mov	x3, x22
    bl	asmx_elf_word
    cbz	x0, .LBB4_15
// %bb.11:                              // %next.463
                                        //   in Loop: Header=BB4_10 Depth=2
    ldr	x8, [sp, #120]                  // 8-byte Reload
    add	x28, x0, x21
    mov	x0, x28
    add	x1, x8, #104
    bl	asmx_symbols_find
    cbnz	x0, .LBB4_20
// %bb.12:                              // %next.473
                                        //   in Loop: Header=BB4_10 Depth=2
    add	x1, x19, #16
    mov	x0, x28
    bl	asmx_symbols_find
    cbnz	x0, .LBB4_9
// %bb.13:                              // %next.480
                                        //   in Loop: Header=BB4_10 Depth=2
    add	x1, x19, #16
    mov	x0, x28
    bl	asmx_symbols_insert
    cbz	x0, .LBB4_18
// %bb.14:                              // %next.487
                                        //   in Loop: Header=BB4_10 Depth=2
    mov	x0, x27
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x22
    bl	asmx_elf_word
    add	x0, x0, x21
    mov	x1, x25
    bl	fputs
    cmn	w0, #1
    b.ne	.LBB4_9
    b	.LBB4_18
.LBB4_15:                               // %bb.globals
                                        //   in Loop: Header=BB4_4 Depth=1
    mov	x0, x26
    mov	w1, #4                          // =0x4
    mov	w2, #4                          // =0x4
    mov	x3, x22
    bl	asmx_elf_word
    cbz	x0, .LBB4_17
// %bb.16:                              // %next.517
                                        //   in Loop: Header=BB4_4 Depth=1
    add	x0, x0, x21
    mov	x1, x25
    bl	fputs
    cmn	w0, #1
    b.eq	.LBB4_18
.LBB4_17:                               // %bb.definition
                                        //   in Loop: Header=BB4_4 Depth=1
    ldr	x8, [sp, #16]                   // 8-byte Reload
    mov	x1, x25
    add	x0, x8, x21
    bl	fputs
    ldp	x28, x27, [sp]                  // 16-byte Folded Reload
    cmn	w0, #1
    b.ne	.LBB4_3
.LBB4_18:
    mov	w0, #1                          // =0x1
    b	.LBB4_21
.LBB4_19:
    mov	w0, wzr
    b	.LBB4_21
.LBB4_20:                               // %bb.diagnostic
    adrp	x8, os_codegen_import_conflict
    add	x8, x8, :lo12:os_codegen_import_conflict
    adrp	x9, .LCPI4_0
    dup	v0.2d, x8
    ldr	q1, [x9, :lo12:.LCPI4_0]
    adrp	x9, .LCPI4_1
    ldr	q3, [x9, :lo12:.LCPI4_1]
    adrp	x10, .LCPI4_2
    dup	v4.2d, x28
    ldr	q5, [x10, :lo12:.LCPI4_2]
    adrp	x10, .LCPI4_3
    mov	w0, #1                          // =0x1
    ushl	v2.2d, v0.2d, v1.2d
    ushl	v0.2d, v0.2d, v3.2d
    ldr	q6, [x10, :lo12:.LCPI4_3]
    ushl	v5.2d, v4.2d, v5.2d
    ushl	v3.2d, v4.2d, v3.2d
    ushl	v1.2d, v4.2d, v1.2d
    ushl	v6.2d, v4.2d, v6.2d
    xtn	v2.2s, v2.2d
    xtn	v0.2s, v0.2d
    uzp1	v1.4s, v1.4s, v3.4s
    uzp1	v3.4s, v6.4s, v5.4s
    mov	w9, v2.s[1]
    uzp1	v1.8h, v3.8h, v1.8h
    fmov	d3, x8
    mov	v2.b[1], w9
    mov	w9, v0.s[1]
    xtn	v1.8b, v1.8h
    mov	v2.b[2], v0.b[0]
    mov	v2.b[3], w9
    zip1	v2.2s, v3.2s, v2.2s
    stp	d1, d2, [x19, #104]
.LBB4_21:                               // %common.ret
    .seh_startepilogue
    ldr	x30, [sp, #112]                 // 8-byte Reload
    .seh_save_reg	x30, 112
    ldp	x27, x28, [sp, #96]             // 16-byte Folded Reload
    .seh_save_regp	x27, 96
    ldp	x25, x26, [sp, #80]             // 16-byte Folded Reload
    .seh_save_regp	x25, 80
    ldp	x23, x24, [sp, #64]             // 16-byte Folded Reload
    .seh_save_regp	x23, 64
    ldp	x21, x22, [sp, #48]             // 16-byte Folded Reload
    .seh_save_regp	x21, 48
    ldp	x19, x20, [sp, #32]             // 16-byte Folded Reload
    .seh_save_regp	x19, 32
    add	sp, sp, #128
    .seh_stackalloc	128
    .seh_endepilogue
    ret
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	os_codegen_literals             // @os_codegen_literals
os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"

    .globl	os_codegen_digits               // @os_codegen_digits
os_codegen_digits:
    .asciz	"0\0001\0002"

    .globl	os_codegen_comma                // @os_codegen_comma
os_codegen_comma:
    .asciz	","

    .globl	os_codegen_separator            // @os_codegen_separator
os_codegen_separator:
    .asciz	", "

    .globl	os_codegen_wasm                 // @os_codegen_wasm
os_codegen_wasm:
    .asciz	"wasm"

    .globl	os_codegen_unreachable          // @os_codegen_unreachable
os_codegen_unreachable:
    .asciz	"  unreachable\n"

    .globl	os_codegen_declare              // @os_codegen_declare
os_codegen_declare:
    .asciz	"declare #b @#s("

    .globl	os_codegen_i64                  // @os_codegen_i64
os_codegen_i64:
    .asciz	"i64"

    .globl	os_codegen_close                // @os_codegen_close
os_codegen_close:
    .asciz	")\n"

    .globl	os_codegen_exit                 // @os_codegen_exit
os_codegen_exit:
    .asciz	") noreturn\n"

    .globl	os_codegen_missing              // @os_codegen_missing
os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"

    .globl	os_codegen_unavailable          // @os_codegen_unavailable
os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"

    .globl	os_codegen_conflict             // @os_codegen_conflict
os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"

    .globl	os_codegen_import_conflict      // @os_codegen_import_conflict
os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"

