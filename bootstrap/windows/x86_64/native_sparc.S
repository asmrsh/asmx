    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	sparc_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sparc_register                  # -- Begin function sparc_register
    .p2align	4
sparc_register:                         # @sparc_register
# %bb.0:                                # %entry
    cmpb	$37, (%rcx)
    jne	.LBB0_17
# %bb.1:                                # %next.7
    cmpb	$0, 3(%rcx)
    jne	.LBB0_17
# %bb.2:                                # %next.15
    movzbl	2(%rcx), %r8d
    leaq	-48(%r8), %rax
    cmpq	$7, %rax
    jbe	.LBB0_3
.LBB0_17:                               # %bb.invalid
    xorl	%eax, %eax
    retq
.LBB0_3:                                # %next.21
    movzbl	1(%rcx), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB0_17
# %bb.4:                                # %next.21
    leaq	.LJTI0_0(%rip), %r9
    movslq	(%r9,%rcx,4), %rcx
    addq	%r9, %rcx
    jmpq	*%rcx
.LBB0_5:                                # %bb.global
    testq	%rax, %rax
    je	.LBB0_9
# %bb.6:                                # %bb.global
    cmpl	$1, %eax
    jne	.LBB0_17
# %bb.7:
    leaq	sparc_g1(%rip), %rax
    retq
.LBB0_12:                               # %bb.local
    testq	%rdx, %rdx
    je	.LBB0_17
# %bb.13:
    leaq	sparc_local(%rip), %rcx
    jmp	.LBB0_16
.LBB0_10:                               # %bb.incoming
    testq	%rdx, %rdx
    sete	%cl
    cmpb	$54, %r8b
    setae	%dl
    orb	%cl, %dl
    jne	.LBB0_17
# %bb.11:
    leaq	sparc_out(%rip), %rcx
    jmp	.LBB0_16
.LBB0_14:                               # %bb.outgoing
    cmpb	$53, %r8b
    ja	.LBB0_17
# %bb.15:                               # %next.50
    testq	%rdx, %rdx
    leaq	sparc_out(%rip), %rdx
    leaq	sparc_window_out(%rip), %rcx
    cmoveq	%rdx, %rcx
.LBB0_16:                               # %bb.selected
    shlq	$3, %rax
    addq	%rcx, %rax
    retq
.LBB0_9:                                # %bb.zero
    leaq	sparc_zero(%rip), %rax
    retq
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_17-.LJTI0_0
    .long	.LBB0_10-.LJTI0_0
    .long	.LBB0_17-.LJTI0_0
    .long	.LBB0_17-.LJTI0_0
    .long	.LBB0_12-.LJTI0_0
    .long	.LBB0_17-.LJTI0_0
    .long	.LBB0_17-.LJTI0_0
    .long	.LBB0_14-.LJTI0_0
                                        # -- End function
    .def	sparc_operand;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	sparc_operand                   # -- Begin function sparc_operand
    .p2align	4
sparc_operand:                          # @sparc_operand
.seh_proc sparc_operand
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$37, (%rcx)
    jne	.LBB1_1
# %bb.3:                                # %next.7.i
    cmpb	$0, 3(%rcx)
    jne	.LBB1_18
# %bb.4:                                # %next.15.i
    movzbl	2(%rcx), %r8d
    leaq	-48(%r8), %rax
    cmpq	$7, %rax
    jbe	.LBB1_5
.LBB1_18:                               # %bb.invalid.i
    xorl	%eax, %eax
    jmp	.LBB1_2
.LBB1_1:                                # %next.71
    movq	%rcx, %rsi
    movq	%r8, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    cmoveq	%rax, %rsi
    movq	%rsi, %rax
.LBB1_2:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB1_5:                                # %next.21.i
    movzbl	1(%rcx), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB1_18
# %bb.6:                                # %next.21.i
    leaq	.LJTI1_0(%rip), %r9
    movslq	(%r9,%rcx,4), %rcx
    addq	%r9, %rcx
    jmpq	*%rcx
.LBB1_7:                                # %bb.global.i
    cmpl	$1, %eax
    je	.LBB1_8
# %bb.9:                                # %bb.global.i
    testq	%rax, %rax
    jne	.LBB1_18
# %bb.10:                               # %bb.zero.i
    leaq	sparc_zero(%rip), %rax
    jmp	.LBB1_2
.LBB1_13:                               # %bb.local.i
    testq	%rdx, %rdx
    je	.LBB1_18
# %bb.14:
    leaq	sparc_local(%rip), %rcx
    jmp	.LBB1_17
.LBB1_11:                               # %bb.incoming.i
    testq	%rdx, %rdx
    sete	%cl
    cmpb	$54, %r8b
    setae	%dl
    orb	%cl, %dl
    jne	.LBB1_18
# %bb.12:
    leaq	sparc_out(%rip), %rcx
    jmp	.LBB1_17
.LBB1_15:                               # %bb.outgoing.i
    cmpb	$53, %r8b
    ja	.LBB1_18
# %bb.16:                               # %next.50.i
    testq	%rdx, %rdx
    leaq	sparc_out(%rip), %rdx
    leaq	sparc_window_out(%rip), %rcx
    cmoveq	%rdx, %rcx
.LBB1_17:                               # %bb.selected.i
    shlq	$3, %rax
    addq	%rcx, %rax
    jmp	.LBB1_2
.LBB1_8:
    leaq	sparc_g1(%rip), %rax
    jmp	.LBB1_2
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_7-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_11-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_13-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_15-.LJTI1_0
    .text
    .seh_endproc
                                        # -- End function
    .def	sparc_memory_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
sparc_memory_address:                   # @sparc_memory_address
.seh_proc sparc_memory_address
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	(%rcx), %r10
    movzbl	3(%r10), %eax
    cmpq	$1, %rdx
    jne	.LBB2_8
# %bb.1:                                # %next.100
    testb	%al, %al
    je	.LBB2_23
# %bb.2:                                # %next.100
    movzbl	%al, %ecx
    cmpl	$45, %ecx
    je	.LBB2_4
# %bb.3:                                # %next.100
    cmpl	$43, %ecx
    jne	.LBB2_111
.LBB2_4:                                # %next.111
    leaq	3(%r10), %rcx
    movb	$0, 3(%r10)
    cmpb	$37, (%r10)
    jne	.LBB2_6
# %bb.5:                                # %next.15.i
    movzbl	2(%r10), %edx
    leaq	-48(%rdx), %rsi
    cmpq	$7, %rsi
    jbe	.LBB2_30
.LBB2_6:                                # %bb.invalid.i
    xorl	%esi, %esi
.LBB2_7:                                # %sparc_register.exit
    movb	%al, (%rcx)
    jmp	.LBB2_15
.LBB2_8:                                # %bb.spaced
    cmpb	$37, (%r10)
    jne	.LBB2_11
# %bb.9:                                # %next.7.i110
    testb	%al, %al
    jne	.LBB2_11
# %bb.10:                               # %next.15.i120
    movzbl	2(%r10), %eax
    leaq	-48(%rax), %rsi
    cmpq	$7, %rsi
    jbe	.LBB2_36
.LBB2_11:                               # %bb.invalid.i108
    xorl	%esi, %esi
.LBB2_12:                               # %sparc_register.exit146
    movq	%rcx, %r10
    movq	8(%rcx), %rcx
    movzbl	(%rcx), %eax
    cmpl	$45, %eax
    je	.LBB2_14
# %bb.13:                               # %sparc_register.exit146
    cmpl	$43, %eax
    jne	.LBB2_111
.LBB2_14:                               # %next.147
    cmpq	$2, %rdx
    jne	.LBB2_20
.LBB2_15:                               # %bb.displacement
    cmpb	$43, %al
    jne	.LBB2_44
# %bb.16:                               # %bb.displacement
    movzbl	1(%rcx), %eax
    cmpb	$37, %al
    jne	.LBB2_44
# %bb.17:
    incq	%rcx
    cmpb	$37, %al
    jne	.LBB2_44
.LBB2_18:                               # %next.7.i153
    cmpb	$0, 3(%rcx)
    jne	.LBB2_111
# %bb.41:                               # %next.15.i163
    movzbl	2(%rcx), %r10d
    leaq	-48(%r10), %rdx
    cmpq	$7, %rdx
    ja	.LBB2_111
# %bb.58:                               # %next.21.i171
    movzbl	1(%rcx), %ecx
    xorl	%eax, %eax
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB2_112
# %bb.59:                               # %next.21.i171
    leaq	.LJTI2_2(%rip), %r11
    movslq	(%r11,%rcx,4), %rcx
    addq	%r11, %rcx
    jmpq	*%rcx
.LBB2_60:                               # %bb.global.i187
    cmpl	$1, %edx
    je	.LBB2_110
# %bb.61:                               # %bb.global.i187
    testq	%rdx, %rdx
    jne	.LBB2_111
