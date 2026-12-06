    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_arm_vector_low            ## -- Begin function asmx_arm_vector_low
    .p2align	4
_asmx_arm_vector_low:                   ## @asmx_arm_vector_low
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    cmpq	$1, %rcx
    leaq	_arm_float_unpack_low(%rip), %rsi
    leaq	_arm_float_clear_upper(%rip), %r8
    cmoveq	%rsi, %r8
    testq	%rcx, %rcx
    leaq	_arm_float_pack_low(%rip), %rsi
    cmovneq	%r8, %rsi
    movq	%rax, %rcx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_arm_fp_name               ## -- Begin function asmx_arm_fp_name
    .p2align	4
_asmx_arm_fp_name:                      ## @asmx_arm_fp_name
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpq	$32, %rdi
    leaq	_arm_float_registers(%rip), %rcx
    leaq	(%rcx,%rdi,4), %rcx
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_arm_float_precision            ## -- Begin function arm_float_precision
    .p2align	4
_arm_float_precision:                   ## @arm_float_precision
## %bb.0:                               ## %entry
    movzbl	(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,4), %rcx
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_arm_float_register        ## -- Begin function asmx_arm_float_register
    .p2align	4
_asmx_arm_float_register:               ## @asmx_arm_float_register
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movzbl	(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,4), %rcx
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%rcx, %rax
    cmpq	%rsi, %rax
    setne	%cl
    testq	%rax, %rax
    sete	%al
    orb	%cl, %al
    jne	LBB3_2
## %bb.1:                               ## %next.70
    movq	%rdx, %rbx
    incq	%rdi
    movq	%rdx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_2
## %bb.4:                               ## %next.79
    movq	(%rbx), %rcx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    leaq	_arm_float_registers(%rip), %rdx
    leaq	(%rdx,%rcx,4), %rcx
    cmovbq	%rcx, %rax
    popq	%rbx
    retq
LBB3_2:
    xorl	%eax, %eax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_arm_float_gp                   ## -- Begin function arm_float_gp
    .p2align	4
_arm_float_gp:                          ## @arm_float_gp
    .cfi_startproc
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpq	$4, %rsi
    setne	%al
    addq	$119, %rax
    movq	%rax, %rsi
    jmp	_asmx_arm_register              ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_arm_float           ## -- Begin function asmx_lower_arm_float
    .p2align	4
_asmx_lower_arm_float:                  ## @asmx_lower_arm_float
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
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r13
    leaq	-4(%rcx), %rax
    cmpq	$5, %rax
    setae	%al
    orb	%al, %cl
    testb	$1, %cl
    jne	LBB5_8
## %bb.1:                               ## %next.117
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	LBB5_8
## %bb.2:                               ## %next.129
    movq	(%rdx), %rax
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    movq	8(%rdx), %r8
    movq	24(%rdx), %r10
    movzbl	(%r8), %r14d
    xorl	%eax, %eax
    cmpl	$100, %r14d
    sete	%al
    movzbl	(%r10), %r9d
    xorl	%ecx, %ecx
    cmpb	$100, %r9b
    sete	%cl
    leaq	(%rcx,%rcx,4), %rbp
    movb	%r9b, 15(%rsp)                  ## 1-byte Spill
    cmpb	$115, %r9b
    sete	31(%rsp)                        ## 1-byte Folded Spill
    movl	$4, %ecx
    cmoveq	%rcx, %rbp
    cmpl	$115, %r14d
    sete	48(%rsp)                        ## 1-byte Folded Spill
    leaq	(%rax,%rax,4), %rax
    cmoveq	%rcx, %rax
    movq	%rax, 72(%rsp)                  ## 8-byte Spill
    movq	%rdx, 88(%rsp)                  ## 8-byte Spill
    movq	%r8, 96(%rsp)                   ## 8-byte Spill
    je	LBB5_4
## %bb.3:                               ## %next.129
    cmpl	$100, %r14d
    jne	LBB5_10
