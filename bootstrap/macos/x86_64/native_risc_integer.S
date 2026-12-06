    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_integer_lookup                 ## -- Begin function integer_lookup
    .p2align	4
_integer_lookup:                        ## @integer_lookup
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
    je	LBB0_4
## %bb.1:                               ## %next.5.preheader
    movq	%rsi, %r14
    movq	%rdi, %rbx
    .p2align	4
LBB0_2:                                 ## %next.5
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.12
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, 17(%rbx)
    leaq	17(%rbx), %rbx
    jne	LBB0_2
LBB0_4:
    xorl	%ebx, %ebx
LBB0_5:                                 ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_integer_comma                  ## -- Begin function integer_comma
    .p2align	4
_integer_comma:                         ## @integer_comma
## %bb.0:                               ## %entry
    movq	(%rsi,%rdi), %rcx
    xorl	%eax, %eax
    cmpb	$44, (%rcx)
    sete	%al
    retq
                                        ## -- End function
    .globl	_arm_integer                    ## -- Begin function arm_integer
    .p2align	4
_arm_integer:                           ## @arm_integer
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
    movzbl	16(%r8), %r15d
    cmpb	$5, %r15b
    setne	%al
    cmpb	$8, %r15b
    setb	%r14b
    andb	%al, %r14b
    movl	%r14d, %eax
    xorb	$1, %al
    movzbl	%al, %eax
    leaq	6(%rax,%rax), %rax
    cmpq	%rax, %rcx
    jne	LBB2_7
## %bb.1:                               ## %next.51
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB2_7
## %bb.2:                               ## %next.57
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB2_7
## %bb.3:                               ## %next.63
    movq	8(%rdx), %rax
    movzbl	(%rax), %ebx
    leal	-121(%rbx), %ecx
    cmpb	$-2, %cl
    jb	LBB2_7
## %bb.9:                               ## %next.76
    cmpb	$3, %r15b
    setne	%cl
    cmpb	$6, %r15b
    setb	%r9b
    testb	%cl, %r9b
    jne	LBB2_12
## %bb.10:                              ## %next.76
    cmpb	$119, %bl
    je	LBB2_7
LBB2_12:                                ## %next.88
    movq	%rdx, %r12
    movq	%r8, %rbp
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%rsi, %rdx
    movq	%rbx, %rsi
    movq	%rdx, 8(%rsp)                   ## 8-byte Spill
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB2_7
## %bb.13:                              ## %next.97
    cmpb	$48, (%rax)
    jne	LBB2_17
## %bb.14:                              ## %bb.ignore
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movb	$0, (%rax)
LBB2_15:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB2_8
LBB2_17:                                ## %next.103
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    cmpb	$6, %r15b
    movl	$119, %r13d
    cmovbq	%rbx, %r13
    movq	24(%r12), %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB2_7
## %bb.18:                              ## %next.117
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movq	40(%r12), %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB2_7
## %bb.19:                              ## %next.128
    movq	%rax, %r13
    testb	%r14b, %r14b
    je	LBB2_23
## %bb.20:
    leaq	_risc_integer_zero(%rip), %r14
    jmp	LBB2_25
LBB2_23:                                ## %next.131
    movq	48(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB2_7
## %bb.24:                              ## %next.137
    movq	56(%r12), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_arm_register
    movq	%rax, %r14
    testq	%rax, %rax
    je	LBB2_7
LBB2_25:                                ## %bb.operands
    addq	$8, %rbp
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%r12)
    movq	%r13, 16(%r12)
    cmpb	$5, %r15b
    ja	LBB2_28
## %bb.26:                              ## %bb.operands
    cmpb	$119, %bl
    je	LBB2_28
## %bb.27:
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    jmp	LBB2_29
LBB2_7:
    xorl	%eax, %eax
