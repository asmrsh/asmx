    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_statement_kind             # -- Begin function asmx_statement_kind
    .type	asmx_statement_kind,@function
asmx_statement_kind:                    # @asmx_statement_kind
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    movzbl	(%rdi), %eax
    cmpl	$46, %eax
    je	.LBB0_9
# %bb.1:                                # %entry
    cmpl	$111, %eax
    jne	.LBB0_4
# %bb.2:                                # %next.10
    cmpb	$115, 1(%rbx)
    jne	.LBB0_4
# %bb.3:                                # %next.16
    movl	$3, %r14d
    cmpb	$95, 2(%rbx)
    je	.LBB0_7
.LBB0_4:                                # %next.27.preheader
    movq	syntax_statements@GOTPCREL(%rip), %r15
    xorl	%r14d, %r14d
    .p2align	4
.LBB0_5:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_8
# %bb.6:                                # %next.34
                                        #   in Loop: Header=BB0_5 Depth=1
    cmpb	$0, 12(%r15)
    leaq	12(%r15), %r15
    jne	.LBB0_5
    jmp	.LBB0_7
.LBB0_9:                                # %bb.internal
    movq	syntax_atomic@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$8, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.10:                               # %next.49
    movq	syntax_fence@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$9, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.11:                               # %next.57
    movq	syntax_icall@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$10, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.12:                               # %next.65
    movq	syntax_icall_void@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$11, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.13:                               # %next.73
    movq	syntax_tls_address@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$12, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.14:                               # %next.81
    movq	syntax_trap_if@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$13, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.15:                               # %next.89
    movq	syntax_stack_copy@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$14, %r14d
    testq	%rax, %rax
    jne	.LBB0_7
    jmp	.LBB0_4
.LBB0_8:                                # %bb.found
    movzbl	11(%r15), %r14d
.LBB0_7:                                # %common.ret
    movq	%r14, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_statement_kind, .Lfunc_end0-asmx_statement_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_directive_kind             # -- Begin function asmx_directive_kind
    .type	asmx_directive_kind,@function
asmx_directive_kind:                    # @asmx_directive_kind
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    movl	$1, %ebx
    movq	syntax_directives@GOTPCREL(%rip), %r15
    .p2align	4
.LBB1_1:                                # %next.111
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.118
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%rbx
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	.LBB1_1
# %bb.3:
    xorl	%ebx, %ebx
.LBB1_4:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_directive_kind, .Lfunc_end1-asmx_directive_kind
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_metadata            # -- Begin function asmx_native_metadata
    .type	asmx_native_metadata,@function
asmx_native_metadata:                   # @asmx_native_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %rbx
    movq	syntax_addrsig_symbol@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB2_9
# %bb.1:                                # %next.139.preheader
    movq	syntax_metadata@GOTPCREL(%rip), %r14
    .p2align	4
.LBB2_2:                                # %next.139
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB2_2 Depth=1
    cmpb	$0, 16(%r14)
    leaq	16(%r14), %r14
    jne	.LBB2_2
# %bb.4:                                # %next.153.preheader
    movq	syntax_cfi@GOTPCREL(%rip), %r14
    .p2align	4
.LBB2_5:                                # %next.153
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.6:                                # %bb.cfi_next
                                        #   in Loop: Header=BB2_5 Depth=1
    cmpb	$0, 24(%r14)
    leaq	24(%r14), %r14
    jne	.LBB2_5
# %bb.7:
    xorl	%eax, %eax
    jmp	.LBB2_9
.LBB2_8:
    movl	$1, %eax
.LBB2_9:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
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
