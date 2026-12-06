    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_rv_fp_name                ## -- Begin function asmx_rv_fp_name
    .p2align	4
_asmx_rv_fp_name:                       ## @asmx_rv_fp_name
## %bb.0:                               ## %entry
    leaq	_rv_fp_names(%rip), %rax
    leaq	(%rax,%rdi,8), %rcx
    subq	%rdi, %rcx
    xorl	%eax, %eax
    cmpq	$32, %rdi
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_rv_fp_register            ## -- Begin function asmx_rv_fp_register
    .p2align	4
_asmx_rv_fp_register:                   ## @asmx_rv_fp_register
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$102, (%rdi)
    jne	LBB1_15
## %bb.1:                               ## %next.21
    movq	%rsi, %rbx
    movzbl	1(%rdi), %eax
    cmpl	$116, %eax
    je	LBB1_10
## %bb.2:                               ## %next.21
    cmpl	$115, %eax
    je	LBB1_7
## %bb.3:                               ## %next.21
    cmpl	$97, %eax
    jne	LBB1_14
## %bb.4:                               ## %bb.argument
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_15
## %bb.5:                               ## %next.35
    movq	(%rbx), %rcx
    cmpq	$7, %rcx
    ja	LBB1_15
## %bb.6:                               ## %next.41
    addq	$10, %rcx
    jmp	LBB1_13
LBB1_7:                                 ## %bb.saved
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_15
## %bb.8:                               ## %next.52
    movq	(%rbx), %rax
    cmpq	$11, %rax
    ja	LBB1_15
## %bb.9:                               ## %next.58
    xorl	%ecx, %ecx
    cmpq	$2, %rax
    setae	%cl
    leaq	8(%rax,%rcx,8), %rcx
    jmp	LBB1_13
LBB1_10:                                ## %bb.temporary
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_15
## %bb.11:                              ## %next.74
    movq	(%rbx), %rax
    cmpq	$11, %rax
    ja	LBB1_15
## %bb.12:                              ## %next.80
    leaq	20(%rax), %rcx
    cmpq	$8, %rax
    cmovbq	%rax, %rcx
    jmp	LBB1_13
LBB1_14:                                ## %bb.raw
    incq	%rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_15
## %bb.17:                              ## %next.94
    movq	(%rbx), %rcx
LBB1_13:                                ## %bb.name
    leaq	_rv_fp_names(%rip), %rax
    leaq	(%rax,%rcx,8), %rdx
    subq	%rcx, %rdx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    cmovbq	%rdx, %rax
    popq	%rbx
    retq
LBB1_15:
    xorl	%eax, %eax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_rv_box_float              ## -- Begin function asmx_rv_box_float
    .p2align	4
_asmx_rv_box_float:                     ## @asmx_rv_box_float
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    leaq	_rv_fp_box(%rip), %rsi
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_rv_return_float           ## -- Begin function asmx_rv_return_float
    .p2align	4