# %bb.62:                               # %bb.zero.i188
    leaq	sparc_zero(%rip), %rdx
    jmp	.LBB2_103
.LBB2_20:                               # %next.151
    cmpb	$0, 1(%rcx)
    jne	.LBB2_111
# %bb.27:                               # %next.155
    movq	16(%r10), %rcx
    cmpb	$45, %al
    jne	.LBB2_43
# %bb.28:                               # %next.159
    movq	%r9, %rdi
    movq	%r9, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB2_111
# %bb.29:                               # %next.166
    xorl	%eax, %eax
    movq	%rdi, %r9
    subq	(%rdi), %rax
    jmp	.LBB2_46
.LBB2_23:                               # %bb.bare
    cmpb	$37, (%r10)
    jne	.LBB2_111
# %bb.24:                               # %next.15.i77
    movzbl	2(%r10), %ecx
    leaq	-48(%rcx), %rsi
    cmpq	$7, %rsi
    ja	.LBB2_111
# %bb.53:                               # %next.21.i85
    movzbl	1(%r10), %edx
    xorl	%eax, %eax
    addl	$-103, %edx
    cmpl	$8, %edx
    ja	.LBB2_112
# %bb.54:                               # %next.21.i85
    leaq	.LJTI2_3(%rip), %r10
    movslq	(%r10,%rdx,4), %rdx
    addq	%r10, %rdx
    jmpq	*%rdx
.LBB2_55:                               # %bb.global.i101
    cmpl	$1, %esi
    je	.LBB2_105
# %bb.56:                               # %bb.global.i101
    testq	%rsi, %rsi
    jne	.LBB2_111
# %bb.57:                               # %bb.zero.i102
    leaq	sparc_zero(%rip), %rdx
    movq	%rdx, %rsi
    jmp	.LBB2_107
.LBB2_30:                               # %next.21.i
    movzbl	1(%r10), %r10d
    addl	$-103, %r10d
    cmpl	$8, %r10d
    ja	.LBB2_6
# %bb.31:                               # %next.21.i
    leaq	.LJTI2_1(%rip), %r11
    movslq	(%r11,%r10,4), %r10
    addq	%r11, %r10
    jmpq	*%r10
.LBB2_32:                               # %bb.global.i
    cmpl	$1, %esi
    je	.LBB2_94
# %bb.33:                               # %bb.global.i
    testq	%rsi, %rsi
    jne	.LBB2_6
# %bb.34:                               # %bb.zero.i
    leaq	sparc_zero(%rip), %rsi
    jmp	.LBB2_7
.LBB2_36:                               # %next.21.i128
    movzbl	1(%r10), %r10d
    addl	$-103, %r10d
    cmpl	$8, %r10d
    ja	.LBB2_11
# %bb.37:                               # %next.21.i128
    leaq	.LJTI2_0(%rip), %r11
    movslq	(%r11,%r10,4), %r10
    addq	%r11, %r10
    jmpq	*%r10
.LBB2_38:                               # %bb.global.i144
    cmpl	$1, %esi
    je	.LBB2_95
# %bb.39:                               # %bb.global.i144
    testq	%rsi, %rsi
    jne	.LBB2_11
# %bb.40:                               # %bb.zero.i145
    leaq	sparc_zero(%rip), %rsi
    jmp	.LBB2_12
.LBB2_43:                               # %next.155.bb.index_operand_crit_edge
    movzbl	(%rcx), %eax
    cmpb	$37, %al
    je	.LBB2_18
.LBB2_44:                               # %bb.immediate
    movq	%r9, %rdi
    movq	%r9, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB2_111
# %bb.45:                               # %next.189
    movq	%rdi, %r9
    movq	(%rdi), %rax
.LBB2_46:                               # %bb.number_range
    leaq	-4096(%rax), %rcx
    cmpq	$-8192, %rcx                    # imm = 0xE000
    jb	.LBB2_111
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
    movq	%xmm0, 24(%r9)
    testq	%rsi, %rsi
    je	.LBB2_111
# %bb.50:
    movl	$2, %eax
    movl	$16, %ecx
.LBB2_51:                               # %common.ret.sink.split
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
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
    movq	%xmm0, (%r9,%rcx)
    jmp	.LBB2_112
.LBB2_63:                               # %bb.local.i
    testq	%r8, %r8
    je	.LBB2_6
# %bb.64:
    leaq	sparc_local(%rip), %rdx
    jmp	.LBB2_70
.LBB2_65:                               # %bb.incoming.i
    testq	%r8, %r8
    je	.LBB2_6
# %bb.66:                               # %bb.incoming.i
    cmpb	$53, %dl
    ja	.LBB2_6
# %bb.67:
    leaq	sparc_out(%rip), %rdx
    jmp	.LBB2_70
.LBB2_68:                               # %bb.outgoing.i
    cmpb	$53, %dl
    ja	.LBB2_6
# %bb.69:                               # %next.50.i
    testq	%r8, %r8
    leaq	sparc_out(%rip), %r10
    leaq	sparc_window_out(%rip), %rdx
    cmoveq	%r10, %rdx
.LBB2_70:                               # %bb.selected.i
    shlq	$3, %rsi
    addq	%rdx, %rsi
    jmp	.LBB2_7
.LBB2_72:                               # %bb.local.i138
    testq	%r8, %r8
    je	.LBB2_11
# %bb.73:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB2_79
.LBB2_74:                               # %bb.incoming.i140
    testq	%r8, %r8
    je	.LBB2_11
# %bb.75:                               # %bb.incoming.i140
    cmpb	$53, %al
    ja	.LBB2_11
# %bb.76:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB2_79
.LBB2_77:                               # %bb.outgoing.i130
    cmpb	$53, %al
    ja	.LBB2_11
# %bb.78:                               # %next.50.i132
    testq	%r8, %r8
    leaq	sparc_out(%rip), %r10
    leaq	sparc_window_out(%rip), %rax
    cmoveq	%r10, %rax
.LBB2_79:                               # %bb.selected.i135
    shlq	$3, %rsi
    addq	%rax, %rsi
    jmp	.LBB2_12
.LBB2_80:                               # %bb.local.i95
    testq	%r8, %r8
    je	.LBB2_111
# %bb.81:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB2_97
.LBB2_82:                               # %bb.incoming.i97
    xorl	%eax, %eax
    testq	%r8, %r8
    je	.LBB2_112
# %bb.83:                               # %bb.incoming.i97
    cmpb	$53, %cl
    ja	.LBB2_112
# %bb.84:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB2_97
.LBB2_85:                               # %bb.outgoing.i87
    cmpb	$53, %cl
    ja	.LBB2_111
# %bb.96:                               # %next.50.i89
    testq	%r8, %r8
    leaq	sparc_out(%rip), %rcx
    leaq	sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
.LBB2_97:                               # %sparc_register.exit103
    shlq	$3, %rsi
    addq	%rax, %rsi
    jne	.LBB2_106
    jmp	.LBB2_111
.LBB2_87:                               # %bb.local.i181
    testq	%r8, %r8
    je	.LBB2_111
# %bb.88:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB2_102
.LBB2_89:                               # %bb.incoming.i183
    xorl	%eax, %eax
    testq	%r8, %r8
    je	.LBB2_112
# %bb.90:                               # %bb.incoming.i183
    cmpb	$53, %r10b
    ja	.LBB2_112
# %bb.91:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB2_102
.LBB2_92:                               # %bb.outgoing.i173
    cmpb	$53, %r10b
    jbe	.LBB2_101
.LBB2_111:
    xorl	%eax, %eax
.LBB2_112:                              # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB2_94:
    leaq	sparc_g1(%rip), %rsi
    jmp	.LBB2_7
.LBB2_95:
    leaq	sparc_g1(%rip), %rsi
    jmp	.LBB2_12
.LBB2_101:                              # %next.50.i175
    testq	%r8, %r8
    leaq	sparc_out(%rip), %rcx
    leaq	sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
.LBB2_102:                              # %bb.selected.i178
    shlq	$3, %rdx
    addq	%rax, %rdx
.LBB2_103:                              # %sparc_register.exit189
    xorl	%eax, %eax
    testq	%rdx, %rdx
    je	.LBB2_112
# %bb.104:                              # %sparc_register.exit189
    testq	%rsi, %rsi
    jne	.LBB2_107
    jmp	.LBB2_112
.LBB2_105:
    leaq	sparc_g1(%rip), %rsi
.LBB2_106:                              # %next.224
    leaq	sparc_zero(%rip), %rdx
.LBB2_107:                              # %next.224
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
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
    movq	%xmm0, 16(%r9)
    movl	$1, %eax
    movl	$24, %ecx
    movq	%rdx, %rsi
    jmp	.LBB2_51
