    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_vector_table              ## -- Begin function asmx_vector_table
    .p2align	4
_asmx_vector_table:                     ## @asmx_vector_table
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpb	$0, (%rdi)
    je	LBB0_4
## %bb.1:                               ## %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %rbx
    .p2align	4
LBB0_2:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.13
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r14)
    leaq	(%rbx,%r14), %rbx
    jne	LBB0_2
LBB0_4:
    xorl	%ebx, %ebx
LBB0_5:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_vector_short              ## -- Begin function asmx_vector_short
    .p2align	4
_asmx_vector_short:                     ## @asmx_vector_short
## %bb.0:                               ## %entry
    movl	$96, %ecx
    movl	$1, %eax
    cmpb	$0, (%rdi)
    je	LBB1_4
    .p2align	4
LBB1_2:                                 ## %next.25
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rcx, %rcx
    je	LBB1_3
## %bb.5:                               ## %bb.next.1
                                        ##   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 1(%rdi)
    je	LBB1_4
## %bb.6:                               ## %next.25.1
                                        ##   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 2(%rdi)
    je	LBB1_4
## %bb.7:                               ## %next.25.2
                                        ##   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 3(%rdi)
    je	LBB1_4
## %bb.8:                               ## %next.25.3
                                        ##   in Loop: Header=BB1_2 Depth=1
    addq	$4, %rdi
    addq	$-4, %rcx
    cmpb	$0, (%rdi)
    jne	LBB1_2
LBB1_4:                                 ## %common.ret
    retq
LBB1_3:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_expand_native_vector      ## -- Begin function asmx_expand_native_vector
    .p2align	4
_asmx_expand_native_vector:             ## @asmx_expand_native_vector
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rsi, %r15
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    movq	64(%rsp), %r12
    leaq	144(%rsi), %r13
    leaq	80(%rsi), %rbp
    movq	%rdx, (%rsi)
    leaq	_vector_native_token(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    callq	_asmx_render
    movq	%r13, 80(%r15)
    movq	%r14, 88(%r15)
    leaq	_vector_native_comma(%rip), %rax
    movq	%rax, 96(%r15)
    movq	%rbx, 104(%r15)
    movq	%rax, 112(%r15)
    movq	%r12, 120(%r15)
    xorl	%eax, %eax
    cmpq	$0, 72(%rsp)
    sete	%al
    leaq	4(%rax,%rax), %rcx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%r15, %rsi
    movq	%rbp, %rdx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_vector_expand             ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_vector_expand             ## -- Begin function asmx_vector_expand
    .p2align	4
_asmx_vector_expand:                    ## @asmx_vector_expand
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
    subq	$296, %rsp                      ## imm = 0x128
    .cfi_def_cfa_offset 352
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	(%rdx), %r13
    cmpb	$118, (%r13)
    jne	LBB3_3
## %bb.1:                               ## %next.102
    movq	%rcx, %r12
    cmpq	$4, %rcx
    jae	LBB3_5
LBB3_3:
    xorl	%ecx, %ecx
LBB3_4:                                 ## %common.ret
    movq	%rcx, %rax
    addq	$296, %rsp                      ## imm = 0x128
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_5:                                 ## %next.117.preheader
    movq	8(%rdx), %rax
    movq	%rax, 128(%rsp)                 ## 8-byte Spill
    leaq	1(%r13), %r15
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    .p2align	4
LBB3_6:                                 ## %next.117
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r15), %r14d
    testb	%r14b, %r14b
    je	LBB3_12
## %bb.7:                               ## %next.113
                                        ##   in Loop: Header=BB3_6 Depth=1
    movq	%r15, %rax
    incq	%r15
    cmpb	$46, %r14b
    jne	LBB3_6
## %bb.8:                               ## %bb.get_shape
    movq	%rdx, %rbx
    movb	$0, (%rax)
    leaq	_vector_shapes+8(%rip), %rbp
    .p2align	4
LBB3_9:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-8(%rbp), %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_20
## %bb.10:                              ## %next.13.i
                                        ##   in Loop: Header=BB3_9 Depth=1
    cmpb	$0, 4(%rbp)
    leaq	12(%rbp), %rbp
    jne	LBB3_9
    jmp	LBB3_3
LBB3_12:
    movq	$0, 80(%rsp)                    ## 8-byte Folded Spill
    movq	%rdx, %rbx
    movl	$2, %r15d
    movq	$0, 16(%rsp)                    ## 8-byte Folded Spill
    movq	$0, 64(%rsp)                    ## 8-byte Folded Spill
    movq	$0, 32(%rsp)                    ## 8-byte Folded Spill
LBB3_13:                                ## %bb.get_operation
    leaq	_vector_operations(%rip), %rbp
    .p2align	4
LBB3_14:                                ## %next.6.i465
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_16
## %bb.15:                              ## %next.13.i470
                                        ##   in Loop: Header=BB3_14 Depth=1
    cmpb	$0, 48(%rbp)
    leaq	48(%rbp), %rbp
    jne	LBB3_14
    jmp	LBB3_17
LBB3_16:                                ## %asmx_vector_table.exit476
    testq	%rbp, %rbp
    jne	LBB3_28
LBB3_17:                                ## %next.6.i477.preheader
    leaq	_vector_extended(%rip), %rbp
    .p2align	4
LBB3_18:                                ## %next.6.i477
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_22
## %bb.19:                              ## %next.13.i482
                                        ##   in Loop: Header=BB3_18 Depth=1
    cmpb	$0, 48(%rbp)
    leaq	48(%rbp), %rbp
    jne	LBB3_18
    jmp	LBB3_23
LBB3_20:                                ## %asmx_vector_table.exit
    cmpq	$8, %rbp
    je	LBB3_3
