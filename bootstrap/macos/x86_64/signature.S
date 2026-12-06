    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_type                      ## -- Begin function asmx_type
    .p2align	4
_asmx_type:                             ## @asmx_type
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
    movq	%rdi, %r14
    movl	$1, %ebx
    leaq	_signature_types(%rip), %r15
    .p2align	4
LBB0_1:                                 ## %next.5
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_4
## %bb.2:                               ## %next.12
                                        ##   in Loop: Header=BB0_1 Depth=1
    incq	%rbx
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	LBB0_1
## %bb.3:
    xorl	%ebx, %ebx
LBB0_4:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_type_name                 ## -- Begin function asmx_type_name
    .p2align	4
_asmx_type_name:                        ## @asmx_type_name
## %bb.0:                               ## %entry
    leaq	-1(%rdi), %rcx
    xorl	%eax, %eax
    cmpq	$18, %rcx
    leaq	_signature_types(%rip), %rcx
    leaq	-8(%rcx,%rdi,8), %rcx
    cmovbq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_is_identifier             ## -- Begin function asmx_is_identifier
    .p2align	4
_asmx_is_identifier:                    ## @asmx_is_identifier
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
    movq	%rdi, %rbx
    movzbl	(%rdi), %edi
    callq	_asmx_character_classes
    testb	$2, %al
    jne	LBB2_2
## %bb.1:
    xorl	%r14d, %r14d
    jmp	LBB2_6
LBB2_2:                                 ## %bb.scan.preheader
    incq	%rbx
    xorl	%r14d, %r14d
    .p2align	4
LBB2_3:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    testb	%al, %al
    je	LBB2_4
## %bb.5:                               ## %next.51
                                        ##   in Loop: Header=BB2_3 Depth=1
    movzbl	%al, %edi
    callq	_asmx_character_classes
    incq	%rbx
    testb	$3, %al
    jne	LBB2_3
    jmp	LBB2_6
LBB2_4:
    movl	$1, %r14d
LBB2_6:                                 ## %common.ret
    movq	%r14, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_signature_skip          ## -- Begin function native_signature_skip
    .p2align	4
_native_signature_skip:                 ## @native_signature_skip
## %bb.0:                               ## %entry
    movq	%rdi, %rax
    jmp	LBB3_1
    .p2align	4
LBB3_3:                                 ## %next.74
                                        ##   in Loop: Header=BB3_1 Depth=1
    incq	%rax
LBB3_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    leal	-9(%rcx), %edx
    cmpl	$5, %edx
    jb	LBB3_3
## %bb.2:                               ## %bb.next
                                        ##   in Loop: Header=BB3_1 Depth=1
    cmpl	$32, %ecx
    je	LBB3_3
## %bb.4:                               ## %bb.done
    retq
                                        ## -- End function
    .globl	_native_signature_word          ## -- Begin function native_signature_word
    .p2align	4
_native_signature_word:                 ## @native_signature_word
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %r14
    movq	%rdi, %rbx
    movzbl	(%rdi), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_9