.LBB2_110:
    leaq	sparc_g1(%rip), %rdx
    jmp	.LBB2_103
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_38-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_74-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_72-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_11-.LJTI2_0
    .long	.LBB2_77-.LJTI2_0
.LJTI2_1:
    .long	.LBB2_32-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_65-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_63-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_6-.LJTI2_1
    .long	.LBB2_68-.LJTI2_1
.LJTI2_2:
    .long	.LBB2_60-.LJTI2_2
    .long	.LBB2_112-.LJTI2_2
    .long	.LBB2_89-.LJTI2_2
    .long	.LBB2_112-.LJTI2_2
    .long	.LBB2_112-.LJTI2_2
    .long	.LBB2_87-.LJTI2_2
    .long	.LBB2_112-.LJTI2_2
    .long	.LBB2_112-.LJTI2_2
    .long	.LBB2_92-.LJTI2_2
.LJTI2_3:
    .long	.LBB2_55-.LJTI2_3
    .long	.LBB2_112-.LJTI2_3
    .long	.LBB2_82-.LJTI2_3
    .long	.LBB2_112-.LJTI2_3
    .long	.LBB2_112-.LJTI2_3
    .long	.LBB2_80-.LJTI2_3
    .long	.LBB2_112-.LJTI2_3
    .long	.LBB2_112-.LJTI2_3
    .long	.LBB2_85-.LJTI2_3
    .text
    .seh_endproc
                                        # -- End function
    .def	sparc_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
sparc_memory:                           # @sparc_memory
.seh_proc sparc_memory
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$104, %rsp
    .seh_stackalloc 104
    movapd	%xmm7, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 80
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    leaq	-9(%r9), %rax
    cmpq	$-3, %rax
    jb	.LBB3_1
# %bb.2:                                # %next.246
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %r12
    movq	%rcx, 40(%rsp)                  # 8-byte Spill
    movq	(%r8), %rbp
    leaq	sparc_memory_ops(%rip), %rdx
    movl	$7, %r8d
    movq	%rbp, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB3_8
# %bb.3:                                # %next.291
    movzbl	5(%rax), %ecx
    movq	%rcx, 56(%rsp)                  # 8-byte Spill
    movzbl	6(%rax), %r8d
    leaq	(,%rbx,8), %rsi
    cmpq	$2, %r8
    leaq	-8(,%rbx,8), %rdi
    movl	$8, %eax
    cmovbq	%rdi, %rax
    setb	%r13b
    movq	(%rax,%r14), %r15
    cmpb	$37, (%r15)
    movq	%r8, 48(%rsp)                   # 8-byte Spill
    jne	.LBB3_6
# %bb.4:                                # %next.7.i
    cmpb	$0, 3(%r15)
    jne	.LBB3_6
# %bb.5:                                # %next.15.i
    movzbl	2(%r15), %eax
    leaq	-48(%rax), %rcx
    cmpq	$7, %rcx
    jbe	.LBB3_26
.LBB3_6:                                # %bb.single_operand
    cmpb	$2, %r8b
    leaq	sparc_ld(%rip), %rax
    leaq	sparc_st(%rip), %rdx
    cmovbq	%rax, %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    movq	%r12, %rbp
    movq	56(%rsp), %r12                  # 8-byte Reload
    jne	.LBB3_12
    jmp	.LBB3_1
