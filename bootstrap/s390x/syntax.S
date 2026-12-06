    .file	"<stdin>"
    .text
    .globl	asmx_statement_kind             # -- Begin function asmx_statement_kind
    .p2align	1
    .type	asmx_statement_kind,@function
asmx_statement_kind:                    # @asmx_statement_kind
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgr	%r13, %r2
    llc	%r0, 0(%r2)
    cije	%r0, 46, .LBB0_8
# %bb.1:                                # %entry
    cijlh	%r0, 111, .LBB0_4
# %bb.2:                                # %next.10
    cli	1(%r13), 115
    jlh	.LBB0_4
# %bb.3:                                # %next.16
    cli	2(%r13), 95
    lghi	%r2, 3
    je	.LBB0_9
.LBB0_4:                                # %next.27.preheader
    lgrl	%r12, syntax_statements@GOT
.LBB0_5:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB0_10
# %bb.6:                                # %next.34
                                        #   in Loop: Header=BB0_5 Depth=1
    cli	12(%r12), 0
    la	%r12, 12(%r12)
    jlh	.LBB0_5
# %bb.7:
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_8:                                # %bb.internal
    lgrl	%r3, syntax_atomic@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 8
    je	.LBB0_11
.LBB0_9:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_10:                               # %bb.found
    llgc	%r2, 11(%r12)
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB0_11:                               # %next.49
    lgrl	%r3, syntax_fence@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 9
    jlh	.LBB0_9
# %bb.12:                               # %next.57
    lgrl	%r3, syntax_icall@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 10
    jlh	.LBB0_9
# %bb.13:                               # %next.65
    lgrl	%r3, syntax_icall_void@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 11
    jlh	.LBB0_9
# %bb.14:                               # %next.73
    lgrl	%r3, syntax_tls_address@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 12
    jlh	.LBB0_9
# %bb.15:                               # %next.81
    lgrl	%r3, syntax_trap_if@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 13
    jlh	.LBB0_9
# %bb.16:                               # %next.89
    lgrl	%r3, syntax_stack_copy@GOT
    lgr	%r2, %r13
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 14
    jlh	.LBB0_9
    j	.LBB0_4
.Lfunc_end0:
    .size	asmx_statement_kind, .Lfunc_end0-asmx_statement_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_directive_kind             # -- Begin function asmx_directive_kind
    .p2align	1
    .type	asmx_directive_kind,@function
asmx_directive_kind:                    # @asmx_directive_kind
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r11, %r15, 88(%r15)
    .cfi_offset %r11, -72
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r11, syntax_directives@GOT
    lgr	%r12, %r2
    lghi	%r13, 1
.LBB1_1:                                # %next.111
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r12
    lgr	%r3, %r11
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB1_4
# %bb.2:                                # %next.118
                                        #   in Loop: Header=BB1_1 Depth=1
    cli	8(%r11), 0
    la	%r11, 8(%r11)
    la	%r13, 1(%r13)
    jlh	.LBB1_1
# %bb.3:
    lghi	%r13, 0
.LBB1_4:                                # %common.ret
    lgr	%r2, %r13
    lmg	%r11, %r15, 248(%r15)
    br	%r14
.Lfunc_end1:
    .size	asmx_directive_kind, .Lfunc_end1-asmx_directive_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_metadata            # -- Begin function asmx_native_metadata
    .p2align	1
    .type	asmx_native_metadata,@function
asmx_native_metadata:                   # @asmx_native_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    stmg	%r12, %r15, 96(%r15)
    .cfi_offset %r12, -64
    .cfi_offset %r13, -56
    .cfi_offset %r14, -48
    .cfi_offset %r15, -40
    aghi	%r15, -160
    .cfi_def_cfa_offset 320
    lgrl	%r3, syntax_addrsig_symbol@GOT
    lgr	%r13, %r2
    brasl	%r14, asmx_streq@PLT
    cghi	%r2, 0
    lghi	%r2, 1
    je	.LBB2_2
# %bb.1:                                # %common.ret
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB2_2:                                # %next.139.preheader
    lgrl	%r12, syntax_metadata@GOT
.LBB2_3:                                # %next.139
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_9
# %bb.4:                                # %bb.next
                                        #   in Loop: Header=BB2_3 Depth=1
    cli	16(%r12), 0
    la	%r12, 16(%r12)
    jlh	.LBB2_3
# %bb.5:                                # %next.153.preheader
    lgrl	%r12, syntax_cfi@GOT
.LBB2_6:                                # %next.153
                                        # =>This Inner Loop Header: Depth=1
    lgr	%r2, %r13
    lgr	%r3, %r12
    brasl	%r14, asmx_streq@PLT
    cgijlh	%r2, 0, .LBB2_9
# %bb.7:                                # %bb.cfi_next
                                        #   in Loop: Header=BB2_6 Depth=1
    cli	24(%r12), 0
    la	%r12, 24(%r12)
    jlh	.LBB2_6
# %bb.8:
    lghi	%r2, 0
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.LBB2_9:
    lghi	%r2, 1
    lmg	%r12, %r15, 256(%r15)
    br	%r14