LBB2_8:                                 ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_28:                                ## %next.171
    cmpb	$2, %r15b
    sete	%al
    movzbl	%r15b, %ecx
    cmpb	$7, %r15b
    movl	$6, %edx
    cmovael	%ecx, %edx
    andb	$1, %dl
    orb	%al, %dl
    leaq	_risc_integer_low_words(%rip), %rax
    leaq	_risc_integer_signed_words(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	%rax, %rdi
    leaq	_risc_integer_left(%rip), %rax
    movq	%rax, 8(%r12)
    leaq	_risc_integer_right(%rip), %rax
    movq	%rax, 16(%r12)
LBB2_29:                                ## %bb.arithmetic
    movq	%rbp, (%r12)
    cmpb	$3, %r15b
    jbe	LBB2_31
## %bb.30:                              ## %bb.multiply
    leaq	_risc_integer_product(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, 8(%r12)
    leaq	_risc_integer_post_product(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB2_35
LBB2_31:                                ## %next.200
    jne	LBB2_34
## %bb.32:                              ## %bb.high
    leaq	_risc_integer_alu(%rip), %rsi
    jmp	LBB2_37
LBB2_34:                                ## %next.202
    leaq	_risc_integer_divisor(%rip), %rsi
    movq	8(%rsp), %r12                   ## 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_risc_integer_alu(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rcx
    callq	_asmx_render
    leaq	_risc_integer_arm_div(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r13, %rcx
LBB2_35:                                ## %bb.narrow
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$119, %ebx
    jne	LBB2_8
## %bb.36:                              ## %next.265
    leaq	_risc_integer_word(%rip), %rsi
LBB2_37:                                ## %common.ret
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    jmp	LBB2_15
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_integer                     ## -- Begin function rv_integer
    .p2align	4
_rv_integer:                            ## @rv_integer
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
    cmpq	$6, %rcx
    jne	LBB3_16
## %bb.1:                               ## %next.290
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_16
## %bb.2:                               ## %next.296
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB3_16
## %bb.3:                               ## %next.302
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, %rbp
    movq	%rsi, %rbx
    movq	%rdx, %r13
    movq	8(%rdx), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB3_16
## %bb.4:                               ## %next.309
    cmpb	$48, (%rax)
    jne	LBB3_11
## %bb.5:                               ## %bb.ignore
    movb	$0, (%r15)
LBB3_6:                                 ## %common.ret
    movl	$1, %eax
    jmp	LBB3_17
LBB3_11:                                ## %next.315
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	24(%r13), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB3_16
## %bb.12:                              ## %next.322
    movq	%rax, %r12
    movq	40(%r13), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB3_16
## %bb.13:                              ## %next.329
    movq	%r14, %r8
    movzbl	16(%r14), %r14d
    leal	-3(%r14), %ecx
    xorl	%esi, %esi
    cmpb	$2, %cl
    setb	%dl
    movq	%rbp, %rcx
    testb	%dl, %cl
    je	LBB3_18
LBB3_16:
    xorl	%eax, %eax
LBB3_17:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_18:                                ## %next.340
    movb	%dl, %sil
    addq	$8, %r8
    orq	%rcx, %rsi
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    je	LBB3_20
## %bb.19:                              ## %next.347
    testb	$1, %r14b
    leaq	_risc_integer_signed_words(%rip), %rcx
    leaq	_risc_integer_low_words(%rip), %rdx
    cmoveq	%rcx, %rdx
    cmpb	$7, %r14b
    leaq	_risc_integer_mixed_words(%rip), %rsi
    cmovneq	%rdx, %rsi
    movq	%rbx, %r13
    movq	%r12, 8(%rbx)
    movq	%rax, 16(%rbx)
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %r15
    callq	_asmx_render
    movq	%r15, %r8
    movq	%rbp, %rcx
    movq	%rax, %rdi
    leaq	_risc_integer_left(%rip), %r12
    leaq	_risc_integer_right(%rip), %rax
    jmp	LBB3_21
LBB3_20:
    movq	%rbx, %r13
    movq	%r15, %rdi
LBB3_21:                                ## %bb.arithmetic
    movq	%r8, (%r13)
    movq	%r12, 8(%r13)
    movq	%rax, 16(%r13)
    cmpb	$5, %r14b
    setb	%al
    testb	$1, %cl
    sete	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    jne	LBB3_24
## %bb.22:                              ## %next.394
    leaq	_risc_integer_alu(%rip), %rsi
    movq	%rbx, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_17
## %bb.23:                              ## %next.406
    testq	%rbp, %rbp
    leaq	_risc_integer_sign_word(%rip), %rax
    leaq	_risc_integer_word(%rip), %rsi
    cmoveq	%rax, %rsi
    jmp	LBB3_25
LBB3_24:                                ## %bb.product32
    leaq	_risc_integer_product(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_risc_integer_rv_high32(%rip), %rsi
    movq	%rax, %rdi
LBB3_25:                                ## %common.ret
    movq	%rbx, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_render
    jmp	LBB3_6
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_risc_integer        ## -- Begin function asmx_lower_risc_integer
    .p2align	4
_asmx_lower_risc_integer:               ## @asmx_lower_risc_integer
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
    movq	%r8, %r13
    movq	%rcx, (%rsp)                    ## 8-byte Spill
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %r12
    movq	(%rdx), %rbx
    cmpq	$2, %r8
    leaq	_risc_integer_arm(%rip), %rax
    leaq	_risc_integer_rv(%rip), %rbp
    cmoveq	%rax, %rbp
    cmpb	$0, (%rbp)
    je	LBB4_3
    .p2align	4
LBB4_1:                                 ## %next.5.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_5
## %bb.2:                               ## %next.12.i
                                        ##   in Loop: Header=BB4_1 Depth=1
    cmpb	$0, 17(%rbp)
    leaq	17(%rbp), %rbp
    jne	LBB4_1
    jmp	LBB4_3
LBB4_5:                                 ## %integer_lookup.exit
    testq	%rbp, %rbp
    je	LBB4_3
## %bb.6:                               ## %next.467
    cmpq	$2, %r13
    jne	LBB4_9
## %bb.7:                               ## %bb.lower_arm
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rbp, %r8
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_arm_integer                    ## TAILCALL
LBB4_3:                                 ## %bb.extra
    cmpq	$2, %r13
    jne	LBB4_4
## %bb.8:                               ## %common.ret
    xorl	%eax, %eax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_4:                                 ## %next.501
    xorl	%r9d, %r9d
    cmpq	$11, %r13
    sete	%r9b
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rbx, %r8
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_risc_rv_extra                  ## TAILCALL
LBB4_9:                                 ## %next.469
    xorl	%r9d, %r9d
    cmpq	$11, %r13
    sete	%r9b
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rbp, %r8
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_rv_integer                     ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_risc_rv_extra                  ## -- Begin function risc_rv_extra
    .p2align	4
_risc_rv_extra:                         ## @risc_rv_extra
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
    xorl	%ebp, %ebp
    cmpq	$4, %rcx
    sete	%r12b
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB5_6
## %bb.1:                               ## %next.534
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB5_6
## %bb.2:                               ## %next.540
    movq	%r8, %r15
    movq	%rcx, %r14
    movq	%r9, 24(%rsp)                   ## 8-byte Spill
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	%rdx, %r13
    movq	8(%rdx), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB5_6
## %bb.3:                               ## %next.547
    movq	%rax, %rbx
    movb	%r12b, %bpl
    movzbl	(%rax), %eax
    movb	%al, 7(%rsp)                    ## 1-byte Spill
    leaq	_risc_rv_comparisons+8(%rip), %r12
    .p2align	4
LBB5_4:                                 ## %next.5.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-8(%r12), %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_9
## %bb.5:                               ## %next.12.i
                                        ##   in Loop: Header=BB5_4 Depth=1
    cmpb	$0, 9(%r12)
    leaq	17(%r12), %r12
    jne	LBB5_4
    jmp	LBB5_10
LBB5_9:                                 ## %integer_lookup.exit
    cmpq	$8, %r12
    jne	LBB5_16
LBB5_10:                                ## %bb.upper_immediate
    cmpq	$4, %r14
    jne	LBB5_6
## %bb.11:                              ## %next.676
    leaq	_risc_rv_lui_name(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_6
## %bb.12:                              ## %next.684
    movq	24(%r13), %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_6
## %bb.13:                              ## %next.693
    cmpb	$48, 7(%rsp)                    ## 1-byte Folded Reload
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %rax                  ## 8-byte Reload
    je	LBB5_29
## %bb.14:                              ## %next.695
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	(%rdx), %rcx
    movl	%ecx, %esi
    shll	$4, %esi
    movl	%ecx, %r8d
    shrl	$4, %r8d
    movl	%ecx, %r9d
    shrl	$12, %r9d
    movl	%ecx, %r10d
    shrl	$20, %r10d
    movq	%rcx, %r11
    shrq	$28, %r11
    movq	%rcx, %r14
    shrq	$36, %r14
    shrq	$44, %rcx
    pxor	%xmm0, %xmm0
    pinsrb	$1, %esi, %xmm0
    pinsrb	$2, %r8d, %xmm0
    pinsrb	$3, %r9d, %xmm0
    pinsrb	$4, %r10d, %xmm0
    pinsrb	$5, %r11d, %xmm0
    pinsrb	$6, %r14d, %xmm0
    pinsrb	$7, %ecx, %xmm0
    movq	%xmm0, (%rdx)
    testq	%rax, %rax
    leaq	_risc_rv_lui_sign(%rip), %rax
    leaq	_risc_rv_lui_word(%rip), %rsi
    cmoveq	%rax, %rsi
    jmp	LBB5_37
LBB5_16:                                ## %next.559
    movzbl	8(%r12), %r15d
    movl	%r15d, %r14d
    andl	$4, %r14d
    movl	%r14d, %eax
    shrl	$2, %eax
    cmpl	%ebp, %eax
    jne	LBB5_6
## %bb.17:                              ## %next.576
    movq	24(%r13), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB5_6
## %bb.18:                              ## %next.583
    testq	%r14, %r14
    jne	LBB5_27
## %bb.19:                              ## %next.586
    movq	32(%r13), %rcx
    cmpb	$44, (%rcx)
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    jne	LBB5_6
## %bb.20:                              ## %next.592
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movq	40(%r13), %rdi
    testb	$2, %r15b
    jne	LBB5_31
## %bb.21:                              ## %next.596
    callq	_asmx_rv_register
    movq	%rax, %r13
    testq	%rax, %rax
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jne	LBB5_28
    jmp	LBB5_6
LBB5_27:
    leaq	_risc_rv_zero(%rip), %r13
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
LBB5_28:                                ## %bb.compare
    cmpb	$48, 7(%rsp)                    ## 1-byte Folded Reload
    jne	LBB5_33
LBB5_29:                                ## %bb.noop
    movb	$0, (%rdi)
    jmp	LBB5_38
LBB5_31:                                ## %bb.constant
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_6
## %bb.32:                              ## %next.608
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	(%rdx), %rax
    movd	%eax, %xmm0
    shlq	$52, %rax
    sarq	$52, %rax
    movl	%eax, %ecx
    shrl	$8, %ecx
    movl	%eax, %esi
    shrl	$16, %esi
    movl	%eax, %edi
    shrl	$24, %edi
    movq	%rax, %r8
    shrq	$32, %r8
    movq	%rax, %r9
    shrq	$40, %r9
    movq	%rax, %r10
    shrq	$48, %r10
    shrq	$56, %rax
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    pinsrb	$7, %eax, %xmm0
    movq	%xmm0, (%rdx)
    leaq	128(%rdx), %r13
    leaq	_risc_rv_immediate(%rip), %rsi
    movq	%r13, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpb	$48, 7(%rsp)                    ## 1-byte Folded Reload
    je	LBB5_29
LBB5_33:                                ## %next.630
    testq	%rcx, %rcx
    je	LBB5_35
## %bb.34:                              ## %next.632
    movq	8(%rsp), %r14                   ## 8-byte Reload
    movq	%rax, 8(%r14)
    movq	%r13, 16(%r14)
    testb	$1, %r15b
    leaq	_risc_integer_low_words(%rip), %rax
    leaq	_risc_integer_signed_words(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %rdx
    movq	%rax, %rdi
    leaq	_risc_integer_right(%rip), %r13
    leaq	_risc_integer_left(%rip), %rax
    jmp	LBB5_36
LBB5_6:
    xorl	%eax, %eax
LBB5_39:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_35:
    movq	8(%rsp), %rdx                   ## 8-byte Reload
LBB5_36:                                ## %bb.emit
    movq	%r12, (%rdx)
    movq	%rax, 8(%rdx)
    movq	%r13, 16(%rdx)
    leaq	_risc_rv_comparison(%rip), %rsi
LBB5_37:                                ## %common.ret
    movq	%rbx, %rcx
    callq	_asmx_render
LBB5_38:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB5_39
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_risc_integer_arm               ## @risc_integer_arm
_risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"

    .globl	_risc_integer_rv                ## @risc_integer_rv
_risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"

    .globl	_risc_integer_zero              ## @risc_integer_zero
_risc_integer_zero:
    .asciz	"0"

    .globl	_risc_integer_left              ## @risc_integer_left
_risc_integer_left:
    .asciz	"__asmx_int_left"

    .globl	_risc_integer_right             ## @risc_integer_right
_risc_integer_right:
    .asciz	"__asmx_int_right"

    .globl	_risc_integer_low_words         ## @risc_integer_low_words
_risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	_risc_integer_signed_words      ## @risc_integer_signed_words
_risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"

    .globl	_risc_integer_mixed_words       ## @risc_integer_mixed_words
_risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	_risc_integer_alu               ## @risc_integer_alu
_risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"

    .globl	_risc_integer_word              ## @risc_integer_word
_risc_integer_word:
    .asciz	"    mov32 #s, #s\n"

    .globl	_risc_integer_sign_word         ## @risc_integer_sign_word
_risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	_risc_integer_divisor           ## @risc_integer_divisor
_risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"

    .globl	_risc_integer_arm_div           ## @risc_integer_arm_div
_risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"

    .globl	_risc_integer_product           ## @risc_integer_product
_risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"

    .globl	_risc_integer_post_product      ## @risc_integer_post_product
_risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"

    .globl	_risc_integer_rv_high32         ## @risc_integer_rv_high32
_risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"

    .globl	_risc_rv_comparisons            ## @risc_rv_comparisons
_risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"

    .globl	_risc_rv_zero                   ## @risc_rv_zero
_risc_rv_zero:
    .asciz	"0"

    .globl	_risc_rv_immediate              ## @risc_rv_immediate
_risc_rv_immediate:
    .asciz	"#0"

    .globl	_risc_rv_comparison             ## @risc_rv_comparison
_risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"

    .globl	_risc_rv_lui_name               ## @risc_rv_lui_name
_risc_rv_lui_name:
    .asciz	"lui"

    .globl	_risc_rv_lui_word               ## @risc_rv_lui_word
_risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"

    .globl	_risc_rv_lui_sign               ## @risc_rv_lui_sign
_risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"

.subsections_via_symbols
