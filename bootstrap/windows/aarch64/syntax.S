    .def	"@feat.00";
    .scl	3;
    .type	0;
    .endef
    .globl	"@feat.00"
"@feat.00" = 0
    .file	"<stdin>"
    .def	asmx_statement_kind;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_statement_kind             // -- Begin function asmx_statement_kind
    .p2align	2
asmx_statement_kind:                    // @asmx_statement_kind
.seh_proc asmx_statement_kind
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    str	x30, [sp, #16]                  // 8-byte Spill
    .seh_save_reg	x30, 16
    .seh_endprologue
    ldrb	w8, [x0]
    mov	x19, x0
    cmp	w8, #46
    b.eq	.LBB0_5
// %bb.1:                               // %entry
    cmp	w8, #111
    b.ne	.LBB0_19
// %bb.2:                               // %next.10
    ldrb	w8, [x19, #1]
    cmp	w8, #115
    b.ne	.LBB0_19
// %bb.3:                               // %next.16
    ldrb	w8, [x19, #2]
    cmp	w8, #95
    b.ne	.LBB0_19
// %bb.4:
    mov	w0, #3                          // =0x3
    b	.LBB0_24
.LBB0_5:                                // %bb.internal
    adrp	x1, syntax_atomic
    add	x1, x1, :lo12:syntax_atomic
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_7
// %bb.6:
    mov	w0, #8                          // =0x8
    b	.LBB0_24
.LBB0_7:                                // %next.49
    adrp	x1, syntax_fence
    add	x1, x1, :lo12:syntax_fence
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_9
// %bb.8:
    mov	w0, #9                          // =0x9
    b	.LBB0_24
.LBB0_9:                                // %next.57
    adrp	x1, syntax_icall
    add	x1, x1, :lo12:syntax_icall
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_11
// %bb.10:
    mov	w0, #10                         // =0xa
    b	.LBB0_24
.LBB0_11:                               // %next.65
    adrp	x1, syntax_icall_void
    add	x1, x1, :lo12:syntax_icall_void
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_13
// %bb.12:
    mov	w0, #11                         // =0xb
    b	.LBB0_24
.LBB0_13:                               // %next.73
    adrp	x1, syntax_tls_address
    add	x1, x1, :lo12:syntax_tls_address
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_15
// %bb.14:
    mov	w0, #12                         // =0xc
    b	.LBB0_24
.LBB0_15:                               // %next.81
    adrp	x1, syntax_trap_if
    add	x1, x1, :lo12:syntax_trap_if
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_17
// %bb.16:
    mov	w0, #13                         // =0xd
    b	.LBB0_24
.LBB0_17:                               // %next.89
    adrp	x1, syntax_stack_copy
    add	x1, x1, :lo12:syntax_stack_copy
    mov	x0, x19
    bl	asmx_streq
    cbz	x0, .LBB0_19
// %bb.18:
    mov	w0, #14                         // =0xe
    b	.LBB0_24
.LBB0_19:                               // %next.27.preheader
    adrp	x20, syntax_statements
    add	x20, x20, :lo12:syntax_statements
.LBB0_20:                               // %next.27
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x20
    bl	asmx_streq
    cbnz	x0, .LBB0_23
// %bb.21:                              // %next.34
                                        //   in Loop: Header=BB0_20 Depth=1
    ldrb	w8, [x20, #12]!
    cbnz	w8, .LBB0_20
// %bb.22:
    mov	x0, xzr
    b	.LBB0_24
.LBB0_23:                               // %bb.found
    ldrb	w0, [x20, #11]
.LBB0_24:                               // %common.ret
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
    .def	asmx_directive_kind;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_directive_kind             // -- Begin function asmx_directive_kind
    .p2align	2
asmx_directive_kind:                    // @asmx_directive_kind
.seh_proc asmx_directive_kind
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    mov	x20, x0
    adrp	x21, syntax_directives
    add	x21, x21, :lo12:syntax_directives
    mov	w19, #1                         // =0x1
.LBB1_1:                                // %next.111
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x20
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB1_4
// %bb.2:                               // %next.118
                                        //   in Loop: Header=BB1_1 Depth=1
    ldrb	w8, [x21, #8]!
    add	x19, x19, #1
    cbnz	w8, .LBB1_1
// %bb.3:
    mov	x19, xzr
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
    .def	asmx_native_metadata;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_metadata            // -- Begin function asmx_native_metadata
    .p2align	2
asmx_native_metadata:                   // @asmx_native_metadata
.seh_proc asmx_native_metadata
// %bb.0:                               // %entry
    stp	x19, x20, [sp, #-32]!           // 16-byte Folded Spill
    .seh_save_regp_x	x19, 32
    stp	x21, x30, [sp, #16]             // 16-byte Folded Spill
    .seh_save_lrpair	x21, 16
    .seh_endprologue
    adrp	x1, syntax_addrsig_symbol
    add	x1, x1, :lo12:syntax_addrsig_symbol
    mov	x19, x0
    bl	asmx_streq
    cbz	x0, .LBB2_3
// %bb.1:
    mov	w20, #1                         // =0x1
.LBB2_2:                                // %common.ret
    mov	x0, x20
    .seh_startepilogue
    ldp	x21, x30, [sp, #16]             // 16-byte Folded Reload
    .seh_save_lrpair	x21, 16
    ldp	x19, x20, [sp], #32             // 16-byte Folded Reload
    .seh_save_regp_x	x19, 32
    .seh_endepilogue
    ret
.LBB2_3:                                // %next.139.preheader
    adrp	x21, syntax_metadata
    add	x21, x21, :lo12:syntax_metadata
    mov	w20, #1                         // =0x1
.LBB2_4:                                // %next.139
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB2_2
// %bb.5:                               // %bb.next
                                        //   in Loop: Header=BB2_4 Depth=1
    ldrb	w8, [x21, #16]!
    cbnz	w8, .LBB2_4
// %bb.6:                               // %next.153.preheader
    adrp	x21, syntax_cfi
    add	x21, x21, :lo12:syntax_cfi
    mov	w20, #1                         // =0x1
.LBB2_7:                                // %next.153
                                        // =>This Inner Loop Header: Depth=1
    mov	x0, x19
    mov	x1, x21
    bl	asmx_streq
    cbnz	x0, .LBB2_2
// %bb.8:                               // %bb.cfi_next
                                        //   in Loop: Header=BB2_7 Depth=1
    ldrb	w8, [x21, #24]!
    cbnz	w8, .LBB2_7
// %bb.9:
    mov	x20, xzr
    b	.LBB2_2
    .seh_endfunclet
    .seh_endproc
                                        // -- End function
    .section	.rdata,"dr"
    .globl	syntax_statements               // @syntax_statements
syntax_statements:
    .asciz	"ret\000\000\000\000\000\000\000\000\001jmp\000\000\000\000\000\000\000\000\002br\000\000\000\000\000\000\000\000\000\002brz\000\000\000\000\000\000\000\000\002switch\000\000\000\000\000\002call\000\000\000\000\000\000\000\004call_void\000\000\005addr\000\000\000\000\000\000\000\006.asmx_kill\000\007"

    .globl	syntax_directives               // @syntax_directives
syntax_directives:
    .asciz	".func\000\000\000.extern\000.const\000\000.data\000\000\000.zero\000\000\000"

    .globl	syntax_metadata                 // @syntax_metadata
syntax_metadata:
    .asciz	".text\000\000\000\000\000\000\000\000\000\000\000.file\000\000\000\000\000\000\000\000\000\000\000.type\000\000\000\000\000\000\000\000\000\000\000.size\000\000\000\000\000\000\000\000\000\000\000.p2align\000\000\000\000\000\000\000\000.prefalign\000\000\000\000\000\000.align\000\000\000\000\000\000\000\000\000\000.att_syntax\000\000\000\000\000.cfi_startproc\000\000.cfi_endproc\000\000\000\000.ident\000\000\000\000\000\000\000\000\000\000.addrsig\000\000\000\000\000\000\000\000.attribute\000\000\000\000\000\000.option\000\000\000\000\000\000\000\000\000.arch\000\000\000\000\000\000\000\000\000\000\000.arch_extension\000.syntax\000\000\000\000\000\000\000\000\000.arm\000\000\000\000\000\000\000\000\000\000\000\000.thumb\000\000\000\000\000\000\000\000\000\000.thumb_func\000\000\000\000\000.eabi_attribute\000.fpu\000\000\000\000\000\000\000\000\000\000\000\000.code\000\000\000\000\000\000\000\000\000\000\000.cpu\000\000\000\000\000\000\000\000\000\000\000\000.abiversion\000\000\000\000\000.localentry\000\000\000\000\000.machine\000\000\000\000\000\000\000\000.gnu_attribute\000\000.abicalls\000\000\000\000\000\000\000.ent\000\000\000\000\000\000\000\000\000\000\000\000.end\000\000\000\000\000\000\000\000\000\000\000\000.frame\000\000\000\000\000\000\000\000\000\000.mask\000\000\000\000\000\000\000\000\000\000\000.fmask\000\000\000\000\000\000\000\000\000\000.set\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	syntax_addrsig_symbol           // @syntax_addrsig_symbol
syntax_addrsig_symbol:
    .asciz	".addrsig_sym"

    .globl	syntax_cfi                      // @syntax_cfi
syntax_cfi:
    .asciz	".cfi_def_cfa\000\000\000\000\000\000\000\000\000\000\000\000.cfi_def_cfa_offset\000\000\000\000\000.cfi_def_cfa_register\000\000\000.cfi_offset\000\000\000\000\000\000\000\000\000\000\000\000\000.cfi_rel_offset\000\000\000\000\000\000\000\000\000.cfi_adjust_cfa_offset\000\000.cfi_restore\000\000\000\000\000\000\000\000\000\000\000\000.cfi_remember_state\000\000\000\000\000.cfi_restore_state\000\000\000\000\000\000"

    .globl	syntax_atomic                   // @syntax_atomic
syntax_atomic:
    .asciz	".asmx_atom"

    .globl	syntax_fence                    // @syntax_fence
syntax_fence:
    .asciz	".asmx_fence"

    .globl	syntax_icall                    // @syntax_icall
syntax_icall:
    .asciz	".asmx_icall"

    .globl	syntax_icall_void               // @syntax_icall_void
syntax_icall_void:
    .asciz	".asmx_icall_void"

    .globl	syntax_tls_address              // @syntax_tls_address
syntax_tls_address:
    .asciz	".asmx_tls_addr"

    .globl	syntax_trap_if                  // @syntax_trap_if
syntax_trap_if:
    .asciz	".asmx_trap_if"

    .globl	syntax_stack_copy               // @syntax_stack_copy
syntax_stack_copy:
    .asciz	".asmx_stack_copy"

