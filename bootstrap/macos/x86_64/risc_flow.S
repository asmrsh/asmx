    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_native_label              ## -- Begin function asmx_native_label
    .p2align	4
_asmx_native_label:                     ## @asmx_native_label
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$46, (%rdi)
    jne	LBB0_2
## %bb.1:                               ## %next.6
    movq	%rdi, %rbx
    incq	%rbx
    movq	%rbx, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    jne	LBB0_3
LBB0_2:                                 ## %bb.invalid
    xorl	%ebx, %ebx
LBB0_3:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_risc_table                ## -- Begin function asmx_risc_table
    .p2align	4
_asmx_risc_table:                       ## @asmx_risc_table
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
    cmpb	$0, (%rdi)
    je	LBB1_4
## %bb.1:                               ## %next.22.preheader
    movq	%rsi, %r14
    movq	%rdi, %rbx
    .p2align	4
LBB1_2:                                 ## %next.22
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_5
## %bb.3:                               ## %next.29
                                        ##   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 20(%rbx)
    leaq	20(%rbx), %rbx
    jne	LBB1_2
LBB1_4:
    xorl	%ebx, %ebx
LBB1_5:                                 ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_risc_flow                 ## -- Begin function asmx_risc_flow
    .p2align	4
_asmx_risc_flow:                        ## @asmx_risc_flow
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
    cmpq	$2, %r8
    leaq	_arm_flow(%rip), %rax
    leaq	_rv_flow(%rip), %rbp
    cmoveq	%rax, %rbp
    cmpb	$0, (%rbp)
    je	LBB2_6
## %bb.1:                               ## %next.22.i.preheader
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%r8, %rbx
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    movq	(%rdx), %r13
    addq	$16, %rbp
    xorl	%r14d, %r14d
    .p2align	4
LBB2_2:                                 ## %next.22.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-16(%rbp), %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_5
## %bb.3:                               ## %next.29.i
                                        ##   in Loop: Header=BB2_2 Depth=1
    cmpb	$0, 4(%rbp)
    leaq	20(%rbp), %rbp
    jne	LBB2_2
    jmp	LBB2_7
LBB2_5:                                 ## %asmx_risc_table.exit
    cmpq	$16, %rbp
    jne	LBB2_8
LBB2_6:
    xorl	%r14d, %r14d
LBB2_7:                                 ## %common.ret
    movq	%r14, %rax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_8:                                 ## %next.54
    leaq	-8(%rbp), %r13
    movzbl	(%rbp), %eax
    cmpl	$98, %eax
    je	LBB2_20
## %bb.9:                               ## %next.54
    cmpl	$100, %eax
    jne	LBB2_26
## %bb.10:                              ## %bb.binary_branch
    cmpq	$6, %r12
    jne	LBB2_6
## %bb.11:                              ## %next.130
    movq	8(%r15), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB2_6
## %bb.12:                              ## %next.137
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_6
## %bb.13:                              ## %next.145
    movq	%rax, %r12
    movq	24(%r15), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB2_6
