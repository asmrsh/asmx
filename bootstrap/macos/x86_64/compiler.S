    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_compile_ir                ## -- Begin function asmx_compile_ir
    .p2align	4
_asmx_compile_ir:                       ## @asmx_compile_ir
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
    subq	$232, %rsp
    .cfi_def_cfa_offset 288
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 200(%rsp)                  ## 8-byte Spill
    movq	%rcx, 192(%rsp)                 ## 8-byte Spill
    movq	%rdx, %r12
    movq	%rdi, 184(%rsp)                 ## 8-byte Spill
    movq	(%rdx), %r10
    movq	8(%rdx), %r15
    movq	16(%rdx), %rax
    movq	%rax, 128(%rsp)                 ## 8-byte Spill
    movq	24(%rdx), %rax
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    leaq	_compiler_move(%rip), %rcx
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %edi
    shrl	$16, %edi
    movq	%rcx, %r8
    movq	%rcx, %r9
    movq	%rcx, %rax
    movd	%ecx, %xmm0
    pinsrb	$1, %edx, %xmm0
    movq	%rcx, %rdx
    shrl	$24, %ecx
    pinsrb	$2, %edi, %xmm0
    pinsrb	$3, %ecx, %xmm0
    movq	32(%r12), %rcx
    movq	%rcx, 144(%rsp)                 ## 8-byte Spill
    movq	40(%r12), %rcx
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    shrq	$32, %r8
    shrq	$40, %r9
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    movq	48(%r12), %rcx
    movq	%rcx, 72(%rsp)                  ## 8-byte Spill
    movq	56(%r12), %rcx
    movq	%rcx, 56(%rsp)                  ## 8-byte Spill
    shrq	$48, %rax
    shrq	$56, %rdx
    pinsrb	$6, %eax, %xmm0
    pinsrb	$7, %edx, %xmm0
    movdqa	%xmm0, 208(%rsp)                ## 16-byte Spill
    movq	64(%r12), %rax
    movq	%rax, 104(%rsp)                 ## 8-byte Spill
    movq	72(%r12), %rax
    movq	%rax, 136(%rsp)                 ## 8-byte Spill
    addq	$80, %r12
    movzbl	72(%rsi), %eax
    movb	%al, 39(%rsp)                   ## 1-byte Spill
    movq	8(%rsi), %rax
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    movzbl	74(%rsi), %eax
    movq	%rax, 168(%rsp)                 ## 8-byte Spill
    movq	(%r10), %rax
    movq	%rax, 96(%rsp)                  ## 8-byte Spill
    leaq	104(%r10), %rax
    movq	%rax, 176(%rsp)                 ## 8-byte Spill
    leaq	120(%r10), %rax
    movq	%rax, 152(%rsp)                 ## 8-byte Spill
    movq	%r10, 40(%rsp)                  ## 8-byte Spill
    leaq	32(%r10), %rax
    movq	%rax, 160(%rsp)                 ## 8-byte Spill
    movq	$0, 112(%rsp)                   ## 8-byte Folded Spill
    leaq	_compiler_late_declare(%rip), %rax
    movq	%rax, 88(%rsp)                  ## 8-byte Spill
    movq	$0, 120(%rsp)                   ## 8-byte Folded Spill
    xorl	%ebx, %ebx
    jmp	LBB0_1
LBB0_39:                                ## %bb.control
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    movq	%r12, %r9
    callq	_asmx_emit_control
LBB0_62:                                ## %next.461
                                        ##   in Loop: Header=BB0_1 Depth=1
    movl	$1, %ebx
LBB0_63:                                ## %next.461
                                        ##   in Loop: Header=BB0_1 Depth=1
    testl	%eax, %eax
    jne	LBB0_79
LBB0_1:                                 ## %bb.next_line
                                        ## =>This Inner Loop Header: Depth=1
    movq	184(%rsp), %rdi                 ## 8-byte Reload
    movq	%r15, %rsi
    xorl	%edx, %edx
    movq	192(%rsp), %rcx                 ## 8-byte Reload
    movq	200(%rsp), %r8                  ## 8-byte Reload
    callq	_asmx_host_tokenize
    cmpq	$-1, %rax
    je	LBB0_79
