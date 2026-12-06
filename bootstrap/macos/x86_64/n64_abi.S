    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_n64_convert_word               ## -- Begin function n64_convert_word
    .p2align	4
_n64_convert_word:                      ## @n64_convert_word
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    leaq	_n64_plain_word(%rip), %rsi
    testq	%r8, %r8
    je	_asmx_render                    ## TAILCALL
## %bb.1:                               ## %next.6
    addq	$-7, %rax
    cmpq	$4, %rax
    ja	_asmx_render                    ## TAILCALL
## %bb.2:                               ## %next.6
    leaq	LJTI0_0(%rip), %r8
    movslq	(%r8,%rax,4), %rax
    addq	%r8, %rax
    jmpq	*%rax
LBB0_4:                                 ## %bb.words
    leaq	_n64_reverse_words(%rip), %rax
    leaq	_n64_word(%rip), %rsi
    jmp	LBB0_6
LBB0_3:                                 ## %bb.halves
    leaq	_n64_reverse_halves(%rip), %rax
    leaq	_n64_half(%rip), %rsi
    jmp	LBB0_6
LBB0_5:
    leaq	_n64_reverse_bytes(%rip), %rax
    leaq	_n64_byte(%rip), %rsi
LBB0_6:                                 ## %bb.reversed
    movq	%rsi, 16(%rdx)
    movq	%rax, 24(%rdx)
    leaq	_n64_reverse_word(%rip), %rsi
LBB0_7:                                 ## %common.ret
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
    .p2align	2
    .data_region jt32
L0_0_set_5 = LBB0_5-LJTI0_0
L0_0_set_3 = LBB0_3-LJTI0_0
L0_0_set_4 = LBB0_4-LJTI0_0
L0_0_set_7 = LBB0_7-LJTI0_0
LJTI0_0:
    .long	L0_0_set_5
    .long	L0_0_set_3
    .long	L0_0_set_4
    .long	L0_0_set_7
    .long	L0_0_set_4
    .end_data_region
                                        ## -- End function
    .globl	_asmx_receive_n64_vector        ## -- Begin function asmx_receive_n64_vector
    .p2align	4
_asmx_receive_n64_vector:               ## @asmx_receive_n64_vector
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
    movq	%r9, %r13
    movq	%r8, 56(%rsp)                   ## 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	%rdi, %r15
    movq	%rsi, 48(%rsp)                  ## 8-byte Spill
    movq	%rsi, %rdi
    callq	_asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB1_15
## %bb.1:                               ## %next.57
    movq	168(%rsp), %r14
    movq	160(%rsp), %rax
    movzbl	1(%rax), %eax
    movb	%al, 7(%rsp)                    ## 1-byte Spill
    movq	8(%r13), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    leaq	8192(%r14), %r9
    leaq	8224(%r14), %r12
    leaq	12320(%r14), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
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
    movq	%r9, %rdx
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    shrq	$56, %r8
    pinsrb	$7, %r8d, %xmm0
    xorl	%ebp, %ebp
    addq	$-7, %r15
    movq	%r15, 40(%rsp)                  ## 8-byte Spill
    xorl	%ecx, %ecx
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    movdqa	%xmm0, 64(%rsp)                 ## 16-byte Spill
    .p2align	4
LBB1_2:                                 ## %bb.word
                                        ## =>This Inner Loop Header: Depth=1
    movq	%xmm0, 8192(%r14)
    movzbl	%cl, %r13d
    movq	%r13, 8200(%r14)
    cmpq	$0, 56(%rsp)                    ## 8-byte Folded Reload
    je	LBB1_3
## %bb.4:                               ## %bb.parameter
                                        ##   in Loop: Header=BB1_2 Depth=1
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    leaq	_n64_named_operand(%rip), %rsi
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%r14, %rbx
    jmp	LBB1_5
    .p2align	4
LBB1_3:                                 ## %next.76
                                        ##   in Loop: Header=BB1_2 Depth=1
    movq	%r14, %rdi
    leaq	_n64_extract_word(%rip), %rsi
    movq	%rdx, %rbx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%rbx, %rdx
    movq	%rax, %rbx
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    leaq	_n64_raw_operand(%rip), %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB1_5:                                 ## %bb.convert
                                        ##   in Loop: Header=BB1_2 Depth=1
    leaq	_n64_plain_word(%rip), %rdi
    movq	%rdi, %rsi
    cmpb	$0, 7(%rsp)                     ## 1-byte Folded Reload
    movq	40(%rsp), %rax                  ## 8-byte Reload
    je	LBB1_11
## %bb.6:                               ## %next.6.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    movq	%rdi, %rsi
    cmpq	$4, %rax
    ja	LBB1_11
