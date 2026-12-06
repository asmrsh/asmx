    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_configure_vectors         ## -- Begin function asmx_configure_vectors
    .p2align	4
_asmx_configure_vectors:                ## @asmx_configure_vectors
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    cmpb	$0, (%rsi)
    je	LBB0_26
## %bb.1:                               ## %next.6
    movq	8(%rdi), %rbx
    movl	$1, %eax
    testq	%rbx, %rbx
    je	LBB0_27
## %bb.2:                               ## %next.14
    movq	%rdx, %r12
    movzbl	1(%rsi), %ebp
    movq	%rdi, %r14
    movq	24(%rdi), %r15
    leaq	_transfer_linux(%rip), %rsi
    movq	%rbx, %rdi
    callq	_strstr
    testq	%rax, %rax
    je	LBB0_11
## %bb.3:                               ## %next.22
    leaq	_transfer_x64(%rip), %rsi
    movl	$7, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB0_12
## %bb.4:                               ## %next.31
    leaq	_transfer_arm(%rip), %rsi
    movl	$8, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB0_16
## %bb.5:                               ## %next.40
    leaq	_transfer_riscv(%rip), %rsi
    movl	$8, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB0_15
## %bb.6:                               ## %next.49
    leaq	_transfer_loong(%rip), %rsi
    movl	$12, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB0_15
## %bb.7:                               ## %next.58
    movzbl	104(%r14), %eax
    cmpl	$1, %eax
    je	LBB0_18
## %bb.8:                               ## %next.58
    cmpl	$2, %eax
    jne	LBB0_20
## %bb.9:                               ## %bb.n64
    testb	%bpl, %bpl
    movl	$1, %eax
    jne	LBB0_27
## %bb.10:                              ## %next.113
    cmpb	$45, 6(%rbx)
    sete	1(%r12)
    movb	$3, (%r12)
    jmp	LBB0_26
LBB0_12:                                ## %bb.x64
    testb	%bpl, %bpl
    je	LBB0_26
## %bb.13:                              ## %next.130
    testq	%r15, %r15
    je	LBB0_17
LBB0_11:
    movl	$1, %eax
    jmp	LBB0_27
LBB0_15:                                ## %bb.integer
    movb	$1, (%r12)
    movb	$32, 3(%r12)
    jmp	LBB0_26
LBB0_16:                                ## %bb.arm
    movb	$16, 3(%r12)
    jmp	LBB0_26
LBB0_17:                                ## %next.132
    leaq	_transfer_avx_cpu(%rip), %rdi
    jmp	LBB0_23
LBB0_18:                                ## %bb.powerpc
    movb	$32, 3(%r12)
    leaq	_transfer_power_le(%rip), %rsi
    movl	$12, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    setne	%al
    addb	%al, %al
    movb	%al, (%r12)
    testq	%r15, %r15
    jne	LBB0_26
## %bb.19:                              ## %next.106
    leaq	_transfer_power_cpu(%rip), %rdi
    movl	$1, %esi
    jmp	LBB0_24
LBB0_20:                                ## %next.68
    leaq	_transfer_s390(%rip), %rsi
    movl	$6, %edx
    movq	%rbx, %rdi
    callq	_strncmp
    testl	%eax, %eax
    setne	%al
    testq	%r15, %r15
    setne	%cl
    orb	%al, %cl
    jne	LBB0_11
## %bb.22:                              ## %next.79
    movb	$2, (%r12)
    movb	$8, 3(%r12)
    leaq	_transfer_s390_cpu(%rip), %rdi
LBB0_23:                                ## %bb.architecture
    xorl	%esi, %esi
LBB0_24:                                ## %bb.architecture
    callq	_asmx_host_arch_flag
    movq	%rax, %rcx
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB0_27
## %bb.25:                              ## %next.139
    movq	%rcx, 88(%r14)
LBB0_26:                                ## %common.ret
    xorl	%eax, %eax
LBB0_27:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_vector_transfer_type           ## -- Begin function vector_transfer_type
    .p2align	4
_vector_transfer_type:                  ## @vector_transfer_type
    .cfi_startproc
## %bb.0:                               ## %entry
    cmpq	$1, %rsi
    setne	%al
    cmpq	$13, %rdi
    setae	%cl
    orb	%al, %cl
    jne	_asmx_llvm_type                 ## TAILCALL
