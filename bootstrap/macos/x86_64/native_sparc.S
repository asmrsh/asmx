    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_sparc_register                 ## -- Begin function sparc_register
    .p2align	4
_sparc_register:                        ## @sparc_register
## %bb.0:                               ## %entry
    cmpb	$37, (%rdi)
    jne	LBB0_17
## %bb.1:                               ## %next.7
    cmpb	$0, 3(%rdi)
    jne	LBB0_17
## %bb.2:                               ## %next.15
    movzbl	2(%rdi), %ecx
    leaq	-48(%rcx), %rax
    cmpq	$7, %rax
    jbe	LBB0_3
LBB0_17:                                ## %bb.invalid
    xorl	%eax, %eax
    retq
LBB0_3:                                 ## %next.21
    movzbl	1(%rdi), %edx
    addl	$-103, %edx
    cmpl	$8, %edx
    ja	LBB0_17
## %bb.4:                               ## %next.21
    leaq	LJTI0_0(%rip), %rdi
    movslq	(%rdi,%rdx,4), %rdx
    addq	%rdi, %rdx
    jmpq	*%rdx
LBB0_5:                                 ## %bb.global
    testq	%rax, %rax
    je	LBB0_9
## %bb.6:                               ## %bb.global
    cmpl	$1, %eax
    jne	LBB0_17
## %bb.7:
    leaq	_sparc_g1(%rip), %rax
    retq
LBB0_12:                                ## %bb.local
    testq	%rsi, %rsi
    je	LBB0_17
## %bb.13:
    leaq	_sparc_local(%rip), %rcx
    jmp	LBB0_16
LBB0_10:                                ## %bb.incoming
    testq	%rsi, %rsi
    sete	%dl
    cmpb	$54, %cl
    setae	%cl
    orb	%dl, %cl
    jne	LBB0_17
## %bb.11:
    leaq	_sparc_out(%rip), %rcx
    jmp	LBB0_16
LBB0_14:                                ## %bb.outgoing
    cmpb	$53, %cl
    ja	LBB0_17
## %bb.15:                              ## %next.50
    testq	%rsi, %rsi
    leaq	_sparc_out(%rip), %rdx
    leaq	_sparc_window_out(%rip), %rcx
    cmoveq	%rdx, %rcx
LBB0_16:                                ## %bb.selected
    shlq	$3, %rax
    addq	%rcx, %rax
    retq
LBB0_9:                                 ## %bb.zero
    leaq	_sparc_zero(%rip), %rax
    retq
    .p2align	2
    .data_region jt32
L0_0_set_5 = LBB0_5-LJTI0_0
L0_0_set_17 = LBB0_17-LJTI0_0
L0_0_set_10 = LBB0_10-LJTI0_0
L0_0_set_12 = LBB0_12-LJTI0_0
L0_0_set_14 = LBB0_14-LJTI0_0
LJTI0_0:
    .long	L0_0_set_5
    .long	L0_0_set_17
    .long	L0_0_set_10
    .long	L0_0_set_17
    .long	L0_0_set_17
    .long	L0_0_set_12
    .long	L0_0_set_17
    .long	L0_0_set_17
    .long	L0_0_set_14
    .end_data_region
                                        ## -- End function
    .globl	_sparc_operand                  ## -- Begin function sparc_operand
    .p2align	4
_sparc_operand:                         ## @sparc_operand
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$37, (%rdi)
    jne	LBB1_1
## %bb.3:                               ## %next.7.i
    cmpb	$0, 3(%rdi)
    jne	LBB1_18
## %bb.4:                               ## %next.15.i
    movzbl	2(%rdi), %ecx
    leaq	-48(%rcx), %rax
    cmpq	$7, %rax
    jbe	LBB1_5
LBB1_18:                                ## %bb.invalid.i
    xorl	%eax, %eax
    popq	%rbx
    retq
LBB1_1:                                 ## %next.71
    movq	%rdi, %rbx
    movq	%rdx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %rax
    popq	%rbx
    retq
LBB1_5:                                 ## %next.21.i
    movzbl	1(%rdi), %edx
    addl	$-103, %edx
    cmpl	$8, %edx
    ja	LBB1_18
## %bb.6:                               ## %next.21.i
    leaq	LJTI1_0(%rip), %rdi
    movslq	(%rdi,%rdx,4), %rdx
    addq	%rdi, %rdx
    jmpq	*%rdx
LBB1_7:                                 ## %bb.global.i
    cmpl	$1, %eax
    je	LBB1_8
## %bb.9:                               ## %bb.global.i
    testq	%rax, %rax
    jne	LBB1_18
## %bb.10:                              ## %bb.zero.i
    leaq	_sparc_zero(%rip), %rax
    popq	%rbx
    retq
LBB1_13:                                ## %bb.local.i
    testq	%rsi, %rsi
    je	LBB1_18
## %bb.14:
    leaq	_sparc_local(%rip), %rcx
    jmp	LBB1_17
LBB1_11:                                ## %bb.incoming.i
    testq	%rsi, %rsi
    sete	%dl
    cmpb	$54, %cl
    setae	%cl
    orb	%dl, %cl
    jne	LBB1_18
## %bb.12:
    leaq	_sparc_out(%rip), %rcx
    jmp	LBB1_17
LBB1_15:                                ## %bb.outgoing.i
    cmpb	$53, %cl
    ja	LBB1_18
## %bb.16:                              ## %next.50.i
    testq	%rsi, %rsi
    leaq	_sparc_out(%rip), %rdx
    leaq	_sparc_window_out(%rip), %rcx
    cmoveq	%rdx, %rcx
LBB1_17:                                ## %bb.selected.i
    shlq	$3, %rax
    addq	%rcx, %rax
    popq	%rbx
    retq
LBB1_8:
    leaq	_sparc_g1(%rip), %rax
    popq	%rbx
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L1_0_set_7 = LBB1_7-LJTI1_0
L1_0_set_18 = LBB1_18-LJTI1_0
L1_0_set_11 = LBB1_11-LJTI1_0
L1_0_set_13 = LBB1_13-LJTI1_0
L1_0_set_15 = LBB1_15-LJTI1_0
LJTI1_0:
    .long	L1_0_set_7
    .long	L1_0_set_18
    .long	L1_0_set_11
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_13
    .long	L1_0_set_18
    .long	L1_0_set_18
    .long	L1_0_set_15
    .end_data_region
                                        ## -- End function
    .globl	_sparc_memory_address           ## -- Begin function sparc_memory_address
    .p2align	4
_sparc_memory_address:                  ## @sparc_memory_address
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
    movq	(%rdi), %r8
    movzbl	3(%r8), %eax
    cmpq	$1, %rsi
    jne	LBB2_8
## %bb.1:                               ## %next.100
    testb	%al, %al
    je	LBB2_23
## %bb.2:                               ## %next.100
    movzbl	%al, %esi
    cmpl	$45, %esi
    je	LBB2_4
## %bb.3:                               ## %next.100
    cmpl	$43, %esi
    jne	LBB2_111
LBB2_4:                                 ## %next.111
    leaq	3(%r8), %rdi
    movb	$0, 3(%r8)
    cmpb	$37, (%r8)
    jne	LBB2_6
## %bb.5:                               ## %next.15.i
    movzbl	2(%r8), %esi
    leaq	-48(%rsi), %rbx
    cmpq	$7, %rbx
    jbe	LBB2_30
LBB2_6:                                 ## %bb.invalid.i
    xorl	%ebx, %ebx
LBB2_7:                                 ## %sparc_register.exit
    movb	%al, (%rdi)
    jmp	LBB2_15
LBB2_8:                                 ## %bb.spaced
    cmpb	$37, (%r8)
    jne	LBB2_11
## %bb.9:                               ## %next.7.i110
    testb	%al, %al
    jne	LBB2_11
## %bb.10:                              ## %next.15.i120
    movzbl	2(%r8), %eax
    leaq	-48(%rax), %rbx
    cmpq	$7, %rbx
    jbe	LBB2_36
LBB2_11:                                ## %bb.invalid.i108
    xorl	%ebx, %ebx
LBB2_12:                                ## %sparc_register.exit146
    movq	%rdi, %r8
    movq	8(%rdi), %rdi
    movzbl	(%rdi), %eax
    cmpl	$45, %eax
    je	LBB2_14
## %bb.13:                              ## %sparc_register.exit146
    cmpl	$43, %eax
    jne	LBB2_111
LBB2_14:                                ## %next.147
    cmpq	$2, %rsi
    jne	LBB2_20
LBB2_15:                                ## %bb.displacement
    cmpb	$43, %al
    jne	LBB2_44
## %bb.16:                              ## %bb.displacement
    movzbl	1(%rdi), %eax
    cmpb	$37, %al
    jne	LBB2_44
