    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_host_replace              ## -- Begin function asmx_host_replace
    .p2align	4
_asmx_host_replace:                     ## @asmx_host_replace
    .cfi_startproc
## %bb.0:                               ## %entry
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
    callq	_fileno
    movl	%eax, %edi
    xorl	%esi, %esi
    callq	_dup2
    cmpl	$-1, %eax
    je	LBB0_2
## %bb.1:                               ## %next.14
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_execvp
LBB0_2:                                 ## %bb.error
    movl	$1, %eax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_process              ## -- Begin function asmx_host_process
    .p2align	4
_asmx_host_process:                     ## @asmx_host_process
    .cfi_startproc
## %bb.0:                               ## %entry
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
    movq	%r8, (%rsp)                     ## 8-byte Spill
    movq	%rcx, %rbp
    movq	%rdx, %r14
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    movl	$1, %edi
    callq	_htonl
    xorl	%r13d, %r13d
    cmpl	$1, %eax
    sete	%r15b
    callq	_fork
    cmpl	$-1, %eax
    je	LBB1_5
## %bb.1:                               ## %entry
    movl	%eax, %ebx
    testl	%eax, %eax
    jne	LBB1_2
## %bb.7:                               ## %bb.redirect_input
    testq	%r14, %r14
    je	LBB1_9
## %bb.8:                               ## %next.72
    movq	%r14, %rdi
    callq	_fileno
    movl	%eax, %edi
    xorl	%esi, %esi
    callq	_dup2
    cmpl	$-1, %eax
    je	LBB1_14
LBB1_9:                                 ## %bb.redirect_output
    testq	%rbp, %rbp
    je	LBB1_11
## %bb.10:                              ## %next.85
    movq	%rbp, %rdi
    callq	_fileno
    movl	%eax, %edi
    movl	$1, %esi
    callq	_dup2
    cmpl	$-1, %eax
    je	LBB1_14
LBB1_11:                                ## %bb.redirect_errors
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    je	LBB1_13
## %bb.12:                              ## %next.98
    movq	(%rsp), %rdi                    ## 8-byte Reload
    callq	_fileno
    movl	%eax, %edi
    movl	$2, %esi
    callq	_dup2
    cmpl	$-1, %eax
    je	LBB1_14
LBB1_13:                                ## %bb.execute
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    callq	_execvp
LBB1_14:                                ## %bb.child_error
    movl	$1, %edi
    callq	__exit
    jmp	LBB1_5
LBB1_2:                                 ## %bb.wait.preheader
    movb	%r15b, %r13b
    .p2align	4
LBB1_3:                                 ## %bb.wait
                                        ## =>This Inner Loop Header: Depth=1
    movl	%ebx, %edi
    movq	%r12, %rsi
    xorl	%edx, %edx
    callq	_waitpid
    cmpl	%ebx, %eax
    je	LBB1_6
## %bb.4:                               ## %next.48
                                        ##   in Loop: Header=BB1_3 Depth=1
    callq	___errno_location
    movl	$4, %edx
    movq	%rax, %rdi
    xorl	%esi, %esi
    movq	%r13, %rcx
    callq	_asmx_elf_word
    cmpq	$4, %rax
    je	LBB1_3
LBB1_5:                                 ## %common.ret
    movq	$-1, %rax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_6:                                 ## %bb.result
    movl	$4, %edx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%r13, %rcx
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_elf_word                  ## TAILCALL
    .cfi_endproc
                                        ## -- End function
.subsections_via_symbols