## %bb.1:                               ## %common.ret
    leaq	_transfer_i128(%rip), %rax
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_vector_reverse_indices         ## -- Begin function vector_reverse_indices
    .p2align	4
_vector_reverse_indices:                ## @vector_reverse_indices
## %bb.0:                               ## %entry
    addq	$-7, %rdi
    cmpq	$11, %rdi
    ja	LBB2_8
## %bb.1:                               ## %entry
    leaq	LJTI2_0(%rip), %rax
    movslq	(%rax,%rdi,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
LBB2_4:                                 ## %bb.lanes4
    leaq	_transfer_reverse4(%rip), %rax
    retq
LBB2_5:                                 ## %bb.lanes8
    leaq	_transfer_reverse8(%rip), %rax
    retq
LBB2_6:                                 ## %bb.lanes16
    leaq	_transfer_reverse16(%rip), %rax
    retq
LBB2_2:
    leaq	_transfer_reverse2(%rip), %rax
    retq
LBB2_7:                                 ## %bb.lanes32
    leaq	_transfer_reverse32(%rip), %rax
    retq
LBB2_8:                                 ## %bb.invalid
    xorl	%eax, %eax
    retq
    .p2align	2
    .data_region jt32
L2_0_set_6 = LBB2_6-LJTI2_0
L2_0_set_5 = LBB2_5-LJTI2_0
L2_0_set_4 = LBB2_4-LJTI2_0
L2_0_set_2 = LBB2_2-LJTI2_0
L2_0_set_7 = LBB2_7-LJTI2_0
LJTI2_0:
    .long	L2_0_set_6
    .long	L2_0_set_5
    .long	L2_0_set_4
    .long	L2_0_set_2
    .long	L2_0_set_4
    .long	L2_0_set_2
    .long	L2_0_set_7
    .long	L2_0_set_6
    .long	L2_0_set_5
    .long	L2_0_set_4
    .long	L2_0_set_5
    .long	L2_0_set_4
    .end_data_region
                                        ## -- End function
    .globl	_vector_transfer_width          ## -- Begin function vector_transfer_width
    .p2align	4
_vector_transfer_width:                 ## @vector_transfer_width
## %bb.0:                               ## %entry
    xorl	%eax, %eax
    cmpq	$13, %rdi
    setae	%al
    shll	$7, %eax
    subq	$-128, %rax
    retq
                                        ## -- End function
    .globl	_asmx_receive_vector            ## -- Begin function asmx_receive_vector
    .p2align	4
_asmx_receive_vector:                   ## @asmx_receive_vector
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
    movq	%rdi, %rbp
    movq	128(%rsp), %r13
    movzbl	(%r13), %r15d
    cmpb	$3, %r15b
    jne	LBB4_2
## %bb.1:                               ## %bb.n64_receive
    movq	%rbp, %rdi
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_receive_n64_vector        ## TAILCALL
LBB4_2:                                 ## %next.202
    movq	%rdx, (%rsp)                    ## 8-byte Spill
    movq	%rcx, %r14
    movq	%r9, 8(%rsp)                    ## 8-byte Spill
    movq	144(%rsp), %rax
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    movq	136(%rsp), %r12
    movq	%rsi, %rbx
    movq	%rsi, %rdi
    callq	_asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB4_31
## %bb.3:                               ## %next.207
    cmpb	$1, %r15b
    setne	%al
    cmpq	$13, %rbp
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movq	%rbx, 56(%rsp)                  ## 8-byte Spill
    movq	%r14, 16(%rsp)                  ## 8-byte Spill
    jne	LBB4_5
## %bb.4:                               ## %bb.native.i
    movq	%rbp, %rdi
    callq	_asmx_llvm_type
    movq	%rax, %rbx
    jmp	LBB4_6
LBB4_5:
    leaq	_transfer_i128(%rip), %rbx
LBB4_6:                                 ## %vector_transfer_type.exit
    movq	(%rsp), %r11                    ## 8-byte Reload
    xorl	%r14d, %r14d
    cmpq	$13, %rbp
    setae	%r14b
    shll	$7, %r14d
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, (%rsp)                    ## 8-byte Spill
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8192(%r12)
    cmpq	$13, %rbp
    jb	LBB4_10
## %bb.8:                               ## %next.231
    movzbl	3(%r13), %eax
    testb	%al, %al
    je	LBB4_10
## %bb.9:                               ## %next.235
    movq	%rbx, 8200(%r12)
    movq	%r11, 8208(%r12)
    movzbl	%al, %eax
    movq	%rax, 8216(%r12)
    leaq	_transfer_load(%rip), %rsi
    movq	%r12, %rdi
    leaq	8192(%r12), %r13
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_transfer_loaded(%rip), %rsi
    leaq	12320(%r12), %rdi
    movq	%r13, %rdx
    movq	%rax, %r13
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	12320(%r12), %r11
    jmp	LBB4_11
LBB4_10:
    movq	%r12, %r13
LBB4_11:                                ## %bb.order
    subq	$-128, %r14
    cmpb	$2, %r15b
    jne	LBB4_15
## %bb.12:                              ## %next.267
    addq	$-7, %rbp
    cmpq	$11, %rbp
    ja	LBB4_20
## %bb.13:                              ## %next.267
    leaq	LJTI4_0(%rip), %rax
    movslq	(%rax,%rbp,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
LBB4_14:                                ## %bb.lanes4.i
    leaq	_transfer_reverse4(%rip), %rax
    jmp	LBB4_21
LBB4_15:                                ## %bb.order.bb.unpack_crit_edge
    movl	%ebx, %eax
    shrl	$8, %eax
    movl	%ebx, %ecx
    shrl	$16, %ecx
    movq	%rbx, %rdx
    shrq	$32, %rdx
    movq	%rbx, %rsi
    shrq	$40, %rsi
    movq	%rbx, %rdi
    shrq	$48, %rdi
    movq	%rbx, %r8
    movd	%ebx, %xmm0
    shrl	$24, %ebx
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %ebx, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    shrq	$56, %r8
    pinsrb	$7, %r8d, %xmm0
    movq	%r11, %rbp
    leaq	8192(%r12), %r15
    jmp	LBB4_22
LBB4_16:                                ## %bb.lanes8.i
    leaq	_transfer_reverse8(%rip), %rax
    jmp	LBB4_21
LBB4_17:                                ## %bb.lanes16.i
    leaq	_transfer_reverse16(%rip), %rax
    jmp	LBB4_21
LBB4_18:
    leaq	_transfer_reverse2(%rip), %rax
    jmp	LBB4_21
LBB4_19:                                ## %bb.lanes32.i
    leaq	_transfer_reverse32(%rip), %rax
    jmp	LBB4_21
LBB4_20:                                ## %bb.invalid.i
    xorl	%eax, %eax
LBB4_21:                                ## %vector_reverse_indices.exit
    leaq	8192(%r12), %r15
    leaq	12320(%r12), %rbp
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
    movdqa	%xmm0, 32(%rsp)                 ## 16-byte Spill
    movq	%rbx, 8200(%r12)
    movq	%r11, 8208(%r12)
    movq	%rax, 8216(%r12)
    leaq	_transfer_shuffle(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r13
    leaq	_transfer_shuffled(%rip), %rsi
    movq	%rbp, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movdqa	32(%rsp), %xmm0                 ## 16-byte Reload
LBB4_22:                                ## %bb.unpack
    movq	%xmm0, 8200(%r12)
    movq	%rbp, 8208(%r12)
    movl	%r14d, %eax
    shrl	$8, %eax
    movzbl	%r14b, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %eax, %xmm0
    movdqa	%xmm0, 32(%rsp)                 ## 16-byte Spill
    movq	%xmm0, 8216(%r12)
    leaq	_transfer_unpack(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB4_30
## %bb.23:                              ## %next.325
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movl	%esi, %eax
    shrl	$8, %eax
    movd	%esi, %xmm0
    movl	%esi, %ecx
    shrl	$16, %ecx
    pinsrb	$1, %eax, %xmm0
    movl	%esi, %eax
    shrl	$24, %eax
    movq	%rsi, %rdx
    shrq	$32, %rdx
    pinsrb	$2, %ecx, %xmm0
    movq	%rsi, %rcx
    shrq	$40, %rcx
    pinsrb	$3, %eax, %xmm0
    movq	%rsi, %rax
    shrq	$48, %rax
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %ecx, %xmm0
    shrq	$56, %rsi
    pinsrb	$6, %eax, %xmm0
    leaq	8224(%r12), %rbx
    pinsrb	$7, %esi, %xmm0
    movdqa	%xmm0, 16(%rsp)                 ## 16-byte Spill
    shrl	$6, %r14d
    xorl	%ebp, %ebp
    xorl	%r15d, %r15d
    .p2align	4
LBB4_24:                                ## %bb.word
                                        ## =>This Inner Loop Header: Depth=1
    leaq	8192(%r12), %r13
    movq	%rbp, (%r13)
    movq	%rbx, %rdi
    leaq	_transfer_slot(%rip), %rsi
    movq	%r13, %rdx
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	64(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    je	LBB4_30
## %bb.25:                              ## %next.349
                                        ##   in Loop: Header=BB4_24 Depth=1
    movl	%ebp, %eax
    shrl	$8, %eax
    movl	%ebp, %ecx
    shrl	$16, %ecx
    movq	%rbp, %rdx
    shrq	$32, %rdx
    movq	%rbp, %rsi
    shrq	$40, %rsi
    movq	%rbp, %rdi
    shrq	$48, %rdi
    movq	%rbp, %r8
    shrq	$56, %r8
    movd	%ebp, %xmm0
    movl	%ebp, %r9d
    shrl	$24, %r9d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r9d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movaps	16(%rsp), %xmm1                 ## 16-byte Reload
    movlps	%xmm1, 8192(%r12)
    movq	%xmm0, 8200(%r12)
    movdqa	32(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 8208(%r12)
    movq	%r15, 8216(%r12)
    movq	%r12, %rdi
    leaq	_transfer_extract(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_transfer_save(%rip), %rsi
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB4_30
## %bb.26:                              ## %next.391
                                        ##   in Loop: Header=BB4_24 Depth=1
    incq	%rbp
    addq	$64, %r15
    cmpq	%rbp, %r14
    jne	LBB4_24
## %bb.27:
    xorl	%ecx, %ecx
    jmp	LBB4_31
LBB4_30:
    movl	$1, %ecx
LBB4_31:                                ## %common.ret
    movl	%ecx, %eax
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L4_0_set_17 = LBB4_17-LJTI4_0
L4_0_set_16 = LBB4_16-LJTI4_0
L4_0_set_14 = LBB4_14-LJTI4_0
L4_0_set_18 = LBB4_18-LJTI4_0
L4_0_set_19 = LBB4_19-LJTI4_0
LJTI4_0:
    .long	L4_0_set_17
    .long	L4_0_set_16
    .long	L4_0_set_14
    .long	L4_0_set_18
    .long	L4_0_set_14
    .long	L4_0_set_18
    .long	L4_0_set_19
    .long	L4_0_set_17
    .long	L4_0_set_16
    .long	L4_0_set_14
    .long	L4_0_set_16
    .long	L4_0_set_14
    .end_data_region
                                        ## -- End function
    .globl	_asmx_send_vector               ## -- Begin function asmx_send_vector
    .p2align	4
_asmx_send_vector:                      ## @asmx_send_vector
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
    movq	%r9, %rbx
    movq	%rdx, %r14
    movzbl	(%r8), %ebp
    cmpb	$3, %bpl
    jne	LBB5_2
## %bb.1:                               ## %bb.n64_send
    movq	%r14, %rdx
    movq	%rbx, %r9
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_send_n64_vector           ## TAILCALL
LBB5_2:                                 ## %next.434
    movq	%rcx, %r13
    movq	%rdi, %r12
    movq	160(%rsp), %rax
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    movq	%rsi, %r15
    movq	%rsi, %rdi
    callq	_asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB5_23
## %bb.3:                               ## %next.439
    cmpb	$1, %bpl
    setne	%al
    cmpq	$13, %r12
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movb	%bpl, 7(%rsp)                   ## 1-byte Spill
    movq	%r15, 40(%rsp)                  ## 8-byte Spill
    jne	LBB5_5
## %bb.4:                               ## %bb.native.i
    movq	%r12, %rdi
    callq	_asmx_llvm_type
    movq	%r12, %rdx
    jmp	LBB5_6
LBB5_5:
    movq	%r12, %rdx
    leaq	_transfer_i128(%rip), %rax
LBB5_6:                                 ## %vector_transfer_type.exit
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    xorl	%eax, %eax
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    cmpq	$13, %rdx
    setae	%al
    shll	$7, %eax
    subl	$-128, %eax
    movq	%r13, 48(%rsp)                  ## 8-byte Spill
    movq	8(%r13), %rcx
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    leaq	8192(%rbx), %r13
    leaq	12320(%rbx), %r15
    movl	%r14d, %edi
    shrl	$8, %edi
    movl	%r14d, %r8d
    shrl	$16, %r8d
    movq	%r14, %rcx
    movq	%r14, %rdx
    movq	%r14, %rsi
    movd	%r14d, %xmm0
    pinsrb	$1, %edi, %xmm0
    movq	%r14, %rdi
    shrl	$24, %r14d
    pinsrb	$2, %r8d, %xmm0
    pinsrb	$3, %r14d, %xmm0
    movl	%eax, %r8d
    movzbl	%al, %r9d
                                        ## kill: def $eax killed $eax def $rax
    shrl	$6, %eax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    shrq	$32, %rcx
    shrq	$40, %rdx
    shrq	$48, %rsi
    shrq	$56, %rdi
    pinsrb	$4, %ecx, %xmm0
    pinsrb	$5, %edx, %xmm0
    pinsrb	$6, %esi, %xmm0
    pinsrb	$7, %edi, %xmm0
    movdqa	%xmm0, 80(%rsp)                 ## 16-byte Spill
    shrl	$8, %r8d
    movd	%r9d, %xmm0
    pinsrb	$1, %r8d, %xmm0
    movdqa	%xmm0, 64(%rsp)                 ## 16-byte Spill
    xorl	%r12d, %r12d
    xorl	%ebp, %ebp
    .p2align	4
LBB5_7:                                 ## %bb.word
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, (%r13)
    movq	%r15, %r14
    leaq	8224(%rbx), %r15
    movq	%r15, %rdi
    leaq	_transfer_slot(%rip), %rsi
    movq	%r13, %rdx
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%r15, %rdi
    movq	%r14, %r15
    movq	%r14, %rsi
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB5_15
## %bb.8:                               ## %next.481
                                        ##   in Loop: Header=BB5_7 Depth=1
    movl	%r12d, %eax
    shrl	$8, %eax
    movl	%r12d, %ecx
    shrl	$16, %ecx
    movq	%r12, %rdx
    shrq	$32, %rdx
    movq	%r12, %rsi
    shrq	$40, %rsi
    movq	%r12, %rdi
    shrq	$48, %rdi
    movq	%r12, %r8
    shrq	$56, %r8
    movd	%r12d, %xmm0
    movl	%r12d, %r9d
    shrl	$24, %r9d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r9d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movaps	80(%rsp), %xmm1                 ## 16-byte Reload
    movlps	%xmm1, 8192(%rbx)
    movq	%xmm0, 8200(%rbx)
    movdqa	64(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 8208(%rbx)
    movq	%rbp, 8216(%rbx)
    movq	%rbx, %rdi
    leaq	_transfer_place(%rip), %rsi
    movq	%r13, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    subq	$1, %r12
    leaq	_transfer_merge(%rip), %rsi
    leaq	_transfer_first(%rip), %rcx
    cmovbq	%rcx, %rsi
    movq	%r12, 8216(%rbx)
    movq	%rax, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_15
## %bb.9:                               ## %next.533
                                        ##   in Loop: Header=BB5_7 Depth=1
    addq	$64, %rbp
    addq	$2, %r12
    cmpq	16(%rsp), %r12                  ## 8-byte Folded Reload
    jne	LBB5_7
## %bb.10:                              ## %next.540
    movaps	80(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, 8192(%rbx)
    movdqa	64(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 8200(%rbx)
    movq	16(%rsp), %rax                  ## 8-byte Reload
    decb	%al
    movzbl	%al, %eax
    movq	%rax, 8208(%rbx)
    movzbl	7(%rsp), %ebp                   ## 1-byte Folded Reload
    cmpb	$2, %bpl
    leaq	_transfer_out_raw(%rip), %rax
    leaq	_transfer_out(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    movq	%r13, %rdx
    movq	8(%rsp), %r14                   ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_render
    cmpb	$2, %bpl
    jne	LBB5_22
## %bb.11:                              ## %next.570
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    addq	$-7, %rdx
    cmpq	$11, %rdx
    ja	LBB5_20
## %bb.12:                              ## %next.570
    leaq	LJTI5_0(%rip), %rcx
    movslq	(%rcx,%rdx,4), %rdx
    addq	%rcx, %rdx
    jmpq	*%rdx
LBB5_13:                                ## %bb.lanes4.i
    leaq	_transfer_reverse4(%rip), %rcx
    jmp	LBB5_21
LBB5_15:
    movl	$1, %ecx
    jmp	LBB5_23
LBB5_16:                                ## %bb.lanes8.i
    leaq	_transfer_reverse8(%rip), %rcx
    jmp	LBB5_21
LBB5_17:                                ## %bb.lanes16.i
    leaq	_transfer_reverse16(%rip), %rcx
    jmp	LBB5_21
LBB5_18:
    leaq	_transfer_reverse2(%rip), %rcx
    jmp	LBB5_21
LBB5_19:                                ## %bb.lanes32.i
    leaq	_transfer_reverse32(%rip), %rcx
    jmp	LBB5_21
LBB5_20:                                ## %bb.invalid.i
    xorl	%ecx, %ecx
LBB5_21:                                ## %vector_reverse_indices.exit
    movq	%r14, 8200(%rbx)
    movq	%rcx, 8208(%rbx)
    leaq	_transfer_out_shuffle(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB5_22:                                ## %bb.complete
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
LBB5_23:                                ## %common.ret
    movl	%ecx, %eax
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L5_0_set_17 = LBB5_17-LJTI5_0
L5_0_set_16 = LBB5_16-LJTI5_0
L5_0_set_13 = LBB5_13-LJTI5_0
L5_0_set_18 = LBB5_18-LJTI5_0
L5_0_set_19 = LBB5_19-LJTI5_0
LJTI5_0:
    .long	L5_0_set_17
    .long	L5_0_set_16
    .long	L5_0_set_13
    .long	L5_0_set_18
    .long	L5_0_set_13
    .long	L5_0_set_18
    .long	L5_0_set_19
    .long	L5_0_set_17
    .long	L5_0_set_16
    .long	L5_0_set_13
    .long	L5_0_set_16
    .long	L5_0_set_13
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_transfer_i128                  ## @transfer_i128
_transfer_i128:
    .asciz	"i128"

    .globl	_transfer_linux                 ## @transfer_linux
_transfer_linux:
    .asciz	"linux-"

    .globl	_transfer_x64                   ## @transfer_x64
_transfer_x64:
    .asciz	"x86_64-"

    .globl	_transfer_arm                   ## @transfer_arm
_transfer_arm:
    .asciz	"aarch64-"

    .globl	_transfer_riscv                 ## @transfer_riscv
_transfer_riscv:
    .asciz	"riscv64-"

    .globl	_transfer_loong                 ## @transfer_loong
_transfer_loong:
    .asciz	"loongarch64-"

    .globl	_transfer_s390                  ## @transfer_s390
_transfer_s390:
    .asciz	"s390x-"

    .globl	_transfer_power_le              ## @transfer_power_le
_transfer_power_le:
    .asciz	"powerpc64le-"

    .globl	_transfer_avx_cpu               ## @transfer_avx_cpu
_transfer_avx_cpu:
    .asciz	"haswell"

    .globl	_transfer_s390_cpu              ## @transfer_s390_cpu
_transfer_s390_cpu:
    .asciz	"z13"

    .globl	_transfer_power_cpu             ## @transfer_power_cpu
_transfer_power_cpu:
    .asciz	"pwr8"

    .globl	_transfer_reverse2              ## @transfer_reverse2
_transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	_transfer_reverse4              ## @transfer_reverse4
_transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse8              ## @transfer_reverse8
_transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse16             ## @transfer_reverse16
_transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_reverse32             ## @transfer_reverse32
_transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_transfer_slot                  ## @transfer_slot
_transfer_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	_transfer_load                  ## @transfer_load
_transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"

    .globl	_transfer_loaded                ## @transfer_loaded
_transfer_loaded:
    .asciz	"%vecload.#0"

    .globl	_transfer_shuffle               ## @transfer_shuffle
_transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"

    .globl	_transfer_shuffled              ## @transfer_shuffled
_transfer_shuffled:
    .asciz	"%vecrev.#0"

    .globl	_transfer_unpack                ## @transfer_unpack
_transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"

    .globl	_transfer_extract               ## @transfer_extract
_transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"

    .globl	_transfer_save                  ## @transfer_save
_transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"

    .globl	_transfer_place                 ## @transfer_place
_transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"

    .globl	_transfer_first                 ## @transfer_first
_transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"

    .globl	_transfer_merge                 ## @transfer_merge
_transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"

    .globl	_transfer_out                   ## @transfer_out
_transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	_transfer_out_raw               ## @transfer_out_raw
_transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	_transfer_out_shuffle           ## @transfer_out_shuffle
_transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"

.subsections_via_symbols
