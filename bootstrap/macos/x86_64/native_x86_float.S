    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_x86_sync_low              ## -- Begin function asmx_x86_sync_low
    .p2align	4
_asmx_x86_sync_low:                     ## @asmx_x86_sync_low
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    cmpq	$5, %rcx
    ja	LBB0_1
## %bb.2:                               ## %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    leaq	LJTI0_0(%rip), %rsi
    movslq	(%rsi,%rcx,4), %rcx
    addq	%rsi, %rcx
    jmpq	*%rcx
LBB0_8:
    leaq	_sse_join_low(%rip), %rsi
    jmp	LBB0_9
LBB0_6:                                 ## %bb.clear_high
    leaq	_sse_clear_high(%rip), %rsi
    jmp	LBB0_9
LBB0_4:                                 ## %bb.pack
    leaq	_sse_join_vector(%rip), %rsi
    jmp	LBB0_9
LBB0_5:                                 ## %bb.unpack
    leaq	_sse_split_vector(%rip), %rsi
    jmp	LBB0_9
LBB0_3:                                 ## %bb.split
    leaq	_sse_split_low(%rip), %rsi
    jmp	LBB0_9
LBB0_7:                                 ## %bb.clear_mid
    leaq	_sse_clear_mid(%rip), %rsi
LBB0_9:                                 ## %bb.emit
    movq	%rax, %rcx
    callq	_asmx_render
    popq	%rcx
    retq
LBB0_1:
    xorl	%eax, %eax
    popq	%rcx
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L0_0_set_8 = LBB0_8-LJTI0_0
L0_0_set_3 = LBB0_3-LJTI0_0
L0_0_set_4 = LBB0_4-LJTI0_0
L0_0_set_5 = LBB0_5-LJTI0_0
L0_0_set_6 = LBB0_6-LJTI0_0
L0_0_set_7 = LBB0_7-LJTI0_0
LJTI0_0:
    .long	L0_0_set_8
    .long	L0_0_set_3
    .long	L0_0_set_4
    .long	L0_0_set_5
    .long	L0_0_set_6
    .long	L0_0_set_7
    .end_data_region
                                        ## -- End function
    .globl	_asmx_x86_packed_name           ## -- Begin function asmx_x86_packed_name
    .p2align	4
_asmx_x86_packed_name:                  ## @asmx_x86_packed_name
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpq	$16, %rdi
    leaq	(%rdi,%rdi,2), %rcx
    leaq	_sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %rcx
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_x86_fp_name               ## -- Begin function asmx_x86_fp_name
    .p2align	4
_asmx_x86_fp_name:                      ## @asmx_x86_fp_name
## %bb.0:                               ## %entry
    cmpq	$16, %rdi
    jb	LBB2_3
## %bb.1:
    xorl	%eax, %eax
    retq
LBB2_3:                                 ## %next.42
    leaq	(%rsi,%rdi,2), %rax
    leaq	(%rax,%rax,2), %rax
    leaq	_sse_register_names(%rip), %rcx
    leaq	-48(%rcx,%rax,4), %rax
    retq
                                        ## -- End function
    .globl	_sse_register_number            ## -- Begin function sse_register_number
    .p2align	4
_sse_register_number:                   ## @sse_register_number
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               ## imm = 0x6D6D7825
    jne	LBB3_3
## %bb.1:                               ## %next.66
    movq	%rsi, %rbx
    addq	$4, %rdi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB3_3
## %bb.2:                               ## %next.75
    movq	(%rbx), %rax
    cmpq	$15, %rax
    jbe	LBB3_4
LBB3_3:                                 ## %bb.invalid
    movq	$-1, %rax
LBB3_4:                                 ## %common.ret
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_sse_lower_conversion           ## -- Begin function sse_lower_conversion
    .p2align	4
_sse_lower_conversion:                  ## @sse_lower_conversion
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
    movzbl	11(%r8), %r10d
    xorl	%ebx, %ebx
    cmpq	$4, %r10
    leaq	_sse_f32(%rip), %rax
    leaq	_sse_f64(%rip), %r14
    cmoveq	%rax, %r14
    sete	%al
    movq	-16(%rdx,%rcx,8), %r9
    cmpb	$44, (%r9)
    jne	LBB4_8
## %bb.1:                               ## %next.118
    movq	%r10, 24(%rsp)                  ## 8-byte Spill
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    movzbl	12(%r8), %r13d
    movzbl	13(%r8), %r8d
    movb	%al, %bl
    movq	-8(%rdx,%rcx,8), %rbp
    movq	8(%rdx), %r12
    cmpq	$4, %rcx
    setne	%al
    testq	%r8, %r8
    setne	%sil
    movq	%rbp, %r15
    cmovneq	%r12, %r15
    testb	%al, %sil
    je	LBB4_10