## %bb.2:                               ## %bb.next_line
                                        ##   in Loop: Header=BB0_1 Depth=1
    testq	%rax, %rax
    je	LBB0_66
## %bb.3:                               ## %next.56
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	792(%r15), %r13
    movq	24(%r15), %rbp
    movq	%rbp, %rdi
    callq	_asmx_directive_kind
    movq	%rax, %r14
    testq	%rbx, %rbx
    je	LBB0_12
## %bb.4:                               ## %next.65
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$1, %r14
    je	LBB0_11
## %bb.5:                               ## %next.65
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %r14
    je	LBB0_77
## %bb.6:                               ## %bb.statement
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %r13
    jne	LBB0_8
## %bb.7:                               ## %next.158
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rax
    cmpb	$58, (%rax)
    je	LBB0_39
LBB0_8:                                 ## %bb.dispatch
                                        ##   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    jne	LBB0_9
## %bb.27:                              ## %next.174
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rdi
    callq	_asmx_statement_kind
    leaq	-1(%rax), %rcx
    cmpq	$13, %rcx
    ja	LBB0_29
## %bb.28:                              ## %next.174
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	LJTI0_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
LBB0_42:                                ## %bb.call
                                        ##   in Loop: Header=BB0_1 Depth=1
    xorl	%edx, %edx
    cmpq	$5, %rax
    sete	%dl
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 16(%rsp)
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    movq	80(%rsp), %r8                   ## 8-byte Reload
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_call
    movl	$1, %ebx
    testl	%eax, %eax
    je	LBB0_1
    jmp	LBB0_43
    .p2align	4
LBB0_11:                                ## %next.73
                                        ##   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r12), %esi
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	144(%rsp), %rdx                 ## 8-byte Reload
    callq	_asmx_finish_function
    testl	%eax, %eax
    jne	LBB0_74
LBB0_12:                                ## %bb.read_directive
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %r13
    jb	LBB0_79
## %bb.13:                              ## %next.88
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	-1(%r14), %rax
    cmpq	$4, %rax
    ja	LBB0_79