## %bb.17:
    incq	%rdi
    cmpb	$37, %al
    jne	LBB2_44
LBB2_18:                                ## %next.7.i153
    cmpb	$0, 3(%rdi)
    jne	LBB2_111
## %bb.41:                              ## %next.15.i163
    movzbl	2(%rdi), %r8d
    leaq	-48(%r8), %rsi
    cmpq	$7, %rsi
    ja	LBB2_111
## %bb.58:                              ## %next.21.i171
    movzbl	1(%rdi), %edi
    xorl	%eax, %eax
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	LBB2_112
## %bb.59:                              ## %next.21.i171
    leaq	LJTI2_2(%rip), %r9
    movslq	(%r9,%rdi,4), %rdi
    addq	%r9, %rdi
    jmpq	*%rdi
LBB2_60:                                ## %bb.global.i187
    cmpl	$1, %esi
    je	LBB2_110
## %bb.61:                              ## %bb.global.i187
    testq	%rsi, %rsi
    jne	LBB2_111
## %bb.62:                              ## %bb.zero.i188
    leaq	_sparc_zero(%rip), %rsi
    jmp	LBB2_103
LBB2_20:                                ## %next.151
    cmpb	$0, 1(%rdi)
    jne	LBB2_111
## %bb.27:                              ## %next.155
    movq	16(%r8), %rdi
    cmpb	$45, %al
    jne	LBB2_43
## %bb.28:                              ## %next.159
    movq	%rcx, %r14
    movq	%rcx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB2_111
## %bb.29:                              ## %next.166
    xorl	%eax, %eax
    movq	%r14, %rcx
    subq	(%r14), %rax
    jmp	LBB2_46
LBB2_23:                                ## %bb.bare
    cmpb	$37, (%r8)
    jne	LBB2_111
## %bb.24:                              ## %next.15.i77
    movzbl	2(%r8), %esi
    leaq	-48(%rsi), %rbx
    cmpq	$7, %rbx
    ja	LBB2_111
## %bb.53:                              ## %next.21.i85
    movzbl	1(%r8), %edi
    xorl	%eax, %eax
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	LBB2_112
## %bb.54:                              ## %next.21.i85
    leaq	LJTI2_3(%rip), %r8
    movslq	(%r8,%rdi,4), %rdi
    addq	%r8, %rdi
    jmpq	*%rdi
LBB2_55:                                ## %bb.global.i101
    cmpl	$1, %ebx
    je	LBB2_105
## %bb.56:                              ## %bb.global.i101
    testq	%rbx, %rbx
    jne	LBB2_111
## %bb.57:                              ## %bb.zero.i102
    leaq	_sparc_zero(%rip), %rsi
    movq	%rsi, %rbx
    jmp	LBB2_107