## %bb.2:                               ## %bb.integer_memory
    testq	%r13, %r13
    je	LBB4_8
## %bb.3:                               ## %bb.operands.thread
    xorl	%r15d, %r15d
    cmpl	$52, %r13d
    sete	%r15b
    leaq	_sse_temp(%rip), %rax
LBB4_4:                                 ## %bb.float_register
    testb	%r8b, %r8b
    cmovneq	%rbp, %r12
    movd	(%r12), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %esi
    cmpl	$1835890725, %esi               ## imm = 0x6D6D7825
    jne	LBB4_8
## %bb.5:                               ## %next.66.i
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rcx, %r13
    movq	%rdi, %rbp
    addq	$4, %r12
    movq	%r12, %rdi
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	%r12, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB4_8
## %bb.6:                               ## %next.75.i
    movq	(%r12), %rax
    cmpq	$15, %rax
    ja	LBB4_8
## %bb.29:                              ## %asmx_x86_fp_name.exit
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    leaq	(%rcx,%rax,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	_sse_register_names(%rip), %rdx
    leaq	-48(%rdx,%rcx,4), %r12
    leaq	(%rax,%rax,2), %rax
    leaq	_sse_register_roots(%rip), %rcx
    leaq	(%rcx,%rax,2), %rax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    cmpq	$4, %r13
    jne	LBB4_35
## %bb.30:                              ## %bb.gather
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	%rcx, %rax
    orq	%rbx, %rax
    movq	%rbp, %rdi
    je	LBB4_36
## %bb.31:
    movq	32(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB4_19
LBB4_10:                                ## %bb.integer_register
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rcx, 56(%rsp)                  ## 8-byte Spill
    movq	%rdi, 64(%rsp)                  ## 8-byte Spill
    testq	%r13, %r13
    jne	LBB4_12
## %bb.11:                              ## %next.137
    movl	$52, %esi
    movq	%r15, %rdi
    callq	_asmx_x86_register
    xorl	%ecx, %ecx
    testq	%rax, %rax
    sete	%cl
    leaq	52(,%rcx,4), %r13
LBB4_12:                                ## %bb.explicit
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB4_8
## %bb.13:                              ## %bb.operands
    xorl	%r15d, %r15d
    cmpl	$52, %r13d
    sete	%r15b
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    cmpq	$4, %rcx
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    je	LBB4_28
## %bb.14:                              ## %bb.operands
    movq	8(%rsp), %r8                    ## 8-byte Reload
    testb	%r8b, %r8b
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    jne	LBB4_4
## %bb.15:
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	$0, 40(%rsp)                    ## 8-byte Folded Spill
    leaq	_sse_temp(%rip), %r12
LBB4_16:                                ## %bb.memory
    addq	$-3, %rcx
    addq	$8, %rdx
    movq	%rdx, %rsi
    movq	%rcx, %rdx
    movq	32(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB4_8
## %bb.17:                              ## %next.207
    movq	8(%rsp), %rbp                   ## 8-byte Reload
    testb	%bpl, %bpl
    cmovneq	%r15, %rbx
    testq	%rbx, %rbx
    leaq	_sse_width64(%rip), %rdx
    leaq	_sse_width32(%rip), %rcx
    cmoveq	%rdx, %rcx
    leaq	_sse_load(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    callq	_asmx_render
    movq	%rbp, %rcx
LBB4_18:                                ## %bb.convert
    movq	%rax, %rdi
LBB4_19:                                ## %bb.convert
    testb	%cl, %cl
    movq	48(%rsp), %rsi                  ## 8-byte Reload
    je	LBB4_33
## %bb.20:                              ## %bb.to_float
    movq	%rsi, 16(%r13)
    testb	%r15b, %r15b
    je	LBB4_22
## %bb.21:                              ## %next.272
    leaq	_sse_sign_input(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_sse_signed_input(%rip), %rax
    movq	%rax, 16(%r13)
LBB4_22:                                ## %bb.write_float
    movq	24(%rsp), %rbx                  ## 8-byte Reload
    movq	%r12, 8(%r13)
    leaq	_sse_integer_to_float(%rip), %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$4, %ebx
    je	LBB4_9
## %bb.23:                              ## %next.300
    leaq	_sse_split_low(%rip), %rsi
    movq	%r13, %rdx
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB4_34
LBB4_8:
    xorl	%eax, %eax
LBB4_9:                                 ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_28:
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	8(%rsp), %r8                    ## 8-byte Reload
    jmp	LBB4_4
LBB4_33:                                ## %next.232
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    cmpl	$4, %edx
    leaq	_sse_f32_i32_limit(%rip), %rax
    leaq	_sse_f64_i32_limit(%rip), %rcx
    cmoveq	%rax, %rcx
    cmpq	$4, %rdx
    leaq	_sse_f32_i64_limit(%rip), %rax
    leaq	_sse_f64_i64_limit(%rip), %rdx
    cmoveq	%rax, %rdx
    testb	%r15b, %r15b
    cmovneq	%rcx, %rdx
    movq	%rsi, 8(%r13)
    movq	%r12, 16(%r13)
    movq	%rdx, 24(%r13)
    leaq	_sse_truncate_word(%rip), %rax
    leaq	_sse_truncate_integer(%rip), %rsi
    cmovneq	%rax, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
LBB4_34:                                ## %common.ret
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB4_9
LBB4_35:
    movq	%r13, %rcx
    movq	%rbp, %rdi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    jmp	LBB4_16
LBB4_36:                                ## %next.222
    leaq	_sse_join_low(%rip), %rsi
    movq	32(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    jmp	LBB4_18
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_float           ## -- Begin function asmx_lower_x86_float
    .p2align	4
_asmx_lower_x86_float:                  ## @asmx_lower_x86_float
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
    movq	%r8, %r15
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	-6(%rcx), %rax
    cmpq	$6, %rax
    jae	LBB5_14
LBB5_1:                                 ## %next.326
    movq	(%r12), %rbp
    leaq	_sse_operations(%rip), %rsi
    movl	$20, %edx
    movq	%rbp, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    jne	LBB5_3
## %bb.2:                               ## %next.337
    leaq	_sse_compare_codes(%rip), %rsi
    movl	$20, %edx
    movq	%rbp, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB5_18
LBB5_3:
    movq	%r15, 24(%rsp)                  ## 8-byte Spill
    movzbl	17(%rax), %r15d
    movzbl	18(%rax), %edx
    movzbl	19(%rax), %ebp
    movq	8(%r12), %rdi
    cmpq	$4, %r13
    jne	LBB5_9
## %bb.4:                               ## %bb.register_source
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_15
## %bb.5:                               ## %next.434
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1835890725, %ecx               ## imm = 0x6D6D7825
    jne	LBB5_15
## %bb.6:                               ## %next.66.i
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    addq	$4, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_15
## %bb.7:                               ## %next.75.i
    movq	(%rbx), %rax
    cmpq	$15, %rax
    ja	LBB5_15
## %bb.30:                              ## %asmx_x86_fp_name.exit
    leaq	(%r15,%rax,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	_sse_register_names(%rip), %rdx
    leaq	-48(%rdx,%rcx,4), %r13
    cmpq	$5, %r15
    jne	LBB5_32
## %bb.31:                              ## %next.452
    leaq	(%rax,%rax,2), %rax
    leaq	_sse_register_roots(%rip), %rcx
    leaq	(%rcx,%rax,2), %rcx
    leaq	_sse_join_low(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	%rax, %r14
LBB5_32:                                ## %bb.register_target
    movq	24(%r12), %r12
    movb	$1, %r15b
    jmp	LBB5_33
LBB5_9:                                 ## %next.359
    cmpb	$37, (%rdi)
    jne	LBB5_11
## %bb.10:                              ## %next.365
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpq	$7562789, %rcx                  ## imm = 0x736625
    jne	LBB5_21
LBB5_11:                                ## %bb.memory_source
    leaq	8(%r12), %rsi
    movq	-24(%rsi,%r13,8), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_15
## %bb.12:                              ## %next.386
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	-8(%r12,%r13,8), %r12
    addq	$-3, %r13
    movq	%r14, %rdi
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB5_15
## %bb.13:                              ## %next.404
    cmpl	$4, %r15d
    leaq	_sse_width32(%rip), %rdx
    leaq	_sse_width64(%rip), %rcx
    cmoveq	%rdx, %rcx
    leaq	_sse_load(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	%rax, %r14
    cmpb	$1, %bpl
    setne	%r15b
    leaq	_sse_temp(%rip), %r13
LBB5_33:                                ## %bb.operands
    movd	(%r12), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               ## imm = 0x6D6D7825
    jne	LBB5_15
## %bb.34:                              ## %next.66.i149
    addq	$4, %r12
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_15
## %bb.35:                              ## %next.75.i153
    movq	(%rbx), %rcx
    cmpq	$15, %rcx
    ja	LBB5_15
## %bb.39:                              ## %asmx_x86_fp_name.exit167
    movq	8(%rsp), %rax                   ## 8-byte Reload
    addq	$9, %rax
    movq	16(%rsp), %r8                   ## 8-byte Reload
    leaq	(%r8,%rcx,2), %rdx
    leaq	(%rdx,%rdx,2), %rdx
    leaq	_sse_register_names(%rip), %rsi
    leaq	-48(%rsi,%rdx,4), %rsi
    leaq	(%rcx,%rcx,2), %rcx
    leaq	_sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %r12
    leal	-2(%rbp), %ecx
    testb	$-3, %cl
    sete	%cl
    cmpq	$5, %r8
    jne	LBB5_42
## %bb.40:                              ## %asmx_x86_fp_name.exit167
    testb	%cl, %cl
    je	LBB5_42
## %bb.41:                              ## %next.496
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    leaq	_sse_join_low(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    movq	%r12, 8(%rsp)                   ## 8-byte Spill
    movq	%rax, %r12
    movq	%r8, %r14
    callq	_asmx_render
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%r14, %r8
    movq	%rax, %r14
    movq	%r12, %rax
    movq	8(%rsp), %r12                   ## 8-byte Reload
LBB5_42:                                ## %bb.render_scalar
    movq	%rax, (%rbx)
    movq	%rsi, 8(%rbx)
    movq	%r13, 16(%rbx)
    cmpb	$4, %bpl
    jne	LBB5_44
## %bb.43:                              ## %bb.compare
    cmpl	$4, %r8d
    leaq	_sse_f32(%rip), %rax
    leaq	_sse_f64(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_sse_flag_text(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movb	$1, (%rax)
    jmp	LBB5_61
LBB5_14:                                ## %entry
    cmpq	$4, %r13
    je	LBB5_1
    jmp	LBB5_15
LBB5_18:                                ## %bb.conversion
    leaq	_sse_conversions(%rip), %rsi
    movl	$14, %edx
    movq	%rbp, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB5_15
## %bb.19:                              ## %next.695
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    movq	%rax, %r8
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_sse_lower_conversion           ## TAILCALL
LBB5_21:                                ## %bb.store
    xorl	%eax, %eax
    cmpb	$1, %bpl
    jne	LBB5_62
## %bb.22:                              ## %next.614
    cmpl	$1835890725, %ecx               ## imm = 0x6D6D7825
    jne	LBB5_62
## %bb.23:                              ## %next.614
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_62
## %bb.24:                              ## %next.66.i192
    addq	$4, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_15
## %bb.25:                              ## %next.75.i196
    movq	(%rbx), %rbp
    cmpq	$15, %rbp
    ja	LBB5_15
## %bb.47:                              ## %asmx_x86_fp_name.exit210
    addq	$24, %r12
    addq	$-3, %r13
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB5_15
## %bb.48:                              ## %next.651
    leaq	(%r15,%rbp,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	_sse_register_names(%rip), %rdx
    leaq	-48(%rdx,%rcx,4), %r14
    cmpl	$4, %r15d
    jne	LBB5_58
## %bb.49:
    leaq	_sse_width32(%rip), %rcx
    jmp	LBB5_59
LBB5_15:
    xorl	%eax, %eax
LBB5_62:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_44:                                ## %next.515
    cmpb	$1, %bpl
    jne	LBB5_50
## %bb.45:                              ## %bb.move
    cmpl	$4, %r8d
    leaq	_sse_move_word(%rip), %rax
    leaq	_sse_move(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    jmp	LBB5_51
LBB5_50:                                ## %next.519
    cmpb	$2, %bpl
    leaq	_sse_binary(%rip), %rax
    leaq	_sse_unary(%rip), %rsi
    cmoveq	%rax, %rsi
    cmpl	$4, %r8d
    leaq	_sse_f32(%rip), %rax
    leaq	_sse_f64(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	%r14, %rdi
    movq	%rbx, %rdx
LBB5_51:                                ## %bb.alias
    movq	%r8, %r14
    callq	_asmx_render
    movq	%rax, %rdi
    cmpl	$5, %r14d
    jne	LBB5_54
## %bb.52:                              ## %bb.clear_upper
    leaq	_sse_split_low(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testb	%r15b, %r15b
    jne	LBB5_62
## %bb.53:                              ## %next.591
    leaq	_sse_clear_high(%rip), %rsi
    jmp	LBB5_56
LBB5_54:                                ## %bb.clear_upper.thread
    movl	$1, %eax
    testb	%r15b, %r15b
    jne	LBB5_62
## %bb.55:                              ## %next.601
    leaq	_sse_clear_high(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    leaq	_sse_clear_mid(%rip), %rsi
    movq	%rax, %rdi
LBB5_56:                                ## %common.ret
    movq	%rbx, %rdx
    movq	%r12, %rcx
    jmp	LBB5_60
LBB5_58:                                ## %next.655
    leaq	(%rbp,%rbp,2), %rcx
    leaq	_sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %rcx
    leaq	_sse_join_low(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    leaq	_sse_width64(%rip), %rcx
LBB5_59:                                ## %bb.store_value
    movq	%r14, 8(%rbx)
    leaq	_sse_store(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
LBB5_60:                                ## %common.ret
    callq	_asmx_render
LBB5_61:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB5_62
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_float_condition       ## -- Begin function asmx_x86_float_condition
    .p2align	4
_asmx_x86_float_condition:              ## @asmx_x86_float_condition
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
    movq	%rdx, %rax
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	_sse_branch_codes(%rip), %rsi
    movl	$6, %edx
    movq	%rax, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB6_1
## %bb.3:                               ## %next.721
    movzbl	5(%rax), %eax
    movl	%eax, %ecx
    andl	$-2, %ecx
    leaq	_sse_branch_inputs(%rip), %rdx
    leaq	(%rdx,%rcx,8), %rcx
    andl	$1, %eax
    movq	%rax, (%rbx)
    movq	%rcx, 8(%rbx)
    leaq	_sse_condition(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB6_2
LBB6_1:
    xorl	%eax, %eax
LBB6_2:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_sse_register_names             ## @sse_register_names
_sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"

    .globl	_sse_operations                 ## @sse_operations
_sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"

    .globl	_sse_f32                        ## @sse_f32
_sse_f32:
    .asciz	".f32"

    .globl	_sse_f64                        ## @sse_f64
_sse_f64:
    .asciz	".f64"

    .globl	_sse_binary                     ## @sse_binary
_sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"

    .globl	_sse_unary                      ## @sse_unary
_sse_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	_sse_move                       ## @sse_move
_sse_move:
    .asciz	"    mov #b, #c\n"

    .globl	_sse_move_word                  ## @sse_move_word
_sse_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	_sse_join_low                   ## @sse_join_low
_sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"

    .globl	_sse_split_low                  ## @sse_split_low
_sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"

    .globl	_sse_join_vector                ## @sse_join_vector
_sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"

    .globl	_sse_split_vector               ## @sse_split_vector
_sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"

    .globl	_sse_clear_high                 ## @sse_clear_high
_sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

    .globl	_sse_clear_mid                  ## @sse_clear_mid
_sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"

    .globl	_sse_load                       ## @sse_load
_sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"

    .globl	_sse_store                      ## @sse_store
_sse_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	_sse_temp                       ## @sse_temp
_sse_temp:
    .asciz	"__asmx_sse_input"

    .globl	_sse_width32                    ## @sse_width32
_sse_width32:
    .asciz	"32"

    .globl	_sse_width64                    ## @sse_width64
_sse_width64:
    .asciz	"64"

    .globl	_sse_conversions                ## @sse_conversions
_sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"

    .globl	_sse_sign_input                 ## @sse_sign_input
_sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"

    .globl	_sse_signed_input               ## @sse_signed_input
_sse_signed_input:
    .asciz	"__asmx_sse_signed"

    .globl	_sse_truncate_integer           ## @sse_truncate_integer
_sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"

    .globl	_sse_truncate_word              ## @sse_truncate_word
_sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"

    .globl	_sse_f32_i32_limit              ## @sse_f32_i32_limit
_sse_f32_i32_limit:
    .asciz	"0x4f000000"

    .globl	_sse_f32_i64_limit              ## @sse_f32_i64_limit
_sse_f32_i64_limit:
    .asciz	"0x5f000000"

    .globl	_sse_f64_i32_limit              ## @sse_f64_i32_limit
_sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"

    .globl	_sse_f64_i64_limit              ## @sse_f64_i64_limit
_sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"

    .globl	_sse_integer_to_float           ## @sse_integer_to_float
_sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	_sse_compare_codes              ## @sse_compare_codes
_sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"

    .globl	_sse_flag_text                  ## @sse_flag_text
_sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"

    .globl	_sse_branch_codes               ## @sse_branch_codes
_sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"

    .globl	_sse_branch_inputs              ## @sse_branch_inputs
_sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_sse_condition                  ## @sse_condition
_sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"

    .globl	_sse_register_roots             ## @sse_register_roots
_sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"

.subsections_via_symbols
