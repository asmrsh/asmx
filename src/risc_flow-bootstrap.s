    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_native_label               # -- Begin function asmx_native_label
    .p2align 4
    .type	asmx_native_label,@function
asmx_native_label:                      # @asmx_native_label
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$46, (%rdi)
    jne	.LBB0_2
# %bb.1:                                # %next.6
    movq	%rdi, %rbx
    incq	%rbx
    movq	%rbx, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    jne	.LBB0_3
.LBB0_2:                                # %bb.invalid
    xorl	%ebx, %ebx
.LBB0_3:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_native_label, .Lfunc_end0-asmx_native_label
    .cfi_endproc
                                        # -- End function
    .globl	asmx_risc_table                 # -- Begin function asmx_risc_table
    .p2align 4
    .type	asmx_risc_table,@function
asmx_risc_table:                        # @asmx_risc_table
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
    cmpb	$0, (%rdi)
    je	.LBB1_4
# %bb.1:                                # %next.22.preheader
    movq	%rsi, %r14
    movq	%rdi, %rbx
    .p2align	4
.LBB1_2:                                # %next.22
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_5
# %bb.3:                                # %next.29
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 20(%rbx)
    leaq	20(%rbx), %rbx
    jne	.LBB1_2
.LBB1_4:
    xorl	%ebx, %ebx
.LBB1_5:                                # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_risc_table, .Lfunc_end1-asmx_risc_table
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_risc_flow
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
    .globl	asmx_risc_flow
    .p2align 4
    .type	asmx_risc_flow,@function
asmx_risc_flow:                         # @asmx_risc_flow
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
    movq	%rcx, %r15
    cmpq	$2, %r8
    jne	.LBB2_5
# %bb.1:                                # %entry
    movq	arm_flow@GOTPCREL(%rip), %rax
    cmpb	$0, (%rax)
    jne	.LBB2_2
    jmp	.LBB2_51
.LBB2_5:
    movq	rv_flow@GOTPCREL(%rip), %rax
    cmpb	$0, (%rax)
    je	.LBB2_51
.LBB2_2:                                # %next.22.i.preheader
    movq	%r8, 24(%rsp)                   # 8-byte Spill
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	(%rdx), %rbp
    movq	%rax, %rbx
    leaq	20(%rax), %r12
    xorl	%r13d, %r13d
    xorl	%r14d, %r14d
    .p2align	4
.LBB2_3:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r12), %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_7
# %bb.4:                                # %next.29.i
                                        #   in Loop: Header=BB2_3 Depth=1
    addq	$-20, %r14
    cmpb	$0, (%r12)
    leaq	20(%r12), %r12
    jne	.LBB2_3
    jmp	.LBB2_52
.LBB2_7:                                # %asmx_risc_table.exit
    cmpq	%rbx, %r14
    je	.LBB2_51
# %bb.8:                                # %next.54
    movq	%rbx, %r12
    subq	%r14, %r12
    movzbl	16(%r12), %eax
    addq	$8, %r12
    cmpl	$98, %eax
    je	.LBB2_22
# %bb.9:                                # %next.54
    cmpl	$100, %eax
    movq	32(%rsp), %r14                  # 8-byte Reload
    jne	.LBB2_29
# %bb.10:                               # %bb.binary_branch
    cmpq	$6, %r15
    jne	.LBB2_51