## %bb.7:                               ## %next.6.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    leaq	LJTI1_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rdx
    addq	%rcx, %rdx
    leaq	_n64_byte(%rip), %rax
    leaq	_n64_reverse_bytes(%rip), %rcx
    movq	%rdi, %rsi
    jmpq	*%rdx
LBB1_9:                                 ## %bb.words.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    leaq	_n64_word(%rip), %rax
    leaq	_n64_reverse_words(%rip), %rcx
    jmp	LBB1_10
LBB1_8:                                 ## %bb.halves.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    leaq	_n64_half(%rip), %rax
    leaq	_n64_reverse_halves(%rip), %rcx
LBB1_10:                                ## %bb.reversed.i
                                        ##   in Loop: Header=BB1_2 Depth=1
    movq	%rax, 8208(%r14)
    movq	%rcx, 8216(%r14)
    leaq	_n64_reverse_word(%rip), %rsi
LBB1_11:                                ## %n64_convert_word.exit
                                        ##   in Loop: Header=BB1_2 Depth=1
    movd	%r13d, %xmm0
    movdqa	%xmm0, 80(%rsp)                 ## 16-byte Spill
    movq	%rbx, %rdi
    movq	%r14, %r15
    addq	$8192, %r14                     ## imm = 0x2000
    movq	%r14, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %rbx
    movaps	80(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, (%r14)
    movq	%r12, %rdi
    leaq	_n64_symbol_slot(%rip), %rsi
    movq	%r14, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	176(%rsp), %rdx
    callq	_asmx_write_register
    testq	%rax, %rax
    je	LBB1_12
## %bb.13:                              ## %next.138
                                        ##   in Loop: Header=BB1_2 Depth=1
    movaps	64(%rsp), %xmm0                 ## 16-byte Reload
    movlps	%xmm0, 8192(%r15)
    movq	%rbx, %rdi
    leaq	_n64_store_word(%rip), %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movdqa	64(%rsp), %xmm0                 ## 16-byte Reload
    cmpl	$-1, %eax
    setne	%dl
    movl	%ebp, %esi
    notb	%sil
    movb	$1, %cl
    testb	%dl, %sil
    movb	$1, %bpl
    movq	%r14, %rdx
    movq	%r15, %r14
    jne	LBB1_2
## %bb.14:                              ## %common.ret.loopexit.split.loop.exit33
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	LBB1_15
LBB1_12:
    movl	$1, %ecx
LBB1_15:                                ## %common.ret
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
L1_0_set_10 = LBB1_10-LJTI1_0
L1_0_set_8 = LBB1_8-LJTI1_0
L1_0_set_9 = LBB1_9-LJTI1_0
L1_0_set_11 = LBB1_11-LJTI1_0
LJTI1_0:
    .long	L1_0_set_10
    .long	L1_0_set_8
    .long	L1_0_set_9
    .long	L1_0_set_11
    .long	L1_0_set_9
    .end_data_region
                                        ## -- End function
    .globl	_asmx_send_n64_vector           ## -- Begin function asmx_send_n64_vector
    .p2align	4
_asmx_send_n64_vector:                  ## @asmx_send_n64_vector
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
    movq	%r9, %rbx
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rdi, %r14
    movq	%rsi, %rdi
    callq	_asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	LBB2_3
## %bb.1:                               ## %next.180
    movq	%r14, 16(%rsp)                  ## 8-byte Spill
    movzbl	1(%r15), %eax
    movb	%al, 7(%rsp)                    ## 1-byte Spill
    movq	8(%rbp), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    leaq	8192(%rbx), %rdx
    leaq	8224(%rbx), %r14
    movq	%r12, %r15
    leaq	12320(%rbx), %r12
    movq	$0, 8192(%rbx)
    leaq	_n64_symbol_slot(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rcx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	112(%rsp), %r14
    movq	%r12, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    je	LBB2_4
LBB2_2:
    movl	$1, %ecx
LBB2_3:                                 ## %common.ret
    movl	%ecx, %eax
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_4:                                 ## %next.214
    movq	%r15, %r12
    movq	%rbp, 24(%rsp)                  ## 8-byte Spill
    leaq	12320(%rbx), %rbp
    leaq	8192(%rbx), %r15
    movq	8(%rsp), %r9                    ## 8-byte Reload
    movl	%r13d, %eax
    shrl	$8, %eax
    movl	%r13d, %ecx
    shrl	$16, %ecx
    movq	%r13, %rdx
    shrq	$32, %rdx
    movq	%r13, %rsi
    shrq	$40, %rsi
    movq	%r13, %rdi
    shrq	$48, %rdi
    movq	%r13, %r8
    shrq	$56, %r8
    movd	%r13d, %xmm0
    shrl	$24, %r13d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r13d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movdqa	%xmm0, 32(%rsp)                 ## 16-byte Spill
    movq	%xmm0, 8192(%rbx)
    movq	$0, 8200(%rbx)
    leaq	_n64_plain_word(%rip), %rsi
    movzbl	7(%rsp), %eax                   ## 1-byte Folded Reload
    testb	%al, %al
    je	LBB2_8
## %bb.5:                               ## %next.6.i
    movq	16(%rsp), %rax                  ## 8-byte Reload
    addq	$-7, %rax
    cmpq	$4, %rax
    movq	%r9, %r13
    ja	LBB2_12
## %bb.6:                               ## %next.6.i
    leaq	LJTI2_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
LBB2_7:                                 ## %bb.words.i
    leaq	_n64_reverse_words(%rip), %rax
    leaq	_n64_word(%rip), %rcx
    jmp	LBB2_11
LBB2_8:
    movq	%r9, %r13
    jmp	LBB2_12
LBB2_9:                                 ## %bb.halves.i
    leaq	_n64_reverse_halves(%rip), %rax
    leaq	_n64_half(%rip), %rcx
    jmp	LBB2_11
LBB2_10:
    leaq	_n64_reverse_bytes(%rip), %rax
    leaq	_n64_byte(%rip), %rcx
LBB2_11:                                ## %bb.reversed.i
    movq	%rcx, 8208(%rbx)
    movq	%rax, 8216(%rbx)
    leaq	_n64_reverse_word(%rip), %rsi
LBB2_12:                                ## %n64_convert_word.exit
    movq	%rbx, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB2_2
## %bb.13:                              ## %next.240
    movq	$1, (%r15)
    leaq	_n64_symbol_slot(%rip), %rsi
    leaq	8224(%rbx), %r13
    movq	%r13, %rdi
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%r13, %rdi
    movq	%rbp, %rsi
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB2_2
## %bb.16:                              ## %next.214.1
    movdqa	32(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 8192(%rbx)
    movq	$1, 8200(%rbx)
    leaq	_n64_plain_word(%rip), %rsi
    cmpb	$0, 7(%rsp)                     ## 1-byte Folded Reload
    je	LBB2_20
## %bb.17:                              ## %next.6.i.1
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    addq	$-7, %rcx
    cmpq	$4, %rcx
    movq	8(%rsp), %r14                   ## 8-byte Reload
    ja	LBB2_24
## %bb.18:                              ## %next.6.i.1
    leaq	LJTI2_1(%rip), %rax
    movslq	(%rax,%rcx,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
LBB2_19:                                ## %bb.words.i.1
    leaq	_n64_reverse_words(%rip), %rax
    leaq	_n64_word(%rip), %rcx
    jmp	LBB2_23
LBB2_20:
    movq	8(%rsp), %r14                   ## 8-byte Reload
    jmp	LBB2_24
LBB2_21:                                ## %bb.halves.i.1
    leaq	_n64_reverse_halves(%rip), %rax
    leaq	_n64_half(%rip), %rcx
    jmp	LBB2_23
LBB2_22:
    leaq	_n64_reverse_bytes(%rip), %rax
    leaq	_n64_byte(%rip), %rcx
LBB2_23:                                ## %bb.reversed.i.1
    movq	%rcx, 8208(%rbx)
    movq	%rax, 8216(%rbx)
    leaq	_n64_reverse_word(%rip), %rsi
LBB2_24:                                ## %n64_convert_word.exit.1
    movq	%rbx, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    movl	$1, %ecx
    je	LBB2_3
## %bb.25:                              ## %next.240.1
    leaq	_n64_pack_words(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	LBB2_3
    .cfi_endproc
    .p2align	2
    .data_region jt32
L2_0_set_10 = LBB2_10-LJTI2_0
L2_0_set_9 = LBB2_9-LJTI2_0
L2_0_set_7 = LBB2_7-LJTI2_0
L2_0_set_12 = LBB2_12-LJTI2_0
LJTI2_0:
    .long	L2_0_set_10
    .long	L2_0_set_9
    .long	L2_0_set_7
    .long	L2_0_set_12
    .long	L2_0_set_7
L2_1_set_22 = LBB2_22-LJTI2_1
L2_1_set_21 = LBB2_21-LJTI2_1
L2_1_set_19 = LBB2_19-LJTI2_1
L2_1_set_24 = LBB2_24-LJTI2_1
LJTI2_1:
    .long	L2_1_set_22
    .long	L2_1_set_21
    .long	L2_1_set_19
    .long	L2_1_set_24
    .long	L2_1_set_19
    .end_data_region
                                        ## -- End function
    .globl	_asmx_n64_parameter             ## -- Begin function asmx_n64_parameter
    .p2align	4
_asmx_n64_parameter:                    ## @asmx_n64_parameter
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %rbp
    movq	%rsi, %r12
    movq	%rdi, %r14
    leaq	8192(%r8), %r13
    testq	%rdx, %rdx
    je	LBB3_1
## %bb.2:                               ## %next.275
    leaq	_n64_comma(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    testb	$1, 2(%r15)
    je	LBB3_5
LBB3_4:                                 ## %next.290
    movq	%rbp, (%r13)
    leaq	_n64_parameter_padding(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
LBB3_5:                                 ## %bb.pair
    leaq	_n64_parameter_pair(%rip), %rsi
    movq	%r13, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movb	$0, 2(%r15)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_1:
    movq	%rbx, %rdi
    testb	$1, 2(%r15)
    jne	LBB3_4
    jmp	LBB3_5
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_n64_argument              ## -- Begin function asmx_n64_argument
    .p2align	4
_asmx_n64_argument:                     ## @asmx_n64_argument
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
    movq	%rcx, %r15
    movq	%rsi, %r13
    movq	%rdi, %r14
    leaq	8192(%r8), %r12
    testq	%rdx, %rdx
    je	LBB4_1
## %bb.2:                               ## %next.333
    leaq	_n64_comma(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    testb	$1, 2(%r15)
    je	LBB4_5
LBB4_4:                                 ## %next.348
    leaq	_n64_argument_padding(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
LBB4_5:                                 ## %bb.pair
    movq	%r13, 8192(%rbx)
    leaq	_n64_argument_pair(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movb	$0, 2(%r15)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB4_1:
    movq	%rbx, %rdi
    testb	$1, 2(%r15)
    jne	LBB4_4
    jmp	LBB4_5
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_n64_byte                       ## @n64_byte
_n64_byte:
    .asciz	"<8 x i8>"

    .globl	_n64_half                       ## @n64_half
_n64_half:
    .asciz	"<4 x i16>"

    .globl	_n64_word                       ## @n64_word
_n64_word:
    .asciz	"<2 x i32>"

    .globl	_n64_reverse_bytes              ## @n64_reverse_bytes
_n64_reverse_bytes:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	_n64_reverse_halves             ## @n64_reverse_halves
_n64_reverse_halves:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	_n64_reverse_words              ## @n64_reverse_words
_n64_reverse_words:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	_n64_plain_word                 ## @n64_plain_word
_n64_plain_word:
    .asciz	"  %mword.#0.#1 = add i64 #s, 0\n"

    .globl	_n64_reverse_word               ## @n64_reverse_word
_n64_reverse_word:
    .asciz	"  %mvec.#0.#1 = bitcast i64 #s to #c\n  %mrev.#0.#1 = shufflevector #c %mvec.#0.#1, #c poison, #d\n  %mword.#0.#1 = bitcast #c %mrev.#0.#1 to i64\n"

    .globl	_n64_symbol_slot                ## @n64_symbol_slot
_n64_symbol_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	_n64_extract_word               ## @n64_extract_word
_n64_extract_word:
    .asciz	"  %mraw.#0.#1 = extractvalue { i64, i64 } #s, #1\n"

    .globl	_n64_raw_operand                ## @n64_raw_operand
_n64_raw_operand:
    .asciz	"%mraw.#0.#1"

    .globl	_n64_named_operand              ## @n64_named_operand
_n64_named_operand:
    .asciz	"#s.#1"

    .globl	_n64_store_word                 ## @n64_store_word
_n64_store_word:
    .asciz	"  store i64 %mword.#0.#1, ptr %v.#s\n"

    .globl	_n64_pack_words                 ## @n64_pack_words
_n64_pack_words:
    .asciz	"  %firstword.#0 = insertvalue { i64, i64 } poison, i64 %mword.#0.0, 0\n  %out.#0 = insertvalue { i64, i64 } %firstword.#0, i64 %mword.#0.1, 1\n"

    .globl	_n64_comma                      ## @n64_comma
_n64_comma:
    .asciz	", "

    .globl	_n64_parameter_padding          ## @n64_parameter_padding
_n64_parameter_padding:
    .asciz	"i64 %padding.#0, "

    .globl	_n64_argument_padding           ## @n64_argument_padding
_n64_argument_padding:
    .asciz	"i64 undef, "

    .globl	_n64_parameter_pair             ## @n64_parameter_pair
_n64_parameter_pair:
    .asciz	"i64 inreg %a.#s.0, i64 inreg %a.#s.1"

    .globl	_n64_argument_pair              ## @n64_argument_pair
_n64_argument_pair:
    .asciz	"i64 inreg %mword.#0.0, i64 inreg %mword.#0.1"

.subsections_via_symbols
