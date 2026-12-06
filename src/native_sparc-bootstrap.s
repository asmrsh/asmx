    .att_syntax
    .file	"<stdin>"
    .text
    .globl	sparc_register                  # -- Begin function sparc_register
    .type	sparc_register,@function
sparc_register:                         # @sparc_register
# %bb.0:                                # %entry
    cmpb	$37, (%rdi)
    jne	.LBB0_18
# %bb.1:                                # %next.7
    cmpb	$0, 3(%rdi)
    jne	.LBB0_18
# %bb.2:                                # %next.15
    movzbl	2(%rdi), %ecx
    leaq	-48(%rcx), %rax
    cmpq	$7, %rax
    jbe	.LBB0_3
.LBB0_18:                               # %bb.invalid
    xorl	%eax, %eax
    retq
.LBB0_3:                                # %next.21
    movzbl	1(%rdi), %edx
    addl	$-103, %edx
    cmpl	$8, %edx
    ja	.LBB0_18
# %bb.4:                                # %next.21
    leaq	.LJTI0_0(%rip), %rdi
    movslq	(%rdi,%rdx,4), %rdx
    addq	%rdi, %rdx
    jmpq	*%rdx
.LBB0_5:                                # %bb.global
    testq	%rax, %rax
    je	.LBB0_9
# %bb.6:                                # %bb.global
    cmpl	$1, %eax
    jne	.LBB0_18
# %bb.7:
    movq	sparc_g1@GOTPCREL(%rip), %rax
    retq
.LBB0_12:                               # %bb.local
    testq	%rsi, %rsi
    je	.LBB0_18
# %bb.13:
    movq	sparc_local@GOTPCREL(%rip), %rcx
    jmp	.LBB0_17
.LBB0_10:                               # %bb.incoming
    testq	%rsi, %rsi
    sete	%dl
    cmpb	$54, %cl
    setae	%cl
    orb	%dl, %cl
    jne	.LBB0_18
    jmp	.LBB0_11
.LBB0_14:                               # %bb.outgoing
    cmpb	$53, %cl
    ja	.LBB0_18
# %bb.15:                               # %next.50
    testq	%rsi, %rsi
    jne	.LBB0_16
.LBB0_11:                               # %next.50
    movq	sparc_out@GOTPCREL(%rip), %rcx
    jmp	.LBB0_17
.LBB0_9:                                # %bb.zero
    movq	sparc_zero@GOTPCREL(%rip), %rax
    retq
.LBB0_16:
    movq	sparc_window_out@GOTPCREL(%rip), %rcx
.LBB0_17:                               # %bb.selected
    shlq	$3, %rax
    addq	%rcx, %rax
    retq
.Lfunc_end0:
    .size	sparc_register, .Lfunc_end0-sparc_register
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_18-.LJTI0_0
    .long	.LBB0_10-.LJTI0_0
    .long	.LBB0_18-.LJTI0_0
    .long	.LBB0_18-.LJTI0_0
    .long	.LBB0_12-.LJTI0_0
    .long	.LBB0_18-.LJTI0_0
    .long	.LBB0_18-.LJTI0_0
    .long	.LBB0_14-.LJTI0_0
                                        # -- End function
    .text
    .globl	sparc_operand                   # -- Begin function sparc_operand
    .type	sparc_operand,@function
sparc_operand:                          # @sparc_operand
    .cfi_startproc
# %bb.0:                                # %entry
    cmpb	$37, (%rdi)
    jne	.LBB1_1
# %bb.3:                                # %next.7.i
    cmpb	$0, 3(%rdi)
    jne	.LBB1_19
# %bb.4:                                # %next.15.i
    movzbl	2(%rdi), %ecx
    leaq	-48(%rcx), %rax
    cmpq	$7, %rax
    jbe	.LBB1_5
.LBB1_19:                               # %bb.invalid.i
    xorl	%eax, %eax
    retq
.LBB1_1:                                # %next.71
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    cmoveq	%rax, %rbx
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    retq
.LBB1_5:                                # %next.21.i
    movzbl	1(%rdi), %edx
    addl	$-103, %edx
    cmpl	$8, %edx
    ja	.LBB1_19
# %bb.6:                                # %next.21.i
    leaq	.LJTI1_0(%rip), %rdi
    movslq	(%rdi,%rdx,4), %rdx
    addq	%rdi, %rdx
    jmpq	*%rdx
.LBB1_7:                                # %bb.global.i
    cmpl	$1, %eax
    je	.LBB1_8
# %bb.9:                                # %bb.global.i
    testq	%rax, %rax
    jne	.LBB1_19
# %bb.10:                               # %bb.zero.i
    movq	sparc_zero@GOTPCREL(%rip), %rax
    retq
.LBB1_13:                               # %bb.local.i
    testq	%rsi, %rsi
    je	.LBB1_19
# %bb.14:
    movq	sparc_local@GOTPCREL(%rip), %rcx
    jmp	.LBB1_18
.LBB1_11:                               # %bb.incoming.i
    testq	%rsi, %rsi
    sete	%dl
    cmpb	$54, %cl
    setae	%cl
    orb	%dl, %cl
    jne	.LBB1_19
    jmp	.LBB1_12
.LBB1_15:                               # %bb.outgoing.i
    cmpb	$53, %cl
    ja	.LBB1_19
# %bb.16:                               # %next.50.i
    testq	%rsi, %rsi
    jne	.LBB1_17
.LBB1_12:                               # %next.50.i
    movq	sparc_out@GOTPCREL(%rip), %rcx
    jmp	.LBB1_18
.LBB1_8:
    movq	sparc_g1@GOTPCREL(%rip), %rax
    retq
.LBB1_17:
    movq	sparc_window_out@GOTPCREL(%rip), %rcx
.LBB1_18:                               # %bb.selected.i
    shlq	$3, %rax
    addq	%rcx, %rax
    retq
.Lfunc_end1:
    .size	sparc_operand, .Lfunc_end1-sparc_operand
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_7-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_13-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_19-.LJTI1_0
    .long	.LBB1_15-.LJTI1_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function sparc_memory_address
.LCPI2_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	sparc_memory_address
    .type	sparc_memory_address,@function
sparc_memory_address:                   # @sparc_memory_address
    .cfi_startproc
# %bb.0:                                # %entry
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
    jne	.LBB2_8
# %bb.1:                                # %next.100
    testb	%al, %al
    je	.LBB2_23
# %bb.2:                                # %next.100
    movzbl	%al, %esi
    cmpl	$45, %esi
    je	.LBB2_4
# %bb.3:                                # %next.100
    cmpl	$43, %esi
    jne	.LBB2_26
.LBB2_4:                                # %next.111
    leaq	3(%r8), %rdi
    movb	$0, 3(%r8)
    cmpb	$37, (%r8)
    jne	.LBB2_6
# %bb.5:                                # %next.15.i
    movzbl	2(%r8), %esi
    leaq	-48(%rsi), %rbx
    cmpq	$7, %rbx
    jbe	.LBB2_30
.LBB2_6:                                # %bb.invalid.i
    xorl	%ebx, %ebx
.LBB2_7:                                # %sparc_register.exit
    movb	%al, (%rdi)
    jmp	.LBB2_15
.LBB2_8:                                # %bb.spaced
    cmpb	$37, (%r8)
    jne	.LBB2_11
# %bb.9:                                # %next.7.i110
    testb	%al, %al
    jne	.LBB2_11
# %bb.10:                               # %next.15.i120
    movzbl	2(%r8), %eax
    leaq	-48(%rax), %rbx
    cmpq	$7, %rbx
    jbe	.LBB2_36
.LBB2_11:                               # %bb.invalid.i108
    xorl	%ebx, %ebx
.LBB2_12:                               # %sparc_register.exit146
    movq	%rdi, %r8
    movq	8(%rdi), %rdi
    movzbl	(%rdi), %eax
    cmpl	$45, %eax
    je	.LBB2_14
# %bb.13:                               # %sparc_register.exit146
    cmpl	$43, %eax
    jne	.LBB2_26
.LBB2_14:                               # %next.147
    cmpq	$2, %rsi
    jne	.LBB2_20
.LBB2_15:                               # %bb.displacement
    cmpb	$43, %al
    jne	.LBB2_44
# %bb.16:                               # %bb.displacement
    movzbl	1(%rdi), %eax
    cmpb	$37, %al
    jne	.LBB2_44
# %bb.17:
    incq	%rdi
    cmpb	$37, %al
    jne	.LBB2_44
.LBB2_18:                               # %next.7.i153
    cmpb	$0, 3(%rdi)
    jne	.LBB2_26
# %bb.41:                               # %next.15.i163
    movzbl	2(%rdi), %r8d
    leaq	-48(%r8), %rsi
    cmpq	$7, %rsi
    ja	.LBB2_26
# %bb.58:                               # %next.21.i171
    movzbl	1(%rdi), %edi
    xorl	%eax, %eax
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	.LBB2_115
# %bb.59:                               # %next.21.i171
    leaq	.LJTI2_2(%rip), %r9
    movslq	(%r9,%rdi,4), %rdi
    addq	%r9, %rdi
    jmpq	*%rdi