LBB5_4:                                 ## %next.70.i
    movq	%r10, %r15
    movq	%rdi, %rbx
    leaq	1(%r8), %rdi
    movq	%rsi, %r12
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_8
## %bb.5:                               ## %next.79.i
    movq	%r12, %rsi
    movq	(%r12), %rax
    cmpq	$32, %rax
    setae	%cl
    leaq	_arm_float_registers(%rip), %rdx
    leaq	(%rdx,%rax,4), %r9
    testq	%r9, %r9
    sete	%al
    orb	%cl, %al
    movq	%rbx, %rdi
    movq	%r15, %r10
    jne	LBB5_8
## %bb.11:                              ## %bb.describe_input
    testq	%rbp, %rbp
    je	LBB5_17
LBB5_12:                                ## %next.151
    xorl	%eax, %eax
    cmpb	$115, 15(%rsp)                  ## 1-byte Folded Reload
    sete	%al
    movzbl	(%r10), %ecx
    xorl	%edx, %edx
    cmpb	$100, %cl
    sete	%dl
    leaq	(%rdx,%rdx,4), %rdx
    xorl	%r8d, %r8d
    cmpl	%ebp, %edx
    sete	%r8b
    cmpb	$115, %cl
    cmovnel	%r8d, %eax
    cmpb	$1, %al
    jne	LBB5_8
## %bb.13:                              ## %next.70.i177
    movq	%r9, 64(%rsp)                   ## 8-byte Spill
    movq	%rdi, %rbx
    movq	%r10, %r15
    leaq	1(%r10), %rdi
    movq	%rsi, %r12
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_8
## %bb.14:                              ## %next.79.i181
    movq	%r12, %rsi
    movq	(%r12), %rax
    cmpq	$32, %rax
    setae	%cl
    leaq	_arm_float_registers(%rip), %rdx
    leaq	(%rdx,%rax,4), %rdx
    testq	%rdx, %rdx
    sete	%al
    orb	%cl, %al
    movq	%rbx, %rdi
    movq	%r15, %r10
    jne	LBB5_8
    jmp	LBB5_18
LBB5_10:
    xorl	%r9d, %r9d
    testq	%rbp, %rbp
    jne	LBB5_12
LBB5_17:
    movq	%r9, 64(%rsp)                   ## 8-byte Spill
    xorl	%edx, %edx
LBB5_18:                                ## %bb.classify
    cmpb	$115, %r14b
    leaq	_arm_float_f32(%rip), %rax
    leaq	_arm_float_f64(%rip), %r15
    movq	%r15, %rbx
    cmoveq	%rax, %rbx
    cmpq	$4, %r13
    jne	LBB5_58