## %bb.14:                              ## %next.152
    movq	32(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_6
## %bb.15:                              ## %next.160
    movq	40(%r15), %r15
    cmpb	$46, (%r15)
    jne	LBB2_6
## %bb.16:                              ## %next.6.i91
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    leaq	1(%r15), %rdi
    callq	_asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%r15
    je	LBB2_7
## %bb.17:                              ## %next.6.i91
    testq	%rax, %rax
    je	LBB2_7
## %bb.18:                              ## %next.167
    addb	$-8, %bpl
    movl	%r13d, %eax
    shrl	$8, %eax
    movl	%r13d, %ecx
    shrl	$16, %ecx
    movl	%r13d, %edx
    shrl	$24, %edx
    movq	%r13, %rsi
    shrq	$32, %rsi
    movq	%r13, %rdi
    shrq	$40, %rdi
    movq	%r13, %r8
    shrq	$48, %r8
    movq	%r13, %r9
    movzbl	%bpl, %r10d
    movd	%r10d, %xmm0
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %edx, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    shrq	$56, %r9
    pinsrb	$7, %r9d, %xmm0
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%xmm0, (%rcx)
    movq	%r12, 8(%rcx)
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 16(%rcx)
    movq	%r15, 24(%rcx)
    cmpq	$11, %rbx
    jne	LBB2_48
## %bb.19:                              ## %next.184
    cmpb	$115, (%r13)
    leaq	_flow_rv32_signed(%rip), %rax
    leaq	_flow_compare(%rip), %rsi
    cmoveq	%rax, %rsi
    jmp	LBB2_25
LBB2_20:                                ## %bb.simple_jump
    cmpq	$2, %r12
    jne	LBB2_6
## %bb.21:                              ## %next.195
    movq	8(%r15), %rbx
    cmpb	$46, (%rbx)
    jne	LBB2_6
## %bb.22:                              ## %next.6.i102
    leaq	1(%rbx), %rdi
    callq	_asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%rbx
    je	LBB2_7
## %bb.23:                              ## %next.6.i102
    testq	%rax, %rax
    je	LBB2_7
## %bb.24:                              ## %next.202
    addb	$-8, %bpl
    movl	%r13d, %eax
    shrl	$8, %eax
    movl	%r13d, %ecx
    shrl	$16, %ecx
    movl	%r13d, %edx
    shrl	$24, %edx
    movq	%r13, %rsi
    shrq	$32, %rsi
    movq	%r13, %rdi
    shrq	$40, %rdi
    movq	%r13, %r8
    shrq	$48, %r8
    shrq	$56, %r13
    movzbl	%bpl, %r9d
    movd	%r9d, %xmm0
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %edx, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r13d, %xmm0
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%xmm0, (%rax)
    movq	%rbx, 8(%rax)
    leaq	_flow_jump(%rip), %rsi
LBB2_25:                                ## %bb.render
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	(%rsp), %rdx                    ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %r14d
    jmp	LBB2_7
LBB2_26:                                ## %next.66
    cmpq	$4, %r12
    jne	LBB2_6
## %bb.27:                              ## %next.70
    movq	8(%r15), %rdi
    movl	$120, %r12d
    cmpq	$2, %rbx
    jne	LBB2_33
## %bb.28:                              ## %next.74
    movzbl	(%rdi), %r12d
    leal	-121(%r12), %eax
    cmpb	$-2, %al
    jb	LBB2_6
LBB2_33:                                ## %bb.single_register
    movq	%r12, %rsi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB2_6
## %bb.34:                              ## %next.96
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_6
## %bb.35:                              ## %next.104
    movq	24(%r15), %rbx
    cmpb	$46, (%rbx)
    jne	LBB2_6
## %bb.36:                              ## %next.6.i
    movq	%rax, %r15
    leaq	1(%rbx), %rdi
    callq	_asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%rbx
    je	LBB2_7
## %bb.37:                              ## %next.6.i
    testq	%rax, %rax
    je	LBB2_7
## %bb.38:                              ## %next.111
    addb	$-8, %bpl
    movl	%r13d, %eax
    shrl	$8, %eax
    movl	%r13d, %ecx
    shrl	$16, %ecx
    movl	%r13d, %edx
    shrl	$24, %edx
    movq	%r13, %rsi
    shrq	$32, %rsi
    movq	%r13, %rdi
    shrq	$40, %rdi
    movq	%r13, %r8
    shrq	$48, %r8
    shrq	$56, %r13
    movzbl	%bpl, %r9d
    movd	%r9d, %xmm0
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %edx, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r13d, %xmm0
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%xmm0, (%rax)
    movq	%r15, 8(%rax)
    movq	%rbx, 16(%rax)
    cmpl	$119, %r12d
    leaq	_flow_narrow_branch(%rip), %rax
    leaq	_flow_branch(%rip), %rsi
    cmoveq	%rax, %rsi
    jmp	LBB2_25
LBB2_48:
    leaq	_flow_compare(%rip), %rsi
    jmp	LBB2_25
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_risc_memory               ## -- Begin function asmx_risc_memory
    .p2align	4
_asmx_risc_memory:                      ## @asmx_risc_memory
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    cmpq	$6, %rcx
    jb	LBB3_14
## %bb.2:                               ## %next.230
    cmpq	$2, %r8
    leaq	_arm_mem(%rip), %rax
    leaq	_rv_mem(%rip), %r15
    cmoveq	%rax, %r15
    cmpb	$0, (%r15)
    je	LBB3_14
## %bb.3:                               ## %next.22.i.preheader
    movq	%r8, %rbp
    movq	%rcx, %rbx
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	(%rdx), %r14
    leaq	20(%r15), %r13
    xorl	%r12d, %r12d
    .p2align	4
LBB3_4:                                 ## %next.22.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-20(%r13), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_8
## %bb.5:                               ## %next.29.i
                                        ##   in Loop: Header=BB3_4 Depth=1
    addq	$-20, %r12
    cmpb	$0, (%r13)
    leaq	20(%r13), %r13
    jne	LBB3_4
    jmp	LBB3_14
LBB3_8:                                 ## %asmx_risc_table.exit
    cmpq	%r15, %r12
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    je	LBB3_14
## %bb.9:                               ## %next.243
    movq	16(%rdx), %rsi
    cmpb	$44, (%rsi)
    jne	LBB3_14
## %bb.10:                              ## %next.255
    subq	%r12, %r15
    movzbl	16(%r15), %r14d
    addq	$8, %r15
    movq	8(%rdx), %rdi
    cmpq	$2, %rbp
    jne	LBB3_16
## %bb.11:                              ## %next.259
    movzbl	(%rdi), %ebp
    leal	-121(%rbp), %eax
    cmpb	$-2, %al
    jb	LBB3_14
## %bb.20:                              ## %next.270
    movzbl	%bpl, %esi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB3_14
## %bb.21:                              ## %next.279
    cmpb	$48, (%rax)
    je	LBB3_14
## %bb.31:                              ## %next.285
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rcx), %rdx
    cmpb	$91, (%rdx)
    jne	LBB3_14