.LBB2_60:                               # %bb.global.i187
    cmpl	$1, %esi
    je	.LBB2_108
# %bb.61:                               # %bb.global.i187
    testq	%rsi, %rsi
    jne	.LBB2_26
# %bb.62:                               # %bb.zero.i188
    movq	sparc_zero@GOTPCREL(%rip), %rsi
    jmp	.LBB2_112
.LBB2_20:                               # %next.151
    cmpb	$0, 1(%rdi)
    jne	.LBB2_26
# %bb.27:                               # %next.155
    movq	16(%r8), %rdi
    cmpb	$45, %al
    jne	.LBB2_43
# %bb.28:                               # %next.159
    movq	%rcx, %r14
    movq	%rcx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB2_26
# %bb.29:                               # %next.166
    xorl	%eax, %eax
    movq	%r14, %rcx
    subq	(%r14), %rax
    jmp	.LBB2_46
.LBB2_23:                               # %bb.bare
    cmpb	$37, (%r8)
    jne	.LBB2_26
# %bb.24:                               # %next.15.i77
    movzbl	2(%r8), %esi
    leaq	-48(%rsi), %rbx
    cmpq	$7, %rbx
    ja	.LBB2_26
# %bb.53:                               # %next.21.i85
    movzbl	1(%r8), %edi
    xorl	%eax, %eax
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	.LBB2_115
# %bb.54:                               # %next.21.i85
    leaq	.LJTI2_3(%rip), %r8
    movslq	(%r8,%rdi,4), %rdi
    addq	%r8, %rdi
    jmpq	*%rdi
.LBB2_55:                               # %bb.global.i101
    cmpl	$1, %ebx
    je	.LBB2_101
# %bb.56:                               # %bb.global.i101
    testq	%rbx, %rbx
    jne	.LBB2_26
# %bb.57:                               # %bb.zero.i102
    movq	sparc_zero@GOTPCREL(%rip), %rsi
    movq	%rsi, %rbx
    jmp	.LBB2_114