.LBB3_8:                                # %bb.double_memory
    leaq	sparc_ldd(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %rdi
    testq	%rax, %rax
    setne	%r13b
    je	.LBB3_10
# %bb.9:
    xorl	%ecx, %ecx
    movq	%r12, %rbp
    jmp	.LBB3_11
.LBB3_10:                               # %next.269
    leaq	sparc_std(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movl	$2, %ecx
    testq	%rax, %rax
    movq	%r12, %rbp
    je	.LBB3_1
.LBB3_11:                               # %bb.direction.thread
    movq	%rcx, 48(%rsp)                  # 8-byte Spill
    leaq	(,%rbx,8), %rsi
    testq	%rdi, %rdi
    leaq	-8(,%rbx,8), %rdi
    movl	$8, %eax
    cmovneq	%rdi, %rax
    movq	(%rax,%r14), %r15
    movl	$64, %r12d
.LBB3_12:                               # %bb.float_operand
    movq	%r15, %rcx
    movq	%r12, %rdx
    movq	%rbp, %r8
    callq	asmx_sparc_fp_register
    cmpq	$-1, %rax
    je	.LBB3_1
# %bb.13:                               # %next.333
    testb	%r13b, %r13b
    je	.LBB3_16
# %bb.14:
    leaq	sparc_float_memory_value(%rip), %r13
    movb	$1, %r15b
    movq	40(%rsp), %r9                   # 8-byte Reload
    jmp	.LBB3_17
.LBB3_16:                               # %next.336
    leaq	sparc_float_memory_value(%rip), %r13
    movq	%r13, 32(%rsp)
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%rax, %r8
    movq	%r12, %r9
    movq	%rax, %r15
    callq	asmx_sparc_float_read
    movq	%rax, %r9
    movq	%r15, %rax
    xorl	%r15d, %r15d
.LBB3_17:                               # %bb.operands
    leaq	-24(%rsi), %rcx
    addq	$-16, %rsi
    testb	%r15b, %r15b
    movl	$16, %edx
    cmovneq	%rsi, %rdx
    cmoveq	%rdi, %rcx
    movq	(%rdx,%r14), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB3_1
# %bb.18:                               # %next.369
    movl	%r15d, %edx
    xorb	$1, %dl
    movzbl	%dl, %edx
    shll	$4, %edx
    orq	$8, %rdx
    movq	(%rdx,%r14), %r8
    cmpb	$91, (%r8)
    jne	.LBB3_1
# %bb.19:                               # %next.378
    movq	(%rcx,%r14), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB3_1
# %bb.20:                               # %next.387
    movq	%r12, %rdi
    movq	%rax, %rsi
    movq	%r9, %r12
    leaq	(%r14,%rdx), %rcx
    addq	$8, %rcx
    addq	$-5, %rbx
    movq	%rbx, %rdx
    movq	208(%rsp), %r8
    movq	%rbp, %r9
    callq	sparc_memory_address
    testq	%rax, %rax
    je	.LBB3_1
# %bb.21:                               # %next.405
    testb	$2, 48(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_42
# %bb.22:                               # %next.405
    movq	%rdi, %rbx
    cmpl	$8, %ebx
    movq	%r12, %rcx
    je	.LBB3_43
# %bb.23:                               # %next.414
    movq	%rbp, %rdx
    movq	%r13, %r8
    movq	%rbx, %r9
    movq	%rax, %rdi
    callq	asmx_native_byte_swap
    movq	%rax, %rcx
    movq	%rdi, %rax
    leaq	sparc_endian_value(%rip), %r13
    jmp	.LBB3_43
.LBB3_26:                               # %next.21.i
    movq	%rcx, %r9
    movzbl	1(%r15), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB3_6
# %bb.27:                               # %next.21.i
    leaq	.LJTI3_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB3_28:                               # %bb.global.i
    cmpl	$1, %r9d
    je	.LBB3_51
# %bb.29:                               # %bb.global.i
    testq	%r9, %r9
    jne	.LBB3_6
# %bb.30:                               # %bb.zero.i
    leaq	sparc_zero(%rip), %rcx
    jmp	.LBB3_52
.LBB3_34:                               # %bb.local.i
    cmpq	$0, 208(%rsp)
    je	.LBB3_6
# %bb.35:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB3_41
.LBB3_36:                               # %bb.incoming.i
    cmpq	$0, 208(%rsp)
    je	.LBB3_6
# %bb.37:                               # %bb.incoming.i
    cmpb	$53, %al
    ja	.LBB3_6
# %bb.38:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB3_41
.LBB3_39:                               # %bb.outgoing.i
    cmpb	$53, %al
    ja	.LBB3_6
# %bb.40:                               # %next.50.i
    cmpq	$0, 208(%rsp)
    leaq	sparc_out(%rip), %rcx
    leaq	sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
.LBB3_41:                               # %sparc_register.exit
    shlq	$3, %r9
    addq	%rax, %r9
    movq	%r9, %rcx
    jne	.LBB3_52
    jmp	.LBB3_6
.LBB3_42:
    movq	%r12, %rcx
    movq	%rdi, %rbx
.LBB3_43:                               # %bb.emit
    leaq	sparc_access_load(%rip), %rdx
    leaq	sparc_access_store(%rip), %r8
    testb	%r15b, %r15b
    cmovneq	%rdx, %r8
    leaq	sparc_access_load_immediate(%rip), %r9
    leaq	sparc_access_store_immediate(%rip), %rdx
    cmovneq	%r9, %rdx
    cmpl	$2, %eax
    movd	%ebx, %xmm0
    movd	%r13d, %xmm6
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
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm6            # xmm6 = xmm6[0],xmm4[0],xmm6[1],xmm4[1]
    punpcklqdq	%xmm6, %xmm0            # xmm0 = xmm0[0],xmm6[0]
    movdqu	%xmm0, (%rbp)
    cmovneq	%r8, %rdx
    movq	%rbp, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testb	%r15b, %r15b
    je	.LBB3_58
# %bb.44:                               # %next.454
    cmpl	$8, %ebx
    je	.LBB3_46
# %bb.45:                               # %next.457
    leaq	sparc_memory_value(%rip), %r8
    movq	%rax, %rcx
    movq	%rbp, %rdx
    movq	%rbx, %r9
    callq	asmx_native_byte_swap
    leaq	sparc_endian_value(%rip), %r9
    jmp	.LBB3_47
.LBB3_46:
    leaq	sparc_memory_value(%rip), %r9
.LBB3_47:                               # %bb.extend
    movq	%rsi, %r8
    cmpq	$-1, %rsi
    je	.LBB3_49
# %bb.48:                               # %bb.result_float
    movq	%r9, 32(%rsp)
    movq	%rax, %rcx
    movq	%rbp, %rdx
    movq	%rbx, %r9
    callq	asmx_sparc_float_write
    jmp	.LBB3_58
.LBB3_49:                               # %next.471
    cmpq	$0, 48(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_56
# %bb.50:                               # %next.476
    movl	$64, %ecx
    subq	%rbx, %rcx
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbp)
    leaq	sparc_memory_extend(%rip), %rdx
    jmp	.LBB3_57
.LBB3_51:
    leaq	sparc_g1(%rip), %rcx
.LBB3_52:                               # %next.298
    movq	$-1, %rax
    cmpb	$1, %r8b
    ja	.LBB3_55
# %bb.53:                               # %next.298
    cmpb	$48, (%rcx)
    movq	40(%rsp), %r9                   # 8-byte Reload
    movq	%r12, %rbp
    movq	56(%rsp), %r12                  # 8-byte Reload
    movl	%r13d, %r15d
    movq	%rcx, %r13
    jne	.LBB3_17
.LBB3_1:
    xorl	%eax, %eax
.LBB3_59:                               # %common.ret
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    movaps	80(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB3_55:
    movq	40(%rsp), %r9                   # 8-byte Reload
    movq	%r12, %rbp
    movq	56(%rsp), %r12                  # 8-byte Reload
    movl	%r13d, %r15d
    movq	%rcx, %r13
    jmp	.LBB3_17
.LBB3_56:
    leaq	sparc_memory_move(%rip), %rdx
.LBB3_57:                               # %bb.result
    movq	%xmm6, (%rbp)
    movq	%rax, %rcx
    movq	%rbp, %r8
    callq	asmx_render
.LBB3_58:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB3_59
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_28-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_36-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_34-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_39-.LJTI3_0
    .text
    .seh_endproc
                                        # -- End function
    .def	sparc_direct_call;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_direct_call               # -- Begin function sparc_direct_call
    .p2align	4
sparc_direct_call:                      # @sparc_direct_call
.seh_proc sparc_direct_call
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	%rdx, %rsi
    cmpq	$2, %r9
    setne	%al
    cmpq	$0, 168(%rsp)
    sete	%dl
    orb	%al, %dl
    jne	.LBB4_23
# %bb.2:                                # %next.520
    movq	%rcx, 48(%rsp)                  # 8-byte Spill
    movq	160(%rsp), %rdx
    movq	8(%r8), %rbx
    movq	%rbx, %rcx
    callq	asmx_get_native_call_signature
    testq	%rax, %rax
    je	.LBB4_23
# %bb.3:                                # %next.529
    movq	%rax, %rdi
    cmpq	$2, 8(%rax)
    ja	.LBB4_23
# %bb.6:                                # %next.535
    movl	$16, %edx
    movq	%rdi, %rcx
    callq	asmx_native_word_contract
    testq	%rax, %rax
    je	.LBB4_23
# %bb.7:                                # %next.541
    movq	176(%rsp), %rcx
    movq	(%rdi), %rbp
    movq	16(%rdi), %r12
    movq	%r12, %r15
    andq	$-2, %r15
    testq	%r12, %r12
    setne	%al
    testq	%rbp, %rbp
    setne	%dl
    andb	%al, %dl
    cmpb	$1, %dl
    jne	.LBB4_12
# %bb.8:                                # %next.559.lr.ph
    xorl	%r14d, %r14d
    jmp	.LBB4_10
    .p2align	4
.LBB4_9:                                # %bb.next_prepared
                                        #   in Loop: Header=BB4_10 Depth=1
    incq	%r14
    cmpq	%r14, %rbp
    je	.LBB4_12
.LBB4_10:                               # %next.559
                                        # =>This Inner Loop Header: Depth=1
    movzbl	24(%rdi,%r14), %eax
    cmpb	$4, %al
    jb	.LBB4_9
# %bb.11:                               # %next.568
                                        #   in Loop: Header=BB4_10 Depth=1
    movzbl	%al, %r9d
    movq	%rsi, %rdx
    movq	%r14, %r8
    callq	asmx_sparc_fp_call_argument
    movq	%rax, %rcx
    jmp	.LBB4_9
.LBB4_23:
    xorl	%eax, %eax
.LBB4_24:                               # %common.ret
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB4_12:                               # %bb.call_format
    movq	%r15, 40(%rsp)                  # 8-byte Spill
    cmpq	$4, %r15
    leaq	sparc_call_float(%rip), %rax
    leaq	sparc_call_value(%rip), %r8
    cmoveq	%rax, %r8
    cmpq	$6, %r12
    leaq	sparc_call_void(%rip), %rdx
    cmovneq	%r8, %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    testq	%rbp, %rbp
    je	.LBB4_18
# %bb.13:                               # %next.605.lr.ph
    leaq	sparc_window_out(%rip), %r15
    xorl	%ebx, %ebx
    leaq	sparc_call_argument(%rip), %r14
    jmp	.LBB4_15
    .p2align	4
.LBB4_14:                               # %bb.render_parameter
                                        #   in Loop: Header=BB4_15 Depth=1
    movq	%rax, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_render
    incq	%rbx
    addq	$8, %r15
    cmpq	%rbx, %rbp
    je	.LBB4_18
.LBB4_15:                               # %next.605
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %r9
    testq	%r12, %r12
    je	.LBB4_14
# %bb.16:                               # %next.607
                                        #   in Loop: Header=BB4_15 Depth=1
    cmpb	$4, 24(%rdi,%rbx)
    movq	%r15, %r9
    jb	.LBB4_14
# %bb.17:                               # %bb.float_parameter
                                        #   in Loop: Header=BB4_15 Depth=1
    movq	%rbx, %rcx
    movq	%rax, %r13
    callq	asmx_sparc_fp_call_name
    movq	%rax, %r9
    movq	%r13, %rax
    jmp	.LBB4_14
.LBB4_18:                               # %bb.clobbers
    leaq	-7(%r12), %rcx
    cmpq	$-3, %rcx
    jb	.LBB4_20
# %bb.19:                               # %next.641
    leaq	sparc_call_void_clobber(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB4_20:                               # %bb.finish
    movq	40(%rsp), %rdi                  # 8-byte Reload
    leaq	sparc_call_clobbers(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_sparc_float_clobbers
    cmpq	$4, %rdi
    jne	.LBB4_22
# %bb.21:                               # %next.666
    xorl	%r9d, %r9d
    cmpq	$4, %r12
    setne	%r9b
    shll	$5, %r9d
    addq	$32, %r9
    leaq	sparc_call_result(%rip), %rcx
    movq	%rcx, 32(%rsp)
    movq	%rax, %rcx
    movq	%rsi, %rdx
    xorl	%r8d, %r8d
    callq	asmx_sparc_float_write
.LBB4_22:                               # %bb.saved
    movq	48(%rsp), %rax                  # 8-byte Reload
    movb	$0, (%rax)
    movl	$6, %eax
    jmp	.LBB4_24
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_metadata;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_sparc_metadata             # -- Begin function asmx_sparc_metadata
    .p2align	4
asmx_sparc_metadata:                    # @asmx_sparc_metadata
.seh_proc asmx_sparc_metadata
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	sparc_register_directive(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_2
# %bb.1:                                # %bb.known
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB5_2:                                # %next.694
    leaq	sparc_window_directive(%rip), %rdx
    movq	%rsi, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_streq                      # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	sparc_stack_register;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_stack_register            # -- Begin function sparc_stack_register
    .p2align	4
sparc_stack_register:                   # @sparc_stack_register
.seh_proc sparc_stack_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	sparc_sp(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_2
# %bb.1:                                # %bb.known
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
.LBB6_2:                                # %next.711
    leaq	sparc_o6(%rip), %rdx
    movq	%rsi, %rcx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_streq                      # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	sparc_save_window;
    .scl	2;
    .type	32;
    .endef
    .globl	sparc_save_window               # -- Begin function sparc_save_window
    .p2align	4
sparc_save_window:                      # @sparc_save_window
.seh_proc sparc_save_window
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    xorl	%eax, %eax
    cmpq	$6, 112(%rsp)
    setne	%al
    orq	120(%rsp), %rax
    je	.LBB7_1
.LBB7_7:
    xorl	%eax, %eax
.LBB7_8:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB7_1:                                # %next.732
    movq	%r8, %rdi
    movq	%rdx, %rsi
    movq	%rcx, %r14
    movq	%r9, %r15
    movq	8(%r8), %rbx
    leaq	sparc_sp(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB7_3
# %bb.2:                                # %sparc_stack_register.exit
    leaq	sparc_o6(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_7
.LBB7_3:                                # %next.739
    movq	40(%rdi), %rbx
    leaq	sparc_sp(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB7_5
# %bb.4:                                # %sparc_stack_register.exit25
    leaq	sparc_o6(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_7
.LBB7_5:                                # %next.746
    movq	24(%rdi), %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB7_7
# %bb.6:                                # %next.755
    movq	(%rsi), %rax
    movl	%eax, %ecx
    andl	$15, %ecx
    addq	$175, %rax
    xorl	%edx, %edx
    cmpq	$-3921, %rax                    # imm = 0xF0AF
    setb	%dl
    orq	%rcx, %rdx
    jne	.LBB7_7
# %bb.9:                                # %next.771
    movq	$1, 160(%r15)
    movb	$0, (%r14)
    movl	$1, %eax
    jmp	.LBB7_8
    .seh_endproc
                                        # -- End function
    .def	asmx_sparc_restore;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_sparc_restore:                     # @asmx_sparc_restore
.seh_proc asmx_sparc_restore
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rcx
    leaq	sparc_restore(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_7
# %bb.1:                                # %next.792
    movb	$0, (%rdi)
    cmpq	$1, %r14
    je	.LBB8_41
# %bb.2:                                # %next.792
    cmpq	$6, %r14
    jne	.LBB8_7
# %bb.3:                                # %next.802
    movq	40(%rbx), %r14
    leaq	sparc_g0_name(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_4
.LBB8_41:                               # %bb.restored
    movq	128(%rsp), %rax
    movq	$0, 160(%rax)
    movl	$1, %eax
    jmp	.LBB8_42
.LBB8_4:                                # %next.812
    leaq	sparc_o0(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_7
# %bb.5:                                # %next.820
    movq	8(%rbx), %r14
    cmpb	$37, (%r14)
    jne	.LBB8_6
# %bb.8:                                # %next.7.i.i
    cmpb	$0, 3(%r14)
    jne	.LBB8_7
# %bb.9:                                # %next.15.i.i
    movzbl	2(%r14), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	.LBB8_7
# %bb.10:                               # %next.21.i.i
    movzbl	1(%r14), %r8d
    xorl	%eax, %eax
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	.LBB8_42
# %bb.11:                               # %next.21.i.i
    leaq	.LJTI8_0(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
.LBB8_12:                               # %bb.global.i.i
    cmpl	$1, %ecx
    je	.LBB8_13
# %bb.14:                               # %bb.global.i.i
    testq	%rcx, %rcx
    jne	.LBB8_7
# %bb.15:                               # %bb.zero.i.i
    leaq	sparc_zero(%rip), %r14
    jmp	.LBB8_23
.LBB8_6:                                # %next.71.i
    movq	%r14, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB8_7
# %bb.22:                               # %sparc_operand.exit
    testq	%r14, %r14
    je	.LBB8_7
.LBB8_23:                               # %next.830
    movq	24(%rbx), %rbx
    cmpb	$37, (%rbx)
    jne	.LBB8_24
# %bb.25:                               # %next.7.i.i35
    cmpb	$0, 3(%rbx)
    jne	.LBB8_7
# %bb.26:                               # %next.15.i.i46
    movzbl	2(%rbx), %edx
    leaq	-48(%rdx), %rcx
    cmpq	$7, %rcx
    ja	.LBB8_7
# %bb.27:                               # %next.21.i.i54
    movzbl	1(%rbx), %r8d
    xorl	%eax, %eax
    addl	$-103, %r8d
    cmpl	$8, %r8d
    ja	.LBB8_42
# %bb.28:                               # %next.21.i.i54
    leaq	.LJTI8_1(%rip), %r9
    movslq	(%r9,%r8,4), %r8
    addq	%r9, %r8
    jmpq	*%r8
.LBB8_29:                               # %bb.global.i.i65
    cmpl	$1, %ecx
    je	.LBB8_30
# %bb.31:                               # %bb.global.i.i65
    testq	%rcx, %rcx
    jne	.LBB8_7
# %bb.32:                               # %bb.zero.i.i66
    leaq	sparc_zero(%rip), %rbx
    jmp	.LBB8_40
.LBB8_24:                               # %next.71.i30
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB8_7
# %bb.39:                               # %sparc_operand.exit67
    testq	%rbx, %rbx
    je	.LBB8_7
.LBB8_40:                               # %next.840
    movd	%r14d, %xmm0
    movq	%r14, %xmm1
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
    movq	%rbx, %xmm3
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
    movq	%rbx, %rax
    shrq	$40, %rax
    movdqa	.LCPI8_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%rbx, %rax
    shrq	$48, %rax
    movdqa	.LCPI8_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rbx
    pand	.LCPI8_4(%rip), %xmm2
    movd	%ebx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rsi)
    leaq	sparc_restore_add(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB8_41
.LBB8_20:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB8_21
.LBB8_16:                               # %bb.incoming.i.i
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.17:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB8_21
.LBB8_18:                               # %bb.outgoing.i.i
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.19:
    leaq	sparc_window_out(%rip), %rax
.LBB8_21:                               # %bb.selected.i.i
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %r14
    testq	%r14, %r14
    jne	.LBB8_23
.LBB8_7:
    xorl	%eax, %eax
.LBB8_42:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
.LBB8_13:
    leaq	sparc_g1(%rip), %r14
    jmp	.LBB8_23
.LBB8_37:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB8_38
.LBB8_33:                               # %bb.incoming.i.i63
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.34:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB8_38
.LBB8_35:                               # %bb.outgoing.i.i56
    cmpb	$53, %dl
    ja	.LBB8_7
# %bb.36:
    leaq	sparc_window_out(%rip), %rax
.LBB8_38:                               # %bb.selected.i.i59
    shlq	$3, %rcx
    addq	%rax, %rcx
    movq	%rcx, %rbx
    testq	%rbx, %rbx
    jne	.LBB8_40
    jmp	.LBB8_7
.LBB8_30:
    leaq	sparc_g1(%rip), %rbx
    jmp	.LBB8_40
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        # -- End function
    .def	sparc_branch_operands;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
sparc_branch_operands:                  # @sparc_branch_operands
.seh_proc sparc_branch_operands
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$48, %rsp
    .seh_stackalloc 48
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r15
    cmpq	$2, %r9
    jne	.LBB9_1
# %bb.39:                               # %bb.jump
    leaq	sparc_ba(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_41
# %bb.40:                               # %next.1036
    leaq	sparc_b(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_1
.LBB9_41:                               # %bb.jump_target
    movq	8(%rbx), %rcx
    movb	$0, (%rdi)
    leaq	sparc_jump(%rip), %rdi
.LBB9_42:                               # %bb.label
    callq	asmx_native_label
    testq	%rax, %rax
    je	.LBB9_43
# %bb.45:                               # %next.1054
    movq	160(%rsp), %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movl	$5, %ecx
    jmp	.LBB9_44
.LBB9_1:                                # %bb.conditional
    leaq	sparc_branches(%rip), %rdx
    movl	$17, %r8d
    movq	%r15, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB9_43
# %bb.2:                                # %next.881
    movzbl	16(%rax), %r12d
    cmpq	$4, %r14
    jb	.LBB9_7
# %bb.3:                                # %next.893
    movq	8(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB9_7
# %bb.4:                                # %next.901
    movq	%rax, %r13
    movq	16(%rbx), %r15
    leaq	sparc_taken(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_6
# %bb.5:                                # %next.911
    leaq	sparc_not_taken(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_43
.LBB9_6:                                # %bb.skip_hint
    addq	$16, %rbx
    addq	$-2, %r14
    movq	%r13, %rax
.LBB9_7:                                # %bb.compare_register
    testb	$2, %r12b
    jne	.LBB9_8
# %bb.27:                               # %bb.compare_flags
    movq	144(%rsp), %rcx
    cmpb	$0, 40(%rcx)
    je	.LBB9_43
# %bb.28:                               # %next.943
    cmpq	$2, %r14
    jne	.LBB9_29
.LBB9_33:                               # %bb.narrow_compare
    movq	%rax, %r15
    testb	$1, %r12b
    leaq	sparc_narrow_unsigned(%rip), %rax
    leaq	sparc_narrow_signed(%rip), %rdx
    cmoveq	%rax, %rdx
    leaq	sparc_cmp_left(%rip), %rax
    movq	%rax, %xmm0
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
    leaq	sparc_cmp_right(%rip), %rax
    movq	%rax, %xmm2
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
    movdqu	%xmm0, 16(%rsi)
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    cmpq	$2, %r14
    jne	.LBB9_34
# %bb.37:                               # %bb.default_target
    addq	$8, %rbx
    leaq	sparc_narrow_left(%rip), %rdx
    leaq	sparc_narrow_right(%rip), %rcx
    movq	%r15, %rax
    jmp	.LBB9_38
.LBB9_8:                                # %next.925
    cmpq	$4, %r14
    jne	.LBB9_43
# %bb.9:                                # %next.929
    movq	8(%rbx), %rcx
    cmpb	$37, (%rcx)
    jne	.LBB9_43
# %bb.10:                               # %next.7.i
    cmpb	$0, 3(%rcx)
    jne	.LBB9_43
# %bb.11:                               # %next.15.i
    movzbl	2(%rcx), %r8d
    leaq	-48(%r8), %rdx
    cmpq	$7, %rdx
    ja	.LBB9_43
# %bb.12:                               # %next.21.i
    movzbl	1(%rcx), %r10d
    xorl	%ecx, %ecx
    addl	$-103, %r10d
    cmpl	$8, %r10d
    ja	.LBB9_44
# %bb.13:                               # %next.21.i
    movq	152(%rsp), %r9
    leaq	.LJTI9_0(%rip), %r11
    movslq	(%r11,%r10,4), %r10
    addq	%r11, %r10
    jmpq	*%r10
.LBB9_14:                               # %bb.global.i
    cmpl	$1, %edx
    je	.LBB9_15
# %bb.16:                               # %bb.global.i
    testq	%rdx, %rdx
    jne	.LBB9_43
# %bb.17:                               # %bb.zero.i
    leaq	sparc_zero(%rip), %rcx
    movq	%rcx, %rdx
    jmp	.LBB9_35
.LBB9_29:                               # %next.949
    cmpq	$4, %r14
    jne	.LBB9_43
# %bb.30:                               # %next.953
    movq	%rax, %r13
    movq	8(%rbx), %r15
    leaq	sparc_xcc(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_32
# %bb.31:
    leaq	sparc_cmp_left(%rip), %rdx
    leaq	sparc_cmp_right(%rip), %rcx
    movq	%r13, %rax
    jmp	.LBB9_35
.LBB9_34:
    leaq	sparc_narrow_left(%rip), %rdx
    leaq	sparc_narrow_right(%rip), %rcx
    movq	%r15, %rax
.LBB9_35:                               # %bb.explicit_target
    movq	16(%rbx), %r8
    cmpb	$44, (%r8)
    jne	.LBB9_43
# %bb.36:                               # %next.1003
    addq	$24, %rbx
.LBB9_38:                               # %bb.condition
    movq	(%rbx), %rbx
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
    movq	%xmm1, (%rsi)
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
    movdqu	%xmm1, 16(%rsi)
    leaq	sparc_branch_condition(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rbx, %rcx
    leaq	sparc_branch(%rip), %rdi
    jmp	.LBB9_42
.LBB9_32:                               # %next.963
    leaq	sparc_icc(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    movq	%r13, %rax
    jne	.LBB9_33
    jmp	.LBB9_43
.LBB9_21:                               # %bb.local.i
    testq	%r9, %r9
    je	.LBB9_43
# %bb.22:
    leaq	sparc_local(%rip), %rcx
    jmp	.LBB9_25
.LBB9_18:                               # %bb.incoming.i
    xorl	%ecx, %ecx
    testq	%r9, %r9
    je	.LBB9_44
# %bb.19:                               # %bb.incoming.i
    cmpb	$53, %r8b
    ja	.LBB9_44
# %bb.20:
    leaq	sparc_out(%rip), %rcx
    jmp	.LBB9_25
.LBB9_23:                               # %bb.outgoing.i
    cmpb	$53, %r8b
    ja	.LBB9_43
# %bb.24:                               # %next.50.i
    testq	%r9, %r9
    leaq	sparc_out(%rip), %r8
    leaq	sparc_window_out(%rip), %rcx
    cmoveq	%r8, %rcx
.LBB9_25:                               # %sparc_register.exit
    shlq	$3, %rdx
    addq	%rcx, %rdx
    je	.LBB9_43
# %bb.26:
    leaq	sparc_zero(%rip), %rcx
    jmp	.LBB9_35
.LBB9_43:
    xorl	%ecx, %ecx
.LBB9_44:                               # %common.ret
    movq	%rcx, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB9_15:
    leaq	sparc_g1(%rip), %rdx
    leaq	sparc_zero(%rip), %rcx
    jmp	.LBB9_35
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI9_0:
    .long	.LBB9_14-.LJTI9_0
    .long	.LBB9_44-.LJTI9_0
    .long	.LBB9_18-.LJTI9_0
    .long	.LBB9_44-.LJTI9_0
    .long	.LBB9_44-.LJTI9_0
    .long	.LBB9_21-.LJTI9_0
    .long	.LBB9_44-.LJTI9_0
    .long	.LBB9_44-.LJTI9_0
    .long	.LBB9_23-.LJTI9_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_sparc;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_sparc:                       # @asmx_lower_sparc
.seh_proc asmx_lower_sparc
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$88, %rsp
    .seh_stackalloc 88
    movapd	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%r9, %r12
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	192(%rsp), %rbx
    movq	(%r8), %r13
    movq	160(%rbx), %r14
    cmpq	$0, 200(%rsp)
    je	.LBB10_1
.LBB10_14:                              # %bb.ordinary
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	asmx_lower_sparc_float
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.15:                               # %next.1197
    movq	%r14, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	sparc_memory
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB10_6
# %bb.16:                               # %next.1210
    cmpq	$6, %r12
    ja	.LBB10_70
# %bb.17:                               # %next.1210
    movl	$84, %eax
    btq	%r12, %rax
    jae	.LBB10_70
# %bb.18:                               # %next.1224
    cmpq	$4, %r12
    jne	.LBB10_20
# %bb.19:                               # %next.1226
    leaq	sparc_cmp(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_20
# %bb.66:                               # %bb.capture_compare
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_70
# %bb.67:                               # %next.1448
    movq	8(%r15), %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	sparc_operand
    testq	%rax, %rax
    je	.LBB10_70
# %bb.68:                               # %next.1459
    movq	%rax, %r12
    movq	24(%r15), %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	sparc_operand
    testq	%rax, %rax
    je	.LBB10_70
# %bb.69:                               # %next.1470
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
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
    movdqu	%xmm0, 16(%rsi)
    leaq	sparc_cmp_capture(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    movb	$1, 40(%rbx)
    jmp	.LBB10_6
.LBB10_1:                               # %next.1078
    leaq	sparc_save(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_2
# %bb.9:                                # %bb.save
    movq	%r14, 40(%rsp)
    movq	%r12, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	sparc_save_window
    jmp	.LBB10_6
.LBB10_2:                               # %next.1086
    cmpq	$1, %r12
    jne	.LBB10_10
# %bb.3:                                # %next.1090
    leaq	sparc_retl(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_4
# %bb.7:                                # %bb.leaf_return
    testq	%r14, %r14
    jne	.LBB10_70
# %bb.8:
    movl	$3, %eax
    jmp	.LBB10_6
.LBB10_10:                              # %bb.branch
    movq	208(%rsp), %rbp
    leaq	sparc_call(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_11
# %bb.71:                               # %bb.direct_call
    movq	%rbp, 48(%rsp)
    movq	%r14, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	sparc_direct_call
    jmp	.LBB10_6
.LBB10_20:                              # %bb.result_operand
    movq	-8(%r15,%r12,8), %rcx
    cmpb	$37, (%rcx)
    jne	.LBB10_70
# %bb.21:                               # %next.7.i
    cmpb	$0, 3(%rcx)
    jne	.LBB10_70
# %bb.22:                               # %next.15.i
    movzbl	2(%rcx), %eax
    leaq	-48(%rax), %rbx
    cmpq	$7, %rbx
    ja	.LBB10_70
# %bb.23:                               # %next.21.i
    movzbl	1(%rcx), %ecx
    addl	$-103, %ecx
    cmpl	$8, %ecx
    ja	.LBB10_70
# %bb.24:                               # %next.21.i
    leaq	.LJTI10_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB10_25:                              # %bb.global.i
    cmpl	$1, %ebx
    je	.LBB10_26
# %bb.27:                               # %bb.global.i
    testq	%rbx, %rbx
    jne	.LBB10_70
# %bb.28:                               # %bb.zero.i
    leaq	sparc_zero(%rip), %rbx
    jmp	.LBB10_37
.LBB10_4:                               # %next.1098
    leaq	sparc_ret(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_70
# %bb.5:                                # %next.1098
    movl	$4, %eax
    testq	%r14, %r14
    jne	.LBB10_6
.LBB10_70:                              # %bb.invalid
    xorl	%eax, %eax
.LBB10_6:                               # %common.ret
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$88, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB10_11:                              # %next.1135
    movq	%rbp, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	asmx_sparc_float_branch
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.12:                               # %next.1148
    movq	%rbp, 48(%rsp)
    movq	%r14, 40(%rsp)
    movq	%rbx, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	sparc_branch_operands
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.13:                               # %next.1165
    movq	(%r15), %r13
    jmp	.LBB10_14
.LBB10_32:                              # %bb.local.i
    testq	%r14, %r14
    je	.LBB10_70
# %bb.33:
    leaq	sparc_local(%rip), %rax
    jmp	.LBB10_36
.LBB10_29:                              # %bb.incoming.i
    testq	%r14, %r14
    je	.LBB10_70
# %bb.30:                               # %bb.incoming.i
    cmpb	$53, %al
    ja	.LBB10_70
# %bb.31:
    leaq	sparc_out(%rip), %rax
    jmp	.LBB10_36
.LBB10_34:                              # %bb.outgoing.i
    cmpb	$53, %al
    ja	.LBB10_70
# %bb.35:                               # %next.50.i
    testq	%r14, %r14
    leaq	sparc_out(%rip), %rcx
    leaq	sparc_window_out(%rip), %rax
    cmoveq	%rcx, %rax
.LBB10_36:                              # %sparc_register.exit
    shlq	$3, %rbx
    addq	%rax, %rbx
    jne	.LBB10_37
    jmp	.LBB10_70
.LBB10_26:
    leaq	sparc_g1(%rip), %rbx
.LBB10_37:                              # %next.1248
    movzbl	(%rbx), %ebp
    cmpq	$2, %r12
    jne	.LBB10_38
# %bb.53:                               # %bb.clear
    leaq	sparc_clr(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB10_70
# %bb.54:
    leaq	sparc_zero(%rip), %rcx
.LBB10_58:                              # %bb.move
    cmpb	$48, %bpl
    jne	.LBB10_59
.LBB10_48:                              # %bb.skip
    movb	$0, (%rdi)
    jmp	.LBB10_6
.LBB10_38:                              # %next.1254
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_70
# %bb.39:                               # %next.1262
    cmpq	$4, %r12
    jne	.LBB10_40
# %bb.55:                               # %bb.two_operands
    leaq	sparc_sethi(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_56
# %bb.61:                               # %bb.sethi
    movq	8(%r15), %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB10_70
# %bb.62:                               # %next.1415
    cmpb	$48, %bpl
    jne	.LBB10_64
# %bb.63:
    movl	$1, %eax
    movb	$0, (%rdi)
    jmp	.LBB10_6
.LBB10_59:                              # %next.1390
    leaq	8(%rsi), %r8
    leaq	sparc_unary(%rip), %rdx
    movl	$16, %eax
    movq	%rbx, %r12
    movq	%rcx, %rbx
.LBB10_60:                              # %bb.emit
    movd	%r12d, %xmm1
    movq	%r12, %xmm0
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
    movq	%xmm1, (%r8)
    movd	%ebx, %xmm1
    movq	%rbx, %xmm2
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
    movq	%xmm1, (%rsi,%rax)
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
.LBB10_65:                              # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB10_6
.LBB10_40:                              # %next.1264
    leaq	sparc_operations(%rip), %rdx
    movl	$17, %r8d
    movq	%r13, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB10_70
# %bb.41:                               # %next.1273
    movq	%rax, %r12
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_70
# %bb.42:                               # %next.1281
    movq	8(%r15), %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	sparc_operand
    testq	%rax, %rax
    je	.LBB10_70
# %bb.43:                               # %next.1292
    movq	%rax, %r13
    movq	24(%r15), %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	sparc_operand
    testq	%rax, %rax
    je	.LBB10_70
# %bb.44:                               # %next.1303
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
    movdqu	%xmm0, 16(%rsi)
    movzbl	16(%r12), %eax
    testl	%eax, %eax
    je	.LBB10_47
# %bb.45:                               # %next.1303
    cmpl	$2, %eax
    jne	.LBB10_46
# %bb.49:                               # %bb.divide
    leaq	sparc_div_guard(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$48, %bpl
    jne	.LBB10_51
# %bb.50:
    movl	$1, %eax
    jmp	.LBB10_6
.LBB10_56:                              # %next.1369
    leaq	sparc_mov(%rip), %rdx
    movq	%r13, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_70
# %bb.57:                               # %next.1377
    movq	8(%r15), %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	sparc_operand
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB10_58
    jmp	.LBB10_70
.LBB10_64:                              # %next.1417
    movd	(%rsi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    pslld	$10, %xmm0
    movq	%xmm0, (%rsi)
    leaq	sparc_high_value(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    jmp	.LBB10_65
.LBB10_46:                              # %next.1317
    leaq	sparc_negate_rhs(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	sparc_inverted(%rip), %rax
    movq	%rax, %xmm0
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 24(%rsi)
.LBB10_47:                              # %bb.binary
    cmpb	$48, %bpl
    movl	$1, %eax
    je	.LBB10_48
    jmp	.LBB10_52
.LBB10_51:
    movq	%rax, %rdi
.LBB10_52:                              # %next.1343
    addq	$8, %r12
    leaq	sparc_binary(%rip), %rdx
    movl	$8, %eax
    movq	%rsi, %r8
    jmp	.LBB10_60
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI10_0:
    .long	.LBB10_25-.LJTI10_0
    .long	.LBB10_70-.LJTI10_0
    .long	.LBB10_29-.LJTI10_0
    .long	.LBB10_70-.LJTI10_0
    .long	.LBB10_70-.LJTI10_0
    .long	.LBB10_32-.LJTI10_0
    .long	.LBB10_70-.LJTI10_0
    .long	.LBB10_70-.LJTI10_0
    .long	.LBB10_34-.LJTI10_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	sparc_operations                # @sparc_operations
sparc_operations:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000mulx\000\000\000\000mul\000\000\000\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000andn\000\000\000\000and\000\000\000\000\000\001orn\000\000\000\000\000or\000\000\000\000\000\000\001xnor\000\000\000\000xor\000\000\000\000\000\001sll\000\000\000\000\000shl32\000\000\000\000srl\000\000\000\000\000lshr32\000\000\000sra\000\000\000\000\000ashr32s\000\000sllx\000\000\000\000shl\000\000\000\000\000\000srlx\000\000\000\000lshr\000\000\000\000\000srax\000\000\000\000ashr\000\000\000\000\000udivx\000\000\000udiv\000\000\000\000\002sdivx\000\000\000sdiv\000\000\000\000\002"

    .globl	sparc_out                       # @sparc_out
sparc_out:
    .asciz	"o0\000\000\000\000\000\000o1\000\000\000\000\000\000o2\000\000\000\000\000\000o3\000\000\000\000\000\000o4\000\000\000\000\000\000o5\000\000\000\000\000\000o6\000\000\000\000\000\000o7\000\000\000\000\000"

    .globl	sparc_window_out                # @sparc_window_out
sparc_window_out:
    .asciz	"out0\000\000\000\000out1\000\000\000\000out2\000\000\000\000out3\000\000\000\000out4\000\000\000\000out5\000\000\000\000out6\000\000\000\000out7\000\000\000"

    .globl	sparc_local                     # @sparc_local
sparc_local:
    .asciz	"l0\000\000\000\000\000\000l1\000\000\000\000\000\000l2\000\000\000\000\000\000l3\000\000\000\000\000\000l4\000\000\000\000\000\000l5\000\000\000\000\000\000l6\000\000\000\000\000\000l7\000\000\000\000\000"

    .globl	sparc_g1                        # @sparc_g1
sparc_g1:
    .asciz	"g1"

    .globl	sparc_zero                      # @sparc_zero
sparc_zero:
    .asciz	"0"

    .globl	sparc_sp                        # @sparc_sp
sparc_sp:
    .asciz	"%sp"

    .globl	sparc_o6                        # @sparc_o6
sparc_o6:
    .asciz	"%o6"

    .globl	sparc_o0                        # @sparc_o0
sparc_o0:
    .asciz	"%o0"

    .globl	sparc_g0_name                   # @sparc_g0_name
sparc_g0_name:
    .asciz	"%g0"

    .globl	sparc_save                      # @sparc_save
sparc_save:
    .asciz	"save"

    .globl	sparc_restore                   # @sparc_restore
sparc_restore:
    .asciz	"restore"

    .globl	sparc_retl                      # @sparc_retl
sparc_retl:
    .asciz	"retl"

    .globl	sparc_ret                       # @sparc_ret
sparc_ret:
    .asciz	"ret"

    .globl	sparc_mov                       # @sparc_mov
sparc_mov:
    .asciz	"mov"

    .globl	sparc_clr                       # @sparc_clr
sparc_clr:
    .asciz	"clr"

    .globl	sparc_sethi                     # @sparc_sethi
sparc_sethi:
    .asciz	"sethi"

    .globl	sparc_register_directive        # @sparc_register_directive
sparc_register_directive:
    .asciz	".register"

    .globl	sparc_window_directive          # @sparc_window_directive
sparc_window_directive:
    .asciz	".cfi_window_save"

    .globl	sparc_binary                    # @sparc_binary
sparc_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	sparc_unary                     # @sparc_unary
sparc_unary:
    .asciz	"    mov #b, #c\n"

    .globl	sparc_high_value                # @sparc_high_value
sparc_high_value:
    .asciz	"    mov #s, #0\n"

    .globl	sparc_negate_rhs                # @sparc_negate_rhs
sparc_negate_rhs:
    .asciz	"    xor __asmx_sparc_not, #d, -1\n"

    .globl	sparc_inverted                  # @sparc_inverted
sparc_inverted:
    .asciz	"__asmx_sparc_not"

    .globl	sparc_div_guard                 # @sparc_div_guard
sparc_div_guard:
    .asciz	"    eq __asmx_sparc_div_zero, #d, 0\n    .asmx_trap_if __asmx_sparc_div_zero\n"

    .globl	sparc_restore_add               # @sparc_restore_add
sparc_restore_add:
    .asciz	"    add o0, #c, #d\n"

    .globl	sparc_cmp                       # @sparc_cmp
sparc_cmp:
    .asciz	"cmp"

    .globl	sparc_icc                       # @sparc_icc
sparc_icc:
    .asciz	"%icc"

    .globl	sparc_xcc                       # @sparc_xcc
sparc_xcc:
    .asciz	"%xcc"

    .globl	sparc_ba                        # @sparc_ba
sparc_ba:
    .asciz	"ba"

    .globl	sparc_b                         # @sparc_b
sparc_b:
    .asciz	"b"

    .globl	sparc_taken                     # @sparc_taken
sparc_taken:
    .asciz	"pt"

    .globl	sparc_not_taken                 # @sparc_not_taken
sparc_not_taken:
    .asciz	"pn"

    .globl	sparc_cmp_left                  # @sparc_cmp_left
sparc_cmp_left:
    .asciz	"__asmx_sparc_left"

    .globl	sparc_cmp_right                 # @sparc_cmp_right
sparc_cmp_right:
    .asciz	"__asmx_sparc_right"

    .globl	sparc_cmp_capture               # @sparc_cmp_capture
sparc_cmp_capture:
    .asciz	"    mov __asmx_sparc_left, #c\n    mov __asmx_sparc_right, #d\n"

    .globl	sparc_narrow_signed             # @sparc_narrow_signed
sparc_narrow_signed:
    .asciz	"    mov32s __asmx_sparc_cc_l, #c\n    mov32s __asmx_sparc_cc_r, #d\n"

    .globl	sparc_narrow_unsigned           # @sparc_narrow_unsigned
sparc_narrow_unsigned:
    .asciz	"    mov32 __asmx_sparc_cc_l, #c\n    mov32 __asmx_sparc_cc_r, #d\n"

    .globl	sparc_narrow_left               # @sparc_narrow_left
sparc_narrow_left:
    .asciz	"__asmx_sparc_cc_l"

    .globl	sparc_narrow_right              # @sparc_narrow_right
sparc_narrow_right:
    .asciz	"__asmx_sparc_cc_r"

    .globl	sparc_branch_condition          # @sparc_branch_condition
sparc_branch_condition:
    .asciz	"    #a __asmx_sparc_branch, #c, #d\n"

    .globl	sparc_branch                    # @sparc_branch
sparc_branch:
    .asciz	"    br __asmx_sparc_branch, asmx_bb_#s\n"

    .globl	sparc_jump                      # @sparc_jump
sparc_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	sparc_branches                  # @sparc_branches
sparc_branches:
    .asciz	"be\000\000\000\000\000\000eq\000\000\000\000\000\000\000bz\000\000\000\000\000\000eq\000\000\000\000\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000\000bnz\000\000\000\000\000ne\000\000\000\000\000\000\000bl\000\000\000\000\000\000slt\000\000\000\000\000\001ble\000\000\000\000\000sle\000\000\000\000\000\001bg\000\000\000\000\000\000sgt\000\000\000\000\000\001bge\000\000\000\000\000sge\000\000\000\000\000\001bcs\000\000\000\000\000ult\000\000\000\000\000\000blu\000\000\000\000\000ult\000\000\000\000\000\000bcc\000\000\000\000\000uge\000\000\000\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000\000bgu\000\000\000\000\000ugt\000\000\000\000\000\000bleu\000\000\000\000ule\000\000\000\000\000\000brz\000\000\000\000\000eq\000\000\000\000\000\000\002brnz\000\000\000\000ne\000\000\000\000\000\000\002brlz\000\000\000\000slt\000\000\000\000\000\002brlez\000\000\000sle\000\000\000\000\000\002brgz\000\000\000\000sgt\000\000\000\000\000\002brgez\000\000\000sge\000\000\000\000\000\002"

    .globl	sparc_memory_ops                # @sparc_memory_ops
sparc_memory_ops:
    .asciz	"ldub\000\b\000ldsb\000\b\001lduh\000\020\000ldsh\000\020\001ld\000\000\000 \000lduw\000 \000ldsw\000 \001ldx\000\000@\000stb\000\000\b\002sth\000\000\020\002st\000\000\000 \002stw\000\000 \002stx\000\000@\002"

    .globl	sparc_access_load               # @sparc_access_load
sparc_access_load:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #d\n"

    .globl	sparc_access_store              # @sparc_access_store
sparc_access_store:
    .asciz	"    store#0 #c, #d, #b\n"

    .globl	sparc_access_load_immediate     # @sparc_access_load_immediate
sparc_access_load_immediate:
    .asciz	"    load#0 __asmx_sparc_memory, #c, #3\n"

    .globl	sparc_access_store_immediate    # @sparc_access_store_immediate
sparc_access_store_immediate:
    .asciz	"    store#0 #c, #3, #b\n"

    .globl	sparc_memory_value              # @sparc_memory_value
sparc_memory_value:
    .asciz	"__asmx_sparc_memory"

    .globl	sparc_endian_value              # @sparc_endian_value
sparc_endian_value:
    .asciz	"__asmx_endian_value"

    .globl	sparc_memory_extend             # @sparc_memory_extend
sparc_memory_extend:
    .asciz	"    shl #a, #s, #1\n    ashr #a, #a, #1\n"

    .globl	sparc_memory_move               # @sparc_memory_move
sparc_memory_move:
    .asciz	"    mov #a, #s\n"

    .globl	sparc_float_memory_value        # @sparc_float_memory_value
sparc_float_memory_value:
    .asciz	"__asmx_sparc_fp_memory"

    .globl	sparc_ld                        # @sparc_ld
sparc_ld:
    .asciz	"ld"

    .globl	sparc_ldd                       # @sparc_ldd
sparc_ldd:
    .asciz	"ldd"

    .globl	sparc_st                        # @sparc_st
sparc_st:
    .asciz	"st"

    .globl	sparc_std                       # @sparc_std
sparc_std:
    .asciz	"std"

    .globl	sparc_call                      # @sparc_call
sparc_call:
    .asciz	"call"

    .globl	sparc_call_value                # @sparc_call_value
sparc_call_value:
    .asciz	"    call out0, #s"

    .globl	sparc_call_void                 # @sparc_call_void
sparc_call_void:
    .asciz	"    call_void #s"

    .globl	sparc_call_float                # @sparc_call_float
sparc_call_float:
    .asciz	"    call __asmx_sparc_call_value, #s"

    .globl	sparc_call_result               # @sparc_call_result
sparc_call_result:
    .asciz	"__asmx_sparc_call_value"

    .globl	sparc_call_argument             # @sparc_call_argument
sparc_call_argument:
    .asciz	", #s"

    .globl	sparc_call_void_clobber         # @sparc_call_void_clobber
sparc_call_void_clobber:
    .asciz	"\n    .asmx_kill out0"

    .globl	sparc_call_clobbers             # @sparc_call_clobbers
sparc_call_clobbers:
    .asciz	"\n    .asmx_kill out1\n    .asmx_kill out2\n    .asmx_kill out3\n    .asmx_kill out4\n    .asmx_kill out5\n    .asmx_kill g1\n"