## %bb.19:                              ## %next.172
    movq	%r10, 80(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    leaq	_arm_float_fmov(%rip), %rsi
    movq	56(%rsp), %r12                  ## 8-byte Reload
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_26
## %bb.20:                              ## %bb.move
    movq	64(%rsp), %r12                  ## 8-byte Reload
    testq	%r12, %r12
    je	LBB5_31
## %bb.21:                              ## %bb.move_into_float
    movq	32(%rsp), %rax                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB5_34
## %bb.22:                              ## %bb.move_same
    cmpl	72(%rsp), %ebp                  ## 4-byte Folded Reload
    movzbl	48(%rsp), %edx                  ## 1-byte Folded Reload
    jne	LBB5_8
    jmp	LBB5_36
LBB5_26:                                ## %next.180
    leaq	_arm_float_fcvt(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	%r12, %rax
    movq	64(%rsp), %r12                  ## 8-byte Reload
    je	LBB5_40
## %bb.27:                              ## %bb.convert
    movq	%rbx, %rcx
    xorl	%ebx, %ebx
    testq	%r12, %r12
    je	LBB5_9
## %bb.28:                              ## %bb.convert
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    je	LBB5_9
## %bb.29:                              ## %bb.convert
    cmpl	72(%rsp), %ebp                  ## 4-byte Folded Reload
    je	LBB5_9
## %bb.30:                              ## %next.400
    cmpb	$115, %r14b
    leaq	_arm_float_truncate(%rip), %rax
    leaq	_arm_float_extend(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	%rcx, %rbx
    jmp	LBB5_37
LBB5_31:                                ## %next.355
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    je	LBB5_8
## %bb.32:                              ## %next.357
    xorl	%esi, %esi
    cmpb	$115, 15(%rsp)                  ## 1-byte Folded Reload
    setne	%sil
    addq	$119, %rsi
    movq	96(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.33:
    movq	%rax, %r12
    movzbl	31(%rsp), %edx                  ## 1-byte Folded Reload
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB5_36
LBB5_34:                                ## %next.369
    xorl	%esi, %esi
    cmpb	$115, %r14b
    setne	%sil
    addq	$119, %rsi
    movq	80(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.35:
    movzbl	48(%rsp), %edx                  ## 1-byte Folded Reload
LBB5_36:                                ## %bb.move_bits
    leaq	_arm_float_move_word(%rip), %rcx
    leaq	_arm_float_move(%rip), %rsi
    testb	%dl, %dl
    cmovneq	%rcx, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rdi                  ## 8-byte Reload
LBB5_37:                                ## %bb.single_operation
    movq	%r12, 8(%rdx)
    movq	%rax, 16(%rdx)
    movq	%rbx, %rcx
    callq	_asmx_render
LBB5_38:                                ## %bb.success
    movl	$1, %ebx
    cmpb	$118, (%r12)
    jne	LBB5_9
## %bb.39:                              ## %next.344
    leaq	_arm_float_clear_upper(%rip), %rsi
    movq	%rax, %rdi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r12, %rcx
    callq	_asmx_render
    jmp	LBB5_9
LBB5_40:                                ## %next.188
    leaq	_arm_float_scvtf(%rip), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    testq	%rax, %rax
    jne	LBB5_42
## %bb.41:                              ## %next.196
    leaq	_arm_float_ucvtf(%rip), %rsi
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_51
LBB5_42:                                ## %bb.from_int
    movq	%rbx, %r14
    xorl	%ebx, %ebx
    testq	%rbp, %rbp
    jne	LBB5_9
## %bb.43:                              ## %bb.from_int
    testq	%r12, %r12
    je	LBB5_9
## %bb.44:                              ## %bb.gp_input
    movq	80(%rsp), %rdi                  ## 8-byte Reload
    movzbl	(%rdi), %ebx
    xorl	%esi, %esi
    cmpb	$119, %bl
    setne	%sil
    addq	$119, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.45:                              ## %next.425
    cmpb	$119, %bl
    jne	LBB5_79
## %bb.46:                              ## %next.427
    movq	48(%rsp), %r15                  ## 8-byte Reload
    testq	%r15, %r15
    movq	16(%rsp), %rbx                  ## 8-byte Reload
    movq	%rax, 16(%rbx)
    leaq	_arm_float_zero_word(%rip), %rax
    leaq	_arm_float_sign_word(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdx
    movq	%rax, %rdi
    leaq	_arm_float_integer(%rip), %rax
    movq	%r14, %rbx
    jmp	LBB5_80
LBB5_51:                                ## %next.204
    leaq	_arm_float_fcvtzs(%rip), %rsi
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    movq	%rax, %r12
    testq	%rax, %rax
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    jne	LBB5_53
## %bb.52:                              ## %next.212
    leaq	_arm_float_fcvtzu(%rip), %rsi
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB5_58
LBB5_53:                                ## %bb.to_int
    xorl	%ebx, %ebx
    testq	%rdx, %rdx
    je	LBB5_9
## %bb.54:                              ## %switch.early.test
    cmpb	$100, %r14b
    je	LBB5_9
## %bb.55:                              ## %switch.early.test
    movzbl	%r14b, %eax
    cmpl	$115, %eax
    je	LBB5_9
## %bb.56:                              ## %next.455
    movq	96(%rsp), %rdi                  ## 8-byte Reload
    movzbl	(%rdi), %ebx
    xorl	%esi, %esi
    cmpb	$119, %bl
    setne	%sil
    addq	$119, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.57:                              ## %next.470
    movq	%rax, %r8
    cmpb	$115, 15(%rsp)                  ## 1-byte Folded Reload
    leaq	_arm_float_f32(%rip), %rax
    cmoveq	%rax, %r15
    cmpb	$119, %bl
    leaq	_arm_float_to_signed32(%rip), %rax
    leaq	_arm_float_to_signed(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_arm_float_to_unsigned32(%rip), %rax
    leaq	_arm_float_to_unsigned(%rip), %rsi
    cmoveq	%rax, %rsi
    testq	%r12, %r12
    cmovneq	%rcx, %rsi
    movq	%r15, %rbx
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r8, %r12
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB5_37
LBB5_58:                                ## %bb.common
    movq	%rbx, %r14
    xorl	%ebx, %ebx
    movq	64(%rsp), %r12                  ## 8-byte Reload
    testq	%r12, %r12
    je	LBB5_9
## %bb.59:                              ## %bb.common
    testq	%rdx, %rdx
    je	LBB5_9
## %bb.60:                              ## %bb.common
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    movq	72(%rsp), %rax                  ## 8-byte Reload
    cmpl	%ebp, %eax
    jne	LBB5_9
## %bb.61:                              ## %next.234.preheader
    movq	%rax, %rbp
    leaq	_arm_float_operations+8(%rip), %r15
    xorl	%ebx, %ebx
    .p2align	4
LBB5_62:                                ## %next.234
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-8(%r15), %rsi
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_64
## %bb.63:                              ## %next.241
                                        ##   in Loop: Header=BB5_62 Depth=1
    cmpb	$0, 9(%r15)
    leaq	17(%r15), %r15
    jne	LBB5_62
    jmp	LBB5_9
LBB5_64:                                ## %bb.operands
    movzbl	8(%r15), %ebx
    leaq	2(%rbx,%rbx), %rax
    cmpq	%rax, %r13
    jne	LBB5_8
## %bb.65:                              ## %next.254
    cmpb	$1, %bl
    jne	LBB5_72
## %bb.66:
    movq	%r12, %rbp
    leaq	_arm_float_unary(%rip), %rsi
    xorl	%ebx, %ebx
    xorl	%eax, %eax
LBB5_67:                                ## %bb.render
    xorl	%r12d, %r12d
    movq	40(%rsp), %rdi                  ## 8-byte Reload
LBB5_68:                                ## %bb.render
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, (%rdx)
    movq	%rbp, 8(%rdx)
    movq	%rcx, 16(%rdx)
    movq	%rax, 24(%rdx)
    movq	%r14, %rcx
    callq	_asmx_render
    testb	%r12b, %r12b
    je	LBB5_70
## %bb.69:                              ## %next.328
    leaq	_arm_float_fused_tail(%rip), %rsi
    movq	%rax, %rdi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_render
LBB5_70:                                ## %bb.success
    movq	%rbp, %r12
    jmp	LBB5_38
LBB5_72:                                ## %next.260
    movq	88(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_8
## %bb.73:                              ## %next.268
    movq	40(%rax), %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_float_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.74:                              ## %next.279
    cmpb	$3, %bl
    jne	LBB5_82
## %bb.75:                              ## %bb.fused_operand
    movq	88(%rsp), %rcx                  ## 8-byte Reload
    movq	48(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	LBB5_8
## %bb.76:                              ## %next.292
    movq	%rbp, %rsi
    movq	%r12, %rbp
    movq	%rax, %r13
    movq	56(%rcx), %rdi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_float_register
    testq	%rax, %rax
    je	LBB5_8
## %bb.77:
    movq	%rax, %rbx
    leaq	_arm_float_fused_head(%rip), %rsi
    movb	$1, %r12b
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rax
    jmp	LBB5_68
LBB5_8:
    xorl	%ebx, %ebx
LBB5_9:                                 ## %common.ret
    movq	%rbx, %rax
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_79:
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %rbx
    movq	48(%rsp), %r15                  ## 8-byte Reload
LBB5_80:                                ## %bb.from_int_cast
    testq	%r15, %r15
    leaq	_arm_float_int_unsigned(%rip), %rcx
    leaq	_arm_float_int_signed(%rip), %rsi
    cmoveq	%rcx, %rsi
    jmp	LBB5_37
LBB5_82:
    movq	%r12, %rbp
    leaq	_arm_float_binary(%rip), %rsi
    xorl	%ebx, %ebx
    jmp	LBB5_67
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_arm_float_registers            ## @arm_float_registers
_arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"

    .globl	_arm_float_operations           ## @arm_float_operations
_arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"

    .globl	_arm_float_f32                  ## @arm_float_f32
_arm_float_f32:
    .asciz	".f32"

    .globl	_arm_float_f64                  ## @arm_float_f64
_arm_float_f64:
    .asciz	".f64"

    .globl	_arm_float_fmov                 ## @arm_float_fmov
_arm_float_fmov:
    .asciz	"fmov"

    .globl	_arm_float_fcvt                 ## @arm_float_fcvt
_arm_float_fcvt:
    .asciz	"fcvt"

    .globl	_arm_float_scvtf                ## @arm_float_scvtf
_arm_float_scvtf:
    .asciz	"scvtf"

    .globl	_arm_float_ucvtf                ## @arm_float_ucvtf
_arm_float_ucvtf:
    .asciz	"ucvtf"

    .globl	_arm_float_fcvtzs               ## @arm_float_fcvtzs
_arm_float_fcvtzs:
    .asciz	"fcvtzs"

    .globl	_arm_float_fcvtzu               ## @arm_float_fcvtzu
_arm_float_fcvtzu:
    .asciz	"fcvtzu"

    .globl	_arm_float_extend               ## @arm_float_extend
_arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"

    .globl	_arm_float_truncate             ## @arm_float_truncate
_arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"

    .globl	_arm_float_move                 ## @arm_float_move
_arm_float_move:
    .asciz	"    mov #b, #c\n"

    .globl	_arm_float_move_word            ## @arm_float_move_word
_arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	_arm_float_sign_word            ## @arm_float_sign_word
_arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"

    .globl	_arm_float_zero_word            ## @arm_float_zero_word
_arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"

    .globl	_arm_float_integer              ## @arm_float_integer
_arm_float_integer:
    .asciz	"__asmx_fp_integer"

    .globl	_arm_float_int_signed           ## @arm_float_int_signed
_arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	_arm_float_int_unsigned         ## @arm_float_int_unsigned
_arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"

    .globl	_arm_float_to_signed            ## @arm_float_to_signed
_arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"

    .globl	_arm_float_to_unsigned          ## @arm_float_to_unsigned
_arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"

    .globl	_arm_float_to_signed32          ## @arm_float_to_signed32
_arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"

    .globl	_arm_float_to_unsigned32        ## @arm_float_to_unsigned32
_arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"

    .globl	_arm_float_unary                ## @arm_float_unary
_arm_float_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	_arm_float_binary               ## @arm_float_binary
_arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	_arm_float_fused_head           ## @arm_float_fused_head
_arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	_arm_float_fused_tail           ## @arm_float_fused_tail
_arm_float_fused_tail:
    .asciz	"#s\n"

    .globl	_arm_float_pack_low             ## @arm_float_pack_low
_arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"

    .globl	_arm_float_unpack_low           ## @arm_float_unpack_low
_arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"

    .globl	_arm_float_clear_upper          ## @arm_float_clear_upper
_arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

.subsections_via_symbols
