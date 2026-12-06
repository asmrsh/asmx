    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_emit_call_text                 ## -- Begin function emit_call_text
    .p2align	4
_emit_call_text:                        ## @emit_call_text
## %bb.0:                               ## %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rcx
    retq
                                        ## -- End function
    .globl	_asmx_emit_call                 ## -- Begin function asmx_emit_call
    .p2align	4
_asmx_emit_call:                        ## @asmx_emit_call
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %rbx
    movq	%rdx, %r14
    testq	%rdx, %rdx
    je	LBB1_2
## %bb.1:
    movl	$2, %r13d
    movl	$8, %ecx
LBB1_5:                                 ## %bb.signature
    movq	%rsi, %r15
    subq	%r13, %r15
    setb	%dl
    movl	$1, %eax
    orb	%dl, %sil
    testb	$1, %sil
    jne	LBB1_15
## %bb.6:                               ## %next.42
    movq	%r9, %rbp
    movq	%r8, 40(%rsp)                   ## 8-byte Spill
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    movq	(%rcx,%rdi), %r12
    leaq	112(%rbx), %rsi
    movq	%r12, %rdi
    callq	_asmx_find_contract
    testq	%rax, %rax
    je	LBB1_14
## %bb.7:                               ## %next.58
    xorl	%ecx, %ecx
    cmpq	$6, (%rax)
    sete	%cl
    cmpq	%rcx, %r14
    jne	LBB1_14
## %bb.8:                               ## %next.67
    movq	8(%rax), %rsi
    shrq	%r15
    cmpq	%rsi, %r15
    jne	LBB1_14
## %bb.9:                               ## %next.79
    movq	%rax, %r15
    leaq	104(%rbx), %rcx
    leaq	120(%rbx), %r8
    movq	%r12, %rdi
                                        ## kill: def $esi killed $esi killed $rsi
    xorl	%edx, %edx
    callq	_asmx_reference_function
    testl	%eax, %eax
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movl	$1, %eax
    je	LBB1_15
## %bb.10:                              ## %next.91
    movq	128(%rsp), %r8
    movq	120(%rsp), %rdx
    movq	112(%rsp), %rax
    leaq	(%rcx,%r13,8), %rdi
    testq	%r14, %r14
    je	LBB1_12
## %bb.11:
    xorl	%ecx, %ecx
    jmp	LBB1_13
LBB1_2:                                 ## %next.21
    movl	$1, %eax
    cmpq	$4, %rsi
    jb	LBB1_15
## %bb.3:                               ## %next.25
    movq	16(%rdi), %rcx
    cmpb	$44, (%rcx)
    jne	LBB1_15
## %bb.4:
    movl	$4, %r13d
    movl	$24, %ecx
    jmp	LBB1_5
LBB1_14:                                ## %bb.invalid_signature
    movq	%r12, 128(%rbx)
    movl	$2, %eax
LBB1_15:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_12:                                ## %next.98
    movq	8(%rcx), %rcx