.LBB2_30:                               # %next.21.i
    movzbl	1(%r8), %r8d
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	.LBB2_6
# %bb.31:                               # %next.21.i
    leaq	.LJTI2_1(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
.LBB2_32:                               # %bb.global.i
    cmpl	$1, %ebx
    je	.LBB2_90
# %bb.33:                               # %bb.global.i
    testq	%rbx, %rbx
    jne	.LBB2_6
# %bb.34:                               # %bb.zero.i
    movq	sparc_zero@GOTPCREL(%rip), %rbx
    jmp	.LBB2_7
.LBB2_36:                               # %next.21.i128
    movzbl	1(%r8), %r8d
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	.LBB2_11
# %bb.37:                               # %next.21.i128
    leaq	.LJTI2_0(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
.LBB2_38:                               # %bb.global.i144
    cmpl	$1, %ebx
    je	.LBB2_91
# %bb.39:                               # %bb.global.i144
    testq	%rbx, %rbx
    jne	.LBB2_11
# %bb.40:                               # %bb.zero.i145
    movq	sparc_zero@GOTPCREL(%rip), %rbx
    jmp	.LBB2_12
.LBB2_43:                               # %next.155.bb.index_operand_crit_edge
    movzbl	(%rdi), %eax
    cmpb	$37, %al
    je	.LBB2_18
.LBB2_44:                               # %bb.immediate
    movq	%rcx, %r14
    movq	%rcx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB2_26
# %bb.45:                               # %next.189
    movq	%r14, %rcx
    movq	(%r14), %rax
.LBB2_46:                               # %bb.number_range
    leaq	-4096(%rax), %rdx
    cmpq	$-8192, %rdx                    # imm = 0xE000
    jb	.LBB2_26
# %bb.49:                               # %next.213
    movd	%eax, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 24(%rcx)
    testq	%rbx, %rbx
    je	.LBB2_26
# %bb.50:
    movl	$2, %eax
    movl	$16, %edx
.LBB2_51:                               # %common.ret.sink.split
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rcx,%rdx)
    jmp	.LBB2_115
.LBB2_63:                               # %bb.local.i
    testq	%rdx, %rdx
    je	.LBB2_6
# %bb.64:
    movq	sparc_local@GOTPCREL(%rip), %rsi
    jmp	.LBB2_93
.LBB2_65:                               # %bb.incoming.i
    testq	%rdx, %rdx
    je	.LBB2_6
# %bb.66:                               # %bb.incoming.i
    cmpb	$53, %sil
    jbe	.LBB2_69
    jmp	.LBB2_6
.LBB2_67:                               # %bb.outgoing.i
    cmpb	$53, %sil
    ja	.LBB2_6
# %bb.68:                               # %next.50.i
    testq	%rdx, %rdx
    jne	.LBB2_92
.LBB2_69:                               # %next.50.i
    movq	sparc_out@GOTPCREL(%rip), %rsi
    jmp	.LBB2_93
.LBB2_71:                               # %bb.local.i138
    testq	%rdx, %rdx
    je	.LBB2_11
# %bb.72:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB2_98
.LBB2_73:                               # %bb.incoming.i140
    testq	%rdx, %rdx
    je	.LBB2_11
# %bb.74:                               # %bb.incoming.i140
    cmpb	$53, %al
    jbe	.LBB2_77
    jmp	.LBB2_11
.LBB2_75:                               # %bb.outgoing.i130
    cmpb	$53, %al
    ja	.LBB2_11
# %bb.76:                               # %next.50.i132
    testq	%rdx, %rdx
    jne	.LBB2_97
.LBB2_77:                               # %next.50.i132
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB2_98
.LBB2_78:                               # %bb.local.i95
    testq	%rdx, %rdx
    je	.LBB2_26
# %bb.79:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB2_105
.LBB2_80:                               # %bb.incoming.i97
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	.LBB2_115
# %bb.81:                               # %bb.incoming.i97
    cmpb	$53, %sil
    jbe	.LBB2_95
    jmp	.LBB2_115
.LBB2_82:                               # %bb.outgoing.i87
    cmpb	$53, %sil
    ja	.LBB2_26
# %bb.94:                               # %next.50.i89
    testq	%rdx, %rdx
    jne	.LBB2_104
.LBB2_95:                               # %next.50.i89
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB2_105
.LBB2_84:                               # %bb.local.i181
    testq	%rdx, %rdx
    je	.LBB2_26
# %bb.85:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB2_111
.LBB2_86:                               # %bb.incoming.i183
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	.LBB2_115
# %bb.87:                               # %bb.incoming.i183
    cmpb	$53, %r8b
    jbe	.LBB2_100
    jmp	.LBB2_115
.LBB2_88:                               # %bb.outgoing.i173
    cmpb	$53, %r8b
    ja	.LBB2_26
# %bb.99:                               # %next.50.i175
    testq	%rdx, %rdx
    jne	.LBB2_110
.LBB2_100:                              # %next.50.i175
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB2_111
.LBB2_90:
    movq	sparc_g1@GOTPCREL(%rip), %rbx
    jmp	.LBB2_7
.LBB2_91:
    movq	sparc_g1@GOTPCREL(%rip), %rbx
    jmp	.LBB2_12
.LBB2_92:
    movq	sparc_window_out@GOTPCREL(%rip), %rsi
.LBB2_93:                               # %bb.selected.i
    shlq	$3, %rbx
    addq	%rsi, %rbx
    jmp	.LBB2_7
.LBB2_97:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB2_98:                               # %bb.selected.i135
    shlq	$3, %rbx
    addq	%rax, %rbx
    jmp	.LBB2_12
.LBB2_101:
    movq	sparc_g1@GOTPCREL(%rip), %rbx
    movq	sparc_zero@GOTPCREL(%rip), %rsi
    jmp	.LBB2_114
.LBB2_104:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB2_105:                              # %sparc_register.exit103
    shlq	$3, %rbx
    addq	%rax, %rbx
    je	.LBB2_26
# %bb.106:
    movq	sparc_zero@GOTPCREL(%rip), %rsi
    jmp	.LBB2_114
.LBB2_26:
    xorl	%eax, %eax
.LBB2_115:                              # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.LBB2_108:
    .cfi_def_cfa_offset 32
    movq	sparc_g1@GOTPCREL(%rip), %rsi
    jmp	.LBB2_112
.LBB2_110:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB2_111:                              # %bb.selected.i178
    shlq	$3, %rsi
    addq	%rax, %rsi
.LBB2_112:                              # %sparc_register.exit189
    xorl	%eax, %eax
    testq	%rsi, %rsi
    je	.LBB2_115
# %bb.113:                              # %sparc_register.exit189
    testq	%rbx, %rbx
    je	.LBB2_115
.LBB2_114:                              # %next.224
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 16(%rcx)
    movl	$1, %eax
    movl	$24, %edx
    movq	%rsi, %rbx
    jmp	.LBB2_51
.Lfunc_end2:
    .size	sparc_memory_address, .Lfunc_end2-sparc_memory_address
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_38-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_73-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_71-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_75-.LJTI2_0
.LJTI2_1:
    .long	.LBB2_32-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_65-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_63-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_67-.LJTI2_1
.LJTI2_2:
    .long	.LBB2_60-.LJTI2_2
    .long	.LBB2_115-.LJTI2_2
    .long	.LBB2_86-.LJTI2_2
    .long	.LBB2_115-.LJTI2_2
    .long	.LBB2_115-.LJTI2_2
    .long	.LBB2_84-.LJTI2_2
    .long	.LBB2_115-.LJTI2_2
    .long	.LBB2_115-.LJTI2_2
    .long	.LBB2_88-.LJTI2_2
.LJTI2_3:
    .long	.LBB2_55-.LJTI2_3
    .long	.LBB2_115-.LJTI2_3
    .long	.LBB2_80-.LJTI2_3
    .long	.LBB2_115-.LJTI2_3
    .long	.LBB2_115-.LJTI2_3
    .long	.LBB2_78-.LJTI2_3
    .long	.LBB2_115-.LJTI2_3
    .long	.LBB2_115-.LJTI2_3
    .long	.LBB2_82-.LJTI2_3
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function sparc_memory
.LCPI3_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	sparc_memory
    .type	sparc_memory,@function
sparc_memory:                           # @sparc_memory
    .cfi_startproc
# %bb.0:                                # %entry
    leaq	-9(%rcx), %rax
    cmpq	$-3, %rax
    jae	.LBB3_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB3_2:                                # %next.246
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
    movq	%rcx, %r13
    movq	%rdx, %rbp
    movq	%rdi, %r15
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	%rsi, 48(%rsp)                  # 8-byte Spill
    movq	(%rdx), %r14
    movq	sparc_memory_ops@GOTPCREL(%rip), %rsi
    movl	$7, %edx
    movq	%r14, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB3_8
# %bb.3:                                # %next.291
    movzbl	5(%rax), %edx
    movzbl	6(%rax), %esi
    leaq	(,%r13,8), %r9
    cmpq	$2, %rsi
    leaq	-8(,%r13,8), %r10
    movl	$8, %eax
    cmovbq	%r10, %rax
    setb	%r8b
    movq	(%rax,%rbp), %r11
    cmpb	$37, (%r11)
    jne	.LBB3_6
# %bb.4:                                # %next.7.i
    cmpb	$0, 3(%r11)
    jne	.LBB3_6
# %bb.5:                                # %next.15.i
    movzbl	2(%r11), %eax
    leaq	-48(%rax), %r12
    cmpq	$7, %r12
    jbe	.LBB3_30
.LBB3_6:                                # %bb.single_operand
    movq	%r14, %rdi
    movq	%r13, %rbx
    movq	%rbp, %r13
    movl	%r8d, %ebp
    movq	%r15, %r12
    cmpb	$2, %sil
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movq	%r10, 40(%rsp)                  # 8-byte Spill
    movq	%r11, %r14
    movq	%rdx, %r15
    jae	.LBB3_10
# %bb.7:                                # %bb.single_operand
    movq	sparc_ld@GOTPCREL(%rip), %rsi
    jmp	.LBB3_11
.LBB3_8:                                # %bb.double_memory
    movq	sparc_ldd@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    setne	%r12b
    je	.LBB3_13
# %bb.9:
    xorl	%ecx, %ecx
    jmp	.LBB3_14
.LBB3_10:
    movq	sparc_st@GOTPCREL(%rip), %rsi
.LBB3_11:                               # %bb.single_operand
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	%r15, %rsi
    movq	%r12, %r15
    movl	%ebp, %r12d
    movq	%r13, %rbp
    movq	%rbx, %r13
    movq	%r14, %rdi
    jne	.LBB3_15
    jmp	.LBB3_18
.LBB3_13:                               # %next.269
    movq	sparc_std@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movl	$2, %ecx
    testq	%rax, %rax
    je	.LBB3_18
.LBB3_14:                               # %bb.direction.thread
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    leaq	(,%r13,8), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    testq	%rbx, %rbx
    leaq	-8(,%r13,8), %rcx
    movl	$8, %eax
    movq	%rcx, 40(%rsp)                  # 8-byte Spill
    cmovneq	%rcx, %rax
    movq	(%rax,%rbp), %rdi
    movl	$64, %esi
.LBB3_15:                               # %bb.float_operand
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	48(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    callq	asmx_sparc_fp_register@PLT
    cmpq	$-1, %rax
    je	.LBB3_18
# %bb.16:                               # %next.333
    movq	%rax, %r14
    testb	%r12b, %r12b
    je	.LBB3_19
# %bb.17:
    movq	sparc_float_memory_value@GOTPCREL(%rip), %r12
    movb	$1, %r8b
    jmp	.LBB3_20
.LBB3_19:                               # %next.336
    movq	sparc_float_memory_value@GOTPCREL(%rip), %r12
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	%r12, %r8
    callq	asmx_sparc_float_read@PLT
    movq	%rax, %r15
    xorl	%r8d, %r8d
.LBB3_20:                               # %bb.operands
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    movq	40(%rsp), %r10                  # 8-byte Reload
.LBB3_21:                               # %bb.operands
    leaq	-24(%r9), %rax
    addq	$-16, %r9
    testb	%r8b, %r8b
    movl	$16, %ecx
    cmovneq	%r9, %rcx
    cmoveq	%r10, %rax
    movq	(%rcx,%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_18
# %bb.22:                               # %next.369
    movl	%r8d, %ecx
    xorb	$1, %cl
    movzbl	%cl, %ecx
    shll	$4, %ecx
    orq	$8, %rcx
    movq	(%rcx,%rbp), %rdx
    cmpb	$91, (%rdx)
    jne	.LBB3_18
# %bb.23:                               # %next.378
    movq	(%rax,%rbp), %rax
    cmpb	$93, (%rax)
    jne	.LBB3_18
# %bb.24:                               # %next.387
    movq	%r12, 16(%rsp)                  # 8-byte Spill
    movl	%r8d, 24(%rsp)                  # 4-byte Spill
    movq	%r15, %r12
    movq	%rsi, %r15
    leaq	(%rcx,%rbp), %rdi
    addq	$8, %rdi
    addq	$-5, %r13
    movq	%r13, %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%rbx, %rcx
    callq	sparc_memory_address@PLT
    testq	%rax, %rax
    je	.LBB3_18
# %bb.25:                               # %next.405
    movq	%r15, %rcx
    testb	$2, %cl
    je	.LBB3_45
# %bb.26:                               # %next.405
    movq	8(%rsp), %r8                    # 8-byte Reload
    cmpl	$8, %r8d
    je	.LBB3_46
# %bb.27:                               # %next.414
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r8, %rcx
    movq	%rax, %rbx
    callq	asmx_native_byte_swap@PLT
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	%rax, %rdi
    movq	%rbx, %rax
    movq	48(%rsp), %rbx                  # 8-byte Reload
    movq	sparc_endian_value@GOTPCREL(%rip), %rdx
    jmp	.LBB3_47
.LBB3_30:                               # %next.21.i
    movzbl	1(%r11), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB3_6
# %bb.31:                               # %next.21.i
    leaq	.LJTI3_0(%rip), %rdi
    movslq	(%rdi,%rcx,4), %rcx
    addq	%rdi, %rcx
    jmpq	*%rcx
.LBB3_32:                               # %bb.global.i
    cmpl	$1, %r12d
    je	.LBB3_55
# %bb.33:                               # %bb.global.i
    testq	%r12, %r12
    jne	.LBB3_6
# %bb.34:                               # %bb.zero.i
    movq	sparc_zero@GOTPCREL(%rip), %r12
    jmp	.LBB3_58
.LBB3_38:                               # %bb.local.i
    cmpq	$0, 32(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_6
# %bb.39:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB3_57
.LBB3_40:                               # %bb.incoming.i
    cmpq	$0, 32(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_6
# %bb.41:                               # %bb.incoming.i
    cmpb	$53, %al
    jbe	.LBB3_44
    jmp	.LBB3_6
.LBB3_42:                               # %bb.outgoing.i
    cmpb	$53, %al
    ja	.LBB3_6
# %bb.43:                               # %next.50.i
    cmpq	$0, 32(%rsp)                    # 8-byte Folded Reload
    jne	.LBB3_56
.LBB3_44:                               # %next.50.i
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB3_57
.LBB3_45:
    movq	8(%rsp), %r8                    # 8-byte Reload
.LBB3_46:
    movq	%r12, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
.LBB3_47:                               # %bb.emit
    movq	sparc_access_store@GOTPCREL(%rip), %rcx
    movl	24(%rsp), %ebp                  # 4-byte Reload
    testb	%bpl, %bpl
    cmovneq	sparc_access_load@GOTPCREL(%rip), %rcx
    movq	sparc_access_store_immediate@GOTPCREL(%rip), %rsi
    cmovneq	sparc_access_load_immediate@GOTPCREL(%rip), %rsi
    cmpl	$2, %eax
    movd	%r8d, %xmm0
    movd	%edx, %xmm5
    movq	%rdx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm5            # xmm5 = xmm5[0],xmm4[0],xmm5[1],xmm4[1]
    movdqa	%xmm5, 48(%rsp)                 # 16-byte Spill
    punpcklqdq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0]
    movdqu	%xmm0, (%rbx)
    cmovneq	%rcx, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %r12
    callq	asmx_render@PLT
    testb	%bpl, %bpl
    je	.LBB3_63
# %bb.48:                               # %next.454
    cmpl	$8, %r12d
    je	.LBB3_50
# %bb.49:                               # %next.457
    movq	%r12, %rcx
    movq	sparc_memory_value@GOTPCREL(%rip), %rdx
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	asmx_native_byte_swap@PLT
    movq	sparc_endian_value@GOTPCREL(%rip), %r8
    jmp	.LBB3_51
.LBB3_50:
    movq	sparc_memory_value@GOTPCREL(%rip), %r8
.LBB3_51:                               # %bb.extend
    cmpq	$-1, %r14
    je	.LBB3_53
# %bb.52:                               # %bb.result_float
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_sparc_float_write@PLT
    jmp	.LBB3_63
.LBB3_53:                               # %next.471
    testq	%r15, %r15
    je	.LBB3_61
# %bb.54:                               # %next.476
    movl	$64, %ecx
    subq	8(%rsp), %rcx                   # 8-byte Folded Reload
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbx)
    movq	sparc_memory_extend@GOTPCREL(%rip), %rsi
    jmp	.LBB3_62
.LBB3_55:
    movq	sparc_g1@GOTPCREL(%rip), %r12
    jmp	.LBB3_58
.LBB3_56:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB3_57:                               # %sparc_register.exit
    shlq	$3, %r12
    addq	%rax, %r12
    je	.LBB3_6
.LBB3_58:                               # %next.298
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	$-1, %r14
    cmpb	$1, %sil
    movq	48(%rsp), %rbx                  # 8-byte Reload
    ja	.LBB3_21
# %bb.59:                               # %next.298
    cmpb	$48, (%r12)
    jne	.LBB3_21
.LBB3_18:
    xorl	%eax, %eax
.LBB3_64:
    addq	$72, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB3_61:
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	sparc_memory_move@GOTPCREL(%rip), %rsi
.LBB3_62:                               # %bb.result
    movdqa	48(%rsp), %xmm0                 # 16-byte Reload
    movq	%xmm0, (%rbx)
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r8, %rcx
    callq	asmx_render@PLT
.LBB3_63:
    movl	$1, %eax
    jmp	.LBB3_64
.Lfunc_end3:
    .size	sparc_memory, .Lfunc_end3-sparc_memory
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_32-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_40-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_38-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_42-.LJTI3_0
                                        # -- End function
    .text
    .globl	sparc_direct_call               # -- Begin function sparc_direct_call
    .type	sparc_direct_call,@function
sparc_direct_call:                      # @sparc_direct_call
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$2, %rcx
    setne	%al
    testq	%r9, %r9
    sete	%cl
    orb	%al, %cl
    je	.LBB4_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB4_2:                                # %next.520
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
    movq	%rsi, %rbx
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	8(%rdx), %r15
    movq	%r15, %rdi
    movq	%r8, %rsi
    callq	asmx_get_native_call_signature@PLT
    testq	%rax, %rax
    je	.LBB4_5
# %bb.3:                                # %next.529
    movq	%rax, %r14
    cmpq	$2, 8(%rax)
    ja	.LBB4_5
# %bb.6:                                # %next.535
    movl	$16, %esi
    movq	%r14, %rdi
    callq	asmx_native_word_contract@PLT
    testq	%rax, %rax
    je	.LBB4_5
# %bb.7:                                # %next.541
    movq	80(%rsp), %rdi
    movq	(%r14), %r13
    movq	16(%r14), %rax
    movq	%rax, %rbp
    andq	$-2, %rbp
    movq	%rax, (%rsp)                    # 8-byte Spill
    testq	%rax, %rax
    setne	%al
    testq	%r13, %r13
    setne	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB4_12
# %bb.8:                                # %next.559.lr.ph
    xorl	%r12d, %r12d
    jmp	.LBB4_10
    .p2align	4
.LBB4_9:                                # %bb.next_prepared
                                        #   in Loop: Header=BB4_10 Depth=1
    incq	%r12
    cmpq	%r12, %r13
    je	.LBB4_12
.LBB4_10:                               # %next.559
                                        # =>This Inner Loop Header: Depth=1
    movzbl	24(%r14,%r12), %eax
    cmpb	$4, %al
    jb	.LBB4_9
# %bb.11:                               # %next.568
                                        #   in Loop: Header=BB4_10 Depth=1
    movzbl	%al, %ecx
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	asmx_sparc_fp_call_argument@PLT
    movq	%rax, %rdi
    jmp	.LBB4_9
.LBB4_5:
    xorl	%eax, %eax
.LBB4_29:
    addq	$24, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB4_12:                               # %bb.call_format
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    cmpq	$4, %rbp
    jne	.LBB4_15
# %bb.13:                               # %bb.call_format
    movq	sparc_call_float@GOTPCREL(%rip), %rsi
    jmp	.LBB4_16
.LBB4_15:
    movq	sparc_call_value@GOTPCREL(%rip), %rsi
.LBB4_16:                               # %bb.call_format
    movq	(%rsp), %r12                    # 8-byte Reload
    cmpq	$6, %r12
    jne	.LBB4_18
# %bb.17:                               # %bb.call_format
    movq	sparc_call_void@GOTPCREL(%rip), %rsi
.LBB4_18:                               # %bb.call_format
    movq	%rbp, 8(%rsp)                   # 8-byte Spill
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
    testq	%r13, %r13
    je	.LBB4_24
# %bb.19:                               # %next.605.lr.ph
    movq	sparc_window_out@GOTPCREL(%rip), %rbp
    xorl	%r15d, %r15d
    jmp	.LBB4_21
    .p2align	4
.LBB4_20:                               # %bb.render_parameter
                                        #   in Loop: Header=BB4_21 Depth=1
    movq	%rax, %rdi
    movq	sparc_call_argument@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    incq	%r15
    addq	$8, %rbp
    cmpq	%r15, %r13
    je	.LBB4_24
.LBB4_21:                               # %next.605
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rcx
    testq	%r12, %r12
    je	.LBB4_20
# %bb.22:                               # %next.607
                                        #   in Loop: Header=BB4_21 Depth=1
    cmpb	$4, 24(%r14,%r15)
    movq	%rbp, %rcx
    jb	.LBB4_20
# %bb.23:                               # %bb.float_parameter
                                        #   in Loop: Header=BB4_21 Depth=1
    movq	%r15, %rdi
    movq	%rax, %r12
    callq	asmx_sparc_fp_call_name@PLT
    movq	%rax, %rcx
    movq	%r12, %rax
    movq	(%rsp), %r12                    # 8-byte Reload
    jmp	.LBB4_20
.LBB4_24:                               # %bb.clobbers
    leaq	-7(%r12), %rcx
    cmpq	$-3, %rcx
    jb	.LBB4_26
# %bb.25:                               # %next.641
    movq	sparc_call_void_clobber@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB4_26:                               # %bb.finish
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	sparc_call_clobbers@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	asmx_sparc_float_clobbers@PLT
    cmpq	$4, %r14
    jne	.LBB4_28
# %bb.27:                               # %next.666
    xorl	%ecx, %ecx
    cmpq	$4, %r12
    setne	%cl
    shll	$5, %ecx
    addq	$32, %rcx
    movq	sparc_call_result@GOTPCREL(%rip), %r8
    movq	%rax, %rdi
    movq	%rbx, %rsi
    xorl	%edx, %edx
    callq	asmx_sparc_float_write@PLT
.LBB4_28:                               # %bb.saved
    movq	16(%rsp), %rax                  # 8-byte Reload
    movb	$0, (%rax)
    movl	$6, %eax
    jmp	.LBB4_29
.Lfunc_end4:
    .size	sparc_direct_call, .Lfunc_end4-sparc_direct_call
    .cfi_endproc
                                        # -- End function
    .globl	asmx_sparc_metadata             # -- Begin function asmx_sparc_metadata
    .type	asmx_sparc_metadata,@function
asmx_sparc_metadata:                    # @asmx_sparc_metadata
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movq	sparc_register_directive@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_2
# %bb.1:                                # %bb.known
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB5_2:                                # %next.694
    .cfi_def_cfa_offset 16
    movq	sparc_window_directive@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_streq@PLT                  # TAILCALL
.Lfunc_end5:
    .size	asmx_sparc_metadata, .Lfunc_end5-asmx_sparc_metadata
    .cfi_endproc
                                        # -- End function
    .globl	sparc_stack_register            # -- Begin function sparc_stack_register
    .type	sparc_stack_register,@function
sparc_stack_register:                   # @sparc_stack_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movq	sparc_sp@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_2
# %bb.1:                                # %bb.known
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB6_2:                                # %next.711
    .cfi_def_cfa_offset 16
    movq	sparc_o6@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_streq@PLT                  # TAILCALL
.Lfunc_end6:
    .size	sparc_stack_register, .Lfunc_end6-sparc_stack_register
    .cfi_endproc
                                        # -- End function
    .globl	sparc_save_window               # -- Begin function sparc_save_window
    .type	sparc_save_window,@function
sparc_save_window:                      # @sparc_save_window
    .cfi_startproc
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$6, %r8
    setne	%al
    orq	%r9, %rax
    je	.LBB7_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB7_2:                                # %next.732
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	%rcx, %r13
    movq	8(%rdx), %r15
    movq	sparc_sp@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB7_4
# %bb.3:                                # %sparc_stack_register.exit
    movq	sparc_o6@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_12
.LBB7_4:                                # %next.739
    movq	40(%r14), %r15
    movq	sparc_sp@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB7_6
# %bb.5:                                # %sparc_stack_register.exit25
    movq	sparc_o6@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_12
.LBB7_6:                                # %next.746
    movq	24(%r14), %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB7_12
# %bb.7:                                # %next.755
    movq	(%rbx), %rax
    movl	%eax, %ecx
    andl	$15, %ecx
    addq	$175, %rax
    xorl	%edx, %edx
    cmpq	$-3921, %rax                    # imm = 0xF0AF
    setb	%dl
    orq	%rcx, %rdx
    je	.LBB7_10
.LBB7_12:
    xorl	%eax, %eax
.LBB7_13:
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.LBB7_10:                               # %next.771
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	$1, 160(%r13)
    movb	$0, (%r12)
    movl	$1, %eax
    jmp	.LBB7_13
.Lfunc_end7:
    .size	sparc_save_window, .Lfunc_end7-sparc_save_window
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_sparc_restore
.LCPI8_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
.LCPI8_1:
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI8_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI8_3:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI8_4:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	asmx_sparc_restore
    .type	asmx_sparc_restore,@function
asmx_sparc_restore:                     # @asmx_sparc_restore
    .cfi_startproc
# %bb.0:                                # %entry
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
    movq	sparc_restore@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_7
# %bb.1:                                # %next.792
    movb	$0, (%r15)
    cmpq	$1, %r13
    je	.LBB8_41
# %bb.2:                                # %next.792
    cmpq	$6, %r13
    jne	.LBB8_7
# %bb.3:                                # %next.802
    movq	40(%r12), %r13
    movq	sparc_g0_name@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_4
.LBB8_41:                               # %bb.restored
    movq	$0, 160(%rbx)
    movl	$1, %eax
    jmp	.LBB8_42
.LBB8_4:                                # %next.812
    movq	sparc_o0@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_7
# %bb.5:                                # %next.820
    movq	8(%r12), %r13
    cmpb	$37, (%r13)
    jne	.LBB8_6
# %bb.8:                                # %next.7.i.i
    cmpb	$0, 3(%r13)
    jne	.LBB8_7
# %bb.9:                                # %next.15.i.i
    movzbl	2(%r13), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	.LBB8_7
# %bb.10:                               # %next.21.i.i
    movzbl	1(%r13), %esi
    xorl	%eax, %eax
    addl	$-103, %esi
    cmpl	$8, %esi
    ja	.LBB8_42
# %bb.11:                               # %next.21.i.i
    leaq	.LJTI8_0(%rip), %rdi
    movslq	(%rdi,%rsi,4), %rsi
    addq	%rdi, %rsi
    jmpq	*%rsi
.LBB8_12:                               # %bb.global.i.i
    cmpl	$1, %ecx
    je	.LBB8_13
# %bb.14:                               # %bb.global.i.i
    testq	%rcx, %rcx
    jne	.LBB8_7
# %bb.15:                               # %bb.zero.i.i
    movq	sparc_zero@GOTPCREL(%rip), %r13
    jmp	.LBB8_23
.LBB8_6:                                # %next.71.i
    movq	%r13, %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB8_7
# %bb.22:                               # %sparc_operand.exit
    testq	%r13, %r13
    je	.LBB8_7
.LBB8_23:                               # %next.830
    movq	24(%r12), %r12
    cmpb	$37, (%r12)
    jne	.LBB8_24
# %bb.25:                               # %next.7.i.i35
    cmpb	$0, 3(%r12)
    jne	.LBB8_7
# %bb.26:                               # %next.15.i.i46
    movzbl	2(%r12), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	.LBB8_7
# %bb.27:                               # %next.21.i.i54
    movzbl	1(%r12), %esi
    xorl	%eax, %eax
    addl	$-103, %esi
    cmpl	$8, %esi
    ja	.LBB8_42
# %bb.28:                               # %next.21.i.i54
    leaq	.LJTI8_1(%rip), %rdi
    movslq	(%rdi,%rsi,4), %rsi
    addq	%rdi, %rsi
    jmpq	*%rsi
.LBB8_29:                               # %bb.global.i.i65
    cmpl	$1, %ecx
    je	.LBB8_30
# %bb.31:                               # %bb.global.i.i65
    testq	%rcx, %rcx
    jne	.LBB8_7
# %bb.32:                               # %bb.zero.i.i66
    movq	sparc_zero@GOTPCREL(%rip), %r12
    jmp	.LBB8_40
.LBB8_24:                               # %next.71.i30
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB8_7
# %bb.39:                               # %sparc_operand.exit67
    testq	%r12, %r12
    je	.LBB8_7
.LBB8_40:                               # %next.840
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI8_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r12, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI8_1(%rip), %xmm5           # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm3, %xmm5
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm2
    movsd	%xmm4, %xmm2                    # xmm2 = xmm4[0],xmm2[1]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%r12, %rax
    shrq	$40, %rax
    movdqa	.LCPI8_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%r12, %rax
    shrq	$48, %rax
    movdqa	.LCPI8_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %r12
    pand	.LCPI8_4(%rip), %xmm2
    movd	%r12d, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%r14)
    movq	sparc_restore_add@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB8_41
.LBB8_20:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB8_21
.LBB8_16:                               # %bb.incoming.i.i
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.17:
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB8_21
.LBB8_18:                               # %bb.outgoing.i.i
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.19:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB8_21:                               # %bb.selected.i.i
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %r13
    testq	%r13, %r13
    jne	.LBB8_23
.LBB8_7:
    xorl	%eax, %eax
.LBB8_42:                               # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB8_13:
    .cfi_def_cfa_offset 48
    movq	sparc_g1@GOTPCREL(%rip), %r13
    jmp	.LBB8_23
.LBB8_37:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB8_38
.LBB8_33:                               # %bb.incoming.i.i63
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.34:
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB8_38
.LBB8_35:                               # %bb.outgoing.i.i56
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.36:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB8_38:                               # %bb.selected.i.i59
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %r12
    testq	%r12, %r12
    jne	.LBB8_40
    jmp	.LBB8_7
.LBB8_30:
    movq	sparc_g1@GOTPCREL(%rip), %r12
    jmp	.LBB8_40
.Lfunc_end8:
    .size	asmx_sparc_restore, .Lfunc_end8-asmx_sparc_restore
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI8_0:
    .long	.LBB8_12-.LJTI8_0
    .long	.LBB8_42-.LJTI8_0
    .long	.LBB8_16-.LJTI8_0
    .long	.LBB8_42-.LJTI8_0
    .long	.LBB8_42-.LJTI8_0
    .long	.LBB8_20-.LJTI8_0
    .long	.LBB8_42-.LJTI8_0
    .long	.LBB8_42-.LJTI8_0
    .long	.LBB8_18-.LJTI8_0
.LJTI8_1:
    .long	.LBB8_29-.LJTI8_1
    .long	.LBB8_42-.LJTI8_1
    .long	.LBB8_33-.LJTI8_1
    .long	.LBB8_42-.LJTI8_1
    .long	.LBB8_42-.LJTI8_1
    .long	.LBB8_37-.LJTI8_1
    .long	.LBB8_42-.LJTI8_1
    .long	.LBB8_42-.LJTI8_1
    .long	.LBB8_35-.LJTI8_1
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function sparc_branch_operands
.LCPI9_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	sparc_branch_operands
    .type	sparc_branch_operands,@function
sparc_branch_operands:                  # @sparc_branch_operands
    .cfi_startproc
# %bb.0:                                # %entry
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
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%r8, %rbp
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	%rdi, %r13
    movq	(%rdx), %rbx
    cmpq	$2, %rcx
    jne	.LBB9_1
# %bb.43:                               # %bb.jump
    movq	sparc_ba@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_45
# %bb.44:                               # %next.1036
    movq	sparc_b@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_1
.LBB9_45:                               # %bb.jump_target
    movq	8(%r15), %rdi
    movb	$0, (%r13)
    movq	sparc_jump@GOTPCREL(%rip), %rbx
.LBB9_46:                               # %bb.label
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB9_47
# %bb.49:                               # %next.1054
    movq	80(%rsp), %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movl	$5, %ecx
    jmp	.LBB9_48
.LBB9_1:                                # %bb.conditional
    movq	sparc_branches@GOTPCREL(%rip), %rsi
    movl	$17, %edx
    movq	%rbx, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB9_47
# %bb.2:                                # %next.881
    movq	%r14, (%rsp)                    # 8-byte Spill
    movzbl	16(%rax), %r14d
    cmpq	$4, %r12
    jb	.LBB9_7
# %bb.3:                                # %next.893
    movq	8(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB9_7
# %bb.4:                                # %next.901
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	16(%r15), %rbx
    movq	sparc_taken@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_6
# %bb.5:                                # %next.911
    movq	sparc_not_taken@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_47
.LBB9_6:                                # %bb.skip_hint
    addq	$16, %r15
    addq	$-2, %r12
    movq	16(%rsp), %rax                  # 8-byte Reload
.LBB9_7:                                # %bb.compare_register
    testb	$2, %r14b
    jne	.LBB9_8
# %bb.28:                               # %bb.compare_flags
    cmpb	$0, 40(%rbp)
    je	.LBB9_47
# %bb.29:                               # %next.943
    cmpq	$2, %r12
    jne	.LBB9_30
.LBB9_34:                               # %bb.narrow_compare
    movq	%rax, %rbx
    testb	$1, %r14b
    jne	.LBB9_35
# %bb.36:                               # %bb.narrow_compare
    movq	sparc_narrow_unsigned@GOTPCREL(%rip), %rsi
    jmp	.LBB9_37
.LBB9_8:                                # %next.925
    cmpq	$4, %r12
    jne	.LBB9_47
# %bb.9:                                # %next.929
    movq	8(%r15), %rcx
    cmpb	$37, (%rcx)
    jne	.LBB9_47
# %bb.10:                               # %next.7.i
    cmpb	$0, 3(%rcx)
    jne	.LBB9_47
# %bb.11:                               # %next.15.i
    movzbl	2(%rcx), %esi
    leaq	-48(%rsi), %rdx
    cmpq	$7, %rdx
    ja	.LBB9_47
# %bb.12:                               # %next.21.i
    movzbl	1(%rcx), %edi
    xorl	%ecx, %ecx
    addl	$-103, %edi
    cmpl	$8, %edi
    ja	.LBB9_48
# %bb.13:                               # %next.21.i
    leaq	.LJTI9_0(%rip), %r8
    movslq	(%r8,%rdi,4), %rdi
    addq	%r8, %rdi
    movq	(%rsp), %r14                    # 8-byte Reload
    jmpq	*%rdi
.LBB9_14:                               # %bb.global.i
    cmpl	$1, %edx
    je	.LBB9_15
# %bb.16:                               # %bb.global.i
    testq	%rdx, %rdx
    jne	.LBB9_47
# %bb.17:                               # %bb.zero.i
    movq	%r13, %rdi
    movq	sparc_zero@GOTPCREL(%rip), %rcx
    movq	%rcx, %rdx
    jmp	.LBB9_39
.LBB9_30:                               # %next.949
    cmpq	$4, %r12
    jne	.LBB9_47
# %bb.31:                               # %next.953
    movq	%rax, %rbp
    movq	8(%r15), %rbx
    movq	sparc_xcc@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_33
# %bb.32:
    movq	sparc_cmp_left@GOTPCREL(%rip), %rdx
    movq	sparc_cmp_right@GOTPCREL(%rip), %rcx
    movq	%rbp, %rax
    movq	(%rsp), %r14                    # 8-byte Reload
    movq	%r13, %rdi
    jmp	.LBB9_39
.LBB9_35:
    movq	sparc_narrow_signed@GOTPCREL(%rip), %rsi
.LBB9_37:                               # %bb.narrow_compare
    movq	(%rsp), %r14                    # 8-byte Reload
    movq	sparc_cmp_left@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
    movdqa	%xmm0, %xmm1
    psrlq	$32, %xmm1
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movdqa	%xmm0, %xmm1
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	sparc_cmp_right@GOTPCREL(%rip), %xmm2 # xmm2 = mem[0],zero
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    pshufd	$68, %xmm2, %xmm4               # xmm4 = xmm2[0,1,0,1]
    movdqa	%xmm4, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    movdqa	%xmm2, %xmm3
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm5
    packuswb	%xmm4, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 16(%r14)
    movq	%r13, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    cmpq	$2, %r12
    jne	.LBB9_38
# %bb.41:                               # %bb.default_target
    addq	$8, %r15
    movq	sparc_narrow_left@GOTPCREL(%rip), %rdx
    movq	sparc_narrow_right@GOTPCREL(%rip), %rcx
    movq	%rbx, %rax
    jmp	.LBB9_42
.LBB9_38:
    movq	sparc_narrow_left@GOTPCREL(%rip), %rdx
    movq	sparc_narrow_right@GOTPCREL(%rip), %rcx
    movq	%rbx, %rax
.LBB9_39:                               # %bb.explicit_target
    movq	16(%r15), %rsi
    cmpb	$44, (%rsi)
    jne	.LBB9_47
# %bb.40:                               # %next.1003
    addq	$24, %r15
.LBB9_42:                               # %bb.condition
    movq	(%r15), %rbx
    addq	$8, %rax
    movd	%eax, %xmm1
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movq	%xmm1, (%r14)
    movd	%edx, %xmm1
    movq	%rdx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movd	%ecx, %xmm2
    movq	%rcx, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 16(%r14)
    movq	sparc_branch_condition@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	sparc_branch@GOTPCREL(%rip), %rbx
    jmp	.LBB9_46
.LBB9_33:                               # %next.963
    movq	sparc_icc@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	%rbp, %rax
    jne	.LBB9_34
    jmp	.LBB9_47
.LBB9_21:                               # %bb.local.i
    cmpq	$0, 8(%rsp)                     # 8-byte Folded Reload
    je	.LBB9_47
# %bb.22:
    movq	sparc_local@GOTPCREL(%rip), %rcx
    jmp	.LBB9_26
.LBB9_18:                               # %bb.incoming.i
    xorl	%ecx, %ecx
    cmpq	$0, 8(%rsp)                     # 8-byte Folded Reload
    je	.LBB9_48
# %bb.19:                               # %bb.incoming.i
    cmpb	$53, %sil
    jbe	.LBB9_20
    jmp	.LBB9_48
.LBB9_23:                               # %bb.outgoing.i
    cmpb	$53, %sil
    ja	.LBB9_47
# %bb.24:                               # %next.50.i
    cmpq	$0, 8(%rsp)                     # 8-byte Folded Reload
    jne	.LBB9_25
.LBB9_20:                               # %next.50.i
    movq	sparc_out@GOTPCREL(%rip), %rcx
    jmp	.LBB9_26
.LBB9_15:
    movq	sparc_g1@GOTPCREL(%rip), %rdx
    movq	sparc_zero@GOTPCREL(%rip), %rcx
    movq	%r13, %rdi
    jmp	.LBB9_39
.LBB9_25:
    movq	sparc_window_out@GOTPCREL(%rip), %rcx
.LBB9_26:                               # %next.50.i
    movq	%r13, %rdi
    shlq	$3, %rdx
    addq	%rcx, %rdx
    je	.LBB9_47
# %bb.27:
    movq	sparc_zero@GOTPCREL(%rip), %rcx
    jmp	.LBB9_39
.LBB9_47:
    xorl	%ecx, %ecx
.LBB9_48:                               # %common.ret
    movq	%rcx, %rax
    addq	$24, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end9:
    .size	sparc_branch_operands, .Lfunc_end9-sparc_branch_operands
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI9_0:
    .long	.LBB9_14-.LJTI9_0
    .long	.LBB9_48-.LJTI9_0
    .long	.LBB9_18-.LJTI9_0
    .long	.LBB9_48-.LJTI9_0
    .long	.LBB9_48-.LJTI9_0
    .long	.LBB9_21-.LJTI9_0
    .long	.LBB9_48-.LJTI9_0
    .long	.LBB9_48-.LJTI9_0
    .long	.LBB9_23-.LJTI9_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_sparc
.LCPI10_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	asmx_lower_sparc
    .type	asmx_lower_sparc,@function
asmx_lower_sparc:                       # @asmx_lower_sparc
    .cfi_startproc
# %bb.0:                                # %entry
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
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	%rdi, %r12
    movq	(%rdx), %rdi
    movq	160(%r8), %rbx
    testq	%r9, %r9
    je	.LBB10_2
# %bb.1:
    movq	%r8, %r15
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
.LBB10_15:                              # %bb.ordinary
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    callq	asmx_lower_sparc_float@PLT
    testq	%rax, %rax
    jne	.LBB10_7
# %bb.16:                               # %next.1197
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	%rbx, %r8
    callq	sparc_memory@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB10_7
# %bb.17:                               # %next.1210
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    cmpq	$6, %rbp
    ja	.LBB10_72
# %bb.18:                               # %next.1210
    movl	$84, %eax
    btq	%rbp, %rax
    jae	.LBB10_72
# %bb.19:                               # %next.1224
    cmpq	$4, %rbp
    jne	.LBB10_21
# %bb.20:                               # %next.1226
    movq	sparc_cmp@GOTPCREL(%rip), %rsi
    movq	24(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_21
# %bb.68:                               # %bb.capture_compare
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_72
# %bb.69:                               # %next.1448
    movq	8(%r13), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	sparc_operand@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.70:                               # %next.1459
    movq	%rax, %rbx
    movq	24(%r13), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	sparc_operand@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.71:                               # %next.1470
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm2
    movq	%rax, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 16(%r14)
    movq	sparc_cmp_capture@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    movb	$1, 40(%r15)
    jmp	.LBB10_7
.LBB10_2:                               # %next.1078
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    movq	96(%rsp), %r15
    movq	sparc_save@GOTPCREL(%rip), %rsi
    movq	%rdi, %rbx
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_3
# %bb.10:                               # %bb.save
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	32(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %r8
    movq	16(%rsp), %r9                   # 8-byte Reload
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    jmp	sparc_save_window@PLT           # TAILCALL
.LBB10_3:                               # %next.1086
    .cfi_def_cfa_offset 96
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    cmpq	$1, %rbp
    jne	.LBB10_11
# %bb.4:                                # %next.1090
    movq	sparc_retl@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_5
# %bb.8:                                # %bb.leaf_return
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    jne	.LBB10_72
# %bb.9:
    movl	$3, %eax
    jmp	.LBB10_7
.LBB10_11:                              # %bb.branch
    movq	sparc_call@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_12
# %bb.73:                               # %bb.direct_call
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    callq	sparc_direct_call@PLT
    jmp	.LBB10_7
.LBB10_21:                              # %bb.result_operand
    movq	-8(%r13,%rbp,8), %rcx
    cmpb	$37, (%rcx)
    jne	.LBB10_72
# %bb.22:                               # %next.7.i
    cmpb	$0, 3(%rcx)
    jne	.LBB10_72
# %bb.23:                               # %next.15.i
    movzbl	2(%rcx), %eax
    leaq	-48(%rax), %r15
    cmpq	$7, %r15
    ja	.LBB10_72
# %bb.24:                               # %next.21.i
    movzbl	1(%rcx), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB10_72
# %bb.25:                               # %next.21.i
    leaq	.LJTI10_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB10_26:                              # %bb.global.i
    cmpl	$1, %r15d
    je	.LBB10_27
# %bb.28:                               # %bb.global.i
    testq	%r15, %r15
    jne	.LBB10_72
# %bb.29:                               # %bb.zero.i
    movq	sparc_zero@GOTPCREL(%rip), %r15
    jmp	.LBB10_39
.LBB10_5:                               # %next.1098
    movq	sparc_ret@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.6:                                # %next.1098
    movl	$4, %eax
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    jne	.LBB10_7
.LBB10_72:                              # %bb.invalid
    xorl	%eax, %eax
.LBB10_7:                               # %common.ret
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB10_12:                              # %next.1135
    .cfi_def_cfa_offset 96
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %r8
    callq	asmx_sparc_float_branch@PLT
    testq	%rax, %rax
    movq	32(%rsp), %r8                   # 8-byte Reload
    jne	.LBB10_7
# %bb.13:                               # %next.1148
    movq	%rbx, (%rsp)
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	%r8, %r15
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %r9
    callq	sparc_branch_operands@PLT
    testq	%rax, %rax
    jne	.LBB10_7
# %bb.14:                               # %next.1165
    movq	(%r13), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    jmp	.LBB10_15
.LBB10_33:                              # %bb.local.i
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB10_72
# %bb.34:
    movq	sparc_local@GOTPCREL(%rip), %rax
    jmp	.LBB10_38
.LBB10_30:                              # %bb.incoming.i
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB10_72
# %bb.31:                               # %bb.incoming.i
    cmpb	$53, %al
    jbe	.LBB10_32
    jmp	.LBB10_72
.LBB10_35:                              # %bb.outgoing.i
    cmpb	$53, %al
    ja	.LBB10_72
# %bb.36:                               # %next.50.i
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    jne	.LBB10_37
.LBB10_32:                              # %next.50.i
    movq	sparc_out@GOTPCREL(%rip), %rax
    jmp	.LBB10_38
.LBB10_27:
    movq	sparc_g1@GOTPCREL(%rip), %r15
    jmp	.LBB10_39
.LBB10_37:
    movq	sparc_window_out@GOTPCREL(%rip), %rax
.LBB10_38:                              # %sparc_register.exit
    shlq	$3, %r15
    addq	%rax, %r15
    je	.LBB10_72
.LBB10_39:                              # %next.1248
    movzbl	(%r15), %ebx
    cmpq	$2, %rbp
    jne	.LBB10_40
# %bb.55:                               # %bb.clear
    movq	sparc_clr@GOTPCREL(%rip), %rsi
    movq	24(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB10_72
# %bb.56:
    movq	sparc_zero@GOTPCREL(%rip), %rcx
.LBB10_60:                              # %bb.move
    cmpb	$48, %bl
    jne	.LBB10_61
.LBB10_50:                              # %bb.skip
    movb	$0, (%r12)
    jmp	.LBB10_7
.LBB10_40:                              # %next.1254
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_72
# %bb.41:                               # %next.1262
    cmpq	$4, %rbp
    jne	.LBB10_42
# %bb.57:                               # %bb.two_operands
    movq	sparc_sethi@GOTPCREL(%rip), %rsi
    movq	24(%rsp), %rbp                  # 8-byte Reload
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_58
# %bb.63:                               # %bb.sethi
    movq	8(%r13), %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.64:                               # %next.1415
    cmpb	$48, %bl
    jne	.LBB10_66
# %bb.65:
    movl	$1, %eax
    movb	$0, (%r12)
    jmp	.LBB10_7
.LBB10_61:                              # %next.1390
    leaq	8(%r14), %rdx
    movq	sparc_unary@GOTPCREL(%rip), %rsi
    movl	$16, %eax
    movq	%r15, %rbp
    movq	%rcx, %r15
.LBB10_62:                              # %bb.emit
    movd	%ebp, %xmm1
    movq	%rbp, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI10_0(%rip), %xmm0          # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movq	%xmm1, (%rdx)
    movd	%r15d, %xmm1
    movq	%r15, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, (%r14,%rax)
    movq	%r12, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
.LBB10_67:                              # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB10_7
.LBB10_42:                              # %next.1264
    movq	sparc_operations@GOTPCREL(%rip), %rsi
    movl	$17, %edx
    movq	24(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.43:                               # %next.1273
    movq	%rax, %rbp
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_72
# %bb.44:                               # %next.1281
    movq	8(%r13), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	sparc_operand@PLT
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB10_72
# %bb.45:                               # %next.1292
    movq	24(%r13), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	sparc_operand@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.46:                               # %next.1303
    movq	32(%rsp), %rcx                  # 8-byte Reload
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI10_0(%rip), %xmm6          # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm1
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%r14)
    movzbl	16(%rbp), %eax
    testl	%eax, %eax
    je	.LBB10_49
# %bb.47:                               # %next.1303
    cmpl	$2, %eax
    jne	.LBB10_48
# %bb.51:                               # %bb.divide
    movq	sparc_div_guard@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpb	$48, %bl
    jne	.LBB10_53
# %bb.52:
    movl	$1, %eax
    jmp	.LBB10_7
.LBB10_58:                              # %next.1369
    movq	sparc_mov@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_72
# %bb.59:                               # %next.1377
    movq	8(%r13), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	sparc_operand@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB10_60
    jmp	.LBB10_72
.LBB10_66:                              # %next.1417
    movd	(%r14), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    pslld	$10, %xmm0
    movq	%xmm0, (%r14)
    movq	sparc_high_value@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    jmp	.LBB10_67
.LBB10_48:                              # %next.1317
    movq	sparc_negate_rhs@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r12
    movq	sparc_inverted@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
    movdqa	%xmm0, %xmm1
    psrlq	$32, %xmm1
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movdqa	%xmm0, %xmm1
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 24(%r14)
.LBB10_49:                              # %bb.binary
    cmpb	$48, %bl
    movl	$1, %eax
    je	.LBB10_50
    jmp	.LBB10_54
.LBB10_53:
    movq	%rax, %r12
.LBB10_54:                              # %next.1343
    addq	$8, %rbp
    movq	sparc_binary@GOTPCREL(%rip), %rsi
    movl	$8, %eax
    movq	%r14, %rdx
    jmp	.LBB10_62
.Lfunc_end10:
    .size	asmx_lower_sparc, .Lfunc_end10-asmx_lower_sparc
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI10_0:
    .long	.LBB10_26-.LJTI10_0
    .long	.LBB10_72-.LJTI10_0
    .long	.LBB10_30-.LJTI10_0
    .long	.LBB10_72-.LJTI10_0
    .long	.LBB10_72-.LJTI10_0
    .long	.LBB10_33-.LJTI10_0
    .long	.LBB10_72-.LJTI10_0
    .long	.LBB10_72-.LJTI10_0
    .long	.LBB10_35-.LJTI10_0
                                        # -- End function
    .type	sparc_operations,@object        # @sparc_operations
    .globl	sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"
    .size	sparc_operations, 290

    .type	sparc_out,@object               # @sparc_out
    .globl	sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"
    .size	sparc_out, 64

    .type	sparc_window_out,@object        # @sparc_window_out
    .globl	sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"
    .size	sparc_window_out, 64

    .type	sparc_local,@object             # @sparc_local
    .globl	sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"
    .size	sparc_local, 64

    .type	sparc_g1,@object                # @sparc_g1
    .globl	sparc_g1
sparc_g1:
    .asciz	"g1"
    .size	sparc_g1, 3

    .type	sparc_zero,@object              # @sparc_zero
    .globl	sparc_zero
sparc_zero:
    .asciz	"0"
    .size	sparc_zero, 2

    .type	sparc_sp,@object                # @sparc_sp
    .globl	sparc_sp
sparc_sp:
    .asciz	"%sp"
    .size	sparc_sp, 4

    .type	sparc_o6,@object                # @sparc_o6
    .globl	sparc_o6
sparc_o6:
    .asciz	"%o6"
    .size	sparc_o6, 4

    .type	sparc_o0,@object                # @sparc_o0
    .globl	sparc_o0
sparc_o0:
    .asciz	"%o0"
    .size	sparc_o0, 4

    .type	sparc_g0_name,@object           # @sparc_g0_name
    .globl	sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"
    .size	sparc_g0_name, 4

    .type	sparc_save,@object              # @sparc_save
    .globl	sparc_save
sparc_save:
    .asciz	"save"
    .size	sparc_save, 5

    .type	sparc_restore,@object           # @sparc_restore
    .globl	sparc_restore
sparc_restore:
    .asciz	"restore"
    .size	sparc_restore, 8

    .type	sparc_retl,@object              # @sparc_retl
    .globl	sparc_retl
sparc_retl:
    .asciz	"retl"
    .size	sparc_retl, 5

    .type	sparc_ret,@object               # @sparc_ret
    .globl	sparc_ret
sparc_ret:
    .asciz	"ret"
    .size	sparc_ret, 4

    .type	sparc_mov,@object               # @sparc_mov
    .globl	sparc_mov
sparc_mov:
    .asciz	"mov"
    .size	sparc_mov, 4

    .type	sparc_clr,@object               # @sparc_clr
    .globl	sparc_clr
sparc_clr:
    .asciz	"clr"
    .size	sparc_clr, 4

    .type	sparc_sethi,@object             # @sparc_sethi
    .globl	sparc_sethi
sparc_sethi:
    .asciz	"sethi"
    .size	sparc_sethi, 6

    .type	sparc_register_directive,@object # @sparc_register_directive
    .globl	sparc_register_directive
sparc_register_directive:
    .asciz	".register"
    .size	sparc_register_directive, 10

    .type	sparc_window_directive,@object  # @sparc_window_directive
    .globl	sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"
    .size	sparc_window_directive, 17

    .type	sparc_binary,@object            # @sparc_binary
    .globl	sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	sparc_binary, 19

    .type	sparc_unary,@object             # @sparc_unary
    .globl	sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"
    .size	sparc_unary, 16

    .type	sparc_high_value,@object        # @sparc_high_value
    .globl	sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"
    .size	sparc_high_value, 16

    .type	sparc_negate_rhs,@object        # @sparc_negate_rhs
    .globl	sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"
    .size	sparc_negate_rhs, 34

    .type	sparc_inverted,@object          # @sparc_inverted
    .globl	sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"
    .size	sparc_inverted, 17

    .type	sparc_div_guard,@object         # @sparc_div_guard
    .globl	sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"
    .size	sparc_div_guard, 77

    .type	sparc_restore_add,@object       # @sparc_restore_add
    .globl	sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"
    .size	sparc_restore_add, 20

    .type	sparc_cmp,@object               # @sparc_cmp
    .globl	sparc_cmp
sparc_cmp:
    .asciz	"cmp"
    .size	sparc_cmp, 4

    .type	sparc_icc,@object               # @sparc_icc
    .globl	sparc_icc
sparc_icc:
    .asciz	"%icc"
    .size	sparc_icc, 5

    .type	sparc_xcc,@object               # @sparc_xcc
    .globl	sparc_xcc
sparc_xcc:
    .asciz	"%xcc"
    .size	sparc_xcc, 5

    .type	sparc_ba,@object                # @sparc_ba
    .globl	sparc_ba
sparc_ba:
    .asciz	"ba"
    .size	sparc_ba, 3

    .type	sparc_b,@object                 # @sparc_b
    .globl	sparc_b
sparc_b:
    .asciz	"b"
    .size	sparc_b, 2

    .type	sparc_taken,@object             # @sparc_taken
    .globl	sparc_taken
sparc_taken:
    .asciz	"pt"
    .size	sparc_taken, 3

    .type	sparc_not_taken,@object         # @sparc_not_taken
    .globl	sparc_not_taken
sparc_not_taken:
    .asciz	"pn"
    .size	sparc_not_taken, 3

    .type	sparc_cmp_left,@object          # @sparc_cmp_left
    .globl	sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"
    .size	sparc_cmp_left, 18

    .type	sparc_cmp_right,@object         # @sparc_cmp_right
    .globl	sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"
    .size	sparc_cmp_right, 19

    .type	sparc_cmp_capture,@object       # @sparc_cmp_capture
    .globl	sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"
    .size	sparc_cmp_capture, 62

    .type	sparc_narrow_signed,@object     # @sparc_narrow_signed
    .globl	sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_signed, 67

    .type	sparc_narrow_unsigned,@object   # @sparc_narrow_unsigned
    .globl	sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"
    .size	sparc_narrow_unsigned, 65

    .type	sparc_narrow_left,@object       # @sparc_narrow_left
    .globl	sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"
    .size	sparc_narrow_left, 18

    .type	sparc_narrow_right,@object      # @sparc_narrow_right
    .globl	sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"
    .size	sparc_narrow_right, 18

    .type	sparc_branch_condition,@object  # @sparc_branch_condition
    .globl	sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"
    .size	sparc_branch_condition, 36

    .type	sparc_branch,@object            # @sparc_branch
    .globl	sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"
    .size	sparc_branch, 40

    .type	sparc_jump,@object              # @sparc_jump
    .globl	sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"
    .size	sparc_jump, 20

    .type	sparc_branches,@object          # @sparc_branches
    .globl	sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"
    .size	sparc_branches, 341

    .type	sparc_memory_ops,@object        # @sparc_memory_ops
    .globl	sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"
    .size	sparc_memory_ops, 92

    .type	sparc_access_load,@object       # @sparc_access_load
    .globl	sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"
    .size	sparc_access_load, 40

    .type	sparc_access_store,@object      # @sparc_access_store
    .globl	sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"
    .size	sparc_access_store, 24

    .type	sparc_access_load_immediate,@object # @sparc_access_load_immediate
    .globl	sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"
    .size	sparc_access_load_immediate, 40

    .type	sparc_access_store_immediate,@object # @sparc_access_store_immediate
    .globl	sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"
    .size	sparc_access_store_immediate, 24

    .type	sparc_memory_value,@object      # @sparc_memory_value
    .globl	sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"
    .size	sparc_memory_value, 20

    .type	sparc_endian_value,@object      # @sparc_endian_value
    .globl	sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"
    .size	sparc_endian_value, 20

    .type	sparc_memory_extend,@object     # @sparc_memory_extend
    .globl	sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"
    .size	sparc_memory_extend, 40

    .type	sparc_memory_move,@object       # @sparc_memory_move
    .globl	sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"
    .size	sparc_memory_move, 16

    .type	sparc_float_memory_value,@object # @sparc_float_memory_value
    .globl	sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"
    .size	sparc_float_memory_value, 23

    .type	sparc_ld,@object                # @sparc_ld
    .globl	sparc_ld
sparc_ld:
    .asciz	"ld"
    .size	sparc_ld, 3

    .type	sparc_ldd,@object               # @sparc_ldd
    .globl	sparc_ldd
sparc_ldd:
    .asciz	"ldd"
    .size	sparc_ldd, 4

    .type	sparc_st,@object                # @sparc_st
    .globl	sparc_st
sparc_st:
    .asciz	"st"
    .size	sparc_st, 3

    .type	sparc_std,@object               # @sparc_std
    .globl	sparc_std
sparc_std:
    .asciz	"std"
    .size	sparc_std, 4

    .type	sparc_call,@object              # @sparc_call
    .globl	sparc_call
sparc_call:
    .asciz	"call"
    .size	sparc_call, 5

    .type	sparc_call_value,@object        # @sparc_call_value
    .globl	sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"
    .size	sparc_call_value, 18

    .type	sparc_call_void,@object         # @sparc_call_void
    .globl	sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"
    .size	sparc_call_void, 17

    .type	sparc_call_float,@object        # @sparc_call_float
    .globl	sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"
    .size	sparc_call_float, 37

    .type	sparc_call_result,@object       # @sparc_call_result
    .globl	sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"
    .size	sparc_call_result, 24

    .type	sparc_call_argument,@object     # @sparc_call_argument
    .globl	sparc_call_argument
sparc_call_argument:
    .asciz	", #s"
    .size	sparc_call_argument, 5

    .type	sparc_call_void_clobber,@object # @sparc_call_void_clobber
    .globl	sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"
    .size	sparc_call_void_clobber, 21

    .type	sparc_call_clobbers,@object     # @sparc_call_clobbers
    .globl	sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"
    .size	sparc_call_clobbers, 120

    .section	".note.GNU-stack","",@progbits