## %bb.78:                              ## %next.132
    movzbl	(%rbp), %eax
    movzbl	1(%rbp), %r15d
    xorl	%ecx, %ecx
    cmpb	$102, 2(%rbp)
    sete	%cl
    movq	%rcx, 80(%rsp)                  ## 8-byte Spill
    movq	%r15, 64(%rsp)                  ## 8-byte Spill
                                        ## kill: def $r15d killed $r15d killed $r15 def $r15
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    imull	%eax, %r15d
    shrl	$6, %r15d
    movq	%r15, 16(%rsp)                  ## 8-byte Spill
    jmp	LBB3_13
LBB3_22:                                ## %asmx_vector_table.exit488
    testq	%rbp, %rbp
    jne	LBB3_28
LBB3_23:                                ## %next.6.i489.preheader
    leaq	_vector_arithmetic(%rip), %rbp
    .p2align	4
LBB3_24:                                ## %next.6.i489
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_27
## %bb.25:                              ## %next.13.i494
                                        ##   in Loop: Header=BB3_24 Depth=1
    cmpb	$0, 48(%rbp)
    leaq	48(%rbp), %rbp
    jne	LBB3_24
    jmp	LBB3_3
LBB3_27:                                ## %asmx_vector_table.exit500
    testq	%rbp, %rbp
    je	LBB3_3
LBB3_28:                                ## %bb.classify
    movzbl	44(%rbp), %r13d
    cmpl	$108, %r13d
    je	LBB3_30
## %bb.29:                              ## %bb.classify
    cmpl	$115, %r13d
    jne	LBB3_56
LBB3_30:                                ## %bb.memory
    cmpq	$6, %r12
    jne	LBB3_3