LBB1_13:                                ## %bb.emit
    movq	%r15, %rsi
    movq	%r8, 24(%rsp)
    movq	%rdx, 16(%rsp)
    movq	%rax, 8(%rsp)
    movq	%rbp, (%rsp)
    movq	%r12, %rdx
    movq	%rbx, %r8
    movq	40(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_bound_call
    jmp	LBB1_15
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_indirect_call        ## -- Begin function asmx_emit_indirect_call
    .p2align	4
_asmx_emit_indirect_call:               ## @asmx_emit_indirect_call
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    xorl	%eax, %eax
    testq	%rdx, %rdx
    sete	%al
    leaq	4(%rax,%rax), %rbx
    movq	%rsi, %rbp
    subq	%rbx, %rbp
    setb	%al
    orb	%al, %sil
    testb	$1, %sil
    jne	LBB2_11
## %bb.1:                               ## %next.148
    testq	%rdx, %rdx
    je	LBB2_3
## %bb.2:
    movq	$0, 48(%rsp)                    ## 8-byte Folded Spill
    jmp	LBB2_5
LBB2_3:                                 ## %next.150
    movq	16(%rdi), %rax
    cmpb	$44, (%rax)
    jne	LBB2_11
## %bb.4:
    movq	8(%rdi), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
LBB2_5:                                 ## %bb.fetch
    shll	$3, %ebx
    movq	-16(%rdi,%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB2_11
## %bb.6:                               ## %next.178
    movq	-24(%rdi,%rbx), %rax
    movq	-8(%rdi,%rbx), %r13
    leaq	112(%rcx), %rsi
    movq	%rdi, 64(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%r8, 56(%rsp)                   ## 8-byte Spill
    movq	%rcx, %r15
    movq	%r9, %r12
    movq	%rdx, %r14
    callq	_asmx_find_contract
    testq	%rax, %rax
    je	LBB2_11
## %bb.7:                               ## %next.192
    shrq	%rbp
    cmpq	8(%rax), %rbp
    jne	LBB2_11
## %bb.8:                               ## %next.204
    xorl	%edi, %edi
    cmpq	$6, (%rax)
    sete	%dil
    cmpq	%rdi, %r14
    jne	LBB2_11
## %bb.9:                               ## %next.213
    movq	%r15, %rdx
    movq	136(%rsp), %rcx
    leaq	8624(%r12), %rsi
    movq	%r13, %rdi
    movq	%rsi, %r14
    movq	%rax, %rbp
    callq	_asmx_read_operand
    testl	%eax, %eax
    je	LBB2_10
LBB2_11:                                ## %common.ret
    movl	$1, %eax
LBB2_12:                                ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_10:                                ## %next.226
    leaq	8576(%r12), %rsi
    movq	16(%r15), %r13
    leaq	1(%r13), %rax
    movq	%rax, 16(%r15)
    movl	$3, %edx
    movl	$1, %r9d
    movq	%r12, %rdi
    movq	%rsi, 40(%rsp)                  ## 8-byte Spill
    movq	%r14, %rcx
    movq	%r13, %r8
    callq	_asmx_render_cast
    movq	8(%r15), %rsi
    movq	%r12, %rdi
    callq	_fputs
    movq	64(%rsp), %r14                  ## 8-byte Reload
    movq	56(%rsp), %r9                   ## 8-byte Reload
    cmpl	$-1, %eax
    je	LBB2_11
## %bb.13:                              ## %next.255
    movq	%r12, %r8
    movq	%r15, %r12
    leaq	8704(%r8), %r15
    movq	%r13, 8576(%r8)
    leaq	_call_pointer(%rip), %rsi
    movq	%r15, %rdi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	%r12, 40(%rsp)                  ## 8-byte Spill
    xorl	%ecx, %ecx
    movq	%r9, %r13
    movq	%r8, %r12
    callq	_asmx_render
    addq	%r14, %rbx
    movq	144(%rsp), %rax
    movq	%rax, 24(%rsp)
    movq	136(%rsp), %rax
    movq	%rax, 16(%rsp)
    movq	128(%rsp), %rax
    movq	%rax, 8(%rsp)
    movq	%r12, (%rsp)
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	40(%rsp), %r8                   ## 8-byte Reload
    movq	%r13, %r9
    callq	_asmx_emit_bound_call
    jmp	LBB2_12
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_bound_call           ## -- Begin function asmx_emit_bound_call
    .p2align	4
_asmx_emit_bound_call:                  ## @asmx_emit_bound_call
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
    subq	$200, %rsp
    .cfi_def_cfa_offset 256
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, 88(%rsp)                  ## 8-byte Spill
    movq	%rdi, %rbp
    movq	280(%rsp), %rdi
    movq	256(%rsp), %rbx
    movq	(%rsi), %rcx
    movq	%rsi, 128(%rsp)                 ## 8-byte Spill
    movq	8(%rsi), %rax
    movq	%rax, 72(%rsp)                  ## 8-byte Spill
    movq	(%r8), %rax
    movq	%rax, 144(%rsp)                 ## 8-byte Spill
    movq	%r8, 64(%rsp)                   ## 8-byte Spill
    movq	8(%r8), %rax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movzbl	(%r9), %eax
    movq	%rax, 120(%rsp)                 ## 8-byte Spill
    movq	%r9, 48(%rsp)                   ## 8-byte Spill
    movzbl	3(%r9), %eax
    movb	%al, 26(%rsp)                   ## 1-byte Spill
    movzbl	(%rdx), %eax
    testq	%rdi, %rdi
    movq	%rcx, 104(%rsp)                 ## 8-byte Spill
    movq	%rdx, 96(%rsp)                  ## 8-byte Spill
    movb	%al, 27(%rsp)                   ## 1-byte Spill
    je	LBB3_1
## %bb.2:                               ## %next.328
    callq	_asmx_target_class
    movl	%eax, %eax
    movq	%rax, 112(%rsp)                 ## 8-byte Spill
    jmp	LBB3_3
LBB3_1:
    movq	$0, 112(%rsp)                   ## 8-byte Folded Spill
LBB3_3:                                 ## %bb.workspace
    leaq	8192(%rbx), %rax
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    leaq	8576(%rbx), %rax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    leaq	8624(%rbx), %rax
    movq	%rax, 136(%rsp)                 ## 8-byte Spill
    cmpq	$0, 72(%rsp)                    ## 8-byte Folded Reload
    movq	64(%rsp), %rbx                  ## 8-byte Reload
    je	LBB3_16
## %bb.4:                               ## %next.344.lr.ph
    movzbl	26(%rsp), %eax                  ## 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 160(%rsp)                ## 16-byte Spill
    movq	128(%rsp), %rax                 ## 8-byte Reload
    leaq	16(%rax), %r15
    movq	80(%rsp), %r14                  ## 8-byte Reload
    movq	72(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB3_5
    .p2align	4
LBB3_14:                                ## %next.473
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	56(%rsp), %r13                  ## 8-byte Reload
    je	LBB3_44
LBB3_15:                                ## %bb.advance
                                        ##   in Loop: Header=BB3_5 Depth=1
    addq	$8, %r15
    addq	$8, %r14
    addq	$16, %rbp
    decq	%r13
    je	LBB3_16
LBB3_5:                                 ## %next.344
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rax
    movl	$1, 28(%rsp)                    ## 4-byte Folded Spill
    cmpb	$44, (%rax)
    jne	LBB3_44
## %bb.6:                               ## %next.357
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	8(%rbp), %rsi
    movq	(%r15), %r12
    cmpq	$6, %r12
    jbe	LBB3_7
## %bb.9:                               ## %bb.vector_argument
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	16(%rbx), %rdx
    leaq	1(%rdx), %rax
    movq	16(%rbx), %xmm0                 ## xmm0 = mem[0],zero
    movdqa	%xmm0, 176(%rsp)                ## 16-byte Spill
    movq	%rax, 16(%rbx)
    movq	%rdx, (%r14)
    movq	272(%rsp), %rax
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	%rbx, %rcx
    movq	48(%rsp), %r8                   ## 8-byte Reload
    movq	264(%rsp), %r9
    callq	_asmx_send_vector
    testl	%eax, %eax
    jne	LBB3_44
## %bb.10:                              ## %next.439
                                        ##   in Loop: Header=BB3_5 Depth=1
    cmpq	$13, %r12
    jb	LBB3_15
## %bb.11:                              ## %next.439
                                        ##   in Loop: Header=BB3_5 Depth=1
    cmpb	$0, 26(%rsp)                    ## 1-byte Folded Reload
    je	LBB3_15
## %bb.12:                              ## %next.445
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	%r13, 56(%rsp)                  ## 8-byte Spill
    movq	%rbx, %r13
    movq	%r12, %rdi
    callq	_asmx_llvm_type
    movq	256(%rsp), %r12
    movaps	176(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 8576(%r12)
    movq	%rax, 8584(%r12)
    movdqa	160(%rsp), %xmm0                ## 16-byte Reload
    movq	%xmm0, 8592(%r12)
    movq	%r12, %rdi
    leaq	_call_alloc_argument(%rip), %rsi
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	144(%rsp), %rsi                 ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB3_44
## %bb.13:                              ## %next.473
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	%r12, %rdi
    leaq	_call_store_argument(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    movq	%r13, %rbx
    jmp	LBB3_14
    .p2align	4
LBB3_7:                                 ## %next.370
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	%r13, 56(%rsp)                  ## 8-byte Spill
    movq	%rsi, %rdi
    movq	136(%rsp), %r13                 ## 8-byte Reload
    movq	%r13, %rsi
    movq	%rbx, %rdx
    movq	272(%rsp), %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB3_44
## %bb.8:                               ## %next.381
                                        ##   in Loop: Header=BB3_5 Depth=1
    movq	16(%rbx), %r8
    leaq	1(%r8), %rax
    movq	%rax, 16(%rbx)
    movq	%r8, (%r14)
    movl	$1, %r9d
    movq	256(%rsp), %rbx
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%r12, %rdx
    movq	%r13, %rcx
    callq	_asmx_render_cast
    movq	%rbx, %rdi
    movq	64(%rsp), %rbx                  ## 8-byte Reload
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    jmp	LBB3_14
LBB3_16:                                ## %bb.header
    movq	256(%rsp), %r14
    leaq	8608(%r14), %rax
    movq	%rax, 176(%rsp)                 ## 8-byte Spill
    movq	104(%rsp), %r15                 ## 8-byte Reload
    cmpq	$13, %r15
    setae	%al
    cmpb	$0, 26(%rsp)                    ## 1-byte Folded Reload
    setne	%cl
    andb	%al, %cl
    movzbl	%cl, %ebp
    cmpq	$6, %r15
    jne	LBB3_17
## %bb.21:                              ## %bb.untyped_call
    cmpb	$37, 27(%rsp)                   ## 1-byte Folded Reload
    leaq	_call_indirect_void(%rip), %rax
    leaq	_call_void(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	96(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    xorl	%r13d, %r13d
    jmp	LBB3_24
LBB3_17:                                ## %next.500
    movq	16(%rbx), %r13
    leaq	1(%r13), %rax
    movq	%rax, 16(%rbx)
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	%r13, (%r12)
    movq	%r15, %rdi
    testq	%rbp, %rbp
    je	LBB3_18
## %bb.19:                              ## %bb.hidden_result
    callq	_asmx_llvm_type
    movq	%rax, 8584(%r14)
    movzbl	26(%rsp), %eax                  ## 1-byte Folded Reload
    movq	%rax, 8592(%r14)
    leaq	_call_alloc_result(%rip), %rsi
    movq	%r14, %rdi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	144(%rsp), %rsi                 ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB3_20
## %bb.22:                              ## %next.588
    cmpb	$37, 27(%rsp)                   ## 1-byte Folded Reload
    leaq	_call_indirect_void(%rip), %rax
    leaq	_call_void(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	%r12, %rdx
    movq	96(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    leaq	_call_hidden_result(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    jmp	LBB3_23
LBB3_18:                                ## %next.512
    movq	120(%rsp), %rsi                 ## 8-byte Reload
    movq	112(%rsp), %rdx                 ## 8-byte Reload
    movq	280(%rsp), %rcx
    leaq	8608(%r14), %r8
    callq	_asmx_llvm_contract
    cmpb	$37, 27(%rsp)                   ## 1-byte Folded Reload
    movq	8608(%r14), %rcx
    movq	%rcx, 8584(%r14)
    movq	%rax, 8592(%r14)
    leaq	_call_indirect_result(%rip), %rax
    leaq	_call_result(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	%r12, %rdx
    movq	96(%rsp), %rcx                  ## 8-byte Reload
LBB3_23:                                ## %bb.parameters
    callq	_asmx_render
LBB3_24:                                ## %bb.parameters
    movq	%r14, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	$1, 28(%rsp)                    ## 4-byte Folded Spill
    cmpl	$-1, %eax
    je	LBB3_44
## %bb.25:                              ## %next.604
    movq	%rbp, 56(%rsp)                  ## 8-byte Spill
    movq	%r13, 160(%rsp)                 ## 8-byte Spill
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movb	$0, 2(%rax)
    cmpq	$0, 72(%rsp)                    ## 8-byte Folded Reload
    movq	128(%rsp), %r13                 ## 8-byte Reload
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    je	LBB3_40
## %bb.26:                              ## %next.613.lr.ph
    movzbl	26(%rsp), %eax                  ## 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 144(%rsp)                ## 16-byte Spill
    addq	$16, %r13
    xorl	%ebp, %ebp
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    jmp	LBB3_27
    .p2align	4
LBB3_36:                                ## %bb.native_parameter
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	%r12, %rdi
    movq	120(%rsp), %rsi                 ## 8-byte Reload
    movq	112(%rsp), %rdx                 ## 8-byte Reload
    movq	280(%rsp), %rcx
    movq	176(%rsp), %r8                  ## 8-byte Reload
    callq	_asmx_llvm_contract
    movq	256(%rsp), %r15
    movq	8616(%r15), %rcx
    movq	%rax, 8584(%r15)
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	%rcx, 8592(%r15)
    leaq	_call_scalar_operand(%rip), %rsi
LBB3_37:                                ## %bb.render_parameter
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r15, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    movq	%r15, %r14
    je	LBB3_44
LBB3_39:                                ## %bb.next_parameter
                                        ##   in Loop: Header=BB3_27 Depth=1
    incq	%rbp
    addq	$8, %r13
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    addq	$8, %rcx
    cmpq	%rbp, 72(%rsp)                  ## 8-byte Folded Reload
    je	LBB3_40
LBB3_27:                                ## %next.613
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rcx, 80(%rsp)                  ## 8-byte Spill
    movq	(%rcx), %r15
    movq	(%r13), %r12
    cmpb	$3, 120(%rsp)                   ## 1-byte Folded Reload
    jne	LBB3_30
## %bb.28:                              ## %next.625
                                        ##   in Loop: Header=BB3_27 Depth=1
    cmpq	$6, %r12
    jbe	LBB3_29
## %bb.38:                              ## %bb.n64_parameter
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	264(%rsp), %r8
    callq	_asmx_n64_argument
    testl	%eax, %eax
    je	LBB3_39
    jmp	LBB3_44
    .p2align	4
LBB3_29:                                ## %next.629
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	48(%rsp), %rax                  ## 8-byte Reload
    incb	2(%rax)
LBB3_30:                                ## %bb.ordinary
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	%rbp, %rax
    orq	56(%rsp), %rax                  ## 8-byte Folded Reload
    je	LBB3_31
## %bb.32:                              ## %next.642
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	%r14, %rdi
    leaq	_call_comma(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r14
    movq	%rbx, %rdx
    jmp	LBB3_33
    .p2align	4
LBB3_31:                                ##   in Loop: Header=BB3_27 Depth=1
    movq	32(%rsp), %rdx                  ## 8-byte Reload
LBB3_33:                                ## %bb.parameter_type
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	%r15, (%rdx)
    cmpq	$13, %r12
    jb	LBB3_36
## %bb.34:                              ## %bb.parameter_type
                                        ##   in Loop: Header=BB3_27 Depth=1
    cmpb	$0, 26(%rsp)                    ## 1-byte Folded Reload
    je	LBB3_36
## %bb.35:                              ## %next.660
                                        ##   in Loop: Header=BB3_27 Depth=1
    movq	256(%rsp), %r15
    movdqa	144(%rsp), %xmm0                ## 16-byte Reload
    movq	%xmm0, 8584(%r15)
    leaq	_call_wide_operand(%rip), %rsi
    jmp	LBB3_37
LBB3_40:                                ## %bb.close
    leaq	_call_close(%rip), %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 28(%rsp)                  ## 4-byte Spill
    je	LBB3_44
## %bb.41:                              ## %bb.close
    cmpq	$6, 104(%rsp)                   ## 8-byte Folded Reload
    je	LBB3_44
## %bb.42:                              ## %next.724
    movq	32(%rsp), %r14                  ## 8-byte Reload
    movq	160(%rsp), %r15                 ## 8-byte Reload
    movq	%r15, (%r14)
    leaq	_call_temporary(%rip), %rsi
    movq	136(%rsp), %rbx                 ## 8-byte Reload
    movq	%rbx, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	104(%rsp), %rdx                 ## 8-byte Reload
    cmpq	$6, %rdx
    jbe	LBB3_43
## %bb.47:                              ## %bb.receive_vector
    movq	272(%rsp), %rax
    movq	%rax, 16(%rsp)
    movq	264(%rsp), %rax
    movq	%rax, 8(%rsp)
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%rdx, %rdi
    movq	88(%rsp), %rsi                  ## 8-byte Reload
    movq	%rbx, %rdx
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    movq	64(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_receive_vector
    jmp	LBB3_45
LBB3_43:                                ## %next.740
    movq	256(%rsp), %rdi
    movq	%r14, %rsi
    movq	%rbx, %rcx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	_asmx_render_cast
    movq	%rax, %r14
    movq	88(%rsp), %rdi                  ## 8-byte Reload
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    movq	272(%rsp), %rdx
    callq	_asmx_write_register
    movl	$1, 28(%rsp)                    ## 4-byte Folded Spill
    testq	%rax, %rax
    je	LBB3_44
## %bb.46:                              ## %next.761
    leaq	_call_assign_result(%rip), %rsi
    movq	%r14, %rdi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	88(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	256(%rsp), %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 28(%rsp)                  ## 4-byte Spill
    jmp	LBB3_44
LBB3_20:
    movl	$1, 28(%rsp)                    ## 4-byte Folded Spill
LBB3_44:                                ## %common.ret
    movl	28(%rsp), %eax                  ## 4-byte Reload
LBB3_45:                                ## %common.ret
    addq	$200, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_call_result                    ## @call_result
_call_result:
    .asciz	"  %call.#0 = call #b#c @#s("

    .globl	_call_void                      ## @call_void
_call_void:
    .asciz	"  call void @#s("

    .globl	_call_indirect_result           ## @call_indirect_result
_call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("

    .globl	_call_indirect_void             ## @call_indirect_void
_call_indirect_void:
    .asciz	"  call void #s("

    .globl	_call_pointer                   ## @call_pointer
_call_pointer:
    .asciz	"%out.#0"

    .globl	_call_temporary                 ## @call_temporary
_call_temporary:
    .asciz	"%call.#0"

    .globl	_call_scalar_operand            ## @call_scalar_operand
_call_scalar_operand:
    .asciz	"#b#c %out.#0"

    .globl	_call_wide_operand              ## @call_wide_operand
_call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"

    .globl	_call_alloc_argument            ## @call_alloc_argument
_call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"

    .globl	_call_alloc_result              ## @call_alloc_result
_call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"

    .globl	_call_store_argument            ## @call_store_argument
_call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"

    .globl	_call_hidden_result             ## @call_hidden_result
_call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"

    .globl	_call_assign_result             ## @call_assign_result
_call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_call_comma                     ## @call_comma
_call_comma:
    .asciz	", "

    .globl	_call_close                     ## @call_close
_call_close:
    .asciz	")\n"

.subsections_via_symbols