LBB2_30:                                ## %next.21.i
    movzbl	1(%r8), %r8d
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	LBB2_6
## %bb.31:                              ## %next.21.i
    leaq	LJTI2_1(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
LBB2_32:                                ## %bb.global.i
    cmpl	$1, %ebx
    je	LBB2_94
## %bb.33:                              ## %bb.global.i
    testq	%rbx, %rbx
    jne	LBB2_6
## %bb.34:                              ## %bb.zero.i
    leaq	_sparc_zero(%rip), %rbx
    jmp	LBB2_7
LBB2_36:                                ## %next.21.i128
    movzbl	1(%r8), %r8d
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	LBB2_11
## %bb.37:                              ## %next.21.i128
    leaq	LJTI2_0(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
LBB2_38:                                ## %bb.global.i144
    cmpl	$1, %ebx
    je	LBB2_95
## %bb.39:                              ## %bb.global.i144
    testq	%rbx, %rbx
    jne	LBB2_11
## %bb.40:                              ## %bb.zero.i145
    leaq	_sparc_zero(%rip), %rbx
    jmp	LBB2_12
LBB2_43:                                ## %next.155.bb.index_operand_crit_edge
    movzbl	(%rdi), %eax
    cmpb	$37, %al
    je	LBB2_18
LBB2_44:                                ## %bb.immediate
    movq	%rcx, %r14
    movq	%rcx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB2_111
## %bb.45:                              ## %next.189
    movq	%r14, %rcx
    movq	(%r14), %rax
LBB2_46:                                ## %bb.number_range
    leaq	-4096(%rax), %rdx
    cmpq	$-8192, %rdx                    ## imm = 0xE000
    jb	LBB2_111
## %bb.49:                              ## %next.213
    movq	%rax, 24(%rcx)
    testq	%rbx, %rbx
    je	LBB2_111
## %bb.50:
    movl	$2, %eax
    movl	$16, %edx
LBB2_51:                                ## %common.ret.sink.split
    movq	%rbx, (%rcx,%rdx)
    jmp	LBB2_112
LBB2_63:                                ## %bb.local.i
    testq	%rdx, %rdx
    je	LBB2_6
## %bb.64:
    leaq	_sparc_local(%rip), %rsi
    jmp	LBB2_70
LBB2_65:                                ## %bb.incoming.i
    testq	%rdx, %rdx
    je	LBB2_6
## %bb.66:                              ## %bb.incoming.i
    cmpb	$53, %sil
    ja	LBB2_6
## %bb.67:
    leaq	_sparc_out(%rip), %rsi
    jmp	LBB2_70
LBB2_68:                                ## %bb.outgoing.i
    cmpb	$53, %sil
    ja	LBB2_6
## %bb.69:                              ## %next.50.i
    testq	%rdx, %rdx
    leaq	_sparc_out(%rip), %r8
    leaq	_sparc_window_out(%rip), %rsi
    cmoveq	%r8, %rsi
LBB2_70:                                ## %bb.selected.i
    shlq	$3, %rbx
    addq	%rsi, %rbx
    jmp	LBB2_7
LBB2_72:                                ## %bb.local.i138
    testq	%rdx, %rdx
    je	LBB2_11
## %bb.73:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB2_79
LBB2_74:                                ## %bb.incoming.i140
    testq	%rdx, %rdx
    je	LBB2_11
## %bb.75:                              ## %bb.incoming.i140
    cmpb	$53, %al
    ja	LBB2_11
## %bb.76:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB2_79
LBB2_77:                                ## %bb.outgoing.i130
    cmpb	$53, %al
    ja	LBB2_11
## %bb.78:                              ## %next.50.i132
    testq	%rdx, %rdx
    leaq	_sparc_out(%rip), %r8
    leaq	_sparc_window_out(%rip), %rax
    cmoveq	%r8, %rax
LBB2_79:                                ## %bb.selected.i135
    shlq	$3, %rbx
    addq	%rax, %rbx
    jmp	LBB2_12
LBB2_80:                                ## %bb.local.i95
    testq	%rdx, %rdx
    je	LBB2_111
## %bb.81:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB2_97
LBB2_82:                                ## %bb.incoming.i97
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	LBB2_112
## %bb.83:                              ## %bb.incoming.i97
    cmpb	$53, %sil
    ja	LBB2_112
## %bb.84:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB2_97
LBB2_85:                                ## %bb.outgoing.i87
    cmpb	$53, %sil
    ja	LBB2_111
## %bb.96:                              ## %next.50.i89
    testq	%rdx, %rdx
    leaq	_sparc_out(%rip), %rdx
    leaq	_sparc_window_out(%rip), %rax
    cmoveq	%rdx, %rax
LBB2_97:                                ## %sparc_register.exit103
    shlq	$3, %rbx
    addq	%rax, %rbx
    jne	LBB2_106
    jmp	LBB2_111
LBB2_87:                                ## %bb.local.i181
    testq	%rdx, %rdx
    je	LBB2_111
## %bb.88:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB2_102
LBB2_89:                                ## %bb.incoming.i183
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	LBB2_112
## %bb.90:                              ## %bb.incoming.i183
    cmpb	$53, %r8b
    ja	LBB2_112
## %bb.91:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB2_102
LBB2_92:                                ## %bb.outgoing.i173
    cmpb	$53, %r8b
    jbe	LBB2_101
LBB2_111:
    xorl	%eax, %eax
LBB2_112:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
LBB2_94:
    leaq	_sparc_g1(%rip), %rbx
    jmp	LBB2_7
LBB2_95:
    leaq	_sparc_g1(%rip), %rbx
    jmp	LBB2_12
LBB2_101:                               ## %next.50.i175
    testq	%rdx, %rdx
    leaq	_sparc_out(%rip), %rdx
    leaq	_sparc_window_out(%rip), %rax
    cmoveq	%rdx, %rax
LBB2_102:                               ## %bb.selected.i178
    shlq	$3, %rsi
    addq	%rax, %rsi
LBB2_103:                               ## %sparc_register.exit189
    xorl	%eax, %eax
    testq	%rsi, %rsi
    je	LBB2_112
## %bb.104:                             ## %sparc_register.exit189
    testq	%rbx, %rbx
    jne	LBB2_107
    jmp	LBB2_112
LBB2_105:
    leaq	_sparc_g1(%rip), %rbx
LBB2_106:                               ## %next.224
    leaq	_sparc_zero(%rip), %rsi
LBB2_107:                               ## %next.224
    movq	%rbx, 16(%rcx)
    movl	$1, %eax
    movl	$24, %edx
    movq	%rsi, %rbx
    jmp	LBB2_51
LBB2_110:
    leaq	_sparc_g1(%rip), %rsi
    jmp	LBB2_103
    .cfi_endproc
    .p2align	2
    .data_region jt32
L2_0_set_38 = LBB2_38-LJTI2_0
L2_0_set_11 = LBB2_11-LJTI2_0
L2_0_set_74 = LBB2_74-LJTI2_0
L2_0_set_72 = LBB2_72-LJTI2_0
L2_0_set_77 = LBB2_77-LJTI2_0
LJTI2_0:
    .long	L2_0_set_38
    .long	L2_0_set_11
    .long	L2_0_set_74
    .long	L2_0_set_11
    .long	L2_0_set_11
    .long	L2_0_set_72
    .long	L2_0_set_11
    .long	L2_0_set_11
    .long	L2_0_set_77
L2_1_set_32 = LBB2_32-LJTI2_1
L2_1_set_6 = LBB2_6-LJTI2_1
L2_1_set_65 = LBB2_65-LJTI2_1
L2_1_set_63 = LBB2_63-LJTI2_1
L2_1_set_68 = LBB2_68-LJTI2_1
LJTI2_1:
    .long	L2_1_set_32
    .long	L2_1_set_6
    .long	L2_1_set_65
    .long	L2_1_set_6
    .long	L2_1_set_6
    .long	L2_1_set_63
    .long	L2_1_set_6
    .long	L2_1_set_6
    .long	L2_1_set_68
L2_2_set_60 = LBB2_60-LJTI2_2
L2_2_set_112 = LBB2_112-LJTI2_2
L2_2_set_89 = LBB2_89-LJTI2_2
L2_2_set_87 = LBB2_87-LJTI2_2
L2_2_set_92 = LBB2_92-LJTI2_2
LJTI2_2:
    .long	L2_2_set_60
    .long	L2_2_set_112
    .long	L2_2_set_89
    .long	L2_2_set_112
    .long	L2_2_set_112
    .long	L2_2_set_87
    .long	L2_2_set_112
    .long	L2_2_set_112
    .long	L2_2_set_92
L2_3_set_55 = LBB2_55-LJTI2_3
L2_3_set_112 = LBB2_112-LJTI2_3
L2_3_set_82 = LBB2_82-LJTI2_3
L2_3_set_80 = LBB2_80-LJTI2_3
L2_3_set_85 = LBB2_85-LJTI2_3
LJTI2_3:
    .long	L2_3_set_55
    .long	L2_3_set_112
    .long	L2_3_set_82
    .long	L2_3_set_112
    .long	L2_3_set_112
    .long	L2_3_set_80
    .long	L2_3_set_112
    .long	L2_3_set_112
    .long	L2_3_set_85
    .end_data_region
                                        ## -- End function
    .globl	_sparc_memory                   ## -- Begin function sparc_memory
    .p2align	4
_sparc_memory:                          ## @sparc_memory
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
    leaq	-9(%rcx), %rax
    cmpq	$-3, %rax
    jb	LBB3_1
## %bb.2:                               ## %next.246
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, 40(%rsp)                  ## 8-byte Spill
    movq	%r8, 24(%rsp)                   ## 8-byte Spill
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	(%rdx), %rbp
    leaq	_sparc_memory_ops(%rip), %rsi
    movl	$7, %edx
    movq	%rbp, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB3_8
## %bb.3:                               ## %next.291
    movzbl	5(%rax), %r8d
    movzbl	6(%rax), %edx
    leaq	(,%r15,8), %r9
    cmpq	$2, %rdx
    leaq	-8(,%r15,8), %rbx
    movl	$8, %eax
    cmovbq	%rbx, %rax
    setb	%dil
    movq	(%rax,%r12), %r14
    cmpb	$37, (%r14)
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    jne	LBB3_6
## %bb.4:                               ## %next.7.i
    cmpb	$0, 3(%r14)
    jne	LBB3_6
## %bb.5:                               ## %next.15.i
    movzbl	2(%r14), %eax
    leaq	-48(%rax), %r13
    cmpq	$7, %r13
    jbe	LBB3_27
LBB3_6:                                 ## %bb.single_operand
    movq	%r9, 48(%rsp)                   ## 8-byte Spill
    movl	%edi, %r13d
    cmpb	$2, %dl
    leaq	_sparc_ld(%rip), %rax
    leaq	_sparc_st(%rip), %rsi
    cmovbq	%rax, %rsi
    movq	%rbp, %rdi
    movq	%r8, %rbp
    callq	_asmx_streq
    movq	%rbp, %rsi
    testq	%rax, %rax
    jne	LBB3_12
    jmp	LBB3_1
LBB3_8:                                 ## %bb.double_memory
    leaq	_sparc_ldd(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movq	%rax, %r14
    testq	%rax, %rax
    setne	%r13b
    je	LBB3_10
## %bb.9:
    xorl	%ecx, %ecx
    jmp	LBB3_11
LBB3_10:                                ## %next.269
    leaq	_sparc_std(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$2, %ecx
    testq	%rax, %rax
    je	LBB3_1
LBB3_11:                                ## %bb.direction.thread
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    leaq	(,%r15,8), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    testq	%r14, %r14
    leaq	-8(,%r15,8), %rcx
    movl	$8, %eax
    movq	%rcx, %rbx
    cmovneq	%rcx, %rax
    movq	(%rax,%r12), %r14
    movl	$64, %esi
LBB3_12:                                ## %bb.float_operand
    movq	%r14, %rdi
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	40(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rdx
    callq	_asmx_sparc_fp_register
    cmpq	$-1, %rax
    je	LBB3_1
## %bb.13:                              ## %next.333
    movq	%rax, %rbp
    testb	%r13b, %r13b
    je	LBB3_16
## %bb.14:
    leaq	_sparc_float_memory_value(%rip), %r13
    movb	$1, %dil
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB3_17
LBB3_16:                                ## %next.336
    leaq	_sparc_float_memory_value(%rip), %r13
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	%rbp, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    movq	%r13, %r8
    callq	_asmx_sparc_float_read
    xorl	%edi, %edi
LBB3_17:                                ## %bb.operands
    movq	48(%rsp), %r9                   ## 8-byte Reload
LBB3_18:                                ## %bb.operands
    leaq	-24(%r9), %rcx
    addq	$-16, %r9
    testb	%dil, %dil
    movl	$16, %edx
    cmovneq	%r9, %rdx
    cmoveq	%rbx, %rcx
    movq	(%rdx,%r12), %rdx
    cmpb	$44, (%rdx)
    jne	LBB3_1
## %bb.19:                              ## %next.369
    movl	%edi, %edx
    xorb	$1, %dl
    movzbl	%dl, %edx
    shll	$4, %edx
    orq	$8, %rdx
    movq	(%rdx,%r12), %rsi
    cmpb	$91, (%rsi)
    jne	LBB3_1
## %bb.20:                              ## %next.378
    movq	(%rcx,%r12), %rcx
    cmpb	$93, (%rcx)
    jne	LBB3_1
## %bb.21:                              ## %next.387
    movl	%edi, 40(%rsp)                  ## 4-byte Spill
    movq	%rax, %rbx
    leaq	8(%r12,%rdx), %rdi
    addq	$-5, %r15
    movq	%r15, %rsi
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_sparc_memory_address
    testq	%rax, %rax
    je	LBB3_1
## %bb.22:                              ## %next.405
    testb	$2, 16(%rsp)                    ## 1-byte Folded Reload
    je	LBB3_44
## %bb.23:                              ## %next.405
    movq	8(%rsp), %r8                    ## 8-byte Reload
    cmpl	$8, %r8d
    movq	%rbx, %rdi
    je	LBB3_45
## %bb.24:                              ## %next.414
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%r8, %rcx
    movq	%rax, %rbx
    callq	_asmx_native_byte_swap
    movq	8(%rsp), %r8                    ## 8-byte Reload
    movq	%rax, %rdi
    movq	%rbx, %rax
    leaq	_sparc_endian_value(%rip), %r9
    jmp	LBB3_46
LBB3_27:                                ## %next.21.i
    movzbl	1(%r14), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	LBB3_6
## %bb.28:                              ## %next.21.i
    leaq	LJTI3_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    jmpq	*%rcx
LBB3_29:                                ## %bb.global.i
    cmpl	$1, %r13d
    je	LBB3_54
## %bb.30:                              ## %bb.global.i
    testq	%r13, %r13
    jne	LBB3_6
## %bb.31:                              ## %bb.zero.i
    leaq	_sparc_zero(%rip), %r13
    jmp	LBB3_55
LBB3_35:                                ## %bb.local.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_6
## %bb.36:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB3_42
LBB3_37:                                ## %bb.incoming.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_6
## %bb.38:                              ## %bb.incoming.i
    cmpb	$53, %al
    ja	LBB3_6
## %bb.39:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB3_42
LBB3_40:                                ## %bb.outgoing.i
    cmpb	$53, %al
    ja	LBB3_6
## %bb.41:                              ## %next.50.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    leaq	_sparc_out(%rip), %rcx
    leaq	_sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
LBB3_42:                                ## %sparc_register.exit
    shlq	$3, %r13
    addq	%rax, %r13
    jne	LBB3_55
    jmp	LBB3_6
LBB3_44:
    movq	%rbx, %rdi
    movq	8(%rsp), %r8                    ## 8-byte Reload
LBB3_45:                                ## %bb.emit
    movq	%r13, %r9
LBB3_46:                                ## %bb.emit
    leaq	_sparc_access_load(%rip), %rcx
    leaq	_sparc_access_store(%rip), %rdx
    movl	40(%rsp), %r13d                 ## 4-byte Reload
    testb	%r13b, %r13b
    cmovneq	%rcx, %rdx
    leaq	_sparc_access_load_immediate(%rip), %rcx
    leaq	_sparc_access_store_immediate(%rip), %rsi
    cmovneq	%rcx, %rsi
    cmpl	$2, %eax
    movq	%r8, (%r14)
    movq	%r9, %r15
    movq	%r9, 8(%r14)
    cmovneq	%rdx, %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %rbx
    callq	_asmx_render
    testb	%r13b, %r13b
    je	LBB3_61
## %bb.47:                              ## %next.454
    cmpl	$8, %ebx
    je	LBB3_49
## %bb.48:                              ## %next.457
    movq	%rbx, %rcx
    leaq	_sparc_memory_value(%rip), %rdx
    movq	%rax, %rdi
    movq	%r14, %rsi
    callq	_asmx_native_byte_swap
    leaq	_sparc_endian_value(%rip), %r8
    jmp	LBB3_50
LBB3_49:
    leaq	_sparc_memory_value(%rip), %r8
LBB3_50:                                ## %bb.extend
    movq	%r15, %rdi
    cmpq	$-1, %rbp
    je	LBB3_52
## %bb.51:                              ## %bb.result_float
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbp, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_sparc_float_write
    jmp	LBB3_61
LBB3_52:                                ## %next.471
    movl	%edi, %ecx
    shrl	$8, %ecx
    movd	%edi, %xmm0
    movl	%edi, %edx
    shrl	$16, %edx
    pinsrb	$1, %ecx, %xmm0
    movl	%edi, %ecx
    shrl	$24, %ecx
    movq	%rdi, %rsi
    shrq	$32, %rsi
    pinsrb	$2, %edx, %xmm0
    movq	%rdi, %rdx
    shrq	$40, %rdx
    pinsrb	$3, %ecx, %xmm0
    movq	%rdi, %rcx
    shrq	$48, %rcx
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edx, %xmm0
    pinsrb	$6, %ecx, %xmm0
    shrq	$56, %rdi
    pinsrb	$7, %edi, %xmm0
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB3_59
## %bb.53:                              ## %next.476
    movl	$64, %ecx
    subq	8(%rsp), %rcx                   ## 8-byte Folded Reload
    movq	%rcx, 8(%r14)
    leaq	_sparc_memory_extend(%rip), %rsi
    jmp	LBB3_60
LBB3_54:
    leaq	_sparc_g1(%rip), %r13
LBB3_55:                                ## %next.298
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	$-1, %rbp
    cmpb	$1, %dl
    movq	40(%rsp), %r14                  ## 8-byte Reload
    ja	LBB3_58
## %bb.56:                              ## %next.298
    cmpb	$48, (%r13)
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jne	LBB3_18
LBB3_1:
    xorl	%eax, %eax
LBB3_62:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_58:
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB3_18
LBB3_59:
    leaq	_sparc_memory_move(%rip), %rsi
LBB3_60:                                ## %bb.result
    movq	%xmm0, (%r14)
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%r8, %rcx
    callq	_asmx_render
LBB3_61:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB3_62
    .cfi_endproc
    .p2align	2
    .data_region jt32
L3_0_set_29 = LBB3_29-LJTI3_0
L3_0_set_6 = LBB3_6-LJTI3_0
L3_0_set_37 = LBB3_37-LJTI3_0
L3_0_set_35 = LBB3_35-LJTI3_0
L3_0_set_40 = LBB3_40-LJTI3_0
LJTI3_0:
    .long	L3_0_set_29
    .long	L3_0_set_6
    .long	L3_0_set_37
    .long	L3_0_set_6
    .long	L3_0_set_6
    .long	L3_0_set_35
    .long	L3_0_set_6
    .long	L3_0_set_6
    .long	L3_0_set_40
    .end_data_region
                                        ## -- End function
    .globl	_sparc_direct_call              ## -- Begin function sparc_direct_call
    .p2align	4
_sparc_direct_call:                     ## @sparc_direct_call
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
    cmpq	$2, %rcx
    setne	%al
    testq	%r9, %r9
    sete	%cl
    orb	%al, %cl
    jne	LBB4_23
## %bb.2:                               ## %next.520
    movq	%rsi, %rbx
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movq	8(%rdx), %r15
    movq	%r15, %rdi
    movq	%r8, %rsi
    callq	_asmx_get_native_call_signature
    testq	%rax, %rax
    je	LBB4_23
## %bb.3:                               ## %next.529
    movq	%rax, %r14
    cmpq	$2, 8(%rax)
    ja	LBB4_23
## %bb.6:                               ## %next.535
    movl	$16, %esi
    movq	%r14, %rdi
    callq	_asmx_native_word_contract
    testq	%rax, %rax
    je	LBB4_23
## %bb.7:                               ## %next.541
    movq	80(%rsp), %rdi
    movq	(%r14), %r13
    movq	16(%r14), %rax
    movq	%rax, %rbp
    andq	$-2, %rbp
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    testq	%rax, %rax
    setne	%al
    testq	%r13, %r13
    setne	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	LBB4_12
## %bb.8:                               ## %next.559.lr.ph
    xorl	%r12d, %r12d
    jmp	LBB4_10
    .p2align	4
LBB4_9:                                 ## %bb.next_prepared
                                        ##   in Loop: Header=BB4_10 Depth=1
    incq	%r12
    cmpq	%r12, %r13
    je	LBB4_12
LBB4_10:                                ## %next.559
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	24(%r14,%r12), %eax
    cmpb	$4, %al
    jb	LBB4_9
## %bb.11:                              ## %next.568
                                        ##   in Loop: Header=BB4_10 Depth=1
    movzbl	%al, %ecx
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_asmx_sparc_fp_call_argument
    movq	%rax, %rdi
    jmp	LBB4_9
LBB4_23:
    xorl	%eax, %eax
LBB4_24:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_12:                                ## %bb.call_format
    movq	%rbp, (%rsp)                    ## 8-byte Spill
    cmpq	$4, %rbp
    leaq	_sparc_call_float(%rip), %rax
    leaq	_sparc_call_value(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	8(%rsp), %r12                   ## 8-byte Reload
    cmpq	$6, %r12
    leaq	_sparc_call_void(%rip), %rsi
    cmovneq	%rcx, %rsi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    testq	%r13, %r13
    je	LBB4_18
## %bb.13:                              ## %next.605.lr.ph
    leaq	_sparc_window_out(%rip), %rbp
    xorl	%r15d, %r15d
    jmp	LBB4_15
    .p2align	4
LBB4_14:                                ## %bb.render_parameter
                                        ##   in Loop: Header=BB4_15 Depth=1
    movq	%rax, %rdi
    leaq	_sparc_call_argument(%rip), %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    incq	%r15
    addq	$8, %rbp
    cmpq	%r15, %r13
    je	LBB4_18
LBB4_15:                                ## %next.605
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rcx
    testq	%r12, %r12
    je	LBB4_14
## %bb.16:                              ## %next.607
                                        ##   in Loop: Header=BB4_15 Depth=1
    cmpb	$4, 24(%r14,%r15)
    movq	%rbp, %rcx
    jb	LBB4_14
## %bb.17:                              ## %bb.float_parameter
                                        ##   in Loop: Header=BB4_15 Depth=1
    movq	%r15, %rdi
    movq	%rax, %r12
    callq	_asmx_sparc_fp_call_name
    movq	%rax, %rcx
    movq	%r12, %rax
    movq	8(%rsp), %r12                   ## 8-byte Reload
    jmp	LBB4_14
LBB4_18:                                ## %bb.clobbers
    leaq	-7(%r12), %rcx
    cmpq	$-3, %rcx
    jb	LBB4_20
## %bb.19:                              ## %next.641
    leaq	_sparc_call_void_clobber(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB4_20:                                ## %bb.finish
    movq	(%rsp), %r14                    ## 8-byte Reload
    leaq	_sparc_call_clobbers(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	_asmx_sparc_float_clobbers
    cmpq	$4, %r14
    jne	LBB4_22
## %bb.21:                              ## %next.666
    xorl	%ecx, %ecx
    cmpq	$4, %r12
    setne	%cl
    shll	$5, %ecx
    addq	$32, %rcx
    leaq	_sparc_call_result(%rip), %r8
    movq	%rax, %rdi
    movq	%rbx, %rsi
    xorl	%edx, %edx
    callq	_asmx_sparc_float_write
LBB4_22:                                ## %bb.saved
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movb	$0, (%rax)
    movl	$6, %eax
    jmp	LBB4_24
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_metadata            ## -- Begin function asmx_sparc_metadata
    .p2align	4
_asmx_sparc_metadata:                   ## @asmx_sparc_metadata
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    leaq	_sparc_register_directive(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_2
## %bb.1:                               ## %bb.known
    popq	%rbx
    retq
LBB5_2:                                 ## %next.694
    leaq	_sparc_window_directive(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    jmp	_asmx_streq                     ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_sparc_stack_register           ## -- Begin function sparc_stack_register
    .p2align	4
_sparc_stack_register:                  ## @sparc_stack_register
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    leaq	_sparc_sp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_2
## %bb.1:                               ## %bb.known
    popq	%rbx
    retq
LBB6_2:                                 ## %next.711
    leaq	_sparc_o6(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    jmp	_asmx_streq                     ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_sparc_save_window              ## -- Begin function sparc_save_window
    .p2align	4
_sparc_save_window:                     ## @sparc_save_window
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
    xorl	%eax, %eax
    cmpq	$6, %r8
    setne	%al
    orq	%r9, %rax
    je	LBB7_1
LBB7_7:
    xorl	%eax, %eax
LBB7_8:                                 ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB7_1:                                 ## %next.732
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	%rcx, %r13
    movq	8(%rdx), %r15
    leaq	_sparc_sp(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB7_3
## %bb.2:                               ## %sparc_stack_register.exit
    leaq	_sparc_o6(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_7
LBB7_3:                                 ## %next.739
    movq	40(%r14), %r15
    leaq	_sparc_sp(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB7_5
## %bb.4:                               ## %sparc_stack_register.exit25
    leaq	_sparc_o6(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_7
LBB7_5:                                 ## %next.746
    movq	24(%r14), %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB7_7
## %bb.6:                               ## %next.755
    movq	(%rbx), %rax
    movl	%eax, %ecx
    andl	$15, %ecx
    addq	$175, %rax
    xorl	%edx, %edx
    cmpq	$-3921, %rax                    ## imm = 0xF0AF
    setb	%dl
    orq	%rcx, %rdx
    jne	LBB7_7
## %bb.9:                               ## %next.771
    movq	$1, 160(%r13)
    movb	$0, (%r12)
    movl	$1, %eax
    jmp	LBB7_8
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_restore             ## -- Begin function asmx_sparc_restore
    .p2align	4
_asmx_sparc_restore:                    ## @asmx_sparc_restore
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
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdx), %rdi
    leaq	_sparc_restore(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_7
## %bb.1:                               ## %next.792
    movb	$0, (%r15)
    cmpq	$1, %r13
    je	LBB8_41
## %bb.2:                               ## %next.792
    cmpq	$6, %r13
    jne	LBB8_7
## %bb.3:                               ## %next.802
    movq	40(%r12), %r13
    leaq	_sparc_g0_name(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_4
LBB8_41:                                ## %bb.restored
    movq	$0, 160(%rbx)
    movl	$1, %eax
    jmp	LBB8_42
LBB8_4:                                 ## %next.812
    leaq	_sparc_o0(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_7
## %bb.5:                               ## %next.820
    movq	8(%r12), %r13
    cmpb	$37, (%r13)
    jne	LBB8_6
## %bb.8:                               ## %next.7.i.i
    cmpb	$0, 3(%r13)
    jne	LBB8_7
## %bb.9:                               ## %next.15.i.i
    movzbl	2(%r13), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	LBB8_7
## %bb.10:                              ## %next.21.i.i
    movzbl	1(%r13), %esi
    xorl	%eax, %eax
    addl	$-103, %esi
    cmpl	$8, %esi
    ja	LBB8_42
## %bb.11:                              ## %next.21.i.i
    leaq	LJTI8_0(%rip), %rdi
    movslq	(%rdi,%rsi,4), %rsi
    addq	%rdi, %rsi
    jmpq	*%rsi
LBB8_12:                                ## %bb.global.i.i
    cmpl	$1, %ecx
    je	LBB8_13
## %bb.14:                              ## %bb.global.i.i
    testq	%rcx, %rcx
    jne	LBB8_7
## %bb.15:                              ## %bb.zero.i.i
    leaq	_sparc_zero(%rip), %r13
    jmp	LBB8_23
LBB8_6:                                 ## %next.71.i
    movq	%r13, %rdi
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB8_7
## %bb.22:                              ## %sparc_operand.exit
    testq	%r13, %r13
    je	LBB8_7
LBB8_23:                                ## %next.830
    movq	24(%r12), %r12
    cmpb	$37, (%r12)
    jne	LBB8_24
## %bb.25:                              ## %next.7.i.i35
    cmpb	$0, 3(%r12)
    jne	LBB8_7
## %bb.26:                              ## %next.15.i.i46
    movzbl	2(%r12), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	LBB8_7
## %bb.27:                              ## %next.21.i.i54
    movzbl	1(%r12), %esi
    xorl	%eax, %eax
    addl	$-103, %esi
    cmpl	$8, %esi
    ja	LBB8_42
## %bb.28:                              ## %next.21.i.i54
    leaq	LJTI8_1(%rip), %rdi
    movslq	(%rdi,%rsi,4), %rsi
    addq	%rdi, %rsi
    jmpq	*%rsi
LBB8_29:                                ## %bb.global.i.i65
    cmpl	$1, %ecx
    je	LBB8_30
## %bb.31:                              ## %bb.global.i.i65
    testq	%rcx, %rcx
    jne	LBB8_7
## %bb.32:                              ## %bb.zero.i.i66
    leaq	_sparc_zero(%rip), %r12
    jmp	LBB8_40
LBB8_24:                                ## %next.71.i30
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB8_7
## %bb.39:                              ## %sparc_operand.exit67
    testq	%r12, %r12
    je	LBB8_7
LBB8_40:                                ## %next.840
    movq	%r13, 16(%r14)
    movq	%r12, 24(%r14)
    leaq	_sparc_restore_add(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB8_41
LBB8_20:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB8_21
LBB8_16:                                ## %bb.incoming.i.i
    cmpb	$53, %dl
    ja	LBB8_7
## %bb.17:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB8_21
LBB8_18:                                ## %bb.outgoing.i.i
    cmpb	$53, %dl
    ja	LBB8_7
## %bb.19:
    leaq	_sparc_window_out(%rip), %rax
LBB8_21:                                ## %bb.selected.i.i
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %r13
    testq	%r13, %r13
    jne	LBB8_23
LBB8_7:
    xorl	%eax, %eax
LBB8_42:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB8_13:
    leaq	_sparc_g1(%rip), %r13
    jmp	LBB8_23
LBB8_37:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB8_38
LBB8_33:                                ## %bb.incoming.i.i63
    cmpb	$53, %dl
    ja	LBB8_7
## %bb.34:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB8_38
LBB8_35:                                ## %bb.outgoing.i.i56
    cmpb	$53, %dl
    ja	LBB8_7
## %bb.36:
    leaq	_sparc_window_out(%rip), %rax
LBB8_38:                                ## %bb.selected.i.i59
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %r12
    testq	%r12, %r12
    jne	LBB8_40
    jmp	LBB8_7
LBB8_30:
    leaq	_sparc_g1(%rip), %r12
    jmp	LBB8_40
    .cfi_endproc
    .p2align	2
    .data_region jt32
L8_0_set_12 = LBB8_12-LJTI8_0
L8_0_set_42 = LBB8_42-LJTI8_0
L8_0_set_16 = LBB8_16-LJTI8_0
L8_0_set_20 = LBB8_20-LJTI8_0
L8_0_set_18 = LBB8_18-LJTI8_0
LJTI8_0:
    .long	L8_0_set_12
    .long	L8_0_set_42
    .long	L8_0_set_16
    .long	L8_0_set_42
    .long	L8_0_set_42
    .long	L8_0_set_20
    .long	L8_0_set_42
    .long	L8_0_set_42
    .long	L8_0_set_18
L8_1_set_29 = LBB8_29-LJTI8_1
L8_1_set_42 = LBB8_42-LJTI8_1
L8_1_set_33 = LBB8_33-LJTI8_1
L8_1_set_37 = LBB8_37-LJTI8_1
L8_1_set_35 = LBB8_35-LJTI8_1
LJTI8_1:
    .long	L8_1_set_29
    .long	L8_1_set_42
    .long	L8_1_set_33
    .long	L8_1_set_42
    .long	L8_1_set_42
    .long	L8_1_set_37
    .long	L8_1_set_42
    .long	L8_1_set_42
    .long	L8_1_set_35
    .end_data_region
                                        ## -- End function
    .globl	_sparc_branch_operands          ## -- Begin function sparc_branch_operands
    .p2align	4
_sparc_branch_operands:                 ## @sparc_branch_operands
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
    movq	%r9, %r13
    movq	%r8, %rbp
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    movq	(%rdx), %rbx
    cmpq	$2, %rcx
    jne	LBB9_1
## %bb.39:                              ## %bb.jump
    leaq	_sparc_ba(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_41
## %bb.40:                              ## %next.1036
    leaq	_sparc_b(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_1
LBB9_41:                                ## %bb.jump_target
    movq	8(%r15), %rdi
    movq	(%rsp), %rax                    ## 8-byte Reload
    movb	$0, (%rax)
    leaq	_sparc_jump(%rip), %rbx
LBB9_42:                                ## %bb.label
    callq	_asmx_native_label
    testq	%rax, %rax
    je	LBB9_43
## %bb.45:                              ## %next.1054
    movq	80(%rsp), %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movl	$5, %ecx
    jmp	LBB9_44
LBB9_1:                                 ## %bb.conditional
    leaq	_sparc_branches(%rip), %rsi
    movl	$17, %edx
    movq	%rbx, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB9_43
## %bb.2:                               ## %next.881
    movq	%r14, 8(%rsp)                   ## 8-byte Spill
    movzbl	16(%rax), %r14d
    cmpq	$4, %r12
    jb	LBB9_7
## %bb.3:                               ## %next.893
    movq	8(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB9_7
## %bb.4:                               ## %next.901
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	16(%r15), %rbx
    leaq	_sparc_taken(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_6
## %bb.5:                               ## %next.911
    leaq	_sparc_not_taken(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_43
LBB9_6:                                 ## %bb.skip_hint
    addq	$16, %r15
    addq	$-2, %r12
    movq	16(%rsp), %rax                  ## 8-byte Reload
LBB9_7:                                 ## %bb.compare_register
    testb	$2, %r14b
    jne	LBB9_8
## %bb.27:                              ## %bb.compare_flags
    cmpb	$0, 40(%rbp)
    je	LBB9_43
## %bb.28:                              ## %next.943
    cmpq	$2, %r12
    jne	LBB9_29
LBB9_33:                                ## %bb.narrow_compare
    movq	%rax, %rbx
    testb	$1, %r14b
    leaq	_sparc_narrow_unsigned(%rip), %rax
    leaq	_sparc_narrow_signed(%rip), %rsi
    cmoveq	%rax, %rsi
    leaq	_sparc_cmp_left(%rip), %rax
    movq	8(%rsp), %r14                   ## 8-byte Reload
    movq	%rax, 16(%r14)
    leaq	_sparc_cmp_right(%rip), %rax
    movq	%rax, 24(%r14)
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    cmpq	$2, %r12
    jne	LBB9_34
## %bb.37:                              ## %bb.default_target
    addq	$8, %r15
    leaq	_sparc_narrow_left(%rip), %rdx
    leaq	_sparc_narrow_right(%rip), %rcx
    movq	%rbx, %rax
    jmp	LBB9_38
LBB9_8:                                 ## %next.925
    cmpq	$4, %r12
    jne	LBB9_43
## %bb.9:                               ## %next.929
    movq	8(%r15), %rcx
    cmpb	$37, (%rcx)
    jne	LBB9_43
## %bb.10:                              ## %next.7.i
    cmpb	$0, 3(%rcx)
    jne	LBB9_43
## %bb.11:                              ## %next.15.i
    movzbl	2(%rcx), %esi
    leaq	-48(%rsi), %rdx
    cmpq	$7, %rdx
    ja	LBB9_43
## %bb.12:                              ## %next.21.i
    movzbl	1(%rcx), %edi
    xorl	%ecx, %ecx
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	LBB9_44
## %bb.13:                              ## %next.21.i
    leaq	LJTI9_0(%rip), %r8
    movslq	(%r8,%rdi,4), %rdi
    addq	%r8, %rdi
    movq	8(%rsp), %r14                   ## 8-byte Reload
    jmpq	*%rdi
LBB9_14:                                ## %bb.global.i
    cmpl	$1, %edx
    je	LBB9_15
## %bb.16:                              ## %bb.global.i
    testq	%rdx, %rdx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    jne	LBB9_43
## %bb.17:                              ## %bb.zero.i
    leaq	_sparc_zero(%rip), %rcx
    movq	%rcx, %rdx
    jmp	LBB9_35
LBB9_29:                                ## %next.949
    cmpq	$4, %r12
    jne	LBB9_43
## %bb.30:                              ## %next.953
    movq	%rax, %r13
    movq	8(%r15), %rbx
    leaq	_sparc_xcc(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_32
## %bb.31:
    leaq	_sparc_cmp_left(%rip), %rdx
    leaq	_sparc_cmp_right(%rip), %rcx
    movq	%r13, %rax
    movq	8(%rsp), %r14                   ## 8-byte Reload
    movq	(%rsp), %rdi                    ## 8-byte Reload
    jmp	LBB9_35
LBB9_34:
    leaq	_sparc_narrow_left(%rip), %rdx
    leaq	_sparc_narrow_right(%rip), %rcx
    movq	%rbx, %rax
LBB9_35:                                ## %bb.explicit_target
    movq	16(%r15), %rsi
    cmpb	$44, (%rsi)
    jne	LBB9_43
## %bb.36:                              ## %next.1003
    addq	$24, %r15
LBB9_38:                                ## %bb.condition
    movq	(%r15), %rbx
    addq	$8, %rax
    movq	%rax, (%r14)
    movq	%rdx, 16(%r14)
    movq	%rcx, 24(%r14)
    leaq	_sparc_branch_condition(%rip), %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    leaq	_sparc_branch(%rip), %rbx
    jmp	LBB9_42
LBB9_32:                                ## %next.963
    leaq	_sparc_icc(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	%r13, %rax
    jne	LBB9_33
    jmp	LBB9_43
LBB9_21:                                ## %bb.local.i
    testq	%r13, %r13
    je	LBB9_43
## %bb.22:
    leaq	_sparc_local(%rip), %rcx
    jmp	LBB9_25
LBB9_18:                                ## %bb.incoming.i
    xorl	%ecx, %ecx
    testq	%r13, %r13
    je	LBB9_44
## %bb.19:                              ## %bb.incoming.i
    cmpb	$53, %sil
    ja	LBB9_44
## %bb.20:
    leaq	_sparc_out(%rip), %rcx
    jmp	LBB9_25
LBB9_23:                                ## %bb.outgoing.i
    cmpb	$53, %sil
    ja	LBB9_43
## %bb.24:                              ## %next.50.i
    testq	%r13, %r13
    leaq	_sparc_out(%rip), %rsi
    leaq	_sparc_window_out(%rip), %rcx
    cmoveq	%rsi, %rcx
LBB9_25:                                ## %sparc_register.exit
    shlq	$3, %rdx
    addq	%rcx, %rdx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    je	LBB9_43
## %bb.26:
    leaq	_sparc_zero(%rip), %rcx
    jmp	LBB9_35
LBB9_43:
    xorl	%ecx, %ecx
LBB9_44:                                ## %common.ret
    movq	%rcx, %rax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB9_15:
    leaq	_sparc_g1(%rip), %rdx
    leaq	_sparc_zero(%rip), %rcx
    movq	(%rsp), %rdi                    ## 8-byte Reload
    jmp	LBB9_35
    .cfi_endproc
    .p2align	2
    .data_region jt32
L9_0_set_14 = LBB9_14-LJTI9_0
L9_0_set_44 = LBB9_44-LJTI9_0
L9_0_set_18 = LBB9_18-LJTI9_0
L9_0_set_21 = LBB9_21-LJTI9_0
L9_0_set_23 = LBB9_23-LJTI9_0
LJTI9_0:
    .long	L9_0_set_14
    .long	L9_0_set_44
    .long	L9_0_set_18
    .long	L9_0_set_44
    .long	L9_0_set_44
    .long	L9_0_set_21
    .long	L9_0_set_44
    .long	L9_0_set_44
    .long	L9_0_set_23
    .end_data_region
                                        ## -- End function
    .globl	_asmx_lower_sparc               ## -- Begin function asmx_lower_sparc
    .p2align	4
_asmx_lower_sparc:                      ## @asmx_lower_sparc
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
    movq	%r8, %rbx
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdx), %r12
    movq	160(%r8), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    testq	%r9, %r9
    je	LBB10_1
LBB10_14:                               ## %bb.ordinary
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    callq	_asmx_lower_sparc_float
    testq	%rax, %rax
    jne	LBB10_6
## %bb.15:                              ## %next.1197
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	24(%rsp), %r8                   ## 8-byte Reload
    callq	_sparc_memory
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB10_6
## %bb.16:                              ## %next.1210
    movq	%r14, 16(%rsp)                  ## 8-byte Spill
    cmpq	$6, %rbp
    ja	LBB10_69
## %bb.17:                              ## %next.1210
    movl	$84, %eax
    btq	%rbp, %rax
    jae	LBB10_69
## %bb.18:                              ## %next.1224
    cmpq	$4, %rbp
    jne	LBB10_20
## %bb.19:                              ## %next.1226
    leaq	_sparc_cmp(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_20
## %bb.65:                              ## %bb.capture_compare
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB10_69
## %bb.66:                              ## %next.1448
    movq	8(%r13), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_sparc_operand
    testq	%rax, %rax
    je	LBB10_69
## %bb.67:                              ## %next.1459
    movq	%rax, %r14
    movq	24(%r13), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_sparc_operand
    testq	%rax, %rax
    je	LBB10_69
## %bb.68:                              ## %next.1470
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, 16(%rdx)
    movq	%rax, 24(%rdx)
    leaq	_sparc_cmp_capture(%rip), %rsi
    movq	%r15, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    movb	$1, 40(%rbx)
    jmp	LBB10_6
LBB10_1:                                ## %next.1078
    movq	%r13, 16(%rsp)                  ## 8-byte Spill
    movq	96(%rsp), %r13
    leaq	_sparc_save(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_2
## %bb.9:                               ## %bb.save
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbx, %rcx
    movq	%rbp, %r8
    movq	24(%rsp), %r9                   ## 8-byte Reload
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_sparc_save_window              ## TAILCALL
LBB10_2:                                ## %next.1086
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    cmpq	$1, %rbp
    jne	LBB10_10
## %bb.3:                               ## %next.1090
    leaq	_sparc_retl(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_4
## %bb.7:                               ## %bb.leaf_return
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    jne	LBB10_69
## %bb.8:
    movl	$3, %eax
    jmp	LBB10_6
LBB10_10:                               ## %bb.branch
    leaq	_sparc_call(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_11
## %bb.70:                              ## %bb.direct_call
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbp, %rcx
    movq	%rbx, %r8
    movq	24(%rsp), %r9                   ## 8-byte Reload
    callq	_sparc_direct_call
    jmp	LBB10_6
LBB10_20:                               ## %bb.result_operand
    movq	-8(%r13,%rbp,8), %rcx
    cmpb	$37, (%rcx)
    jne	LBB10_69
## %bb.21:                              ## %next.7.i
    cmpb	$0, 3(%rcx)
    jne	LBB10_69
## %bb.22:                              ## %next.15.i
    movzbl	2(%rcx), %eax
    leaq	-48(%rax), %rbx
    cmpq	$7, %rbx
    ja	LBB10_69
## %bb.23:                              ## %next.21.i
    movzbl	1(%rcx), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	LBB10_69
## %bb.24:                              ## %next.21.i
    leaq	LJTI10_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
LBB10_25:                               ## %bb.global.i
    cmpl	$1, %ebx
    je	LBB10_26
## %bb.27:                              ## %bb.global.i
    testq	%rbx, %rbx
    jne	LBB10_69
## %bb.28:                              ## %bb.zero.i
    leaq	_sparc_zero(%rip), %rbx
    jmp	LBB10_37
LBB10_4:                                ## %next.1098
    leaq	_sparc_ret(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_69
## %bb.5:                               ## %next.1098
    movl	$4, %eax
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    jne	LBB10_6
LBB10_69:                               ## %bb.invalid
    xorl	%eax, %eax
LBB10_6:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB10_11:                               ## %next.1135
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	32(%rsp), %r12                  ## 8-byte Reload
    movq	%r12, %r8
    callq	_asmx_sparc_float_branch
    testq	%rax, %rax
    movq	24(%rsp), %r9                   ## 8-byte Reload
    jne	LBB10_6
## %bb.12:                              ## %next.1148
    movq	%r12, (%rsp)
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	%rbx, %r8
    callq	_sparc_branch_operands
    testq	%rax, %rax
    jne	LBB10_6
## %bb.13:                              ## %next.1165
    movq	(%r13), %r12
    jmp	LBB10_14
LBB10_32:                               ## %bb.local.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    je	LBB10_69
## %bb.33:
    leaq	_sparc_local(%rip), %rax
    jmp	LBB10_36
LBB10_29:                               ## %bb.incoming.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    je	LBB10_69
## %bb.30:                              ## %bb.incoming.i
    cmpb	$53, %al
    ja	LBB10_69
## %bb.31:
    leaq	_sparc_out(%rip), %rax
    jmp	LBB10_36
LBB10_34:                               ## %bb.outgoing.i
    cmpb	$53, %al
    ja	LBB10_69
## %bb.35:                              ## %next.50.i
    cmpq	$0, 24(%rsp)                    ## 8-byte Folded Reload
    leaq	_sparc_out(%rip), %rcx
    leaq	_sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
LBB10_36:                               ## %sparc_register.exit
    shlq	$3, %rbx
    addq	%rax, %rbx
    jne	LBB10_37
    jmp	LBB10_69
LBB10_26:
    leaq	_sparc_g1(%rip), %rbx
LBB10_37:                               ## %next.1248
    movzbl	(%rbx), %r14d
    cmpq	$2, %rbp
    jne	LBB10_38
## %bb.52:                              ## %bb.clear
    leaq	_sparc_clr(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB10_69
## %bb.53:
    leaq	_sparc_zero(%rip), %rcx
LBB10_57:                               ## %bb.move
    cmpb	$48, %r14b
    jne	LBB10_58
LBB10_64:                               ## %bb.skip
    movb	$0, (%r15)
    jmp	LBB10_6
LBB10_38:                               ## %next.1254
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB10_69
## %bb.39:                              ## %next.1262
    movq	%rbx, 32(%rsp)                  ## 8-byte Spill
    cmpq	$4, %rbp
    jne	LBB10_40
## %bb.54:                              ## %bb.two_operands
    leaq	_sparc_sethi(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_55
## %bb.61:                              ## %bb.sethi
    movq	8(%r13), %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB10_69
## %bb.62:                              ## %next.1415
    cmpb	$48, %r14b
    jne	LBB10_71
## %bb.63:
    movl	$1, %eax
    jmp	LBB10_64
LBB10_58:                               ## %next.1390
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    leaq	8(%rdx), %rax
    leaq	_sparc_unary(%rip), %rsi
    movl	$16, %edi
LBB10_59:                               ## %bb.emit
    movq	%rbx, (%rax)
    movq	%rcx, (%rdx,%rdi)
    movq	%r15, %rdi
    xorl	%ecx, %ecx
LBB10_60:                               ## %common.ret
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB10_6
LBB10_40:                               ## %next.1264
    leaq	_sparc_operations(%rip), %rsi
    movl	$17, %edx
    movq	%r12, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB10_69
## %bb.41:                              ## %next.1273
    movq	%rax, %rbx
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB10_69
## %bb.42:                              ## %next.1281
    movq	8(%r13), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_sparc_operand
    testq	%rax, %rax
    je	LBB10_69
## %bb.43:                              ## %next.1292
    movq	%rax, %r12
    movq	24(%r13), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_sparc_operand
    testq	%rax, %rax
    je	LBB10_69
## %bb.44:                              ## %next.1303
    movq	%r15, %rdi
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	%r12, 16(%rcx)
    movq	%rax, 24(%rcx)
    movzbl	16(%rbx), %eax
    testl	%eax, %eax
    je	LBB10_47
## %bb.45:                              ## %next.1303
    cmpl	$2, %eax
    jne	LBB10_46
## %bb.48:                              ## %bb.divide
    leaq	_sparc_div_guard(%rip), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$48, %r14b
    jne	LBB10_50
## %bb.49:
    movl	$1, %eax
    jmp	LBB10_6
LBB10_55:                               ## %next.1369
    leaq	_sparc_mov(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_69
## %bb.56:                              ## %next.1377
    movq	8(%r13), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_sparc_operand
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB10_57
    jmp	LBB10_69
LBB10_71:                               ## %next.1417
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movl	(%rdx), %eax
    leal	(,%rax,4), %ecx
    movl	%eax, %esi
    shrl	$6, %esi
    pxor	%xmm0, %xmm0
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %esi, %xmm0
    shrl	$14, %eax
    pinsrb	$3, %eax, %xmm0
    movq	%xmm0, (%rdx)
    leaq	_sparc_high_value(%rip), %rsi
    movq	%r15, %rdi
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB10_60
LBB10_46:                               ## %next.1317
    leaq	_sparc_negate_rhs(%rip), %rsi
    movq	16(%rsp), %r15                  ## 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    leaq	_sparc_inverted(%rip), %rax
    movq	%rax, 24(%r15)
LBB10_47:                               ## %bb.binary
    cmpb	$48, %r14b
    movl	$1, %eax
    movq	%rdi, %r15
    je	LBB10_64
    jmp	LBB10_51
LBB10_50:
    movq	%rax, %r15
LBB10_51:                               ## %next.1343
    addq	$8, %rbx
    leaq	_sparc_binary(%rip), %rsi
    movl	$8, %edi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rdx, %rax
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB10_59
    .cfi_endproc
    .p2align	2
    .data_region jt32
L10_0_set_25 = LBB10_25-LJTI10_0
L10_0_set_69 = LBB10_69-LJTI10_0
L10_0_set_29 = LBB10_29-LJTI10_0
L10_0_set_32 = LBB10_32-LJTI10_0
L10_0_set_34 = LBB10_34-LJTI10_0
LJTI10_0:
    .long	L10_0_set_25
    .long	L10_0_set_69
    .long	L10_0_set_29
    .long	L10_0_set_69
    .long	L10_0_set_69
    .long	L10_0_set_32
    .long	L10_0_set_69
    .long	L10_0_set_69
    .long	L10_0_set_34
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_sparc_operations               ## @sparc_operations
_sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"

    .globl	_sparc_out                      ## @sparc_out
_sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"

    .globl	_sparc_window_out               ## @sparc_window_out
_sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"

    .globl	_sparc_local                    ## @sparc_local
_sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"

    .globl	_sparc_g1                       ## @sparc_g1
_sparc_g1:
    .asciz	"g1"

    .globl	_sparc_zero                     ## @sparc_zero
_sparc_zero:
    .asciz	"0"

    .globl	_sparc_sp                       ## @sparc_sp
_sparc_sp:
    .asciz	"%sp"

    .globl	_sparc_o6                       ## @sparc_o6
_sparc_o6:
    .asciz	"%o6"

    .globl	_sparc_o0                       ## @sparc_o0
_sparc_o0:
    .asciz	"%o0"

    .globl	_sparc_g0_name                  ## @sparc_g0_name
_sparc_g0_name:
    .asciz	"%g0"

    .globl	_sparc_save                     ## @sparc_save
_sparc_save:
    .asciz	"save"

    .globl	_sparc_restore                  ## @sparc_restore
_sparc_restore:
    .asciz	"restore"

    .globl	_sparc_retl                     ## @sparc_retl
_sparc_retl:
    .asciz	"retl"

    .globl	_sparc_ret                      ## @sparc_ret
_sparc_ret:
    .asciz	"ret"

    .globl	_sparc_mov                      ## @sparc_mov
_sparc_mov:
    .asciz	"mov"

    .globl	_sparc_clr                      ## @sparc_clr
_sparc_clr:
    .asciz	"clr"

    .globl	_sparc_sethi                    ## @sparc_sethi
_sparc_sethi:
    .asciz	"sethi"

    .globl	_sparc_register_directive       ## @sparc_register_directive
_sparc_register_directive:
    .asciz	".register"

    .globl	_sparc_window_directive         ## @sparc_window_directive
_sparc_window_directive:
    .asciz	".cfi_window_save"

    .globl	_sparc_binary                   ## @sparc_binary
_sparc_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_sparc_unary                    ## @sparc_unary
_sparc_unary:
    .asciz	"    mov #b, #c\n"

    .globl	_sparc_high_value               ## @sparc_high_value
_sparc_high_value:
    .asciz	"    mov #s, #0\n"

    .globl	_sparc_negate_rhs               ## @sparc_negate_rhs
_sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"

    .globl	_sparc_inverted                 ## @sparc_inverted
_sparc_inverted:
    .asciz	"__asmx_sparc_not"

    .globl	_sparc_div_guard                ## @sparc_div_guard
_sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"

    .globl	_sparc_restore_add              ## @sparc_restore_add
_sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"

    .globl	_sparc_cmp                      ## @sparc_cmp
_sparc_cmp:
    .asciz	"cmp"

    .globl	_sparc_icc                      ## @sparc_icc
_sparc_icc:
    .asciz	"%icc"

    .globl	_sparc_xcc                      ## @sparc_xcc
_sparc_xcc:
    .asciz	"%xcc"

    .globl	_sparc_ba                       ## @sparc_ba
_sparc_ba:
    .asciz	"ba"

    .globl	_sparc_b                        ## @sparc_b
_sparc_b:
    .asciz	"b"

    .globl	_sparc_taken                    ## @sparc_taken
_sparc_taken:
    .asciz	"pt"

    .globl	_sparc_not_taken                ## @sparc_not_taken
_sparc_not_taken:
    .asciz	"pn"

    .globl	_sparc_cmp_left                 ## @sparc_cmp_left
_sparc_cmp_left:
    .asciz	"__asmx_sparc_left"

    .globl	_sparc_cmp_right                ## @sparc_cmp_right
_sparc_cmp_right:
    .asciz	"__asmx_sparc_right"

    .globl	_sparc_cmp_capture              ## @sparc_cmp_capture
_sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"

    .globl	_sparc_narrow_signed            ## @sparc_narrow_signed
_sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"

    .globl	_sparc_narrow_unsigned          ## @sparc_narrow_unsigned
_sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"

    .globl	_sparc_narrow_left              ## @sparc_narrow_left
_sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"

    .globl	_sparc_narrow_right             ## @sparc_narrow_right
_sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"

    .globl	_sparc_branch_condition         ## @sparc_branch_condition
_sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"

    .globl	_sparc_branch                   ## @sparc_branch
_sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"

    .globl	_sparc_jump                     ## @sparc_jump
_sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_sparc_branches                 ## @sparc_branches
_sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"

    .globl	_sparc_memory_ops               ## @sparc_memory_ops
_sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"

    .globl	_sparc_access_load              ## @sparc_access_load
_sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"

    .globl	_sparc_access_store             ## @sparc_access_store
_sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"

    .globl	_sparc_access_load_immediate    ## @sparc_access_load_immediate
_sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"

    .globl	_sparc_access_store_immediate   ## @sparc_access_store_immediate
_sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"

    .globl	_sparc_memory_value             ## @sparc_memory_value
_sparc_memory_value:
    .asciz	"__asmx_sparc_memory"

    .globl	_sparc_endian_value             ## @sparc_endian_value
_sparc_endian_value:
    .asciz	"__asmx_endian_value"

    .globl	_sparc_memory_extend            ## @sparc_memory_extend
_sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"

    .globl	_sparc_memory_move              ## @sparc_memory_move
_sparc_memory_move:
    .asciz	"    mov #a, #s\n"

    .globl	_sparc_float_memory_value       ## @sparc_float_memory_value
_sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"

    .globl	_sparc_ld                       ## @sparc_ld
_sparc_ld:
    .asciz	"ld"

    .globl	_sparc_ldd                      ## @sparc_ldd
_sparc_ldd:
    .asciz	"ldd"

    .globl	_sparc_st                       ## @sparc_st
_sparc_st:
    .asciz	"st"

    .globl	_sparc_std                      ## @sparc_std
_sparc_std:
    .asciz	"std"

    .globl	_sparc_call                     ## @sparc_call
_sparc_call:
    .asciz	"call"

    .globl	_sparc_call_value               ## @sparc_call_value
_sparc_call_value:
    .asciz	"    call out0, #s"

    .globl	_sparc_call_void                ## @sparc_call_void
_sparc_call_void:
    .asciz	"    call_void #s"

    .globl	_sparc_call_float               ## @sparc_call_float
_sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"

    .globl	_sparc_call_result              ## @sparc_call_result
_sparc_call_result:
    .asciz	"__asmx_sparc_call_value"

    .globl	_sparc_call_argument            ## @sparc_call_argument
_sparc_call_argument:
    .asciz	", #s"

    .globl	_sparc_call_void_clobber        ## @sparc_call_void_clobber
_sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"

    .globl	_sparc_call_clobbers            ## @sparc_call_clobbers
_sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"

.subsections_via_symbols