## %bb.31:                              ## %next.1019
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_3
## %bb.32:                              ## %next.1027
    movq	32(%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_3
## %bb.33:                              ## %next.1035
    cmpb	$108, %r13b
    movq	24(%rbx), %rax
    movq	40(%rbx), %rbx
    movq	%rax, %r14
    cmoveq	%rbx, %r14
    movq	128(%rsp), %r12                 ## 8-byte Reload
    cmoveq	%r12, %rbx
    cmoveq	%rax, %r12
    movq	%rbx, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.34:                              ## %bb.next.i562.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    cmpb	$0, (%rsi)
    je	LBB3_40
LBB3_35:                                ## %next.25.i569
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_4
## %bb.36:                              ## %bb.next.i562.1
                                        ##   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 1(%rsi)
    je	LBB3_40
## %bb.37:                              ## %next.25.i569.1
                                        ##   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 2(%rsi)
    je	LBB3_40
## %bb.38:                              ## %next.25.i569.2
                                        ##   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 3(%rsi)
    je	LBB3_40
## %bb.39:                              ## %next.25.i569.3
                                        ##   in Loop: Header=BB3_35 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	LBB3_35
LBB3_40:                                ## %bb.next.i574.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%r12, %rsi
    cmpb	$0, (%rsi)
    je	LBB3_46
LBB3_41:                                ## %next.25.i581
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_4
## %bb.42:                              ## %bb.next.i574.1
                                        ##   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 1(%rsi)
    je	LBB3_46
## %bb.43:                              ## %next.25.i581.1
                                        ##   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 2(%rsi)
    je	LBB3_46
## %bb.44:                              ## %next.25.i581.2
                                        ##   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 3(%rsi)
    je	LBB3_46
## %bb.45:                              ## %next.25.i581.3
                                        ##   in Loop: Header=BB3_41 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	LBB3_41
LBB3_46:                                ## %bb.next.i586.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%r14, %rsi
    cmpb	$0, (%rsi)
    je	LBB3_52
LBB3_47:                                ## %next.25.i593
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_4
## %bb.48:                              ## %bb.next.i586.1
                                        ##   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 1(%rsi)
    je	LBB3_52
## %bb.49:                              ## %next.25.i593.1
                                        ##   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 2(%rsi)
    je	LBB3_52
## %bb.50:                              ## %next.25.i593.2
                                        ##   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 3(%rsi)
    je	LBB3_52
## %bb.51:                              ## %next.25.i593.3
                                        ##   in Loop: Header=BB3_47 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	LBB3_47
LBB3_52:                                ## %next.1067
    movq	%r12, (%rdx)
    movq	%r14, 8(%rdx)
    leaq	_vector_pointer(%rip), %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$108, %r13b
    leaq	_vector_load(%rip), %rcx
    leaq	_vector_store(%rip), %r14
    cmoveq	%rcx, %r14
    testq	%r15, %r15
    je	LBB3_184
## %bb.53:                              ## %next.1095.lr.ph
    movl	%ebx, %ecx
    shrl	$8, %ecx
    movl	%ebx, %edx
    shrl	$16, %edx
    movq	%rbx, %rsi
    shrq	$32, %rsi
    movq	%rbx, %rdi
    shrq	$40, %rdi
    movq	%rbx, %r8
    shrq	$48, %r8
    movq	%rbx, %r9
    shrq	$56, %r9
    movd	%ebx, %xmm0
    movl	%ebx, %r10d
    shrl	$24, %r10d
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %r10d, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 128(%rsp)                ## 16-byte Spill
    xorl	%r12d, %r12d
    xorl	%ebp, %ebp
LBB3_54:                                ## %next.1095
                                        ## =>This Inner Loop Header: Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	128(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movl	%ebp, %ecx
    shrl	$8, %ecx
    movzbl	%bpl, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 8(%rdx)
    movl	%ebp, %ecx
    shrl	$5, %ecx
    movzbl	%r12b, %r12d
    movd	%r12d, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 16(%rdx)
    movq	%rax, %rdi
    movq	%r14, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    incq	%rbp
    addb	$8, %r12b
    cmpq	%rbp, %r15
    jne	LBB3_54
    jmp	LBB3_180
LBB3_56:                                ## %next.182
    testb	%r14b, %r14b
    je	LBB3_3
## %bb.57:                              ## %next.184
    movq	128(%rsp), %r14                 ## 8-byte Reload
    movq	%r14, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.58:                              ## %bb.next.i.preheader
    movl	$96, %edx
    xorl	%ecx, %ecx
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	16(%rsp), %r15                  ## 8-byte Reload
    cmpb	$0, (%r14)
    je	LBB3_64
LBB3_59:                                ## %next.25.i
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	LBB3_4
## %bb.60:                              ## %bb.next.i.1
                                        ##   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 1(%r14)
    je	LBB3_64
## %bb.61:                              ## %next.25.i.1
                                        ##   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 2(%r14)
    je	LBB3_64
## %bb.62:                              ## %next.25.i.2
                                        ##   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 3(%r14)
    je	LBB3_64
## %bb.63:                              ## %next.25.i.3
                                        ##   in Loop: Header=BB3_59 Depth=1
    addq	$4, %r14
    addq	$-4, %rdx
    cmpb	$0, (%r14)
    jne	LBB3_59
LBB3_64:                                ## %next.194
    movq	16(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	LBB3_3
## %bb.65:                              ## %next.202
    movq	24(%rbx), %r14
    movl	$96, %edx
    xorl	%ecx, %ecx
    movq	%r14, %rsi
    cmpb	$0, (%rsi)
    je	LBB3_71
LBB3_66:                                ## %next.25.i509
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	LBB3_4
## %bb.67:                              ## %bb.next.i502.1
                                        ##   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 1(%rsi)
    je	LBB3_71
## %bb.68:                              ## %next.25.i509.1
                                        ##   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 2(%rsi)
    je	LBB3_71
## %bb.69:                              ## %next.25.i509.2
                                        ##   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 3(%rsi)
    je	LBB3_71
## %bb.70:                              ## %next.25.i509.3
                                        ##   in Loop: Header=BB3_66 Depth=1
    addq	$4, %rsi
    addq	$-4, %rdx
    cmpb	$0, (%rsi)
    jne	LBB3_66
LBB3_71:                                ## %next.209
    cmpb	$112, %r13b
    jne	LBB3_123
## %bb.72:                              ## %bb.splat
    xorl	%ecx, %ecx
    movl	$0, %r8d
    movl	$0, %edi
    movl	$0, %ebp
    movl	$0, %edx
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    cmpq	$4, %r12
    jne	LBB3_4
LBB3_73:                                ## %bb.initialize
    movq	%r8, 240(%rsp)                  ## 8-byte Spill
    movq	%rdi, 96(%rsp)                  ## 8-byte Spill
    movq	%r14, 152(%rsp)                 ## 8-byte Spill
    movq	%rbx, 104(%rsp)                 ## 8-byte Spill
    movq	%rcx, 144(%rsp)                 ## 8-byte Spill
    movq	$-1, %rdx
    movq	$-1, %rbx
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    shlq	%cl, %rbx
    cmpq	$64, %rcx
    notq	%rbx
    cmoveq	%rdx, %rbx
    testq	%r15, %r15
    je	LBB3_76
## %bb.74:                              ## %next.566.lr.ph
    xorl	%r14d, %r14d
    leaq	_vector_init(%rip), %r12
LBB3_75:                                ## %next.566
                                        ## =>This Inner Loop Header: Depth=1
    movl	%r14d, %ecx
    shrl	$8, %ecx
    movzbl	%r14b, %edx
    movd	%edx, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	%r12, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    incq	%r14
    cmpq	%r14, %r15
    jne	LBB3_75
LBB3_76:                                ## %bb.lane_loop.preheader
    cmpq	$0, 64(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_176
## %bb.77:                              ## %next.585.lr.ph
    movq	152(%rsp), %r10                 ## 8-byte Reload
    movl	%r10d, %ecx
    shrl	$8, %ecx
    movl	%r10d, %edx
    shrl	$16, %edx
    movq	%r10, %rsi
    shrq	$32, %rsi
    movq	%r10, %rdi
    shrq	$40, %rdi
    movq	%r10, %r8
    shrq	$48, %r8
    movq	%r10, %r9
    shrq	$56, %r9
    movd	%r10d, %xmm0
                                        ## kill: def $r10d killed $r10d killed $r10
    shrl	$24, %r10d
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %r10d, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 272(%rsp)                ## 16-byte Spill
    movl	%ebx, %ecx
    shrl	$8, %ecx
    movl	%ebx, %edx
    shrl	$16, %edx
    movq	%rbx, %rsi
    shrq	$32, %rsi
    movq	%rbx, %rdi
    shrq	$40, %rdi
    movq	%rbx, %r8
    shrq	$48, %r8
    movq	%rbx, %r9
    shrq	$56, %r9
    movd	%ebx, %xmm0
    shrl	$24, %ebx
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %ebx, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 160(%rsp)                ## 16-byte Spill
    movl	$64, %ecx
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    subq	%rdx, %rcx
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %esi
    shrl	$16, %esi
    movq	%rcx, %rdi
    shrq	$32, %rdi
    movq	%rcx, %r8
    shrq	$40, %r8
    movq	%rcx, %r9
    shrq	$48, %r9
    movq	%rcx, %r10
    shrq	$56, %r10
    movd	%ecx, %xmm0
    shrl	$24, %ecx
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %ecx, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    pinsrb	$7, %r10d, %xmm0
    movdqa	%xmm0, 256(%rsp)                ## 16-byte Spill
    movl	%ebp, %ecx
    shrl	$8, %ecx
    movl	%ebp, %edx
    shrl	$16, %edx
    movq	%rbp, %rsi
    shrq	$32, %rsi
    movq	%rbp, %rdi
    shrq	$40, %rdi
    movq	%rbp, %r8
    shrq	$48, %r8
    movq	%rbp, %r9
    shrq	$56, %r9
    movd	%ebp, %xmm0
    shrl	$24, %ebp
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %ebp, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 112(%rsp)                ## 16-byte Spill
    movq	240(%rsp), %rbp                 ## 8-byte Reload
    movl	%ebp, %ecx
    shrl	$8, %ecx
    movl	%ebp, %edx
    shrl	$16, %edx
    movl	%edx, 48(%rsp)                  ## 4-byte Spill
    movq	%rbp, %rdx
    shrq	$32, %rdx
    movq	%rdx, 224(%rsp)                 ## 8-byte Spill
    movq	%rbp, %rdx
    shrq	$40, %rdx
    movq	%rdx, 88(%rsp)                  ## 8-byte Spill
    movq	%rbp, %rdx
    shrq	$48, %rdx
    movq	%rdx, 208(%rsp)                 ## 8-byte Spill
    movq	%rbp, %rdx
    shrq	$56, %rdx
    movq	%rdx, 192(%rsp)                 ## 8-byte Spill
    movd	%ebp, %xmm0
    shrl	$24, %ebp
    pinsrb	$1, %ecx, %xmm0
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movl	%ebx, %r10d
    shrl	$8, %r10d
    movl	%ebx, %r9d
    shrl	$16, %r9d
    movq	%rbx, %r8
    shrq	$32, %r8
    movq	%rbx, %r14
    shrq	$40, %r14
    movq	%rbx, %r15
    shrq	$48, %r15
    movq	%rbx, %r12
    shrq	$56, %r12
    movl	%ebx, %edi
    shrl	$24, %edi
    cmpb	$113, %r13b
    setne	176(%rsp)                       ## 1-byte Folded Spill
    cmpq	$0, 80(%rsp)                    ## 8-byte Folded Reload
    setne	%r11b
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    leal	-1(%rsi), %ecx
    movl	$1, %edx
                                        ## kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rdx
    pinsrb	$2, 48(%rsp), %xmm0             ## 4-byte Folded Reload
    pinsrb	$3, %ebp, %xmm0
    pinsrb	$4, 224(%rsp), %xmm0            ## 4-byte Folded Reload
    pinsrb	$5, 88(%rsp), %xmm0             ## 4-byte Folded Reload
    pinsrb	$6, 208(%rsp), %xmm0            ## 4-byte Folded Reload
    pinsrb	$7, 192(%rsp), %xmm0            ## 4-byte Folded Reload
    movdqa	%xmm0, 240(%rsp)                ## 16-byte Spill
    movd	%ebx, %xmm0
    pinsrb	$1, %r10d, %xmm0
    pinsrb	$2, %r9d, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    movq	%rsi, %rbx
    pinsrb	$5, %r14d, %xmm0
    pinsrb	$6, %r15d, %xmm0
    pinsrb	$7, %r12d, %xmm0
    movdqa	%xmm0, 224(%rsp)                ## 16-byte Spill
    movq	64(%rsp), %r15                  ## 8-byte Reload
    movq	96(%rsp), %r14                  ## 8-byte Reload
    movl	%r14d, %ecx
    shrl	$8, %ecx
    movl	%r14d, %esi
    shrl	$16, %esi
    movq	%r14, %rdi
    shrq	$32, %rdi
    movq	%r14, %r8
    shrq	$40, %r8
    movq	%r14, %r9
    shrq	$48, %r9
    movq	%r14, %r10
    shrq	$56, %r10
    movd	%r14d, %xmm0
    shrl	$24, %r14d
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %r14d, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    pinsrb	$7, %r10d, %xmm0
    movdqa	%xmm0, 208(%rsp)                ## 16-byte Spill
    orb	176(%rsp), %r11b                ## 1-byte Folded Reload
    movb	%r11b, 88(%rsp)                 ## 1-byte Spill
    leaq	-1(%rdx), %rcx
    movl	%edx, %esi
    shrl	$8, %esi
    movl	%edx, %edi
    shrl	$16, %edi
    movq	%rdx, %r8
    shrq	$32, %r8
    movq	%rdx, %r9
    shrq	$40, %r9
    movq	%rdx, %r10
    shrq	$48, %r10
    movq	%rdx, %r11
    shrq	$56, %r11
    movd	%edx, %xmm0
    shrl	$24, %edx
    pinsrb	$1, %esi, %xmm0
    pinsrb	$2, %edi, %xmm0
    pinsrb	$3, %edx, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    pinsrb	$7, %r11d, %xmm0
    movdqa	%xmm0, 192(%rsp)                ## 16-byte Spill
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %esi
    shrl	$16, %esi
    movq	%rcx, %rdi
    shrq	$32, %rdi
    movq	%rcx, %r8
    shrq	$40, %r8
    movq	%rcx, %r9
    shrq	$48, %r9
    movq	%rcx, %r10
    shrq	$56, %r10
    movd	%ecx, %xmm0
    shrl	$24, %ecx
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %ecx, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    pinsrb	$7, %r10d, %xmm0
    movdqa	%xmm0, 176(%rsp)                ## 16-byte Spill
    movq	104(%rsp), %rcx                 ## 8-byte Reload
    addq	$56, %rcx
    leal	(%r15,%r15), %edx
    movq	%rdx, 96(%rsp)                  ## 8-byte Spill
    leaq	_vector_pack(%rip), %r12
    xorl	%r14d, %r14d
    xorl	%ebp, %ebp
    jmp	LBB3_87
LBB3_84:                                ## %bb.make_splat
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	272(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	%rax, %rdi
    leaq	_vector_broadcast(%rip), %rsi
LBB3_85:                                ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB3_86:                                ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	160(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 8(%rdx)
    movl	%r14d, %ecx
    shrl	$14, %ecx
    movzbl	48(%rsp), %esi                  ## 1-byte Folded Reload
    movd	%esi, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 16(%rdx)
    movq	%rax, %rdi
    movq	%r12, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    incq	%rbp
    movq	104(%rsp), %rcx                 ## 8-byte Reload
    addq	$16, %rcx
    addq	%rbx, %r14
    cmpq	%rbp, %r15
    je	LBB3_176
LBB3_87:                                ## %next.585
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    shrq	$6, %rdi
    movl	%r14d, %r8d
    andl	$63, %r8d
    cmpb	$112, %r13b
    movq	%rcx, 104(%rsp)                 ## 8-byte Spill
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    movq	%r8, 80(%rsp)                   ## 8-byte Spill
    je	LBB3_84
## %bb.88:                              ## %next.596
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpb	$104, %r13b
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    jne	LBB3_93
## %bb.89:                              ## %bb.shuffle_lane
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	-8(%rcx), %rsi
    cmpb	$44, (%rsi)
    jne	LBB3_3
## %bb.90:                              ## %next.888
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rax, %rbx
    movq	(%rcx), %rdi
    movq	%rdx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_3
## %bb.91:                              ## %next.900
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	(%r12), %rax
    cmpq	96(%rsp), %rax                  ## 8-byte Folded Reload
    jae	LBB3_3
## %bb.92:                              ## %next.909
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rbx, %rdi
    movq	64(%rsp), %r15                  ## 8-byte Reload
    cmpq	%r15, %rax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmovbq	152(%rsp), %rcx                 ## 8-byte Folded Reload
    movq	%r15, %rdx
    movl	$0, %esi
    cmovbq	%rsi, %rdx
    subl	%edx, %eax
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movl	%ebx, %edx
    imull	%eax, %edx
    movl	%edx, %eax
    shrl	$6, %eax
    movq	%rcx, (%r12)
    movl	%edx, %ecx
    shrl	$14, %ecx
    movzbl	%al, %eax
    movd	%eax, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 8(%r12)
    andl	$63, %edx
    movq	%rdx, 16(%r12)
    movaps	160(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 24(%r12)
    leaq	_vector_left(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_vector_shuffle_value(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_vector_pack(%rip), %r12
    jmp	LBB3_86
LBB3_93:                                ## %next.600
                                        ##   in Loop: Header=BB3_87 Depth=1
    movl	%r14d, %ecx
    shrl	$14, %ecx
    movzbl	%dil, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movaps	272(%rsp), %xmm1                ## 16-byte Reload
    movlps	%xmm1, (%rdx)
    movq	%xmm0, 8(%rdx)
    movq	%r8, 16(%rdx)
    movaps	160(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 24(%rdx)
    movq	%rax, %rdi
    leaq	_vector_left(%rip), %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movzbl	%r13b, %ebx
    cmpl	$81, %ebx
    jg	LBB3_96
## %bb.94:                              ## %next.600
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpl	$65, %ebx
    movq	144(%rsp), %rcx                 ## 8-byte Reload
    je	LBB3_104
## %bb.95:                              ## %next.600
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpl	$76, %ebx
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    je	LBB3_99
    jmp	LBB3_101
LBB3_96:                                ## %next.600
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpl	$82, %ebx
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	144(%rsp), %rcx                 ## 8-byte Reload
    je	LBB3_99
## %bb.97:                              ## %next.600
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpl	$117, %ebx
    jne	LBB3_101
## %bb.98:                              ## %bb.unary_lane
                                        ##   in Loop: Header=BB3_87 Depth=1
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	%rax, %rdi
    leaq	_vector_unary(%rip), %rsi
    jmp	LBB3_103
LBB3_99:                                ## %next.783
                                        ##   in Loop: Header=BB3_87 Depth=1
    testq	%rcx, %rcx
    je	LBB3_105
## %bb.100:                             ## %bb.zero_lane
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rax, %rdi
    leaq	_vector_zero_lane(%rip), %rsi
    jmp	LBB3_103
LBB3_101:                               ## %next.639
                                        ##   in Loop: Header=BB3_87 Depth=1
    movaps	224(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	%rax, %rdi
    leaq	_vector_right(%rip), %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$110, %r13b
    jne	LBB3_106
## %bb.102:                             ## %next.697.thread
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rax, %rdi
    leaq	_vector_invert_right(%rip), %rsi
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_binary(%rip), %rsi
    movq	%r12, %rdx
    leaq	_vector_pack(%rip), %r12
    movq	64(%rsp), %r15                  ## 8-byte Reload
LBB3_103:                               ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    jmp	LBB3_86
LBB3_104:                               ## %bb.arithmetic_shift
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movaps	256(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_extend_left(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdx
    leaq	_vector_pack(%rip), %r12
    movq	64(%rsp), %r15                  ## 8-byte Reload
LBB3_105:                               ## %bb.bounded_shift
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movaps	240(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 8(%rdx)
    movq	%rax, %rdi
    leaq	_vector_shift(%rip), %rsi
    jmp	LBB3_85
LBB3_106:                               ## %next.655
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpb	$0, 88(%rsp)                    ## 1-byte Folded Reload
    je	LBB3_109
## %bb.107:                             ## %bb.binary_lane
                                        ##   in Loop: Header=BB3_87 Depth=1
    cmpb	$102, %r13b
    movq	8(%rsp), %r12                   ## 8-byte Reload
    jne	LBB3_111
## %bb.108:                             ## %bb.fused_lane
                                        ##   in Loop: Header=BB3_87 Depth=1
    movaps	208(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_third(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_fma_lane(%rip), %rsi
    jmp	LBB3_115
LBB3_109:                               ## %next.697.thread701
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movaps	256(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_extend_left(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_vector_extend_right(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_binary(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB3_110:                               ##   in Loop: Header=BB3_87 Depth=1
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movq	%rax, %rdi
    leaq	_vector_mask_lane(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB3_118
LBB3_111:                               ## %next.697
                                        ##   in Loop: Header=BB3_87 Depth=1
    movaps	112(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    leaq	_vector_binary(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    addl	$-83, %ebx
    cmpl	$30, %ebx
    ja	LBB3_117
## %bb.112:                             ## %next.697
                                        ##   in Loop: Header=BB3_87 Depth=1
    leaq	LJTI3_1(%rip), %rdx
    movslq	(%rdx,%rbx,4), %rcx
    addq	%rdx, %rcx
    leaq	_vector_sadd_delta(%rip), %rsi
    jmpq	*%rcx
LBB3_113:                               ## %bb.saturate_ssub
                                        ##   in Loop: Header=BB3_87 Depth=1
    leaq	_vector_ssub_delta(%rip), %rsi
LBB3_114:                               ## %bb.saturate_signed
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rax, %rdi
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movaps	192(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r12)
    movaps	176(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 8(%r12)
    movq	%rax, %rdi
    leaq	_vector_signed_sat(%rip), %rsi
LBB3_115:                               ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%r12, %rdx
LBB3_116:                               ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB3_117:                               ##   in Loop: Header=BB3_87 Depth=1
    movq	32(%rsp), %rbx                  ## 8-byte Reload
LBB3_118:                               ## %bb.pack
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	64(%rsp), %r15                  ## 8-byte Reload
    leaq	_vector_pack(%rip), %r12
    jmp	LBB3_86
LBB3_119:                               ## %bb.saturate_uadd
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	160(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	%rax, %rdi
    leaq	_vector_uadd_sat(%rip), %rsi
    jmp	LBB3_116
LBB3_120:                               ## %bb.saturate_usub
                                        ##   in Loop: Header=BB3_87 Depth=1
    movq	%rax, %rdi
    leaq	_vector_usub_sat(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    jmp	LBB3_116
LBB3_123:                               ## %next.213
    movq	%r14, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.124:                             ## %next.218
    cmpb	$117, %r13b
    movq	48(%rsp), %rax                  ## 8-byte Reload
    jne	LBB3_129
## %bb.125:                             ## %bb.unary_shape
    xorl	%ecx, %ecx
    movl	$0, %r8d
    movl	$0, %edi
    movl	$0, %edx
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    cmpq	$4, %r12
    jne	LBB3_4
LBB3_126:                               ## %bb.find_operation
    cmpl	$32, 32(%rsp)                   ## 4-byte Folded Reload
    movl	$20, %edx
    movl	$32, %esi
    cmoveq	%rdx, %rsi
    cmpq	$0, 80(%rsp)                    ## 8-byte Folded Reload
    movl	$12, %edx
    cmovneq	%rsi, %rdx
    cmpb	$0, (%rbp,%rdx)
    je	LBB3_3
## %bb.127:
    addq	%rdx, %rbp
    jmp	LBB3_73
LBB3_129:                               ## %next.222
    cmpq	$6, %r12
    jb	LBB3_3
## %bb.131:                             ## %next.226
    movq	%rbx, %rax
    movq	32(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	LBB3_3
## %bb.132:                             ## %next.234
    movq	40(%rax), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movzbl	%r13b, %eax
    leal	-101(%rax), %ecx
    cmpl	$4, %ecx
    ja	LBB3_185
## %bb.133:                             ## %next.234
    leaq	LJTI3_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
LBB3_134:                               ## %bb.extract
    cmpq	$6, %r12
    jne	LBB3_3
## %bb.135:                             ## %next.376
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_3
## %bb.136:                             ## %next.383
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	(%rax), %rax
    cmpq	64(%rsp), %rax                  ## 8-byte Folded Reload
    jae	LBB3_3
## %bb.137:                             ## %next.390
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    imull	%ebx, %eax
    movl	%eax, %ecx
    shrl	$6, %ecx
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	128(%rsp), %rsi                 ## 8-byte Reload
    movq	%rsi, (%rdx)
    movl	%eax, %esi
    shrl	$14, %esi
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %esi, %xmm0
    movq	%r14, 8(%rdx)
    movq	%xmm0, 16(%rdx)
    andl	$63, %eax
    movq	%rax, 24(%rdx)
    leaq	_vector_extract(%rip), %rsi
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$64, %rbx
    je	LBB3_184
## %bb.138:                             ## %next.422
    movq	$-1, %rsi
    movq	32(%rsp), %rcx                  ## 8-byte Reload
                                        ## kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rsi
    notq	%rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rsi, 8(%rdx)
    leaq	_vector_extract_mask(%rip), %rsi
    jmp	LBB3_183
LBB3_144:                               ## %bb.shuffle
    movq	64(%rsp), %rax                  ## 8-byte Reload
    leaq	6(%rax,%rax), %rax
    cmpq	%rax, %r12
    jne	LBB3_3
## %bb.145:                             ## %next.362
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.146:                             ## %bb.next.i538.preheader
    movl	$96, %eax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmpb	$0, (%rcx)
    je	LBB3_152
LBB3_147:                               ## %next.25.i545
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_3
## %bb.148:                             ## %bb.next.i538.1
                                        ##   in Loop: Header=BB3_147 Depth=1
    cmpb	$0, 1(%rcx)
    je	LBB3_152
## %bb.149:                             ## %next.25.i545.1
                                        ##   in Loop: Header=BB3_147 Depth=1
    cmpb	$0, 2(%rcx)
    je	LBB3_152
## %bb.150:                             ## %next.25.i545.2
                                        ##   in Loop: Header=BB3_147 Depth=1
    cmpb	$0, 3(%rcx)
    je	LBB3_152
## %bb.151:                             ## %next.25.i545.3
                                        ##   in Loop: Header=BB3_147 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	LBB3_147
LBB3_152:
    xorl	%r8d, %r8d
    xorl	%edi, %edi
    xorl	%ebp, %ebp
    movq	48(%rsp), %rax                  ## 8-byte Reload
    xorl	%ecx, %ecx
    movq	16(%rsp), %r15                  ## 8-byte Reload
    jmp	LBB3_73
LBB3_153:                               ## %bb.fma_shape
    cmpq	$8, %r12
    jne	LBB3_3
## %bb.154:                             ## %next.278
    movq	48(%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_3
## %bb.155:                             ## %next.286
    movq	56(%rbx), %rdi
    movq	%rdi, %r12
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.156:                             ## %bb.next.i514.preheader
    movl	$96, %eax
    movq	%r12, %rcx
    cmpb	$0, (%rcx)
    je	LBB3_198
LBB3_157:                               ## %next.25.i521
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_3
## %bb.158:                             ## %bb.next.i514.1
                                        ##   in Loop: Header=BB3_157 Depth=1
    cmpb	$0, 1(%rcx)
    je	LBB3_198
## %bb.159:                             ## %next.25.i521.1
                                        ##   in Loop: Header=BB3_157 Depth=1
    cmpb	$0, 2(%rcx)
    je	LBB3_198
## %bb.160:                             ## %next.25.i521.2
                                        ##   in Loop: Header=BB3_157 Depth=1
    cmpb	$0, 3(%rcx)
    je	LBB3_198
## %bb.161:                             ## %next.25.i521.3
                                        ##   in Loop: Header=BB3_157 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	LBB3_157
    jmp	LBB3_198
LBB3_162:                               ## %bb.insert
    cmpq	$8, %r12
    jne	LBB3_3
## %bb.163:                             ## %bb.next.i550.preheader
    movl	$96, %eax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmpb	$0, (%rcx)
    je	LBB3_169
LBB3_164:                               ## %next.25.i557
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_3
## %bb.165:                             ## %bb.next.i550.1
                                        ##   in Loop: Header=BB3_164 Depth=1
    cmpb	$0, 1(%rcx)
    je	LBB3_169
## %bb.166:                             ## %next.25.i557.1
                                        ##   in Loop: Header=BB3_164 Depth=1
    cmpb	$0, 2(%rcx)
    je	LBB3_169
## %bb.167:                             ## %next.25.i557.2
                                        ##   in Loop: Header=BB3_164 Depth=1
    cmpb	$0, 3(%rcx)
    je	LBB3_169
## %bb.168:                             ## %next.25.i557.3
                                        ##   in Loop: Header=BB3_164 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	LBB3_164
LBB3_169:                               ## %next.447
    movq	48(%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_3
## %bb.170:                             ## %next.455
    movq	56(%rbx), %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_3
## %bb.171:                             ## %next.464
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	(%rax), %r12
    cmpq	64(%rsp), %r12                  ## 8-byte Folded Reload
    jae	LBB3_3
## %bb.172:                             ## %bb.insert_copy.preheader
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_175
## %bb.173:                             ## %next.476.lr.ph
    movl	%r14d, %eax
    shrl	$8, %eax
    movl	%r14d, %ecx
    shrl	$16, %ecx
    movq	%r14, %rdx
    shrq	$32, %rdx
    movq	%r14, %rsi
    shrq	$40, %rsi
    movq	%r14, %rdi
    shrq	$48, %rdi
    movq	%r14, %r8
    shrq	$56, %r8
    movd	%r14d, %xmm0
    shrl	$24, %r14d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r14d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movdqa	%xmm0, 64(%rsp)                 ## 16-byte Spill
    xorl	%ebx, %ebx
    leaq	_vector_insert_copy(%rip), %rbp
LBB3_174:                               ## %next.476
                                        ## =>This Inner Loop Header: Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	64(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movl	%ebx, %eax
    shrl	$8, %eax
    movzbl	%bl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %eax, %xmm0
    movq	%xmm0, 8(%rdx)
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    incq	%rbx
    cmpq	%rbx, 16(%rsp)                  ## 8-byte Folded Reload
    jne	LBB3_174
LBB3_175:                               ## %bb.insert_lane
    movq	$-1, %rax
    movq	$-1, %rbx
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    shlq	%cl, %rbx
    cmpq	$64, %rcx
    notq	%rbx
    cmoveq	%rax, %rbx
    imull	%ecx, %r12d
    movl	%r12d, %eax
    shrl	$6, %eax
    movq	%rbx, %rdx
    movl	%r12d, %ecx
    shlq	%cl, %rdx
    notq	%rdx
    movl	%r12d, %ecx
    shrl	$14, %ecx
    movzbl	%al, %eax
    movd	%eax, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movdqa	%xmm0, 32(%rsp)                 ## 16-byte Spill
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	%xmm0, (%r15)
    movq	%rdx, 8(%r15)
    leaq	_vector_insert_clear(%rip), %rsi
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, (%r15)
    movq	%rbx, 8(%r15)
    andl	$63, %r12d
    movq	%r12, 16(%r15)
    movdqa	32(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 24(%r15)
    leaq	_vector_insert_value(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB3_176:                               ## %bb.result_start
    movq	16(%rsp), %r12                  ## 8-byte Reload
    testq	%r12, %r12
    je	LBB3_184
## %bb.177:                             ## %next.998.lr.ph
    movq	128(%rsp), %r14                 ## 8-byte Reload
    movl	%r14d, %ecx
    shrl	$8, %ecx
    movl	%r14d, %edx
    shrl	$16, %edx
    movq	%r14, %rsi
    shrq	$32, %rsi
    movq	%r14, %rdi
    shrq	$40, %rdi
    movq	%r14, %r8
    shrq	$48, %r8
    movq	%r14, %r9
    shrq	$56, %r9
    movd	%r14d, %xmm0
    movl	%r14d, %r10d
    shrl	$24, %r10d
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %r10d, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 48(%rsp)                 ## 16-byte Spill
    xorl	%ebx, %ebx
    leaq	_vector_result(%rip), %r15
LBB3_178:                               ## %next.998
                                        ## =>This Inner Loop Header: Depth=1
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movaps	48(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, (%rdx)
    movl	%ebx, %ecx
    shrl	$8, %ecx
    movzbl	%bl, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 8(%rdx)
    movq	%rax, %rdi
    movq	%r15, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    incq	%rbx
    cmpq	%rbx, %r12
    jne	LBB3_178
## %bb.179:
    movq	%r14, %rbx
    movq	%r12, %r15
LBB3_180:
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movl	$1, %ecx
    cmpb	$115, %r13b
    je	LBB3_4
## %bb.181:                             ## %bb.clear_high
    cmpl	$1, %r15d
    jne	LBB3_4
## %bb.182:                             ## %next.1124
    movq	%rbx, (%rdx)
    leaq	_vector_clear_high(%rip), %rsi
LBB3_183:                               ## %common.ret
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB3_184:                               ## %common.ret
    movl	$1, %ecx
    jmp	LBB3_4
LBB3_185:                               ## %next.252
    cmpq	$6, %r12
    jne	LBB3_3
## %bb.186:                             ## %next.256
    xorl	%r12d, %r12d
    addl	$-65, %eax
    cmpl	$17, %eax
    ja	LBB3_198
## %bb.187:                             ## %next.256
    movl	$133121, %ecx                   ## imm = 0x20801
    btl	%eax, %ecx
    jae	LBB3_198
## %bb.188:                             ## %bb.shift_shape
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_3
## %bb.189:                             ## %next.315
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	(%rax), %rax
    testq	%rax, %rax
    je	LBB3_211
## %bb.190:                             ## %next.315
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmpb	$45, (%rcx)
    je	LBB3_3
LBB3_211:                               ## %next.328
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    leaq	-1(%rdx), %r8
    xorl	%ecx, %ecx
    cmpq	%rdx, %rax
    setae	%cl
    cmovbq	%rax, %r8
    xorl	%edi, %edi
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	16(%rsp), %r15                  ## 8-byte Reload
    jmp	LBB3_126
LBB3_198:                               ## %bb.right_register
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB3_3
## %bb.199:                             ## %bb.next.i526.preheader
    movl	$96, %eax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    cmpb	$0, (%rcx)
    je	LBB3_205
LBB3_200:                               ## %next.25.i533
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	LBB3_3
## %bb.201:                             ## %bb.next.i526.1
                                        ##   in Loop: Header=BB3_200 Depth=1
    cmpb	$0, 1(%rcx)
    je	LBB3_205
## %bb.202:                             ## %next.25.i533.1
                                        ##   in Loop: Header=BB3_200 Depth=1
    cmpb	$0, 2(%rcx)
    je	LBB3_205
## %bb.203:                             ## %next.25.i533.2
                                        ##   in Loop: Header=BB3_200 Depth=1
    cmpb	$0, 3(%rcx)
    je	LBB3_205
## %bb.204:                             ## %next.25.i533.3
                                        ##   in Loop: Header=BB3_200 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	LBB3_200
LBB3_205:
    xorl	%r8d, %r8d
    movq	48(%rsp), %rax                  ## 8-byte Reload
    xorl	%ecx, %ecx
    movq	16(%rsp), %r15                  ## 8-byte Reload
    movq	%r12, %rdi
    jmp	LBB3_126
    .cfi_endproc
    .p2align	2
    .data_region jt32
L3_0_set_134 = LBB3_134-LJTI3_0
L3_0_set_153 = LBB3_153-LJTI3_0
L3_0_set_185 = LBB3_185-LJTI3_0
L3_0_set_144 = LBB3_144-LJTI3_0
L3_0_set_162 = LBB3_162-LJTI3_0
LJTI3_0:
    .long	L3_0_set_134
    .long	L3_0_set_153
    .long	L3_0_set_185
    .long	L3_0_set_144
    .long	L3_0_set_162
L3_1_set_113 = LBB3_113-LJTI3_1
L3_1_set_117 = LBB3_117-LJTI3_1
L3_1_set_114 = LBB3_114-LJTI3_1
L3_1_set_119 = LBB3_119-LJTI3_1
L3_1_set_120 = LBB3_120-LJTI3_1
L3_1_set_110 = LBB3_110-LJTI3_1
LJTI3_1:
    .long	L3_1_set_113
    .long	L3_1_set_117
    .long	L3_1_set_114
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_119
    .long	L3_1_set_120
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_110
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_117
    .long	L3_1_set_110
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_vector_shapes                  ## @vector_shapes
_vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_operations              ## @vector_operations
_vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_extended                ## @vector_extended
_vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_arithmetic              ## @vector_arithmetic
_vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_vector_pointer                 ## @vector_pointer
_vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"

    .globl	_vector_load                    ## @vector_load
_vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"

    .globl	_vector_store                   ## @vector_store
_vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"

    .globl	_vector_clear_high              ## @vector_clear_high
_vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"

    .globl	_vector_native_token            ## @vector_native_token
_vector_native_token:
    .asciz	"#a.#s"

    .globl	_vector_native_comma            ## @vector_native_comma
_vector_native_comma:
    .asciz	","

    .globl	_vector_init                    ## @vector_init
_vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"

    .globl	_vector_left                    ## @vector_left
_vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"

    .globl	_vector_right                   ## @vector_right
_vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"

    .globl	_vector_binary                  ## @vector_binary
_vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"

    .globl	_vector_broadcast               ## @vector_broadcast
_vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"

    .globl	_vector_pack                    ## @vector_pack
_vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"

    .globl	_vector_result                  ## @vector_result
_vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"

    .globl	_vector_extract                 ## @vector_extract
_vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"

    .globl	_vector_extract_mask            ## @vector_extract_mask
_vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"

    .globl	_vector_insert_copy             ## @vector_insert_copy
_vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"

    .globl	_vector_insert_clear            ## @vector_insert_clear
_vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"

    .globl	_vector_insert_value            ## @vector_insert_value
_vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"

    .globl	_vector_shuffle_value           ## @vector_shuffle_value
_vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"

    .globl	_vector_unary                   ## @vector_unary
_vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"

    .globl	_vector_shift                   ## @vector_shift
_vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"

    .globl	_vector_zero_lane               ## @vector_zero_lane
_vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"

    .globl	_vector_fma_lane                ## @vector_fma_lane
_vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"

    .globl	_vector_third                   ## @vector_third
_vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"

    .globl	_vector_invert_right            ## @vector_invert_right
_vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"

    .globl	_vector_extend_left             ## @vector_extend_left
_vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"

    .globl	_vector_extend_right            ## @vector_extend_right
_vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"

    .globl	_vector_mask_lane               ## @vector_mask_lane
_vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"

    .globl	_vector_uadd_sat                ## @vector_uadd_sat
_vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"

    .globl	_vector_usub_sat                ## @vector_usub_sat
_vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"

    .globl	_vector_sadd_delta              ## @vector_sadd_delta
_vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"

    .globl	_vector_ssub_delta              ## @vector_ssub_delta
_vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"

    .globl	_vector_signed_sat              ## @vector_signed_sat
_vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"

.subsections_via_symbols
