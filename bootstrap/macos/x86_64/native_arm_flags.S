    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_flag_operand_width             ## -- Begin function flag_operand_width
    .p2align	4
_flag_operand_width:                    ## @flag_operand_width
## %bb.0:                               ## %entry
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    xorl	%edx, %edx
    cmpb	$2, %cl
    cmovbl	%eax, %edx
    movzbl	%dl, %eax
    retq
                                        ## -- End function
    .globl	_flag_arithmetic_ir             ## -- Begin function flag_arithmetic_ir
    .p2align	4
_flag_arithmetic_ir:                    ## @flag_arithmetic_ir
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
    leaq	4(%r9,%r9), %r10
    xorl	%eax, %eax
    cmpq	%r10, %rcx
    jne	LBB1_20
## %bb.1:                               ## %next.29
    movq	8(%rdx), %r14
    movzbl	(%r14), %ecx
    leal	-119(%rcx), %r10d
    cmpb	$2, %r10b
    cmovael	%eax, %ecx
    testb	%cl, %cl
    je	LBB1_20
## %bb.2:                               ## %next.40
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB1_9
## %bb.3:                               ## %next.48
    movq	%r9, %r15
    shlq	$4, %r15
    movq	16(%rdx,%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB1_9
## %bb.4:                               ## %next.59
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%r9, (%rsp)                     ## 8-byte Spill
    movzbl	%cl, %r12d
    movq	%rdx, %r13
    movq	8(%rdx,%r15), %rdi
    movl	$2, %ecx
    movq	%rsi, %rdx
    movq	%r12, %rsi
    movq	%rdx, %rbx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB1_9
## %bb.5:                               ## %next.72
    movq	%rax, %rbp
    movq	24(%r13,%r15), %rdi
    movl	$2, %ecx
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB1_9
## %bb.6:                               ## %next.87
    movq	%rax, %r15
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    je	LBB1_13
## %bb.7:                               ## %next.89
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    movq	%rax, %r14
    testq	%rax, %rax
    jne	LBB1_14
LBB1_9:
    xorl	%eax, %eax
LBB1_20:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_13:
    xorl	%r14d, %r14d
LBB1_14:                                ## %bb.inputs
    movq	%rbp, 8(%rbx)
    movq	%r15, 16(%rbx)
    cmpq	$119, %r12
    setne	%bpl
    leaq	_flag_inputs32(%rip), %rax
    leaq	_flag_inputs64(%rip), %rsi
    cmoveq	%rax, %rsi
    leaq	_flag_width32(%rip), %rax
    leaq	_flag_width64(%rip), %r12
    cmoveq	%rax, %r12
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	8(%rsp), %r15                   ## 8-byte Reload
    cmpq	$1, %r15
    leaq	_flag_add(%rip), %rcx
    leaq	_flag_sub(%rip), %rdx
    cmoveq	%rcx, %rdx
    cmpq	$2, %r15
    leaq	_flag_and(%rip), %rcx
    cmovneq	%rdx, %rcx
    movq	%rcx, (%rbx)
    shlb	$5, %bpl
    orb	$31, %bpl
    movzbl	%bpl, %ecx
    movq	%rcx, 24(%rbx)
    leaq	_flag_calculate(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    cmpq	$2, %r15
    jne	LBB1_16
## %bb.15:                              ## %bb.logical_flags
    leaq	_flag_no_overflow(%rip), %rsi
    jmp	LBB1_17
LBB1_16:                                ## %next.161
    leaq	_flag_arithmetic(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$1, %r15
    leaq	_flag_addition(%rip), %rcx
    leaq	_flag_subtraction(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_flag_overflow(%rip), %rsi
LBB1_17:                                ## %bb.write_register
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    je	LBB1_20
## %bb.18:                              ## %next.204
    cmpb	$48, (%r14)
    je	LBB1_20
## %bb.19:                              ## %next.210
    leaq	_flag_assign(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB1_20
    .cfi_endproc
                                        ## -- End function
    .globl	_flag_fp_ir                     ## -- Begin function flag_fp_ir
    .p2align	4
_flag_fp_ir:                            ## @flag_fp_ir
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
    cmpq	$4, %rcx
    jne	LBB2_7
## %bb.1:                               ## %next.230
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	8(%rdx), %rdi
    movzbl	(%rdi), %ebp
    xorl	%r15d, %r15d
    cmpb	$115, %bpl
    sete	%r15b
    xorq	$5, %r15
    movq	%r15, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_float_register
    testq	%rax, %rax
    je	LBB2_7
## %bb.2:                               ## %next.247
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB2_7
## %bb.3:                               ## %next.255
    movq	%rax, %r13
    movq	24(%r12), %r12
    leaq	_flag_zero_float(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_6
## %bb.4:
    leaq	_flag_zero_bits(%rip), %rax
    jmp	LBB2_5
LBB2_6:                                 ## %next.265
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_float_register
    testq	%rax, %rax
    je	LBB2_7
LBB2_5:                                 ## %bb.emit
    cmpb	$115, %bpl
    movq	%r13, 8(%rbx)
    movq	%rax, 16(%rbx)
    leaq	_flag_float32(%rip), %rax
    leaq	_flag_float64(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_flag_fp_compare(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB2_8
LBB2_7:
    xorl	%eax, %eax
LBB2_8:                                 ## %common.ret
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
    .globl	_flag_condition                 ## -- Begin function flag_condition
    .p2align	4
_flag_condition:                        ## @flag_condition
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
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	_arm_conditions(%rip), %r13
    xorl	%r15d, %r15d
    .p2align	4
LBB3_1:                                 ## %next.307
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_3
## %bb.2:                               ## %next.314
                                        ##   in Loop: Header=BB3_1 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	LBB3_1
    jmp	LBB3_14
LBB3_3:                                 ## %bb.found
    movzbl	3(%r13), %r12d
    decq	%r12
    movq	%r12, %rax
    shrq	%rax
    cmpq	$6, %rax
    ja	LBB3_4
## %bb.5:                               ## %bb.found
    leaq	LJTI3_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
LBB3_6:
    leaq	_flag_condition_z(%rip), %rsi
    jmp	LBB3_13
LBB3_10:                                ## %bb.hi
    leaq	_flag_condition_hi(%rip), %rsi
    jmp	LBB3_13
LBB3_8:                                 ## %bb.n
    leaq	_flag_condition_n(%rip), %rsi
    jmp	LBB3_13
LBB3_9:                                 ## %bb.v
    leaq	_flag_condition_v(%rip), %rsi
    jmp	LBB3_13
LBB3_4:
    xorl	%r15d, %r15d
    jmp	LBB3_14
LBB3_7:                                 ## %bb.c
    leaq	_flag_condition_c(%rip), %rsi
    jmp	LBB3_13
LBB3_11:                                ## %bb.ge
    leaq	_flag_condition_ge(%rip), %rsi
    jmp	LBB3_13
LBB3_12:                                ## %bb.gt
    leaq	_flag_condition_gt(%rip), %rsi
LBB3_13:                                ## %bb.emit
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    testb	$1, %r12b
    jne	LBB3_15
LBB3_14:                                ## %common.ret
    movq	%r15, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB3_15:                                ## %next.342
    leaq	_flag_condition_invert(%rip), %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
    .p2align	2
    .data_region jt32
L3_0_set_6 = LBB3_6-LJTI3_0
L3_0_set_7 = LBB3_7-LJTI3_0
L3_0_set_8 = LBB3_8-LJTI3_0
L3_0_set_9 = LBB3_9-LJTI3_0
L3_0_set_10 = LBB3_10-LJTI3_0
L3_0_set_11 = LBB3_11-LJTI3_0
L3_0_set_12 = LBB3_12-LJTI3_0
LJTI3_0:
    .long	L3_0_set_6
    .long	L3_0_set_7
    .long	L3_0_set_8
    .long	L3_0_set_9
    .long	L3_0_set_10
    .long	L3_0_set_11
    .long	L3_0_set_12
    .end_data_region
                                        ## -- End function
    .globl	_asmx_lower_arm_flags           ## -- Begin function asmx_lower_arm_flags
    .p2align	4
_asmx_lower_arm_flags:                  ## @asmx_lower_arm_flags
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
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    leaq	_flag_cmp(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_4
## %bb.1:
    xorl	%r9d, %r9d
    jmp	LBB4_2
LBB4_4:                                 ## %next.368
    leaq	_flag_subs(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_6
## %bb.5:
    movl	$1, %r9d
LBB4_2:                                 ## %bb.arithmetic
    xorl	%r8d, %r8d
LBB4_3:                                 ## %bb.arithmetic
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_flag_arithmetic_ir             ## TAILCALL
LBB4_6:                                 ## %next.376
    leaq	_flag_cmn(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_8
## %bb.7:
    movl	$1, %r8d
    xorl	%r9d, %r9d
    jmp	LBB4_3
LBB4_8:                                 ## %next.384
    leaq	_flag_adds(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$1, %r9d
    testq	%rax, %rax
    je	LBB4_10
## %bb.9:
    movl	$1, %r8d
    jmp	LBB4_3
LBB4_10:                                ## %next.392
    leaq	_flag_tst(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$2, %r8d
    testq	%rax, %rax
    je	LBB4_12
## %bb.11:
    xorl	%r9d, %r9d
    jmp	LBB4_3
LBB4_12:                                ## %next.400
    leaq	_flag_ands(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$2, %r8d
    testq	%rax, %rax
    movl	$1, %r9d
    jne	LBB4_3
## %bb.13:                              ## %next.408
    leaq	_flag_fcmp(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_21
## %bb.14:                              ## %next.416
    leaq	_flag_fcmpe(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_15
LBB4_21:                                ## %bb.fp_compare
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_flag_fp_ir                     ## TAILCALL
LBB4_15:                                ## %next.424
    movzwl	(%r13), %eax
    cmpl	$11874, %eax                    ## imm = 0x2E62
    jne	LBB4_16
## %bb.22:                              ## %bb.branch_on_condition
    cmpq	$2, %r12
    jne	LBB4_19
## %bb.23:                              ## %next.484
    movq	8(%r15), %rdi
    callq	_asmx_native_label
    testq	%rax, %rax
    je	LBB4_19
## %bb.24:                              ## %next.491
    movq	%rax, %r15
    addq	$2, %r13
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    callq	_flag_condition
    testq	%rax, %rax
    je	LBB4_19
## %bb.25:                              ## %next.502
    leaq	_flag_ir_jump(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
LBB4_35:                                ## %common.ret
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB4_20
LBB4_16:                                ## %next.430
    leaq	_flag_cset(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%rax, %rbp
    testq	%rax, %rax
    jne	LBB4_26
## %bb.17:                              ## %next.438
    leaq	_flag_csetm(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_18
LBB4_26:                                ## %bb.set
    cmpq	$4, %r12
    jne	LBB4_19
## %bb.27:                              ## %next.517
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB4_19
## %bb.28:                              ## %next.525
    movq	8(%r15), %rdi
    movzbl	(%rdi), %r13d
    leal	-121(%r13), %eax
    cmpb	$-2, %al
    jb	LBB4_19
## %bb.29:                              ## %next.532
    movzbl	%r13b, %esi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB4_19
## %bb.30:                              ## %next.541
    movq	%rax, %r12
    movq	24(%r15), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_flag_condition
    testq	%rax, %rax
    je	LBB4_19
## %bb.31:                              ## %next.552
    testq	%rbp, %rbp
    je	LBB4_32
## %bb.33:                              ## %bb.set_bit
    leaq	_flag_ir_set(%rip), %rsi
LBB4_34:                                ## %common.ret
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    jmp	LBB4_35
LBB4_18:                                ## %next.446
    leaq	_flag_csel(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$8, %r12
    sete	%cl
    testb	%cl, %al
    je	LBB4_19
## %bb.36:                              ## %next.591
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB4_19
## %bb.37:                              ## %next.607
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB4_19
## %bb.38:                              ## %next.607
    movq	48(%r15), %rax
    cmpb	$44, (%rax)
    movl	$0, %eax
    jne	LBB4_20
## %bb.39:                              ## %next.615
    movq	8(%r15), %rdi
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    xorl	%edx, %edx
    cmpb	$2, %cl
    cmovael	%edx, %eax
    testb	%al, %al
    je	LBB4_19
## %bb.40:                              ## %next.622
    movzbl	%al, %r13d
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB4_19
## %bb.41:                              ## %next.631
    movq	%rax, %r12
    movq	24(%r15), %rdi
    movl	$2, %ecx
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	_asmx_risc_operand
    testq	%rax, %rax
    je	LBB4_19
## %bb.42:                              ## %next.643
    movq	%rax, %rbp
    movq	40(%r15), %rdi
    movl	$2, %ecx
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	_asmx_risc_operand
    movq	%rax, (%rsp)                    ## 8-byte Spill
    testq	%rax, %rax
    je	LBB4_19
## %bb.43:                              ## %next.655
    movq	56(%r15), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	_flag_condition
    testq	%rax, %rax
    je	LBB4_19
## %bb.44:                              ## %next.666
    movq	%r12, 8(%rbx)
    movq	%rbp, 16(%rbx)
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rcx, 24(%rbx)
    leaq	_flag_ir_select(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpl	$119, %r13d
    jne	LBB4_45
## %bb.46:                              ## %next.688
    leaq	_flag_ir_narrow(%rip), %rsi
    jmp	LBB4_34
LBB4_19:
    xorl	%eax, %eax
LBB4_20:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_32:                                ## %next.554
    cmpb	$119, %r13b
    leaq	_flag_width32(%rip), %rdx
    leaq	_flag_width64(%rip), %rcx
    cmoveq	%rdx, %rcx
    movq	%r12, 8(%rbx)
    leaq	_flag_ir_set_mask(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    jmp	LBB4_35
LBB4_45:
    movl	$1, %eax
    jmp	LBB4_20
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_arm_conditions                 ## @arm_conditions
_arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"

    .globl	_flag_cmp                       ## @flag_cmp
_flag_cmp:
    .asciz	"cmp"

    .globl	_flag_cmn                       ## @flag_cmn
_flag_cmn:
    .asciz	"cmn"

    .globl	_flag_tst                       ## @flag_tst
_flag_tst:
    .asciz	"tst"

    .globl	_flag_subs                      ## @flag_subs
_flag_subs:
    .asciz	"subs"

    .globl	_flag_adds                      ## @flag_adds
_flag_adds:
    .asciz	"adds"

    .globl	_flag_ands                      ## @flag_ands
_flag_ands:
    .asciz	"ands"

    .globl	_flag_cset                      ## @flag_cset
_flag_cset:
    .asciz	"cset"

    .globl	_flag_csetm                     ## @flag_csetm
_flag_csetm:
    .asciz	"csetm"

    .globl	_flag_csel                      ## @flag_csel
_flag_csel:
    .asciz	"csel"

    .globl	_flag_fcmp                      ## @flag_fcmp
_flag_fcmp:
    .asciz	"fcmp"

    .globl	_flag_fcmpe                     ## @flag_fcmpe
_flag_fcmpe:
    .asciz	"fcmpe"

    .globl	_flag_zero_float                ## @flag_zero_float
_flag_zero_float:
    .asciz	"#0.0"

    .globl	_flag_zero_bits                 ## @flag_zero_bits
_flag_zero_bits:
    .asciz	"0"

    .globl	_flag_float32                   ## @flag_float32
_flag_float32:
    .asciz	".f32"

    .globl	_flag_float64                   ## @flag_float64
_flag_float64:
    .asciz	".f64"

    .globl	_flag_inputs64                  ## @flag_inputs64
_flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"

    .globl	_flag_inputs32                  ## @flag_inputs32
_flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"

    .globl	_flag_sub                       ## @flag_sub
_flag_sub:
    .asciz	"sub"

    .globl	_flag_add                       ## @flag_add
_flag_add:
    .asciz	"add"

    .globl	_flag_and                       ## @flag_and
_flag_and:
    .asciz	"and"

    .globl	_flag_width32                   ## @flag_width32
_flag_width32:
    .asciz	"32"

    .globl	_flag_width64                   ## @flag_width64
_flag_width64:
    .space	1

    .globl	_flag_calculate                 ## @flag_calculate
_flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"

    .globl	_flag_arithmetic                ## @flag_arithmetic
_flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"

    .globl	_flag_addition                  ## @flag_addition
_flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"

    .globl	_flag_subtraction               ## @flag_subtraction
_flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"

    .globl	_flag_overflow                  ## @flag_overflow
_flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"

    .globl	_flag_no_overflow               ## @flag_no_overflow
_flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"

    .globl	_flag_assign                    ## @flag_assign
_flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"

    .globl	_flag_fp_compare                ## @flag_fp_compare
_flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"

    .globl	_flag_condition_z               ## @flag_condition_z
_flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"

    .globl	_flag_condition_c               ## @flag_condition_c
_flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"

    .globl	_flag_condition_n               ## @flag_condition_n
_flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"

    .globl	_flag_condition_v               ## @flag_condition_v
_flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"

    .globl	_flag_condition_hi              ## @flag_condition_hi
_flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"

    .globl	_flag_condition_ge              ## @flag_condition_ge
_flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"

    .globl	_flag_condition_gt              ## @flag_condition_gt
_flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"

    .globl	_flag_condition_invert          ## @flag_condition_invert
_flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"

    .globl	_flag_ir_jump                   ## @flag_ir_jump
_flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"

    .globl	_flag_ir_set                    ## @flag_ir_set
_flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"

    .globl	_flag_ir_set_mask               ## @flag_ir_set_mask
_flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"

    .globl	_flag_ir_select                 ## @flag_ir_select
_flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"

    .globl	_flag_ir_narrow                 ## @flag_ir_narrow
_flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"

.subsections_via_symbols