.Lfunc_end2:
    .size	asmx_native_metadata, .Lfunc_end2-asmx_native_metadata
    .cfi_endproc
                                        # -- End function
    .type	syntax_statements,@object       # @syntax_statements
    .section	.rodata,"a",@progbits
    .globl	syntax_statements
syntax_statements:
    .asciz	"ret\000\000\000\000\000\000\000\000\001jmp\000\000\000\000\000\000\000\000\002br\000\000\000\000\000\000\000\000\000\002brz\000\000\000\000\000\000\000\000\002switch\000\000\000\000\000\002call\000\000\000\000\000\000\000\004call_void\000\000\005addr\000\000\000\000\000\000\000\006.asmx_kill\000\007"
    .size	syntax_statements, 109

    .type	syntax_directives,@object       # @syntax_directives
    .globl	syntax_directives
syntax_directives:
    .asciz	".func\000\000\000.extern\000.const\000\000.data\000\000\000.zero\000\000\000"
    .size	syntax_directives, 41

    .type	syntax_metadata,@object         # @syntax_metadata
    .globl	syntax_metadata
syntax_metadata:
    .asciz	".text\000\000\000\000\000\000\000\000\000\000\000.file\000\000\000\000\000\000\000\000\000\000\000.type\000\000\000\000\000\000\000\000\000\000\000.size\000\000\000\000\000\000\000\000\000\000\000.p2align\000\000\000\000\000\000\000\000.prefalign\000\000\000\000\000\000.align\000\000\000\000\000\000\000\000\000\000.att_syntax\000\000\000\000\000.cfi_startproc\000\000.cfi_endproc\000\000\000\000.ident\000\000\000\000\000\000\000\000\000\000.addrsig\000\000\000\000\000\000\000\000.attribute\000\000\000\000\000\000.option\000\000\000\000\000\000\000\000\000.arch\000\000\000\000\000\000\000\000\000\000\000.arch_extension\000.syntax\000\000\000\000\000\000\000\000\000.arm\000\000\000\000\000\000\000\000\000\000\000\000.thumb\000\000\000\000\000\000\000\000\000\000.thumb_func\000\000\000\000\000.eabi_attribute\000.fpu\000\000\000\000\000\000\000\000\000\000\000\000.code\000\000\000\000\000\000\000\000\000\000\000.cpu\000\000\000\000\000\000\000\000\000\000\000\000.abiversion\000\000\000\000\000.localentry\000\000\000\000\000.machine\000\000\000\000\000\000\000\000.gnu_attribute\000\000.abicalls\000\000\000\000\000\000\000.ent\000\000\000\000\000\000\000\000\000\000\000\000.end\000\000\000\000\000\000\000\000\000\000\000\000.frame\000\000\000\000\000\000\000\000\000\000.mask\000\000\000\000\000\000\000\000\000\000\000.fmask\000\000\000\000\000\000\000\000\000\000.set\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	syntax_metadata, 561

    .type	syntax_addrsig_symbol,@object   # @syntax_addrsig_symbol
    .globl	syntax_addrsig_symbol
syntax_addrsig_symbol:
    .asciz	".addrsig_sym"
    .size	syntax_addrsig_symbol, 13

    .type	syntax_cfi,@object              # @syntax_cfi
    .globl	syntax_cfi
syntax_cfi:
    .asciz	".cfi_def_cfa\000\000\000\000\000\000\000\000\000\000\000\000.cfi_def_cfa_offset\000\000\000\000\000.cfi_def_cfa_register\000\000\000.cfi_offset\000\000\000\000\000\000\000\000\000\000\000\000\000.cfi_rel_offset\000\000\000\000\000\000\000\000\000.cfi_adjust_cfa_offset\000\000.cfi_restore\000\000\000\000\000\000\000\000\000\000\000\000.cfi_remember_state\000\000\000\000\000.cfi_restore_state\000\000\000\000\000\000"
    .size	syntax_cfi, 217

    .type	syntax_atomic,@object           # @syntax_atomic
    .globl	syntax_atomic
syntax_atomic:
    .asciz	".asmx_atom"
    .size	syntax_atomic, 11

    .type	syntax_fence,@object            # @syntax_fence
    .globl	syntax_fence
syntax_fence:
    .asciz	".asmx_fence"
    .size	syntax_fence, 12

    .type	syntax_icall,@object            # @syntax_icall
    .globl	syntax_icall
syntax_icall:
    .asciz	".asmx_icall"
    .size	syntax_icall, 12

    .type	syntax_icall_void,@object       # @syntax_icall_void
    .globl	syntax_icall_void
syntax_icall_void:
    .asciz	".asmx_icall_void"
    .size	syntax_icall_void, 17

    .type	syntax_tls_address,@object      # @syntax_tls_address
    .globl	syntax_tls_address
syntax_tls_address:
    .asciz	".asmx_tls_addr"
    .size	syntax_tls_address, 15

    .type	syntax_trap_if,@object          # @syntax_trap_if
    .globl	syntax_trap_if
syntax_trap_if:
    .asciz	".asmx_trap_if"
    .size	syntax_trap_if, 14

    .type	syntax_stack_copy,@object       # @syntax_stack_copy
    .globl	syntax_stack_copy
syntax_stack_copy:
    .asciz	".asmx_stack_copy"
    .size	syntax_stack_copy, 17

    .section	".note.GNU-stack","",@progbits