## %bb.14:                              ## %next.88
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	LJTI0_1(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
LBB0_16:                                ##   in Loop: Header=BB0_1 Depth=1
    movq	%r14, %rbx
    xorl	%r14d, %r14d
    jmp	LBB0_18
LBB0_23:                                ## %bb.reserve
                                        ##   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r14d
    jmp	LBB0_24
LBB0_15:                                ##   in Loop: Header=BB0_1 Depth=1
    xorl	%r14d, %r14d
    leaq	_compiler_constant(%rip), %rbp
    jmp	LBB0_25
LBB0_22:                                ## %bb.data
                                        ##   in Loop: Header=BB0_1 Depth=1
    xorl	%r14d, %r14d
LBB0_24:                                ## %bb.initializer
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	_compiler_global(%rip), %rbp
LBB0_25:                                ## %bb.initializer
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movl	$-1, %esi
    movl	$1, %edx
    movq	176(%rsp), %rcx                 ## 8-byte Reload
    movq	152(%rsp), %r8                  ## 8-byte Reload
    callq	_asmx_reference_function
    testl	%eax, %eax
    je	LBB0_79
## %bb.26:                              ## %next.139
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	96(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %rsi
    movq	%r14, %rdx
    leaq	24(%r15), %rcx
    movq	%r13, %r8
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_data
    jmp	LBB0_63
LBB0_17:                                ## %bb.declaration
                                        ##   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r14d
    xorl	%ebx, %ebx
LBB0_18:                                ## %bb.function
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	128(%rsp), %rdx                 ## 8-byte Reload
    callq	_asmx_signature
    testq	%rax, %rax
    je	LBB0_79
## %bb.19:                              ## %next.98
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	128(%rsp), %rdi                 ## 8-byte Reload
    movq	%r14, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	64(%rsp), %r8                   ## 8-byte Reload
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_begin_function
    testl	%eax, %eax
    jne	LBB0_79
## %bb.20:                              ## %next.117
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	128(%rsp), %rax                 ## 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, 120(%rsp)                 ## 8-byte Spill
    xorl	%ecx, %ecx
LBB0_21:                                ## %bb.next_line.backedge.sink.split
                                        ##   in Loop: Header=BB0_1 Depth=1
    movb	%cl, (%r12)
    jmp	LBB0_1
LBB0_47:                                ## %bb.address
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    jne	LBB0_49
## %bb.48:                              ## %bb.address
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$12, %rax
    je	LBB0_79
LBB0_49:                                ## %next.381
                                        ##   in Loop: Header=BB0_1 Depth=1
    xorl	%r9d, %r9d
    cmpq	$12, %rax
    sete	%r9b
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_emit_address
    jmp	LBB0_62
LBB0_45:                                ## %bb.indirect
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.46:                              ## %next.349
                                        ##   in Loop: Header=BB0_1 Depth=1
    xorl	%edx, %edx
    cmpq	$11, %rax
    sete	%dl
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 16(%rsp)
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    movq	80(%rsp), %r8                   ## 8-byte Reload
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_indirect_call
    jmp	LBB0_62
LBB0_60:                                ## %bb.fence
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.61:                              ## %next.461
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_emit_fence
    jmp	LBB0_62
LBB0_64:                                ## %bb.trap_if
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.65:                              ## %next.474
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_emit_trap_if
    jmp	LBB0_62
LBB0_40:                                ## %bb.os
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	168(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, 24(%rsp)
    movq	104(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, 16(%rsp)
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	48(%rsp), %r8                   ## 8-byte Reload
    movq	72(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_os
    movl	$1, %ebx
    testl	%eax, %eax
    je	LBB0_1
## %bb.41:                              ## %bb.os
                                        ##   in Loop: Header=BB0_1 Depth=1
    movb	$2, %cl
    cmpl	$2, %eax
    je	LBB0_21
    jmp	LBB0_79
LBB0_50:                                ## %bb.kill
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.51:                              ## %bb.kill
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %r13
    je	LBB0_52
    jmp	LBB0_79
LBB0_35:                                ## %bb.return
                                        ##   in Loop: Header=BB0_1 Depth=1
    movb	$1, (%r12)
    movq	120(%rsp), %rdx                 ## 8-byte Reload
    cmpq	$6, %rdx
    jbe	LBB0_36
## %bb.37:                              ## %bb.vector_return
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %r13
    jne	LBB0_79
## %bb.38:                              ## %next.255
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	120(%rsp), %rsi                 ## 8-byte Reload
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	64(%rsp), %r8                   ## 8-byte Reload
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_vector_return
    jmp	LBB0_62
LBB0_58:                                ## %bb.atomic
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.59:                              ## %next.446
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_emit_atomic
    jmp	LBB0_62
LBB0_53:                                ## %bb.stack_copy
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    je	LBB0_79
## %bb.54:                              ## %bb.stack_copy
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %r13
    jne	LBB0_79
## %bb.55:                              ## %next.419
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB0_79
## %bb.56:                              ## %next.427
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	48(%r15), %rdi
    movq	160(%rsp), %rsi                 ## 8-byte Reload
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB0_52
## %bb.57:                              ## %next.440
                                        ##   in Loop: Header=BB0_1 Depth=1
    movdqa	208(%rsp), %xmm0                ## 16-byte Reload
    leaq	24(%r15), %rax
    movq	%xmm0, (%rax)
    jmp	LBB0_34
LBB0_52:                                ## %bb.kill_register
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_kill_register
    movl	$1, %ebx
    testq	%rax, %rax
    jne	LBB0_1
    jmp	LBB0_79
LBB0_29:                                ## %bb.scalar
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %r13
    jb	LBB0_79
## %bb.30:                              ## %next.182
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB0_79
## %bb.31:                              ## %next.190
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rdi
    movl	$46, %esi
    callq	_strchr
    testq	%rax, %rax
    je	LBB0_34
## %bb.32:                              ## %next.196
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    movq	136(%rsp), %r9                  ## 8-byte Reload
    callq	_asmx_emit_float
    movl	$1, %ebx
    testl	%eax, %eax
    je	LBB0_1
## %bb.33:                              ## %next.196
                                        ##   in Loop: Header=BB0_1 Depth=1
    cmpl	$2, %eax
    jne	LBB0_79
LBB0_34:                                ## %bb.integer
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	56(%rsp), %r8                   ## 8-byte Reload
    movq	64(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_scalar
    jmp	LBB0_62
LBB0_36:                                ## %next.236
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%r13, %rsi
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    movq	48(%rsp), %r8                   ## 8-byte Reload
    movq	56(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_scalar_return
    jmp	LBB0_62
LBB0_66:                                ## %bb.eof
    testq	%rbx, %rbx
    je	LBB0_79
## %bb.67:                              ## %next.489
    movq	152(%rsp), %rax                 ## 8-byte Reload
    cmpq	$0, (%rax)
    jne	LBB0_79
## %bb.68:                              ## %next.493
    movzbl	(%r12), %esi
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	144(%rsp), %rdx                 ## 8-byte Reload
    callq	_asmx_finish_function
    testl	%eax, %eax
    je	LBB0_69
LBB0_74:                                ## %bb.graph_error
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	128(%rax), %rcx
    movq	%rcx, 112(%rsp)                 ## 8-byte Spill
    testq	%rcx, %rcx
    je	LBB0_79
## %bb.75:
    leaq	_compiler_undefined(%rip), %rax
    jmp	LBB0_76
LBB0_9:                                 ## %bb.dispatch
    cmpl	$2, %eax
    jne	LBB0_79
## %bb.10:
    leaq	_compiler_after_exit(%rip), %rax
LBB0_76:                                ## %bb.diagnostic
    movq	%rax, 88(%rsp)                  ## 8-byte Spill
LBB0_77:                                ## %bb.diagnostic
    cmpb	$0, 39(%rsp)                    ## 1-byte Folded Reload
    jne	LBB0_79
## %bb.78:                              ## %next.561
    movq	104(%rsp), %rax                 ## 8-byte Reload
    movq	112(%rsp), %rcx                 ## 8-byte Reload
    movq	%rcx, 104(%rax)
    movq	88(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 112(%rax)
LBB0_79:                                ## %common.ret
    movl	$1, %eax
    addq	$232, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB0_69:                                ## %next.504
    movq	136(%rsp), %rax                 ## 8-byte Reload
    movq	(%rax), %rsi
    movq	96(%rsp), %rdi                  ## 8-byte Reload
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_declare_float
    testl	%eax, %eax
    jne	LBB0_79
## %bb.70:                              ## %next.515
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	160(%rax), %rsi
    movq	96(%rsp), %rdi                  ## 8-byte Reload
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_declare_atomics
    testl	%eax, %eax
    jne	LBB0_79
## %bb.71:                              ## %next.526
    movq	40(%rsp), %rax                  ## 8-byte Reload
    cmpq	$0, 168(%rax)
    je	LBB0_73
## %bb.72:                              ## %next.530
    leaq	_compiler_trap(%rip), %rdi
    movq	96(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB0_79
LBB0_73:                                ## %bb.declare_os
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	104(%rsp), %rsi                 ## 8-byte Reload
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    addq	$232, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_declare_os                ## TAILCALL
LBB0_43:                                ## %bb.call
    cmpl	$2, %eax
    jne	LBB0_79
## %bb.44:                              ## %bb.call_error
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	128(%rax), %rax
    movq	%rax, 112(%rsp)                 ## 8-byte Spill
    leaq	_compiler_bad_call(%rip), %rax
    jmp	LBB0_76
    .cfi_endproc
    .p2align	2
    .data_region jt32
L0_0_set_35 = LBB0_35-LJTI0_0
L0_0_set_39 = LBB0_39-LJTI0_0
L0_0_set_40 = LBB0_40-LJTI0_0
L0_0_set_42 = LBB0_42-LJTI0_0
L0_0_set_47 = LBB0_47-LJTI0_0
L0_0_set_50 = LBB0_50-LJTI0_0
L0_0_set_58 = LBB0_58-LJTI0_0
L0_0_set_60 = LBB0_60-LJTI0_0
L0_0_set_45 = LBB0_45-LJTI0_0
L0_0_set_64 = LBB0_64-LJTI0_0
L0_0_set_53 = LBB0_53-LJTI0_0
LJTI0_0:
    .long	L0_0_set_35
    .long	L0_0_set_39
    .long	L0_0_set_40
    .long	L0_0_set_42
    .long	L0_0_set_42
    .long	L0_0_set_47
    .long	L0_0_set_50
    .long	L0_0_set_58
    .long	L0_0_set_60
    .long	L0_0_set_45
    .long	L0_0_set_45
    .long	L0_0_set_47
    .long	L0_0_set_64
    .long	L0_0_set_53
L0_1_set_16 = LBB0_16-LJTI0_1
L0_1_set_17 = LBB0_17-LJTI0_1
L0_1_set_15 = LBB0_15-LJTI0_1
L0_1_set_22 = LBB0_22-LJTI0_1
L0_1_set_23 = LBB0_23-LJTI0_1
LJTI0_1:
    .long	L0_1_set_16
    .long	L0_1_set_17
    .long	L0_1_set_15
    .long	L0_1_set_22
    .long	L0_1_set_23
    .end_data_region
                                        ## -- End function
    .globl	_asmx_compile_source            ## -- Begin function asmx_compile_source
    .p2align	4
_asmx_compile_source:                   ## @asmx_compile_source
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
    movq	%r9, 32(%rsp)                   ## 8-byte Spill
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rcx, %rbp
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	%rdi, %rbx
    movq	(%rdx), %r14
    movq	8(%rdx), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movq	16(%rdx), %rax
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    movq	24(%rdx), %rax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movq	40(%rdx), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	48(%rdx), %r12
    movq	88(%rdx), %rax
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    movq	%rsi, 136(%r14)
    movq	%rcx, 144(%r14)
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB1_3
## %bb.1:                               ## %next.597
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, (%r14)
    cmpb	$0, 72(%r13)
    je	LBB1_4
## %bb.2:                               ## %bb.lift
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r15, %rcx
    movq	8(%rsp), %r8                    ## 8-byte Reload
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	%r12, %r9
    callq	_asmx_lift_native
    jmp	LBB1_5
LBB1_3:                                 ## %bb.close_input
    movq	%rbx, %rdi
    jmp	LBB1_10
LBB1_4:                                 ## %next.604
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	%r12, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	8(%rsp), %r8                    ## 8-byte Reload
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	%r12, %r9
    callq	_asmx_host_vector_source
LBB1_5:                                 ## %bb.prepared
    movq	%rax, %rbp
    movq	%rbx, %rdi
    callq	_fclose
    testq	%rbp, %rbp
    je	LBB1_11
## %bb.6:                               ## %next.635
    leaq	112(%r14), %rcx
    movq	%r12, (%rsp)
    movq	%rbp, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    movq	64(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, %r8
    movq	8(%rsp), %r9                    ## 8-byte Reload
    callq	_asmx_collect_contracts
    testl	%eax, %eax
    jne	LBB1_9
## %bb.7:                               ## %next.654
    movq	%r13, %rdi
    movq	%rbx, %rsi
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_configure_vectors
    testl	%eax, %eax
    jne	LBB1_9
## %bb.8:                               ## %next.663
    movq	%rbp, %rdi
    movq	%r13, %rsi
    movq	%r15, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	%r12, %r8
    callq	_asmx_compile_ir
    testl	%eax, %eax
    je	LBB1_14
LBB1_9:                                 ## %next.688
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    callq	_fclose
    movq	$0, (%r14)
    movq	%rbp, %rdi
LBB1_10:                                ## %common.ret
    callq	_fclose
    jmp	LBB1_12
LBB1_11:                                ## %bb.invalid.critedge
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    callq	_fclose
    movq	$0, (%r14)
LBB1_12:                                ## %common.ret
    xorl	%eax, %eax
LBB1_13:                                ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_14:                                ## %next.676
    movq	%rbp, %rdi
    callq	_fclose
    movq	16(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB1_13
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_compiler_constant              ## @compiler_constant
_compiler_constant:
    .asciz	"constant"

    .globl	_compiler_global                ## @compiler_global
_compiler_global:
    .asciz	"global"

    .globl	_compiler_after_exit            ## @compiler_after_exit
_compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"

    .globl	_compiler_late_declare          ## @compiler_late_declare
_compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"

    .globl	_compiler_bad_call              ## @compiler_bad_call
_compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"

    .globl	_compiler_undefined             ## @compiler_undefined
_compiler_undefined:
    .asciz	"asmx: undefined register #s\n"

    .globl	_compiler_trap                  ## @compiler_trap
_compiler_trap:
    .asciz	"declare void @llvm.trap()\n"

    .globl	_compiler_move                  ## @compiler_move
_compiler_move:
    .asciz	"mov"

.subsections_via_symbols