_asmx_rv_return_float:                  ## @asmx_rv_return_float
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdx, %rcx
    movq	%rsi, %rbx
    leaq	_rv_fp_unbox0(%rip), %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    leaq	_rv_fp_return(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_fp_rounding                 ## -- Begin function rv_fp_rounding
    .p2align	4
_rv_fp_rounding:                        ## @rv_fp_rounding
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    leaq	_rv_fp_rne(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_2
## %bb.1:                               ## %common.ret
    movl	$1, %eax
    popq	%rbx
    retq
LBB4_2:                                 ## %next.150
    leaq	_rv_fp_dyn(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    jmp	_asmx_streq                     ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_fp_canonicalize             ## -- Begin function rv_fp_canonicalize
    .p2align	4
_rv_fp_canonicalize:                    ## @rv_fp_canonicalize
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    testq	%rcx, %rcx
    leaq	_rv_fp_f64(%rip), %rsi
    leaq	_rv_fp_f32(%rip), %rcx
    cmoveq	%rsi, %rcx
    leaq	_rv_fp_nan64(%rip), %rsi
    leaq	_rv_fp_nan32(%rip), %r8
    cmoveq	%rsi, %r8
    movq	%rdx, 8(%rax)
    movq	%r8, 16(%rax)
    leaq	_rv_fp_canonical(%rip), %rsi
    movq	%rax, %rdx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_fp_memory                   ## -- Begin function rv_fp_memory
    .p2align	4
_rv_fp_memory:                          ## @rv_fp_memory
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
    cmpq	$7, %rcx
    jne	LBB6_13
## %bb.1:                               ## %next.203
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    movq	%r8, %r15
    movq	%r9, %rbp
    movq	8(%rdx), %rdi
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB6_13
## %bb.2:                               ## %next.212
    movq	%rax, %r14
    movq	24(%r13), %r12
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_13
## %bb.3:                               ## %next.221
    movq	32(%r13), %rax
    cmpb	$40, (%rax)
    jne	LBB6_13
## %bb.4:                               ## %next.229
    movq	48(%r13), %rax
    cmpb	$41, (%rax)
    jne	LBB6_13
## %bb.5:                               ## %next.237
    movq	40(%r13), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_13
## %bb.6:                               ## %next.244
    testq	%r15, %r15
    leaq	_rv_fp_load64(%rip), %rcx
    leaq	_rv_fp_load32(%rip), %rdx
    cmoveq	%rcx, %rdx
    leaq	_rv_fp_store64(%rip), %rcx
    leaq	_rv_fp_store32(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%r14, 8(%rbx)
    movq	%rax, 16(%rbx)
    testq	%rbp, %rbp
    cmovneq	%rdx, %rsi
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%r15, %rbp
    je	LBB6_14
## %bb.7:                               ## %next.280
    leaq	_rv_fp_box(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB6_14
LBB6_13:
    xorl	%eax, %eax
LBB6_14:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_fp_integer_type             ## -- Begin function rv_fp_integer_type
    .p2align	4
_rv_fp_integer_type:                    ## @rv_fp_integer_type
## %bb.0:                               ## %entry
    movzbl	(%rdi), %eax
    cmpl	$108, %eax
    je	LBB7_4
## %bb.1:                               ## %entry
    cmpl	$119, %eax
    jne	LBB7_2
LBB7_4:                                 ## %next.301
    xorl	%ecx, %ecx
    cmpb	$119, %al
    setne	%cl
    xorl	%eax, %eax
    cmpb	$117, 1(%rdi)
    sete	%al
    leaq	1(%rax,%rcx,2), %rax
    retq
LBB7_2:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_rv_fp_integer_convert          ## -- Begin function rv_fp_integer_convert
    .p2align	4
_rv_fp_integer_convert:                 ## @rv_fp_integer_convert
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
    movzbl	5(%r8), %r12d
    xorl	%eax, %eax
    leal	-100(%r12), %r9d
    cmpl	$19, %r9d
    ja	LBB8_48
## %bb.1:                               ## %entry
    leaq	LJTI8_0(%rip), %r10
    movslq	(%r10,%r9,4), %r9
    addq	%r10, %r9
    jmpq	*%r9
LBB8_2:                                 ## %bb.decode_integer_source
    movzbl	7(%r8), %eax
    cmpl	$119, %eax
    je	LBB8_4
## %bb.3:                               ## %bb.decode_integer_source
    cmpl	$108, %eax
    jne	LBB8_15
LBB8_4:                                 ## %rv_fp_integer_type.exit114
    xorl	%r9d, %r9d
    cmpb	$119, %al
    setne	%r9b
    xorl	%eax, %eax
    cmpb	$117, 8(%r8)
    sete	%al
    leaq	1(%rax,%r9,2), %rbp
    movl	%r12d, %r14d
    cmpb	$115, %r14b
    jne	LBB8_7
    jmp	LBB8_8
LBB8_5:                                 ## %rv_fp_integer_type.exit
    xorl	%eax, %eax
    cmpb	$119, %r12b
    setne	%al
    xorl	%r9d, %r9d
    cmpb	$117, 6(%r8)
    sete	%r9b
    leaq	1(%r9,%rax,2), %rbp
    movl	%ebp, %eax
    andl	$1, %eax
    movq	%rax, %r9
    xorq	$7, %r9
    cmpb	$46, (%r9,%r8)
    jne	LBB8_15
## %bb.6:                               ## %next.349
    subq	%rax, %r8
    movzbl	8(%r8), %r14d
    cmpb	$115, %r14b
    je	LBB8_8
LBB8_7:                                 ## %bb.precision_kind
    movzbl	%r14b, %eax
    cmpl	$100, %eax
    jne	LBB8_15
LBB8_8:                                 ## %next.371
    cmpb	$115, %r14b
    leaq	_rv_fp_f32(%rip), %rax
    leaq	_rv_fp_f64(%rip), %rbx
    cmoveq	%rax, %rbx
    cmpq	$6, %rcx
    jne	LBB8_16
## %bb.9:                               ## %bb.rounding
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB8_15
## %bb.10:                              ## %next.399
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	%rdx, %r13
    movq	40(%rdx), %r15
    cmpb	$100, %r12b
    je	LBB8_12
## %bb.11:                              ## %next.399
    movzbl	%r12b, %eax
    cmpl	$115, %eax
    jne	LBB8_24
LBB8_12:                                ## %bb.nearest
    leaq	_rv_fp_rne(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    jne	LBB8_25
## %bb.13:                              ## %rv_fp_rounding.exit
    leaq	_rv_fp_dyn(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    movq	%r13, %rdx
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    testq	%rax, %rax
    jne	LBB8_25
    jmp	LBB8_15
LBB8_16:                                ## %next.385
    cmpb	$115, %r12b
    je	LBB8_18
## %bb.17:                              ## %next.385
    movzbl	%r12b, %eax
    cmpl	$100, %eax
    jne	LBB8_15
LBB8_18:                                ## %next.387
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    cmpq	$4, %rcx
    jne	LBB8_15
    jmp	LBB8_25
LBB8_24:                                ## %next.403
    leaq	_rv_fp_rtz(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    je	LBB8_15
LBB8_25:                                ## %bb.operands
    movq	8(%rdx), %rdi
    movq	24(%rdx), %r13
    cmpb	$100, %r12b
    je	LBB8_27
## %bb.26:                              ## %bb.operands
    movzbl	%r12b, %eax
    cmpl	$115, %eax
    jne	LBB8_31
LBB8_27:                                ## %bb.from_integer
    movq	%rsi, %r15
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB8_15
## %bb.28:                              ## %next.543
    movq	%rax, %r12
    movq	%r13, %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB8_15
## %bb.29:                              ## %next.548
    cmpl	$2, %ebp
    jbe	LBB8_37
## %bb.30:
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    jmp	LBB8_38
LBB8_31:                                ## %next.422
    movq	%rsi, %r15
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB8_15
## %bb.32:                              ## %next.427
    movq	%rax, %r12
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB8_15
## %bb.33:                              ## %next.434
    cmpb	$48, (%r12)
    jne	LBB8_45
## %bb.34:                              ## %bb.nop_result
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movb	$0, (%rax)
    jmp	LBB8_41
LBB8_15:
    xorl	%eax, %eax
LBB8_48:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB8_37:                                ## %next.550
    testb	$1, %bpl
    leaq	_rv_fp_zero_integer(%rip), %rcx
    leaq	_rv_fp_sign_integer(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_rv_fp_integer(%rip), %rax
LBB8_38:                                ## %bb.to_float
    testb	$1, %bpl
    leaq	_rv_fp_unsigned(%rip), %rcx
    leaq	_rv_fp_signed(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%r15, %rdx
    movq	%rsi, (%r15)
    movq	%r12, 8(%r15)
    movq	%rax, 16(%r15)
    leaq	_rv_fp_arithmetic0(%rip), %rsi
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$115, %r14b
    jne	LBB8_48
## %bb.39:                              ## %next.593
    leaq	_rv_fp_box(%rip), %rsi
LBB8_40:                                ## %common.ret
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
LBB8_41:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB8_48
LBB8_45:                                ## %next.440
    cmpb	$115, %r14b
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    jne	LBB8_47
## %bb.46:                              ## %next.442
    leaq	_rv_fp_unbox0(%rip), %rsi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_rv_fp_value0(%rip), %rax
LBB8_47:                                ## %bb.to_integer
    testb	$1, %bpl
    leaq	_rv_fp_sat_unsigned32(%rip), %rcx
    leaq	_rv_fp_sat_signed32(%rip), %rdx
    cmoveq	%rcx, %rdx
    leaq	_rv_fp_sat_unsigned64(%rip), %rcx
    leaq	_rv_fp_sat_signed64(%rip), %rsi
    cmoveq	%rcx, %rsi
    leaq	_rv_fp_unsigned_max32(%rip), %rcx
    leaq	_rv_fp_signed_max32(%rip), %r8
    cmoveq	%rcx, %r8
    leaq	_rv_fp_unsigned_max64(%rip), %rcx
    leaq	_rv_fp_signed_max64(%rip), %r14
    cmoveq	%rcx, %r14
    cmpq	$3, %rbp
    cmovbq	%rdx, %rsi
    movq	%rsi, (%r15)
    movq	%r12, 8(%r15)
    movq	%rax, 16(%r15)
    leaq	_rv_fp_check_nan(%rip), %rsi
    cmovbq	%r8, %r14
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_rv_fp_arithmetic0(%rip), %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    leaq	_rv_fp_saturate_nan(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpq	$2, %rbp
    ja	LBB8_48
## %bb.49:                              ## %next.526
    leaq	_rv_fp_sign_result(%rip), %rsi
    jmp	LBB8_40
    .cfi_endproc
    .p2align	2
    .data_region jt32
L8_0_set_2 = LBB8_2-LJTI8_0
L8_0_set_48 = LBB8_48-LJTI8_0
L8_0_set_5 = LBB8_5-LJTI8_0
LJTI8_0:
    .long	L8_0_set_2
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_5
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_2
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_48
    .long	L8_0_set_5
    .end_data_region
                                        ## -- End function
    .globl	_asmx_lower_rv_float            ## -- Begin function asmx_lower_rv_float
    .p2align	4
_asmx_lower_rv_float:                   ## @asmx_lower_rv_float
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
    cmpq	$4, %rcx
    jb	LBB9_15
## %bb.2:                               ## %next.613
    movq	(%rdx), %rbx
    cmpb	$102, (%rbx)
    jne	LBB9_15
## %bb.3:                               ## %next.621
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB9_15
## %bb.4:                               ## %next.629
    movq	%rcx, %r15
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	8(%rdx), %r12
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	24(%rdx), %rbp
    leaq	_rv_fp_to_d(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_8
## %bb.5:
    xorl	%ecx, %ecx
    jmp	LBB9_9
LBB9_8:                                 ## %next.642
    leaq	_rv_fp_to_s(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB9_17
LBB9_9:                                 ## %bb.bits_to_float
    cmpq	$4, %r15
    jne	LBB9_15
## %bb.10:                              ## %next.1070
    movq	%rcx, %rbx
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    movq	%rax, %r12
    movq	%rbp, %rdi
    callq	_asmx_rv_register
    movb	$1, %r13b
LBB9_11:                                ## %bb.bit_move
    xorl	%r14d, %r14d
    testq	%r12, %r12
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    je	LBB9_16
## %bb.12:                              ## %bb.bit_move
    testq	%rax, %rax
    je	LBB9_16
## %bb.13:                              ## %next.1094
    cmpb	$48, (%r12)
    jne	LBB9_21
LBB9_14:                                ## %bb.nop_result
    movb	$0, (%rdi)
    movl	$1, %r14d
    jmp	LBB9_16
LBB9_17:                                ## %next.650
    leaq	_rv_fp_from_d(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%r13b
    jne	LBB9_19
## %bb.18:                              ## %next.658
    leaq	_rv_fp_from_s(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_25
LBB9_19:                                ## %bb.bits_to_integer
    cmpq	$4, %r15
    jne	LBB9_15
## %bb.20:                              ## %next.1082
    movq	%r12, %rdi
    callq	_asmx_rv_register
    movq	%rax, %r12
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    xorl	%ebx, %ebx
    jmp	LBB9_11
LBB9_21:                                ## %next.1100
    leaq	_rv_fp_mov(%rip), %rcx
    leaq	_rv_fp_mov32(%rip), %rsi
    testb	%r13b, %r13b
    cmovneq	%rcx, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r12, 8(%rdx)
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rbx, %r13
LBB9_22:                                ## %bb.box
    movl	$1, %r14d
    testq	%r13, %r13
    je	LBB9_16
## %bb.23:                              ## %next.993
    leaq	_rv_fp_box(%rip), %rsi
    movq	%rax, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r12, %rcx
    callq	_asmx_render
    jmp	LBB9_16
LBB9_25:                                ## %next.666
    leaq	_rv_fp_ext(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %r14
    testq	%rax, %rax
    je	LBB9_27
## %bb.26:
    xorl	%r13d, %r13d
    jmp	LBB9_28
LBB9_27:                                ## %next.674
    leaq	_rv_fp_trunc(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$1, %r13d
    testq	%rax, %rax
    je	LBB9_39
LBB9_28:                                ## %bb.extend
    cmpq	$4, %r15
    je	LBB9_32
## %bb.29:                              ## %bb.extend
    cmpq	$6, %r15
    jne	LBB9_15
## %bb.30:                              ## %next.1126
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	LBB9_15
## %bb.31:                              ## %next.1134
    movq	40(%rax), %rdi
    callq	_rv_fp_rounding
    testq	%rax, %rax
    je	LBB9_15
LBB9_32:                                ## %bb.cast
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB9_15
## %bb.33:                              ## %next.1148
    movq	%rax, %r12
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB9_15
## %bb.34:                              ## %next.1155
    movq	%rax, %rcx
    testq	%r14, %r14
    je	LBB9_43
## %bb.35:                              ## %next.1157
    leaq	_rv_fp_unbox0(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_rv_fp_value0(%rip), %rcx
    leaq	_rv_fp_extend(%rip), %rsi
    jmp	LBB9_44
LBB9_39:                                ## %next.682
    leaq	_rv_fp_convert(%rip), %rsi
    movl	$5, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB9_47
## %bb.40:                              ## %next.691
    leaq	_rv_fp_flw(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_48
## %bb.41:                              ## %bb.load_single
    movl	$1, %r8d
    movl	$1, %r9d
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    jmp	LBB9_55
LBB9_43:
    leaq	_rv_fp_narrow(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
LBB9_44:                                ## %bb.cast_conversion
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    movq	%r12, 8(%rbx)
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
LBB9_45:                                ## %bb.box
    movq	%r13, %rcx
    callq	_rv_fp_canonicalize
    jmp	LBB9_22
LBB9_47:                                ## %bb.conversion
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    movq	%rbx, %r8
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_rv_fp_integer_convert          ## TAILCALL
LBB9_48:                                ## %next.699
    leaq	_rv_fp_fld(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_50
## %bb.49:                              ## %bb.load_double
    movl	$1, %r9d
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    jmp	LBB9_55
LBB9_50:                                ## %next.707
    leaq	_rv_fp_fsw(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_52
## %bb.51:                              ## %bb.store_single
    movl	$1, %r8d
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    jmp	LBB9_54
LBB9_52:                                ## %next.715
    leaq	_rv_fp_fsd(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_56
## %bb.53:                              ## %bb.store_double
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    xorl	%r8d, %r8d
LBB9_54:                                ## %bb.store_single
    xorl	%r9d, %r9d
LBB9_55:                                ## %bb.store_single
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_rv_fp_memory                   ## TAILCALL
LBB9_56:                                ## %next.728.preheader
    leaq	_rv_fp_operations(%rip), %rcx
    leaq	_rv_fp_operations+18(%rip), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    xorl	%r14d, %r14d
    jmp	LBB9_58
LBB9_57:                                ## %bb.advance
                                        ##   in Loop: Header=BB9_58 Depth=1
    movq	48(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rcx
    cmpb	$0, (%r13)
    leaq	18(%r13), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    je	LBB9_16
LBB9_58:                                ## %next.728
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rcx, %r13
    movq	%rcx, %rdi
    callq	_strlen
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	%rax, %r13
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB9_57
## %bb.59:                              ## %next.740
                                        ##   in Loop: Header=BB9_58 Depth=1
    addq	%rbx, %r13
    movq	%r13, %rdi
    leaq	_rv_fp_s(%rip), %rsi
    callq	_asmx_streq
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    testq	%rax, %rax
    jne	LBB9_61
## %bb.60:                              ## %next.751
                                        ##   in Loop: Header=BB9_58 Depth=1
    movq	%r13, %rdi
    leaq	_rv_fp_d(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_57
LBB9_61:                                ## %bb.prepare
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movzbl	-2(%rax), %ebx
    movzbl	-1(%rax), %eax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    leal	(%rbx,%rbx), %eax
    leaq	2(%rax), %rcx
    cmpq	%rcx, %r15
    jne	LBB9_64
LBB9_62:                                ## %bb.destination
    testb	$8, 32(%rsp)                    ## 1-byte Folded Reload
    jne	LBB9_69
## %bb.63:                              ## %next.812
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    jmp	LBB9_70
LBB9_64:                                ## %next.776
    leaq	4(%rax), %rcx
    xorl	%r14d, %r14d
    cmpq	%rcx, %r15
    jne	LBB9_16
## %bb.65:                              ## %next.776
    movq	32(%rsp), %rcx                  ## 8-byte Reload
                                        ## kill: def $ecx killed $ecx killed $rcx
    andl	$2, %ecx
    je	LBB9_16
## %bb.66:                              ## %next.787
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	16(%rcx,%rax,8), %rcx
    cmpb	$44, (%rcx)
    jne	LBB9_15
## %bb.67:                              ## %next.798
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rcx,%rax,8), %rdi
    callq	_rv_fp_rounding
    testq	%rax, %rax
    jne	LBB9_62
    jmp	LBB9_15
LBB9_69:                                ## %bb.integer_result
    movq	%r12, %rdi
    callq	_asmx_rv_register
LBB9_70:                                ## %bb.first_operand
    movq	%rax, %r12
    testq	%rax, %rax
    je	LBB9_15
## %bb.71:                              ## %next.822
    cmpb	$48, (%r12)
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    je	LBB9_14
## %bb.72:                              ## %next.828
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB9_15
## %bb.73:                              ## %next.835
    movq	%rax, %rbp
    cmpb	$1, %bl
    jne	LBB9_83
## %bb.74:                              ## %bb.normalize.thread
    cmpq	$0, 40(%rsp)                    ## 8-byte Folded Reload
    je	LBB9_76
## %bb.75:                              ## %next.879.thread
    leaq	_rv_fp_unbox0(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbp, %rcx
    callq	_asmx_render
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    leaq	_rv_fp_value0(%rip), %rbp
LBB9_76:
    xorl	%r14d, %r14d
    xorl	%r15d, %r15d
LBB9_77:                                ## %bb.arithmetic
    movq	48(%rsp), %r13                  ## 8-byte Reload
    leaq	-10(%r13), %rax
    addb	$-10, %r13b
    movl	%eax, %ecx
    shrl	$8, %ecx
    movl	%eax, %edx
    shrl	$16, %edx
    movl	%eax, %esi
    shrl	$24, %esi
    movq	%rax, %rdi
    shrq	$32, %rdi
    movq	%rax, %r8
    shrq	$40, %r8
    movq	%rax, %r9
    shrq	$48, %r9
    movzbl	%r13b, %r10d
    movd	%r10d, %xmm0
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %esi, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	%xmm0, (%rax)
    movq	%r12, 8(%rax)
    movq	%rbp, 16(%rax)
    movq	%r15, 24(%rax)
    testb	$4, 32(%rsp)                    ## 1-byte Folded Reload
    jne	LBB9_87
## %bb.78:                              ## %next.938
    cmpq	$0, 40(%rsp)                    ## 8-byte Folded Reload
    leaq	_rv_fp_f64(%rip), %rax
    leaq	_rv_fp_f32(%rip), %rcx
    cmoveq	%rax, %rcx
    testq	%r14, %r14
    leaq	_rv_fp_arithmetic1(%rip), %rax
    leaq	_rv_fp_arithmetic2(%rip), %rdx
    cmoveq	%rax, %rdx
    testq	%r15, %r15
    leaq	_rv_fp_arithmetic0(%rip), %rsi
    cmovneq	%rdx, %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_render
    testq	%r14, %r14
    je	LBB9_89
## %bb.79:                              ## %next.956
    leaq	_rv_fp_arithmetic3(%rip), %rsi
    movq	%rax, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r14, %rcx
    jmp	LBB9_88
LBB9_83:                                ## %next.839
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$44, (%rax)
    jne	LBB9_15
## %bb.84:                              ## %next.847
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	40(%rax), %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    testq	%rax, %rax
    je	LBB9_15
## %bb.85:                              ## %next.856
    movq	%rax, %r15
    cmpb	$2, %bl
    jne	LBB9_95
## %bb.86:
    xorl	%r14d, %r14d
    jmp	LBB9_97
LBB9_87:                                ## %bb.same_precision_move
    leaq	_rv_fp_mov(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbp, %rcx
LBB9_88:                                ## %bb.finalize
    callq	_asmx_render
LBB9_89:                                ## %bb.finalize
    movl	$1, %r14d
    testb	$8, 32(%rsp)                    ## 1-byte Folded Reload
    jne	LBB9_16
## %bb.90:                              ## %next.978
    testb	$1, 32(%rsp)                    ## 1-byte Folded Reload
    jne	LBB9_93
## %bb.91:
    movq	40(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB9_22
LBB9_93:                                ## %next.982
    movq	%rax, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%r12, %rdx
    movq	40(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB9_45
LBB9_95:                                ## %next.860
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	48(%rax), %rax
    cmpb	$44, (%rax)
    jne	LBB9_15
## %bb.96:                              ## %next.868
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	56(%rax), %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_asmx_rv_fp_register
    movq	%rax, %r14
    testq	%rax, %rax
    je	LBB9_15
LBB9_97:                                ## %bb.normalize
    cmpq	$0, 40(%rsp)                    ## 8-byte Folded Reload
    je	LBB9_77
## %bb.98:                              ## %next.879
    leaq	_rv_fp_unbox0(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
    leaq	_rv_fp_unbox1(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    leaq	_rv_fp_value0(%rip), %rbp
    leaq	_rv_fp_value1(%rip), %r15
    testq	%r14, %r14
    je	LBB9_101
## %bb.99:                              ## %next.905
    leaq	_rv_fp_unbox2(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    leaq	_rv_fp_value2(%rip), %r14
    jmp	LBB9_77
LBB9_15:
    xorl	%r14d, %r14d
LBB9_16:                                ## %common.ret
    movq	%r14, %rax
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB9_101:
    xorl	%r14d, %r14d
    jmp	LBB9_77
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_rv_fp_operations               ## @rv_fp_operations
_rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"

    .globl	_rv_fp_names                    ## @rv_fp_names
_rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"

    .globl	_rv_fp_rne                      ## @rv_fp_rne
_rv_fp_rne:
    .asciz	"rne"

    .globl	_rv_fp_dyn                      ## @rv_fp_dyn
_rv_fp_dyn:
    .asciz	"dyn"

    .globl	_rv_fp_f32                      ## @rv_fp_f32
_rv_fp_f32:
    .asciz	".f32"

    .globl	_rv_fp_f64                      ## @rv_fp_f64
_rv_fp_f64:
    .asciz	".f64"

    .globl	_rv_fp_s                        ## @rv_fp_s
_rv_fp_s:
    .asciz	".s"

    .globl	_rv_fp_d                        ## @rv_fp_d
_rv_fp_d:
    .asciz	".d"

    .globl	_rv_fp_box                      ## @rv_fp_box
_rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"

    .globl	_rv_fp_unbox0                   ## @rv_fp_unbox0
_rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_unbox1                   ## @rv_fp_unbox1
_rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_unbox2                   ## @rv_fp_unbox2
_rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"

    .globl	_rv_fp_value0                   ## @rv_fp_value0
_rv_fp_value0:
    .asciz	"__asmx_rv_fp0"

    .globl	_rv_fp_value1                   ## @rv_fp_value1
_rv_fp_value1:
    .asciz	"__asmx_rv_fp1"

    .globl	_rv_fp_value2                   ## @rv_fp_value2
_rv_fp_value2:
    .asciz	"__asmx_rv_fp2"

    .globl	_rv_fp_arithmetic0              ## @rv_fp_arithmetic0
_rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"

    .globl	_rv_fp_arithmetic1              ## @rv_fp_arithmetic1
_rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	_rv_fp_arithmetic2              ## @rv_fp_arithmetic2
_rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	_rv_fp_arithmetic3              ## @rv_fp_arithmetic3
_rv_fp_arithmetic3:
    .asciz	"#s\n"

    .globl	_rv_fp_canonical                ## @rv_fp_canonical
_rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"

    .globl	_rv_fp_nan32                    ## @rv_fp_nan32
_rv_fp_nan32:
    .asciz	"0x7fc00000"

    .globl	_rv_fp_nan64                    ## @rv_fp_nan64
_rv_fp_nan64:
    .asciz	"0x7ff8000000000000"

    .globl	_rv_fp_mov                      ## @rv_fp_mov
_rv_fp_mov:
    .asciz	"    mov #b, #s\n"

    .globl	_rv_fp_mov32                    ## @rv_fp_mov32
_rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"

    .globl	_rv_fp_to_d                     ## @rv_fp_to_d
_rv_fp_to_d:
    .asciz	"fmv.d.x"

    .globl	_rv_fp_to_s                     ## @rv_fp_to_s
_rv_fp_to_s:
    .asciz	"fmv.w.x"

    .globl	_rv_fp_from_d                   ## @rv_fp_from_d
_rv_fp_from_d:
    .asciz	"fmv.x.d"

    .globl	_rv_fp_from_s                   ## @rv_fp_from_s
_rv_fp_from_s:
    .asciz	"fmv.x.w"

    .globl	_rv_fp_ext                      ## @rv_fp_ext
_rv_fp_ext:
    .asciz	"fcvt.d.s"

    .globl	_rv_fp_trunc                    ## @rv_fp_trunc
_rv_fp_trunc:
    .asciz	"fcvt.s.d"

    .globl	_rv_fp_extend                   ## @rv_fp_extend
_rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"

    .globl	_rv_fp_narrow                   ## @rv_fp_narrow
_rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"

    .globl	_rv_fp_return                   ## @rv_fp_return
_rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"

    .globl	_rv_fp_flw                      ## @rv_fp_flw
_rv_fp_flw:
    .asciz	"flw"

    .globl	_rv_fp_fld                      ## @rv_fp_fld
_rv_fp_fld:
    .asciz	"fld"

    .globl	_rv_fp_fsw                      ## @rv_fp_fsw
_rv_fp_fsw:
    .asciz	"fsw"

    .globl	_rv_fp_fsd                      ## @rv_fp_fsd
_rv_fp_fsd:
    .asciz	"fsd"

    .globl	_rv_fp_load32                   ## @rv_fp_load32
_rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"

    .globl	_rv_fp_load64                   ## @rv_fp_load64
_rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"

    .globl	_rv_fp_store32                  ## @rv_fp_store32
_rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"

    .globl	_rv_fp_store64                  ## @rv_fp_store64
_rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"

    .globl	_rv_fp_convert                  ## @rv_fp_convert
_rv_fp_convert:
    .asciz	"fcvt."

    .globl	_rv_fp_rtz                      ## @rv_fp_rtz
_rv_fp_rtz:
    .asciz	"rtz"

    .globl	_rv_fp_signed                   ## @rv_fp_signed
_rv_fp_signed:
    .asciz	"sitofp"

    .globl	_rv_fp_unsigned                 ## @rv_fp_unsigned
_rv_fp_unsigned:
    .asciz	"uitofp"

    .globl	_rv_fp_sat_signed32             ## @rv_fp_sat_signed32
_rv_fp_sat_signed32:
    .asciz	"fptosi32"

    .globl	_rv_fp_sat_unsigned32           ## @rv_fp_sat_unsigned32
_rv_fp_sat_unsigned32:
    .asciz	"fptoui32"

    .globl	_rv_fp_sat_signed64             ## @rv_fp_sat_signed64
_rv_fp_sat_signed64:
    .asciz	"fptosi"

    .globl	_rv_fp_sat_unsigned64           ## @rv_fp_sat_unsigned64
_rv_fp_sat_unsigned64:
    .asciz	"fptoui"

    .globl	_rv_fp_signed_max32             ## @rv_fp_signed_max32
_rv_fp_signed_max32:
    .asciz	"0x7fffffff"

    .globl	_rv_fp_unsigned_max32           ## @rv_fp_unsigned_max32
_rv_fp_unsigned_max32:
    .asciz	"0xffffffff"

    .globl	_rv_fp_signed_max64             ## @rv_fp_signed_max64
_rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"

    .globl	_rv_fp_unsigned_max64           ## @rv_fp_unsigned_max64
_rv_fp_unsigned_max64:
    .asciz	"-1"

    .globl	_rv_fp_zero_integer             ## @rv_fp_zero_integer
_rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"

    .globl	_rv_fp_sign_integer             ## @rv_fp_sign_integer
_rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"

    .globl	_rv_fp_integer                  ## @rv_fp_integer
_rv_fp_integer:
    .asciz	"__asmx_rv_int"

    .globl	_rv_fp_check_nan                ## @rv_fp_check_nan
_rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"

    .globl	_rv_fp_saturate_nan             ## @rv_fp_saturate_nan
_rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"

    .globl	_rv_fp_sign_result              ## @rv_fp_sign_result
_rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"

.subsections_via_symbols
