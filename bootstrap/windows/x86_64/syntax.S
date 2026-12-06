    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_statement_kind;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_statement_kind             # -- Begin function asmx_statement_kind
    .p2align	4
asmx_statement_kind:                    # @asmx_statement_kind
.seh_proc asmx_statement_kind
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    movzbl	(%rcx), %eax
    cmpl	$46, %eax
    je	.LBB0_9
# %bb.1:                                # %entry
    cmpl	$111, %eax
    jne	.LBB0_4
# %bb.2:                                # %next.10
    cmpb	$115, 1(%rsi)
    jne	.LBB0_4
# %bb.3:                                # %next.16
    movl	$3, %edi
    cmpb	$95, 2(%rsi)
    je	.LBB0_7
.LBB0_4:                                # %next.27.preheader
    leaq	syntax_statements(%rip), %rbx
    xorl	%edi, %edi
    .p2align	4
.LBB0_5:                                # %next.27
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_8
# %bb.6:                                # %next.34
                                        #   in Loop: Header=BB0_5 Depth=1
    cmpb	$0, 12(%rbx)
    leaq	12(%rbx), %rbx
    jne	.LBB0_5
    jmp	.LBB0_7
.LBB0_9:                                # %bb.internal
    leaq	syntax_atomic(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$8, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.10:                               # %next.49
    leaq	syntax_fence(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$9, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.11:                               # %next.57
    leaq	syntax_icall(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$10, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.12:                               # %next.65
    leaq	syntax_icall_void(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$11, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.13:                               # %next.73
    leaq	syntax_tls_address(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$12, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.14:                               # %next.81
    leaq	syntax_trap_if(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$13, %edi
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.15:                               # %next.89
    leaq	syntax_stack_copy(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$14, %edi
    testq	%rax, %rax
    jne	.LBB0_7
    jmp	.LBB0_4
.LBB0_8:                                # %bb.found
    movzbl	11(%rbx), %edi
.LBB0_7:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_directive_kind;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_directive_kind             # -- Begin function asmx_directive_kind
    .p2align	4
asmx_directive_kind:                    # @asmx_directive_kind
.seh_proc asmx_directive_kind
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rdi
    movl	$1, %esi
    leaq	syntax_directives(%rip), %rbx
    .p2align	4
.LBB1_1:                                # %next.111
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.118
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%rsi
    cmpb	$0, 8(%rbx)
    leaq	8(%rbx), %rbx
    jne	.LBB1_1
# %bb.3:
    xorl	%esi, %esi
.LBB1_4:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_native_metadata;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_metadata            # -- Begin function asmx_native_metadata
    .p2align	4
asmx_native_metadata:                   # @asmx_native_metadata
.seh_proc asmx_native_metadata
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	syntax_addrsig_symbol(%rip), %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB2_9
# %bb.1:                                # %next.139.preheader
    leaq	syntax_metadata(%rip), %rdi
    .p2align	4
.LBB2_2:                                # %next.139
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.3:                                # %bb.next
                                        #   in Loop: Header=BB2_2 Depth=1
    cmpb	$0, 16(%rdi)
    leaq	16(%rdi), %rdi
    jne	.LBB2_2
# %bb.4:                                # %next.153.preheader
    leaq	syntax_cfi(%rip), %rdi
    .p2align	4
.LBB2_5:                                # %next.153
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.6:                                # %bb.cfi_next
                                        #   in Loop: Header=BB2_5 Depth=1
    cmpb	$0, 24(%rdi)
    leaq	24(%rdi), %rdi
    jne	.LBB2_5
# %bb.7:
    xorl	%eax, %eax
    jmp	.LBB2_9
.LBB2_8:
    movl	$1, %eax
.LBB2_9:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	syntax_statements               # @syntax_statements
syntax_statements:
    .asciz	"ret\000\000\000\000\000\000\000\000\001jmp\000\000\000\000\000\000\000\000\002br\000\000\000\000\000\000\000\000\000\002brz\000\000\000\000\000\000\000\000\002switch\000\000\000\000\000\002call\000\000\000\000\000\000\000\004call_void\000\000\005addr\000\000\000\000\000\000\000\006.asmx_kill\000\007"

    .globl	syntax_directives               # @syntax_directives
syntax_directives:
    .asciz	".func\000\000\000.extern\000.const\000\000.data\000\000\000.zero\000\000\000"

    .globl	syntax_metadata                 # @syntax_metadata
syntax_metadata:
    .asciz	".text\000\000\000\000\000\000\000\000\000\000\000.file\000\000\000\000\000\000\000\000\000\000\000.type\000\000\000\000\000\000\000\000\000\000\000.size\000\000\000\000\000\000\000\000\000\000\000.p2align\000\000\000\000\000\000\000\000.prefalign\000\000\000\000\000\000.align\000\000\000\000\000\000\000\000\000\000.att_syntax\000\000\000\000\000.cfi_startproc\000\000.cfi_endproc\000\000\000\000.ident\000\000\000\000\000\000\000\000\000\000.addrsig\000\000\000\000\000\000\000\000.attribute\000\000\000\000\000\000.option\000\000\000\000\000\000\000\000\000.arch\000\000\000\000\000\000\000\000\000\000\000.arch_extension\000.syntax\000\000\000\000\000\000\000\000\000.arm\000\000\000\000\000\000\000\000\000\000\000\000.thumb\000\000\000\000\000\000\000\000\000\000.thumb_func\000\000\000\000\000.eabi_attribute\000.fpu\000\000\000\000\000\000\000\000\000\000\000\000.code\000\000\000\000\000\000\000\000\000\000\000.cpu\000\000\000\000\000\000\000\000\000\000\000\000.abiversion\000\000\000\000\000.localentry\000\000\000\000\000.machine\000\000\000\000\000\000\000\000.gnu_attribute\000\000.abicalls\000\000\000\000\000\000\000.ent\000\000\000\000\000\000\000\000\000\000\000\000.end\000\000\000\000\000\000\000\000\000\000\000\000.frame\000\000\000\000\000\000\000\000\000\000.mask\000\000\000\000\000\000\000\000\000\000\000.fmask\000\000\000\000\000\000\000\000\000\000.set\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	syntax_addrsig_symbol           # @syntax_addrsig_symbol
syntax_addrsig_symbol:
    .asciz	".addrsig_sym"

    .globl	syntax_cfi                      # @syntax_cfi
syntax_cfi:
    .asciz	".cfi_def_cfa\000\000\000\000\000\000\000\000\000\000\000\000.cfi_def_cfa_offset\000\000\000\000\000.cfi_def_cfa_register\000\000\000.cfi_offset\000\000\000\000\000\000\000\000\000\000\000\000\000.cfi_rel_offset\000\000\000\000\000\000\000\000\000.cfi_adjust_cfa_offset\000\000.cfi_restore\000\000\000\000\000\000\000\000\000\000\000\000.cfi_remember_state\000\000\000\000\000.cfi_restore_state\000\000\000\000\000\000"

    .globl	syntax_atomic                   # @syntax_atomic
syntax_atomic:
    .asciz	".asmx_atom"

    .globl	syntax_fence                    # @syntax_fence
syntax_fence:
    .asciz	".asmx_fence"

    .globl	syntax_icall                    # @syntax_icall
syntax_icall:
    .asciz	".asmx_icall"

    .globl	syntax_icall_void               # @syntax_icall_void
syntax_icall_void:
    .asciz	".asmx_icall_void"

    .globl	syntax_tls_address              # @syntax_tls_address
syntax_tls_address:
    .asciz	".asmx_tls_addr"

    .globl	syntax_trap_if                  # @syntax_trap_if
syntax_trap_if:
    .asciz	".asmx_trap_if"

    .globl	syntax_stack_copy               # @syntax_stack_copy
syntax_stack_copy:
    .asciz	".asmx_stack_copy"