## %bb.32:                              ## %next.293
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movq	32(%rcx), %rdi
    movl	$120, %esi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB3_14
## %bb.33:                              ## %next.303
    cmpq	$6, %rbx
    je	LBB3_43
## %bb.34:                              ## %next.303
    cmpq	$8, %rbx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB3_14
## %bb.35:                              ## %next.311
    movq	40(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	LBB3_14
## %bb.36:                              ## %next.319
    movq	48(%rcx), %rcx
    xorl	%r12d, %r12d
    cmpb	$35, (%rcx)
    sete	%r12b
    addq	%rcx, %r12
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rbx
    callq	_asmx_literal
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	%rax, %rcx
    movq	%rbx, %rax
    movl	$56, %edx
    testq	%rcx, %rcx
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    jne	LBB3_44
    jmp	LBB3_14
LBB3_16:                                ## %bb.riscv
    cmpq	$7, %rbx
    jne	LBB3_14
## %bb.17:                              ## %next.364
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB3_14
## %bb.18:                              ## %next.369
    cmpb	$48, (%rax)
    je	LBB3_14
## %bb.26:                              ## %next.375
    movq	%rax, %rbx
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rax), %r12
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_14
## %bb.27:                              ## %next.384
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$40, (%rcx)
    jne	LBB3_14
## %bb.28:                              ## %next.392
    movq	40(%rax), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB3_14
## %bb.29:                              ## %next.399
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	48(%rcx), %rcx
    cmpb	$41, (%rcx)
    jne	LBB3_14
## %bb.30:                              ## %next.407
    cmpq	$11, %rbp
    setne	%cl
    cmpb	$116, %r14b
    sete	%r13b
    orb	%cl, %r13b
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    jmp	LBB3_56
LBB3_43:
    leaq	_memory_zero(%rip), %r12
    movl	$40, %edx
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	32(%rsp), %rbx                  ## 8-byte Reload
LBB3_44:                                ## %bb.arm_end
    movq	(%rsi,%rdx), %rdx
    cmpb	$93, (%rdx)
    jne	LBB3_14
## %bb.45:                              ## %next.346
    movb	$1, %r13b
    cmpb	$119, %bpl
    jne	LBB3_53
## %bb.46:                              ## %next.348
    cmpb	$114, %r14b
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    je	LBB3_54
## %bb.47:                              ## %next.348
    movzbl	%r14b, %esi
    cmpl	$117, %esi
    jne	LBB3_55
## %bb.48:                              ## %bb.narrow_store
    leaq	_memory_w_store(%rip), %r15
    jmp	LBB3_56
LBB3_14:
    xorl	%eax, %eax
LBB3_15:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_53:
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    jmp	LBB3_56
LBB3_54:
    leaq	_memory_w_load(%rip), %r15
    jmp	LBB3_56
LBB3_55:                                ## %next.356
    cmpb	$115, %r14b
    setne	%r13b
LBB3_56:                                ## %bb.choose
    movq	%r15, (%rdx)
    movq	%rbx, 8(%rdx)
    movq	%rax, 16(%rdx)
    movq	%r12, 24(%rdx)
    andb	$-2, %r14b
    cmpb	$116, %r14b
    leaq	_memory_store(%rip), %rax
    leaq	_memory_load(%rip), %rsi
    cmoveq	%rax, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testb	%r13b, %r13b
    jne	LBB3_15
## %bb.57:                              ## %next.448
    leaq	_memory_w_sign(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB3_15
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_risc_full           ## -- Begin function asmx_lower_risc_full
    .p2align	4
_asmx_lower_risc_full:                  ## @asmx_lower_risc_full
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%r8, %rbx
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	_asmx_lower_risc
    testq	%rax, %rax
    jne	LBB4_2
## %bb.1:                               ## %next.477
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
    callq	_asmx_risc_flow
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB4_3
LBB4_2:                                 ## %bb.done
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB4_3:                                 ## %next.490
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_risc_memory               ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_arm_flow                       ## @arm_flow
_arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_flow                        ## @rv_flow
_rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_arm_mem                        ## @arm_mem
_arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_rv_mem                         ## @rv_mem
_rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_flow_jump                      ## @flow_jump
_flow_jump:
    .asciz	"    #a asmx_bb_#b\n"

    .globl	_flow_branch                    ## @flow_branch
_flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"

    .globl	_flow_narrow_branch             ## @flow_narrow_branch
_flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"

    .globl	_flow_rv32_signed               ## @flow_rv32_signed
_flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	_flow_compare                   ## @flow_compare
_flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	_memory_load                    ## @memory_load
_memory_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_memory_store                   ## @memory_store
_memory_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	_memory_zero                    ## @memory_zero
_memory_zero:
    .asciz	"0"

    .globl	_memory_w_load                  ## @memory_w_load
_memory_w_load:
    .asciz	"load32"

    .globl	_memory_w_store                 ## @memory_w_store
_memory_w_store:
    .asciz	"store32"

    .globl	_memory_w_sign                  ## @memory_w_sign
_memory_w_sign:
    .asciz	"    mov32 #b, #b\n"

.subsections_via_symbols