# %bb.11:                               # %next.130
    movq	8(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB2_51
# %bb.12:                               # %next.137
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_51
# %bb.13:                               # %next.145
    movq	%rax, %rbp
    movq	24(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB2_51
# %bb.14:                               # %next.152
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_51
# %bb.15:                               # %next.160
    movq	40(%r14), %r15
    cmpb	$46, (%r15)
    jne	.LBB2_51
# %bb.16:                               # %next.6.i91
    movq	%r12, %rbx
    movq	%rax, %r12
    leaq	1(%r15), %rdi
    callq	asmx_is_identifier@PLT
    xorl	%r13d, %r13d
    incq	%r15
    je	.LBB2_52
# %bb.17:                               # %next.6.i91
    testq	%rax, %rax
    je	.LBB2_52
# %bb.18:                               # %next.167
    movq	%rbx, %rcx
    movd	%ecx, %xmm1
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%ebp, %xmm2
    movq	%rbp, %xmm3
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
    movq	16(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm1, (%rax)
    movd	%r12d, %xmm1
    movq	%r12, %xmm2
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
    movd	%r15d, %xmm2
    movq	%r15, %xmm3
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
    movdqu	%xmm1, 16(%rax)
    cmpq	$11, 24(%rsp)                   # 8-byte Folded Reload
    jne	.LBB2_54
# %bb.19:                               # %next.184
    cmpb	$115, (%rcx)
    movq	8(%rsp), %rdi                   # 8-byte Reload
    jne	.LBB2_55
# %bb.20:                               # %next.184
    movq	flow_rv32_signed@GOTPCREL(%rip), %rsi
    jmp	.LBB2_28
.LBB2_22:                               # %bb.simple_jump
    cmpq	$2, %r15
    movq	32(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB2_51
# %bb.23:                               # %next.195
    movq	8(%rbx), %r14
    cmpb	$46, (%r14)
    jne	.LBB2_51
# %bb.24:                               # %next.6.i102
    leaq	1(%r14), %rdi
    callq	asmx_is_identifier@PLT
    xorl	%r13d, %r13d
    incq	%r14
    je	.LBB2_52
# %bb.25:                               # %next.6.i102
    testq	%rax, %rax
    je	.LBB2_52
# %bb.26:                               # %next.202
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r14d, %xmm2
    movq	%r14, %xmm3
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
    movq	16(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm0, (%rax)
    movq	flow_jump@GOTPCREL(%rip), %rsi
.LBB2_27:                               # %bb.render
    movq	8(%rsp), %rdi                   # 8-byte Reload
.LBB2_28:                               # %bb.render
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %r13d
    jmp	.LBB2_52
.LBB2_29:                               # %next.66
    cmpq	$4, %r15
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB2_51
# %bb.30:                               # %next.70
    movq	8(%r14), %rdi
    movl	$120, %r15d
    cmpq	$2, %rcx
    jne	.LBB2_36
# %bb.31:                               # %next.74
    movzbl	(%rdi), %r15d
    leal	-121(%r15), %eax
    cmpb	$-2, %al
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jb	.LBB2_51
.LBB2_36:                               # %bb.single_register
    movq	%r15, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB2_51
# %bb.37:                               # %next.96
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_51
# %bb.38:                               # %next.104
    movq	24(%r14), %r14
    cmpb	$46, (%r14)
    jne	.LBB2_51
# %bb.39:                               # %next.6.i
    movq	%r12, %rbx
    movq	%rax, %r12
    leaq	1(%r14), %rdi
    callq	asmx_is_identifier@PLT
    xorl	%r13d, %r13d
    incq	%r14
    je	.LBB2_52
# %bb.40:                               # %next.6.i
    testq	%rax, %rax
    je	.LBB2_52
# %bb.41:                               # %next.111
    movd	%ebx, %xmm1
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%r12d, %xmm2
    movq	%r12, %xmm3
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
    movq	16(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm1, (%rax)
    movd	%r14d, %xmm1
    movq	%r14, %xmm2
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
    movq	%xmm1, 16(%rax)
    cmpl	$119, %r15d
    jne	.LBB2_53
# %bb.42:                               # %next.111
    movq	flow_narrow_branch@GOTPCREL(%rip), %rsi
    jmp	.LBB2_27
.LBB2_51:
    xorl	%r13d, %r13d
.LBB2_52:                               # %common.ret
    movq	%r13, %rax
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
.LBB2_53:
    .cfi_def_cfa_offset 96
    movq	flow_branch@GOTPCREL(%rip), %rsi
    jmp	.LBB2_27
.LBB2_54:
    movq	flow_compare@GOTPCREL(%rip), %rsi
    jmp	.LBB2_27
.LBB2_55:
    movq	flow_compare@GOTPCREL(%rip), %rsi
    jmp	.LBB2_28
.Lfunc_end2:
    .size	asmx_risc_flow, .Lfunc_end2-asmx_risc_flow
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_risc_memory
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
.LCPI3_1:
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
.LCPI3_2:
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
.LCPI3_3:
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
.LCPI3_4:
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
    .globl	asmx_risc_memory
    .p2align 4
    .type	asmx_risc_memory,@function
asmx_risc_memory:                       # @asmx_risc_memory
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$6, %rcx
    jae	.LBB3_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB3_2:                                # %next.230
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
    cmpq	$2, %r8
    jne	.LBB3_8
# %bb.3:                                # %next.230
    movq	arm_mem@GOTPCREL(%rip), %r12
    cmpb	$0, (%r12)
    jne	.LBB3_4
    jmp	.LBB3_16
.LBB3_8:
    movq	rv_mem@GOTPCREL(%rip), %r12
    cmpb	$0, (%r12)
    je	.LBB3_16
.LBB3_4:                                # %next.22.i.preheader
    movq	%r8, %rbp
    movq	%rcx, %rbx
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	(%rdx), %r14
    leaq	20(%r12), %r15
    xorl	%r13d, %r13d
    .p2align	4
.LBB3_5:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r15), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_10
# %bb.6:                                # %next.29.i
                                        #   in Loop: Header=BB3_5 Depth=1
    addq	$-20, %r13
    cmpb	$0, (%r15)
    leaq	20(%r15), %r15
    jne	.LBB3_5
    jmp	.LBB3_16
.LBB3_10:                               # %asmx_risc_table.exit
    cmpq	%r12, %r13
    movq	16(%rsp), %rax                  # 8-byte Reload
    je	.LBB3_16
# %bb.11:                               # %next.243
    movq	16(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_16
# %bb.12:                               # %next.255
    subq	%r13, %r12
    movzbl	16(%r12), %r14d
    addq	$8, %r12
    movq	8(%rax), %rdi
    cmpq	$2, %rbp
    jne	.LBB3_18
# %bb.13:                               # %next.259
    movzbl	(%rdi), %ebp
    leal	-121(%rbp), %eax
    cmpb	$-2, %al
    jb	.LBB3_16
# %bb.22:                               # %next.270
    movzbl	%bpl, %esi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.23:                               # %next.279
    cmpb	$48, (%rax)
    je	.LBB3_16
# %bb.33:                               # %next.285
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rcx), %rdx
    cmpb	$91, (%rdx)
    jne	.LBB3_16
# %bb.34:                               # %next.293
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	32(%rcx), %rdi
    movl	$120, %esi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.35:                               # %next.303
    cmpq	$6, %rbx
    je	.LBB3_45
# %bb.36:                               # %next.303
    cmpq	$8, %rbx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB3_16
# %bb.37:                               # %next.311
    movq	40(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB3_16
# %bb.38:                               # %next.319
    movq	48(%rcx), %rcx
    xorl	%r13d, %r13d
    cmpb	$35, (%rcx)
    sete	%r13b
    addq	%rcx, %r13
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%rax, %rbx
    callq	asmx_literal@PLT
    movq	16(%rsp), %r8                   # 8-byte Reload
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	%rax, %rcx
    movq	%rbx, %rax
    movl	$56, %esi
    testq	%rcx, %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    jne	.LBB3_46
    jmp	.LBB3_16
.LBB3_18:                               # %bb.riscv
    cmpq	$7, %rbx
    jne	.LBB3_16
# %bb.19:                               # %next.364
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.20:                               # %next.369
    cmpb	$48, (%rax)
    je	.LBB3_16
# %bb.28:                               # %next.375
    movq	%rax, %rbx
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	24(%rax), %r13
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.29:                               # %next.384
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB3_16
# %bb.30:                               # %next.392
    movq	40(%rax), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.31:                               # %next.399
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	48(%rcx), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB3_16
# %bb.32:                               # %next.407
    cmpq	$11, %rbp
    setne	%cl
    cmpb	$116, %r14b
    sete	%r15b
    orb	%cl, %r15b
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rdx
    jmp	.LBB3_58
.LBB3_45:
    movq	memory_zero@GOTPCREL(%rip), %r13
    movl	$40, %esi
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	16(%rsp), %r8                   # 8-byte Reload
.LBB3_46:                               # %bb.arm_end
    movq	(%r8,%rsi), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB3_16
# %bb.47:                               # %next.346
    movb	$1, %r15b
    cmpb	$119, %bpl
    jne	.LBB3_55
# %bb.48:                               # %next.348
    cmpb	$114, %r14b
    movq	8(%rsp), %rcx                   # 8-byte Reload
    je	.LBB3_56
# %bb.49:                               # %next.348
    movzbl	%r14b, %esi
    cmpl	$117, %esi
    jne	.LBB3_57
# %bb.50:                               # %bb.narrow_store
    movq	memory_w_store@GOTPCREL(%rip), %r12
    jmp	.LBB3_58
.LBB3_16:
    xorl	%eax, %eax
.LBB3_17:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB3_55:
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jmp	.LBB3_58
.LBB3_56:
    movq	memory_w_load@GOTPCREL(%rip), %r12
    jmp	.LBB3_58
.LBB3_57:                               # %next.356
    cmpb	$115, %r14b
    setne	%r15b
.LBB3_58:                               # %bb.choose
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%edx, %xmm2
    movq	%rdx, %xmm3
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
    movdqu	%xmm0, (%rcx)
    movd	%eax, %xmm0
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
    andpd	%xmm1, %xmm3
    andpd	%xmm1, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1]
    movq	%r13, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI3_1(%rip), %xmm5           # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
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
    movq	%r13, %rax
    shrq	$40, %rax
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%r13, %rax
    shrq	$48, %rax
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    pand	.LCPI3_4(%rip), %xmm2
    shrq	$56, %r13
    movd	%r13d, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rcx)
    andb	$-2, %r14b
    cmpb	$116, %r14b
    jne	.LBB3_60
# %bb.59:                               # %bb.choose
    movq	memory_store@GOTPCREL(%rip), %rsi
    jmp	.LBB3_61
.LBB3_60:
    movq	memory_load@GOTPCREL(%rip), %rsi
.LBB3_61:                               # %bb.choose
    movq	8(%rsp), %rdx                   # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testb	%r15b, %r15b
    jne	.LBB3_17
# %bb.62:                               # %next.448
    movq	memory_w_sign@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB3_17
.Lfunc_end3:
    .size	asmx_risc_memory, .Lfunc_end3-asmx_risc_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_full            # -- Begin function asmx_lower_risc_full
    .p2align 4
    .type	asmx_lower_risc_full,@function
asmx_lower_risc_full:                   # @asmx_lower_risc_full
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
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	asmx_lower_risc@PLT
    testq	%rax, %rax
    jne	.LBB4_2
# %bb.1:                                # %next.477
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
    callq	asmx_risc_flow@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB4_3
.LBB4_2:                                # %bb.done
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
.LBB4_3:                                # %next.490
    .cfi_def_cfa_offset 48
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	%rbx, %r8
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
    jmp	asmx_risc_memory@PLT            # TAILCALL
.Lfunc_end4:
    .size	asmx_lower_risc_full, .Lfunc_end4-asmx_lower_risc_full
    .cfi_endproc
                                        # -- End function
    .type	arm_flow,@object                # @arm_flow
    .section	.rodata,"a",@progbits
    .globl	arm_flow
arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_flow, 80

    .type	rv_flow,@object                 # @rv_flow
    .globl	rv_flow
rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_flow, 200

    .type	arm_mem,@object                 # @arm_mem
    .globl	arm_mem
arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	arm_mem, 240

    .type	rv_mem,@object                  # @rv_mem
    .globl	rv_mem
rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	rv_mem, 240

    .type	flow_jump,@object               # @flow_jump
    .globl	flow_jump
flow_jump:
    .asciz	"    #a asmx_bb_#b\n"
    .size	flow_jump, 19

    .type	flow_branch,@object             # @flow_branch
    .globl	flow_branch
flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"
    .size	flow_branch, 23

    .type	flow_narrow_branch,@object      # @flow_narrow_branch
    .globl	flow_narrow_branch
flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"
    .size	flow_narrow_branch, 56

    .type	flow_rv32_signed,@object        # @flow_rv32_signed
    .globl	flow_rv32_signed
flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_rv32_signed, 155

    .type	flow_compare,@object            # @flow_compare
    .globl	flow_compare
flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"
    .size	flow_compare, 57

    .type	memory_load,@object             # @memory_load
    .globl	memory_load
memory_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	memory_load, 19

    .type	memory_store,@object            # @memory_store
    .globl	memory_store
memory_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	memory_store, 19

    .type	memory_zero,@object             # @memory_zero
    .globl	memory_zero
memory_zero:
    .asciz	"0"
    .size	memory_zero, 2

    .type	memory_w_load,@object           # @memory_w_load
    .globl	memory_w_load
memory_w_load:
    .asciz	"load32"
    .size	memory_w_load, 7

    .type	memory_w_store,@object          # @memory_w_store
    .globl	memory_w_store
memory_w_store:
    .asciz	"store32"
    .size	memory_w_store, 8

    .type	memory_w_sign,@object           # @memory_w_sign
    .globl	memory_w_sign
memory_w_sign:
    .asciz	"    mov32 #b, #b\n"
    .size	memory_w_sign, 18

    .section	".note.GNU-stack","",@progbits