## %bb.1:                               ## %next.90.preheader
    movb	%bpl, (%r14)
    movzbl	1(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_10
## %bb.2:                               ## %next.90.1
    movb	%bpl, 1(%r14)
    movzbl	2(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_11
## %bb.3:                               ## %next.90.2
    movb	%bpl, 2(%r14)
    movzbl	3(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_12
## %bb.4:                               ## %next.90.3
    movb	%bpl, 3(%r14)
    movzbl	4(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_13
## %bb.5:                               ## %next.90.4
    movb	%bpl, 4(%r14)
    movzbl	5(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_14
## %bb.6:                               ## %next.90.5
    movb	%bpl, 5(%r14)
    movzbl	6(%rbx), %ebp
    movzbl	%bpl, %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_15
## %bb.7:                               ## %next.90.6
    movb	%bpl, 6(%r14)
    movzbl	7(%rbx), %edi
    callq	_asmx_character_classes
    testb	$3, %al
    je	LBB4_16
## %bb.8:
    xorl	%ebx, %ebx
    jmp	LBB4_18
LBB4_9:
    xorl	%eax, %eax
    jmp	LBB4_17
LBB4_10:
    incq	%rbx
    movl	$1, %eax
    jmp	LBB4_17
LBB4_11:
    addq	$2, %rbx
    movl	$2, %eax
    jmp	LBB4_17
LBB4_12:
    addq	$3, %rbx
    movl	$3, %eax
    jmp	LBB4_17
LBB4_13:
    addq	$4, %rbx
    movl	$4, %eax
    jmp	LBB4_17
LBB4_14:
    addq	$5, %rbx
    movl	$5, %eax
    jmp	LBB4_17
LBB4_15:
    addq	$6, %rbx
    movl	$6, %eax
    jmp	LBB4_17
LBB4_16:
    addq	$7, %rbx
    movl	$7, %eax
LBB4_17:                                ## %common.ret
    movb	$0, (%rax,%r14)
LBB4_18:                                ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_parse_native_contract     ## -- Begin function asmx_parse_native_contract
    .p2align	4
_asmx_parse_native_contract:            ## @asmx_parse_native_contract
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    jmp	LBB5_1
    .p2align	4
LBB5_3:                                 ## %next.74.i
                                        ##   in Loop: Header=BB5_1 Depth=1
    incq	%rdi
LBB5_1:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_3
## %bb.2:                               ## %bb.next.i
                                        ##   in Loop: Header=BB5_1 Depth=1
    cmpl	$32, %eax
    je	LBB5_3
## %bb.4:                               ## %native_signature_skip.exit
    movq	%r14, %rsi
    callq	_native_signature_word
    testq	%rax, %rax
    je	LBB5_38
## %bb.5:                               ## %next.5.i.preheader
    movq	%rax, %r15
    leaq	_signature_types(%rip), %r12
    movq	$-1, %rbp
    xorl	%r13d, %r13d
    .p2align	4
LBB5_6:                                 ## %next.5.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_8
## %bb.7:                               ## %next.12.i
                                        ##   in Loop: Header=BB5_6 Depth=1
    decq	%rbp
    cmpb	$0, 8(%r12)
    leaq	8(%r12), %r12
    jne	LBB5_6
    jmp	LBB5_39
LBB5_8:                                 ## %asmx_type.exit
    testq	%rbp, %rbp
    je	LBB5_38
## %bb.9:                               ## %next.127
    movq	%rbp, %rax
    negq	%rax
    negb	%bpl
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
    movzbl	%bpl, %r10d
    movd	%r10d, %xmm0
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %esi, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	%xmm0, 16(%rbx)
    jmp	LBB5_10
    .p2align	4
LBB5_41:                                ## %next.74.i37
                                        ##   in Loop: Header=BB5_10 Depth=1
    incq	%r15
LBB5_10:                                ## %bb.next.i32
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r15), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_41
## %bb.11:                              ## %bb.next.i32
                                        ##   in Loop: Header=BB5_10 Depth=1
    cmpl	$32, %eax
    je	LBB5_41
## %bb.12:                              ## %bb.next.i32
    cmpl	$40, %eax
    jne	LBB5_38
    .p2align	4
LBB5_13:                                ## %bb.next.i40.preheader
                                        ## =>This Inner Loop Header: Depth=1
    incq	%r15
    movzbl	(%r15), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_13
## %bb.14:                              ## %bb.next.i40
                                        ##   in Loop: Header=BB5_13 Depth=1
    cmpl	$32, %eax
    je	LBB5_13
## %bb.15:                              ## %bb.next.i40
    cmpl	$41, %eax
    jne	LBB5_16
## %bb.34:                              ## %bb.close.loopexit166
    xorl	%edx, %edx
    .p2align	4
LBB5_35:                                ## %bb.close
                                        ## =>This Inner Loop Header: Depth=1
    incq	%r15
    movzbl	(%r15), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_35
## %bb.36:                              ## %bb.next.i78
                                        ##   in Loop: Header=BB5_35 Depth=1
    cmpl	$32, %eax
    je	LBB5_35
## %bb.37:                              ## %bb.next.i78
    testl	%eax, %eax
    jne	LBB5_38
## %bb.40:                              ## %next.205
    movq	%rdx, (%rbx)
    movl	$1, %r13d
    jmp	LBB5_39
LBB5_16:                                ## %bb.parameter.preheader
    movq	$0, (%rsp)                      ## 8-byte Folded Spill
LBB5_18:                                ## %next.154
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB5_20 Depth 2
                                        ##     Child Loop BB5_25 Depth 2
                                        ##     Child Loop BB5_31 Depth 2
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_native_signature_word
    testq	%rax, %rax
    je	LBB5_38
## %bb.19:                              ## %next.5.i48.preheader
                                        ##   in Loop: Header=BB5_18 Depth=1
    movq	%rax, %r12
    movl	$1, %ebp
    leaq	_signature_types(%rip), %r15
    .p2align	4
LBB5_20:                                ## %next.5.i48
                                        ##   Parent Loop BB5_18 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_22
## %bb.21:                              ## %next.12.i54
                                        ##   in Loop: Header=BB5_20 Depth=2
    incq	%rbp
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    movl	$0, %r13d
    jne	LBB5_20
    jmp	LBB5_39
LBB5_22:                                ## %asmx_type.exit61
                                        ##   in Loop: Header=BB5_18 Depth=1
    testq	%rbp, %rbp
    je	LBB5_38
## %bb.23:                              ## %asmx_type.exit61
                                        ##   in Loop: Header=BB5_18 Depth=1
    movl	$0, %r13d
    cmpq	$6, %rbp
    je	LBB5_39
## %bb.24:                              ## %next.170
                                        ##   in Loop: Header=BB5_18 Depth=1
    movq	(%rsp), %rdx                    ## 8-byte Reload
    movb	%bpl, 24(%rbx,%rdx)
    incq	%rdx
    movq	%r12, %r15
    jmp	LBB5_25
    .p2align	4
LBB5_29:                                ## %next.74.i67
                                        ##   in Loop: Header=BB5_25 Depth=2
    incq	%r12
LBB5_25:                                ## %bb.next.i62
                                        ##   Parent Loop BB5_18 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    incq	%r15
    movzbl	(%r12), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_29
## %bb.26:                              ## %bb.next.i62
                                        ##   in Loop: Header=BB5_25 Depth=2
    cmpl	$32, %eax
    je	LBB5_29
## %bb.27:                              ## %bb.next.i62
                                        ##   in Loop: Header=BB5_18 Depth=1
    cmpl	$41, %eax
    je	LBB5_28
## %bb.30:                              ## %bb.next.i62
                                        ##   in Loop: Header=BB5_18 Depth=1
    cmpl	$44, %eax
    je	LBB5_31
    jmp	LBB5_38
    .p2align	4
LBB5_33:                                ## %bb.next.i70.backedge
                                        ##   in Loop: Header=BB5_31 Depth=2
    incq	%r15
LBB5_31:                                ## %bb.next.i70
                                        ##   Parent Loop BB5_18 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%r15), %eax
    leal	-9(%rax), %ecx
    cmpl	$5, %ecx
    jb	LBB5_33
## %bb.32:                              ## %bb.next.i70
                                        ##   in Loop: Header=BB5_31 Depth=2
    cmpl	$32, %eax
    je	LBB5_33
## %bb.17:                              ## %bb.parameter.loopexit
                                        ##   in Loop: Header=BB5_18 Depth=1
    movl	$0, %r13d
    movq	%rdx, (%rsp)                    ## 8-byte Spill
    cmpq	$8, %rdx
    jne	LBB5_18
    jmp	LBB5_39
LBB5_38:                                ## %common.ret.loopexit167
    xorl	%r13d, %r13d
LBB5_39:                                ## %common.ret
    movq	%r13, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_28:
    movq	%r12, %r15
    jmp	LBB5_35
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_word_contract      ## -- Begin function asmx_native_word_contract
    .p2align	4
_asmx_native_word_contract:             ## @asmx_native_word_contract
## %bb.0:                               ## %entry
    movq	16(%rdi), %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB6_44
## %bb.1:                               ## %next.216
    cmpq	$11, %rsi
    je	LBB6_17
## %bb.2:                               ## %next.216
    cmpq	$16, %rsi
    jne	LBB6_25
## %bb.3:                               ## %bb.sparc_result
    cmpq	$6, %rcx
    ja	LBB6_38
## %bb.4:                               ## %next.347
    movq	(%rdi), %rcx
    cmpq	$6, %rcx
    ja	LBB6_38
## %bb.5:                               ## %bb.sparc_parameter.preheader
    testq	%rcx, %rcx
    je	LBB6_44
## %bb.6:                               ## %next.358
    cmpb	$6, 24(%rdi)
    jae	LBB6_38
## %bb.7:                               ## %bb.sparc_parameter
    cmpq	$1, %rcx
    je	LBB6_44
## %bb.8:                               ## %next.358.1
    cmpb	$5, 25(%rdi)
    ja	LBB6_38
## %bb.9:                               ## %bb.sparc_parameter.1
    cmpq	$2, %rcx
    je	LBB6_44
## %bb.10:                              ## %next.358.2
    cmpb	$5, 26(%rdi)
    ja	LBB6_38
## %bb.11:                              ## %bb.sparc_parameter.2
    cmpq	$3, %rcx
    je	LBB6_44
## %bb.12:                              ## %next.358.3
    cmpb	$5, 27(%rdi)
    ja	LBB6_38
## %bb.13:                              ## %bb.sparc_parameter.3
    cmpq	$4, %rcx
    je	LBB6_44
## %bb.14:                              ## %next.358.4
    cmpb	$5, 28(%rdi)
    ja	LBB6_38
## %bb.15:                              ## %bb.sparc_parameter.4
    cmpq	$5, %rcx
    je	LBB6_44
## %bb.16:                              ## %next.358.5
    xorl	%eax, %eax
    cmpb	$6, 29(%rdi)
    setb	%al
    retq
LBB6_17:                                ## %bb.rv32_result
    xorl	%eax, %eax
    cmpq	$6, %rcx
    ja	LBB6_44
## %bb.18:                              ## %bb.rv32_result
    movl	$70, %edx
    btq	%rcx, %rdx
    jae	LBB6_44
## %bb.19:                              ## %next.276
    movq	(%rdi), %rcx
    testq	%rcx, %rcx
    je	LBB6_39
## %bb.20:                              ## %next.283.preheader
    addq	$24, %rdi
    xorl	%eax, %eax
    xorl	%edx, %edx
    .p2align	4
LBB6_21:                                ## %next.283
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %esi
    cmpb	$3, %sil
    ja	LBB6_44
## %bb.22:                              ## %next.292
                                        ##   in Loop: Header=BB6_21 Depth=1
    xorl	%r8d, %r8d
    cmpb	$1, %sil
    sete	%r8b
    leaq	1(%rdx,%r8), %rdx
    cmpq	$8, %rdx
    ja	LBB6_44
## %bb.23:                              ## %bb.rv32_parameter
                                        ##   in Loop: Header=BB6_21 Depth=1
    incq	%rdi
    decq	%rcx
    jne	LBB6_21
LBB6_39:
    movl	$1, %eax
    retq
LBB6_25:                                ## %next.224
    movq	%rsi, %rdx
    andq	$-2, %rdx
    cmpq	$14, %rdx
    jne	LBB6_36
## %bb.26:                              ## %bb.o32_result
    andq	$-5, %rcx
    cmpq	$2, %rcx
    jne	LBB6_38
## %bb.27:                              ## %next.314
    movq	(%rdi), %rcx
    cmpq	$4, %rcx
    ja	LBB6_38
## %bb.28:                              ## %bb.o32_parameter.preheader
    testq	%rcx, %rcx
    je	LBB6_44
## %bb.29:                              ## %next.325
    movzbl	24(%rdi), %edx
    andb	$-2, %dl
    cmpb	$2, %dl
    jne	LBB6_38
## %bb.30:                              ## %bb.o32_parameter
    cmpq	$1, %rcx
    je	LBB6_44
## %bb.31:                              ## %next.325.1
    movzbl	25(%rdi), %edx
    andb	$-2, %dl
    cmpb	$2, %dl
    jne	LBB6_38
## %bb.32:                              ## %bb.o32_parameter.1
    cmpq	$2, %rcx
    je	LBB6_44
## %bb.33:                              ## %next.325.2
    movzbl	26(%rdi), %eax
    andb	$-2, %al
    cmpb	$2, %al
    jne	LBB6_38
## %bb.34:                              ## %bb.o32_parameter.2
    movl	$1, %eax
    cmpq	$3, %rcx
    je	LBB6_44
## %bb.35:                              ## %next.325.3
    movzbl	27(%rdi), %ecx
    andb	$-2, %cl
    xorl	%eax, %eax
    cmpb	$2, %cl
    sete	%al
    retq
LBB6_36:                                ## %next.230
    cmpq	$3, %rsi
    ja	LBB6_38
## %bb.37:                              ## %next.234
    cmpq	$2, %rsi
    movl	$12, %edx
    movl	$6, %r8d
    cmoveq	%rdx, %r8
    cmpq	$1, %rsi
    movl	$18, %edx
    cmovneq	%r8, %rdx
    cmpq	%rdx, %rcx
    jbe	LBB6_40
LBB6_38:
    xorl	%eax, %eax
    retq
LBB6_40:                                ## %next.248
    movq	(%rdi), %rcx
    testq	%rcx, %rcx
    je	LBB6_44
## %bb.41:                              ## %next.255.preheader
    addq	$24, %rdi
    .p2align	4
LBB6_42:                                ## %next.255
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rdi)
    ja	LBB6_38
## %bb.43:                              ## %bb.parameter
                                        ##   in Loop: Header=BB6_42 Depth=1
    incq	%rdi
    decq	%rcx
    jne	LBB6_42
LBB6_44:                                ## %common.ret
    retq
                                        ## -- End function
    .globl	_asmx_native_extern_line        ## -- Begin function asmx_native_extern_line
    .p2align	4
_asmx_native_extern_line:               ## @asmx_native_extern_line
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    leaq	40(%rdx), %rcx
    leaq	_native_extern_open(%rip), %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	(%r14), %rbp
    movq	16(%r14), %r13
    testq	%rbp, %rbp
    je	LBB7_9
## %bb.1:                               ## %bb.type.peel
    testq	%r13, %r13
    je	LBB7_2
## %bb.3:                               ## %next.409.peel
    movzbl	24(%r14), %ecx
    leaq	-8(,%rcx,8), %rcx
    jmp	LBB7_4
LBB7_2:
    xorl	%ecx, %ecx
LBB7_4:                                 ## %bb.render.peel
    leaq	_signature_types(%rip), %rdx
    addq	%rdx, %rcx
    movq	$0, (%rbx)
    leaq	_native_extern_parameter(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    cmpq	$1, %rbp
    jne	LBB7_5
LBB7_9:                                 ## %bb.finish
    xorl	%ecx, %ecx
    subq	$1, %r13
    cmovaeq	%r13, %rcx
    leaq	_signature_types(%rip), %rdx
    leaq	(%rdx,%rcx,8), %rcx
    leaq	_native_extern_end(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_render                    ## TAILCALL
LBB7_5:                                 ## %bb.type.preheader
    addq	$25, %r14
    movl	$1, %r15d
    leaq	_native_extern_parameter(%rip), %r12
    jmp	LBB7_6
    .p2align	4
LBB7_8:                                 ## %bb.render
                                        ##   in Loop: Header=BB7_6 Depth=1
    leaq	_signature_types(%rip), %rdx
    addq	%rdx, %rcx
    movq	%r15, (%rbx)
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    incq	%r15
    incq	%r14
    cmpq	%r15, %rbp
    je	LBB7_9
LBB7_6:                                 ## %bb.type
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    leaq	_native_extern_comma(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$0, %ecx
    testq	%r13, %r13
    je	LBB7_8
## %bb.7:                               ## %next.409
                                        ##   in Loop: Header=BB7_6 Depth=1
    movzbl	(%r14), %ecx
    leaq	-8(,%rcx,8), %rcx
    jmp	LBB7_8
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_signature                 ## -- Begin function asmx_signature
    .p2align	4
_asmx_signature:                        ## @asmx_signature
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
    cmpq	$4, %rsi
    jb	LBB8_36
## %bb.1:                               ## %next.467
    movq	%rsi, %rbx
    movq	%rdx, %rbp
    movq	%rdi, %r12
    movq	8(%rdi), %r14
    movzbl	(%r14), %edi
    callq	_asmx_character_classes
    testb	$2, %al
    je	LBB8_36
## %bb.2:                               ## %bb.scan.i.preheader
    shlq	$3, %rbx
    leaq	1(%r14), %r13
    xorl	%r15d, %r15d
    .p2align	4
LBB8_3:                                 ## %bb.scan.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r13), %eax
    testb	%al, %al
    je	LBB8_5
## %bb.4:                               ## %next.51.i
                                        ##   in Loop: Header=BB8_3 Depth=1
    movzbl	%al, %edi
    callq	_asmx_character_classes
    incq	%r13
    testb	$3, %al
    jne	LBB8_3
    jmp	LBB8_37
LBB8_5:                                 ## %next.476
    movq	%r14, 16(%rbp)
    movq	16(%r12), %rdx
    cmpb	$40, (%rdx)
    jne	LBB8_36
## %bb.6:                               ## %next.487
    movq	%rbp, %rcx
    movq	%r12, %rax
    movq	24(%r12), %rdx
    cmpb	$41, (%rdx)
    jne	LBB8_8
## %bb.7:
    movl	$24, %r15d
    xorl	%edi, %edi
LBB8_29:                                ## %bb.result_type
    leaq	8(%r15), %rdx
    movl	$1, %r13d
    cmpq	%rbx, %rdx
    jne	LBB8_30
LBB8_38:                                ## %bb.valid
    movq	%rdi, (%rcx)
    movq	%r13, 8(%rcx)
    movl	$1, %r15d
    jmp	LBB8_37
LBB8_8:                                 ## %bb.parameter.preheader
    cmpq	$25, %rbx
    jb	LBB8_36
## %bb.9:                               ## %next.501.lr.ph
    leaq	24(%rcx), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movl	$24, %eax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	$0, (%rsp)                      ## 8-byte Folded Spill
LBB8_10:                                ## %next.501
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB8_12 Depth 2
                                        ##     Child Loop BB8_22 Depth 2
                                        ##     Child Loop BB8_18 Depth 2
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	(%rax,%r12), %r14
    movzbl	(%r14), %edi
    callq	_asmx_character_classes
    testb	$2, %al
    je	LBB8_36
## %bb.11:                              ## %bb.scan.i98.preheader
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	%r14, 16(%rsp)                  ## 8-byte Spill
    incq	%r14
    .p2align	4
LBB8_12:                                ## %bb.scan.i98
                                        ##   Parent Loop BB8_10 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%r14), %eax
    testb	%al, %al
    je	LBB8_13
## %bb.20:                              ## %next.51.i105
                                        ##   in Loop: Header=BB8_12 Depth=2
    movzbl	%al, %edi
    callq	_asmx_character_classes
    incq	%r14
    movl	$0, %r15d
    testb	$3, %al
    jne	LBB8_12
    jmp	LBB8_37
LBB8_13:                                ## %bb.duplicate.preheader
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%rax, %r14
    movq	24(%rsp), %r15                  ## 8-byte Reload
    testq	%rax, %rax
    movq	16(%rsp), %r13                  ## 8-byte Reload
    je	LBB8_14
LBB8_22:                                ## %next.514
                                        ##   Parent Loop BB8_10 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%r15), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_36
## %bb.21:                              ## %bb.duplicate
                                        ##   in Loop: Header=BB8_22 Depth=2
    addq	$16, %r15
    decq	%r14
    jne	LBB8_22
LBB8_14:                                ## %bb.parameter_type
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    leaq	8(%rsi), %r15
    cmpq	%rbx, %r15
    jae	LBB8_36
## %bb.15:                              ## %next.537
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	%rbp, %rcx
    movq	%r12, %rax
    movq	(%r15,%r12), %rdx
    movzbl	(%rdx), %edx
    movl	$1, %r14d
    cmpb	$58, %dl
    jne	LBB8_27
## %bb.16:                              ## %next.546
                                        ##   in Loop: Header=BB8_10 Depth=1
    leaq	16(%rsi), %rcx
    cmpq	%rbx, %rcx
    jae	LBB8_36
## %bb.17:                              ## %next.553
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	(%rcx,%rax), %rax
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    leaq	_signature_types(%rip), %r13
LBB8_18:                                ## %next.5.i
                                        ##   Parent Loop BB8_10 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_23
## %bb.19:                              ## %next.12.i
                                        ##   in Loop: Header=BB8_18 Depth=2
    incq	%r14
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    movl	$0, %r15d
    jne	LBB8_18
    jmp	LBB8_37
LBB8_23:                                ## %asmx_type.exit
                                        ##   in Loop: Header=BB8_10 Depth=1
    testq	%r14, %r14
    je	LBB8_36
## %bb.24:                              ## %asmx_type.exit
                                        ##   in Loop: Header=BB8_10 Depth=1
    movl	$0, %r15d
    cmpq	$6, %r14
    je	LBB8_37
## %bb.25:                              ## %next.565
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    addq	$24, %rsi
    cmpq	%rbx, %rsi
    jae	LBB8_36
## %bb.26:                              ## %next.572
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	%r12, %rax
    movq	(%rsi,%r12), %rcx
    movzbl	(%rcx), %edx
    movq	%rsi, %r15
    movq	%rbp, %rcx
    movq	16(%rsp), %r13                  ## 8-byte Reload
LBB8_27:                                ## %bb.append
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rdi, %rsi
    shlq	$4, %rsi
    movq	%r13, 24(%rcx,%rsi)
    movq	%r14, 32(%rcx,%rsi)
    incq	%rdi
    cmpb	$44, %dl
    jne	LBB8_28
## %bb.39:                              ## %next.601
                                        ##   in Loop: Header=BB8_10 Depth=1
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    addq	$8, %r15
    movq	%r15, 8(%rsp)                   ## 8-byte Spill
    movq	%r15, %rax
    movl	$0, %r15d
    cmpq	%rbx, %rax
    jb	LBB8_10
    jmp	LBB8_37
LBB8_30:                                ## %next.610
    leaq	24(%r15), %rcx
    cmpq	%rbx, %rcx
    jne	LBB8_36
## %bb.31:                              ## %next.617
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    movq	(%rdx,%rax), %rdi
    leaq	_signature_arrow(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_36
## %bb.32:                              ## %next.628
    movq	16(%r12,%r15), %rbx
    movl	$1, %r13d
    leaq	_signature_types(%rip), %r14
    xorl	%r15d, %r15d
LBB8_33:                                ## %next.5.i113
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_35
## %bb.34:                              ## %next.12.i119
                                        ##   in Loop: Header=BB8_33 Depth=1
    incq	%r13
    cmpb	$0, 8(%r14)
    leaq	8(%r14), %r14
    jne	LBB8_33
    jmp	LBB8_37
LBB8_35:                                ## %asmx_type.exit126
    testq	%r13, %r13
    movq	%rbp, %rcx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    jne	LBB8_38
LBB8_36:
    xorl	%r15d, %r15d
LBB8_37:                                ## %common.ret
    movq	%r15, %rax
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB8_28:                                ## %bb.append
    movzbl	%dl, %edx
    cmpl	$41, %edx
    je	LBB8_29
    jmp	LBB8_36
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_signature_types                ## @signature_types
_signature_types:
    .asciz	"u64\000\000\000\000\000u32\000\000\000\000\000ptr\000\000\000\000\000f32\000\000\000\000\000f64\000\000\000\000\000void\000\000\000\000i8x16\000\000\000i16x8\000\000\000i32x4\000\000\000i64x2\000\000\000f32x4\000\000\000f64x2\000\000\000i8x32\000\000\000i16x16\000\000i32x8\000\000\000i64x4\000\000\000f32x8\000\000\000f64x4\000\000\000\000\000\000\000\000\000\000"

    .globl	_signature_arrow                ## @signature_arrow
_signature_arrow:
    .asciz	"->"

    .globl	_native_extern_open             ## @native_extern_open
_native_extern_open:
    .asciz	".extern #s("

    .globl	_native_extern_comma            ## @native_extern_comma
_native_extern_comma:
    .asciz	", "

    .globl	_native_extern_parameter        ## @native_extern_parameter
_native_extern_parameter:
    .asciz	"arg#0:#s"

    .globl	_native_extern_end              ## @native_extern_end
_native_extern_end:
    .asciz	") -> #s\n"

.subsections_via_symbols
