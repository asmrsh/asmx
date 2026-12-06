    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_host_replace               # -- Begin function asmx_host_replace
    .type	asmx_host_replace,@function
asmx_host_replace:                      # @asmx_host_replace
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
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	%rdx, %rdi
    callq	fileno@PLT
    movl	%eax, %edi
    xorl	%esi, %esi
    callq	dup2@PLT
    cmpl	$-1, %eax
    je	.LBB0_2
# %bb.1:                                # %next.14
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	execvp@PLT
.LBB0_2:                                # %bb.error
    movl	$1, %eax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_host_replace, .Lfunc_end0-asmx_host_replace
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_process               # -- Begin function asmx_host_process
    .type	asmx_host_process,@function
asmx_host_process:                      # @asmx_host_process
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r12
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	%rcx, %rbp
    movq	%rdx, %r14
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movl	$1, %edi
    callq	htonl@PLT
    xorl	%r13d, %r13d
    cmpl	$1, %eax
    sete	%r15b
    callq	fork@PLT
    cmpl	$-1, %eax
    je	.LBB1_5
# %bb.1:                                # %entry
    movl	%eax, %ebx
    testl	%eax, %eax
    jne	.LBB1_2
# %bb.7:                                # %bb.redirect_input
    testq	%r14, %r14
    je	.LBB1_9
# %bb.8:                                # %next.72
    movq	%r14, %rdi
    callq	fileno@PLT
    movl	%eax, %edi
    xorl	%esi, %esi
    callq	dup2@PLT
    cmpl	$-1, %eax
    je	.LBB1_14
.LBB1_9:                                # %bb.redirect_output
    testq	%rbp, %rbp
    je	.LBB1_11
# %bb.10:                               # %next.85
    movq	%rbp, %rdi
    callq	fileno@PLT
    movl	%eax, %edi
    movl	$1, %esi
    callq	dup2@PLT
    cmpl	$-1, %eax
    je	.LBB1_14
.LBB1_11:                               # %bb.redirect_errors
    cmpq	$0, (%rsp)                      # 8-byte Folded Reload
    je	.LBB1_13
# %bb.12:                               # %next.98
    movq	(%rsp), %rdi                    # 8-byte Reload
    callq	fileno@PLT
    movl	%eax, %edi
    movl	$2, %esi
    callq	dup2@PLT
    cmpl	$-1, %eax
    je	.LBB1_14
.LBB1_13:                               # %bb.execute
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	execvp@PLT
.LBB1_14:                               # %bb.child_error
    movl	$1, %edi
    callq	_exit@PLT
    jmp	.LBB1_5
.LBB1_2:                                # %bb.wait.preheader
    movb	%r15b, %r13b
    .p2align	4
.LBB1_3:                                # %bb.wait
                                        # =>This Inner Loop Header: Depth=1
    movl	%ebx, %edi
    movq	%r12, %rsi
    xorl	%edx, %edx
    callq	waitpid@PLT
    cmpl	%ebx, %eax
    je	.LBB1_6
# %bb.4:                                # %next.48
                                        #   in Loop: Header=BB1_3 Depth=1
    callq	__errno_location@PLT
    movl	$4, %edx
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%r13, %rcx
    callq	asmx_elf_word@PLT
    cmpq	$4, %rax
    je	.LBB1_3
.LBB1_5:                                # %common.ret
    movq	$-1, %rax
    addq	$24, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB1_6:                                # %bb.result
    .cfi_def_cfa_offset 80
    movl	$4, %edx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%r13, %rcx
    addq	$24, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    jmp	asmx_elf_word@PLT               # TAILCALL
.Lfunc_end1:
    .size	asmx_host_process, .Lfunc_end1-asmx_host_process
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
