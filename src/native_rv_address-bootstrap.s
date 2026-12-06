    .att_syntax
    .file	"<stdin>"
    .text
    .globl	rv_address_delimiter            # -- Begin function rv_address_delimiter
    .type	rv_address_delimiter,@function
rv_address_delimiter:                   # @rv_address_delimiter
# %bb.0:                                # %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
.Lfunc_end0:
    .size	rv_address_delimiter, .Lfunc_end0-rv_address_delimiter
                                        # -- End function
    .globl	asmx_address_register           # -- Begin function asmx_address_register
    .type	asmx_address_register,@function
asmx_address_register:                  # @asmx_address_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %r14
    movq	%rdi, %r15
    addq	$64, %r15
    xorl	%ebx, %ebx
    .p2align	4
.LBB1_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %r12
    movq	(%r15), %r15
    testq	%r15, %r15
    je	.LBB1_4
# %bb.2:                                # %next.22
                                        #   in Loop: Header=BB1_1 Depth=1
    movq	8(%r15), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_1
# %bb.3:
    movq	%r12, %rbx
.LBB1_4:                                # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_address_register, .Lfunc_end1-asmx_address_register
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_discard              # -- Begin function rv_address_discard
    .type	rv_address_discard,@function
rv_address_discard:                     # @rv_address_discard
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    movq	16(%rdi), %rdi
    movq	24(%rbx), %r14
    callq	free@PLT
    movq	%r14, %rdi
    callq	free@PLT
    movq	%rbx, %rdi
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	free@PLT                        # TAILCALL
.Lfunc_end2:
    .size	rv_address_discard, .Lfunc_end2-rv_address_discard
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_discard_address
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
.LCPI3_3:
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
    .globl	asmx_discard_address
    .type	asmx_discard_address,@function
asmx_discard_address:                   # @asmx_discard_address
# %bb.0:                                # %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	(%rdi), %rbx
    movq	(%rbx), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	.LCPI3_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm4
    andpd	%xmm2, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	.LCPI3_3(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rdi)
    movq	16(%rbx), %rdi
    movq	24(%rbx), %r14
    callq	free@PLT
    movq	%r14, %rdi
    callq	free@PLT
    movq	%rbx, %rdi
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	free@PLT                        # TAILCALL
.Lfunc_end3:
    .size	asmx_discard_address, .Lfunc_end3-asmx_discard_address
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_remember_address
.LCPI4_0:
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
.LCPI4_1:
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
.LCPI4_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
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
.LCPI4_3:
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
    .globl	asmx_remember_address
    .type	asmx_remember_address,@function
asmx_remember_address:                  # @asmx_remember_address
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rdi, %rbx
    leaq	64(%rdi), %rbp
    xorl	%r15d, %r15d
    .p2align	4
.LBB4_1:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	.LBB4_3
# %bb.2:                                # %next.22.i
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	8(%rbp), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_1
    jmp	.LBB4_5
.LBB4_3:                                # %next.67
    movq	%r13, %rdi
    callq	strdup@PLT
    testq	%rax, %rax
    je	.LBB4_4
# %bb.6:                                # %next.72
    movq	%rax, %r15
    movl	$40, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB4_8
# %bb.7:                                # %next.76
    movq	64(%rbx), %rdx
    movq	72(%rbx), %rcx
    movq	%rdx, %xmm3
    movq	%rcx, %xmm1
    movdqa	%xmm3, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm4, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm0, %xmm5                    # xmm5 = xmm0[0],xmm5[1]
    movdqa	%xmm3, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm4, %xmm2
    psrlq	$32, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm5
    packuswb	%xmm2, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    movdqa	.LCPI4_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm6
    pandn	%xmm3, %xmm6
    por	%xmm5, %xmm6
    psrlq	$40, %xmm3
    psrlq	$48, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	.LCPI4_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm6
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm4, %xmm4            # xmm4 = xmm4[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm4, %xmm4              # xmm4 = xmm4[0,1,0,2,4,5,6,7]
    movdqa	%xmm3, %xmm7
    pandn	%xmm4, %xmm7
    por	%xmm6, %xmm7
    shrq	$56, %rdx
    movdqa	.LCPI4_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm7
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm7, %xmm5
    movd	%r12d, %xmm6
    movq	%r12, %xmm7
    pshufd	$68, %xmm7, %xmm8               # xmm8 = xmm7[0,1,0,1]
    movdqa	%xmm7, %xmm9
    psrlq	$32, %xmm9
    movdqa	%xmm8, %xmm10
    psrlq	$40, %xmm10
    movsd	%xmm9, %xmm10                   # xmm10 = xmm9[0],xmm10[1]
    psrlq	$48, %xmm7
    psrlq	$56, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    andpd	%xmm0, %xmm8
    andpd	%xmm0, %xmm10
    packuswb	%xmm8, %xmm10
    packuswb	%xmm10, %xmm10
    packuswb	%xmm10, %xmm10
    punpckldq	%xmm10, %xmm6           # xmm6 = xmm6[0],xmm10[0],xmm6[1],xmm10[1]
    punpcklqdq	%xmm6, %xmm5            # xmm5 = xmm5[0],xmm6[0]
    movdqu	%xmm5, (%rax)
    movd	%r15d, %xmm5
    movq	%r15, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$32, %xmm8
    movdqa	%xmm7, %xmm9
    psrlq	$40, %xmm9
    movsd	%xmm8, %xmm9                    # xmm9 = xmm8[0],xmm9[1]
    psrlq	$48, %xmm6
    psrlq	$56, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm9
    packuswb	%xmm7, %xmm9
    packuswb	%xmm9, %xmm9
    packuswb	%xmm9, %xmm9
    punpckldq	%xmm9, %xmm5            # xmm5 = xmm5[0],xmm9[0],xmm5[1],xmm9[1]
    movdqa	%xmm1, %xmm7
    psrlq	$8, %xmm7
    pshufd	$68, %xmm1, %xmm6               # xmm6 = xmm1[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$16, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    movdqa	%xmm1, %xmm7
    psrlq	$24, %xmm7
    movdqa	%xmm6, %xmm9
    psrlq	$32, %xmm9
    movsd	%xmm7, %xmm9                    # xmm9 = xmm7[0],xmm9[1]
    andpd	%xmm0, %xmm9
    andpd	%xmm0, %xmm8
    packuswb	%xmm9, %xmm8
    packuswb	%xmm8, %xmm8
    packuswb	%xmm8, %xmm8
    psllq	$8, %xmm8
    pandn	%xmm1, %xmm2
    por	%xmm8, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm6
    movsd	%xmm1, %xmm6                    # xmm6 = xmm1[0],xmm6[1]
    pand	%xmm3, %xmm2
    shufps	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
    pshuflw	$232, %xmm6, %xmm1              # xmm1 = xmm6[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm3
    por	%xmm2, %xmm3
    shrq	$56, %rcx
    pand	%xmm4, %xmm3
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm3, %xmm1
    punpcklqdq	%xmm1, %xmm5            # xmm5 = xmm5[0],xmm1[0]
    movdqu	%xmm5, 16(%rax)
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
    movq	%xmm1, 32(%rax)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, %xmm0                    # xmm0 = xmm1[0],zero
    movdqu	%xmm0, 64(%rbx)
    movl	$1, %r15d
    jmp	.LBB4_5
.LBB4_8:                                # %bb.release
    movq	%r15, %rdi
    callq	free@PLT
.LBB4_4:
    xorl	%r15d, %r15d
.LBB4_5:                                # %common.ret
    movq	%r15, %rax
    addq	$8, %rsp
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
.Lfunc_end4:
    .size	asmx_remember_address, .Lfunc_end4-asmx_remember_address
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_addresses            # -- Begin function asmx_clear_addresses
    .type	asmx_clear_addresses,@function
asmx_clear_addresses:                   # @asmx_clear_addresses
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%rbx
    movq	%rdi, %r14
    movq	72(%rdi), %rdi
    callq	free@PLT
    movq	64(%r14), %rbx
    xorps	%xmm0, %xmm0
    movups	%xmm0, 64(%r14)
    testq	%rbx, %rbx
    je	.LBB5_2
    .p2align	4
.LBB5_1:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %r15
    movq	16(%rbx), %rdi
    movq	24(%rbx), %r14
    callq	free@PLT
    movq	%r14, %rdi
    callq	free@PLT
    movq	%rbx, %rdi
    callq	free@PLT
    movq	%r15, %rbx
    testq	%r15, %r15
    jne	.LBB5_1
.LBB5_2:                                # %bb.done
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
.Lfunc_end5:
    .size	asmx_clear_addresses, .Lfunc_end5-asmx_clear_addresses
                                        # -- End function
    .globl	rv_address_high                 # -- Begin function rv_address_high
    .type	rv_address_high,@function
rv_address_high:                        # @rv_address_high
    .cfi_startproc
# %bb.0:                                # %entry
    movq	$-1, %rax
    cmpq	$7, %rcx
    jne	.LBB6_20
# %bb.1:                                # %next.132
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
    movq	16(%rdx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_19
# %bb.2:                                # %next.139
    movq	32(%rdx), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB6_19
# %bb.3:                                # %next.146
    movq	48(%rdx), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB6_19
# %bb.4:                                # %next.153
    movq	%r8, %r15
    movq	%rdi, %r14
    movq	%rsi, %rbx
    movq	%rdx, %rbp
    movq	24(%rdx), %r13
    testq	%r9, %r9
    je	.LBB6_8
# %bb.5:                                # %bb.absolute_high
    movq	rv_address_hi@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$3, %r12d
    testq	%rax, %rax
    jne	.LBB6_10
# %bb.6:                                # %next.181
    movq	rv_address_tprel_hi@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$5, %r12d
    testq	%rax, %rax
    jne	.LBB6_10
    jmp	.LBB6_18
.LBB6_8:                                # %next.157
    movq	rv_address_got_hi@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$1, %r12d
    testq	%rax, %rax
    jne	.LBB6_10
# %bb.9:                                # %next.165
    movq	rv_address_pcrel_hi@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r12d
    testq	%rax, %rax
    je	.LBB6_18
.LBB6_10:                               # %bb.operand
    movq	8(%rbp), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_18
# %bb.11:                               # %next.196
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	.LBB6_18
# %bb.14:                               # %next.202
    movq	40(%rbp), %rbp
    movq	%rbp, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB6_18
# %bb.15:                               # %next.209
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r12, %rcx
    callq	asmx_remember_address@PLT
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB6_19
# %bb.16:                               # %next.220
    movq	rv_address_kill@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB6_19
.LBB6_18:
    movq	$-1, %rax
.LBB6_19:
    addq	$8, %rsp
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
.LBB6_20:                               # %common.ret
    retq
.Lfunc_end6:
    .size	rv_address_high, .Lfunc_end6-rv_address_high
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_tls_add              # -- Begin function rv_address_tls_add
    .type	rv_address_tls_add,@function
rv_address_tls_add:                     # @rv_address_tls_add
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
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    movq	rv_address_add@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_33
# %bb.1:                                # %next.246
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_33
# %bb.2:                                # %next.253
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_33
# %bb.3:                                # %next.260
    movq	48(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_33
# %bb.4:                                # %next.267
    movq	64(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB7_33
# %bb.5:                                # %next.274
    movq	80(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB7_33
# %bb.6:                                # %next.281
    movq	56(%r12), %rdi
    movq	rv_address_tprel_add@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_19
# %bb.7:                                # %next.291
    movq	40(%r12), %r13
    movq	rv_address_tp@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB7_9
# %bb.8:                                # %next.301
    movq	rv_address_x4@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_19
.LBB7_9:                                # %bb.high_register
    movq	24(%r12), %rdi
    callq	asmx_rv_register@PLT
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    testq	%rax, %rax
    je	.LBB7_19
# %bb.10:                               # %next.316
    leaq	64(%r15), %rbp
    movq	%rbp, 16(%rsp)                  # 8-byte Spill
.LBB7_11:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %r13
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	.LBB7_19
# %bb.12:                               # %next.22.i
                                        #   in Loop: Header=BB7_11 Depth=1
    movq	8(%rbp), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_11
# %bb.13:                               # %next.323
    movq	(%r13), %rbp
    cmpq	$5, 32(%rbp)
    jne	.LBB7_19
# %bb.14:                               # %next.331
    movq	16(%rbp), %r13
    movq	72(%r12), %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_19
# %bb.15:                               # %next.342
    movq	8(%r12), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB7_19
# %bb.16:                               # %next.349
    movq	%rax, %r12
    cmpb	$48, (%rax)
    movq	$-1, %rax
    je	.LBB7_33
# %bb.17:                               # %next.355
    cmpq	8(%rsp), %r12                   # 8-byte Folded Reload
    jne	.LBB7_26
# %bb.18:                               # %bb.joined
    movq	$6, 32(%rbp)
    movb	$0, (%r14)
    jmp	.LBB7_32
.LBB7_19:
    movq	$-1, %rax
.LBB7_33:                               # %common.ret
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
.LBB7_26:                               # %next.360
    .cfi_def_cfa_offset 80
    movl	$6, %ecx
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    callq	asmx_remember_address@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_33
# %bb.27:
    movq	16(%rsp), %r13                  # 8-byte Reload
.LBB7_28:                               # %bb.next.i98
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %r15
    movq	(%r13), %r13
    testq	%r13, %r13
    je	.LBB7_30
# %bb.29:                               # %next.22.i103
                                        #   in Loop: Header=BB7_28 Depth=1
    movq	8(%r13), %rsi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_28
    jmp	.LBB7_31
.LBB7_30:
    xorl	%r15d, %r15d
.LBB7_31:                               # %asmx_address_register.exit110
    movq	%r15, %rdi
    callq	asmx_discard_address@PLT
    movq	rv_address_kill@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
.LBB7_32:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB7_33
.Lfunc_end7:
    .size	rv_address_tls_add, .Lfunc_end7-rv_address_tls_add
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function rv_address_low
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
    .text
    .globl	rv_address_low
    .type	rv_address_low,@function
rv_address_low:                         # @rv_address_low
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r12
    movq	rv_address_addi@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    testq	%rax, %rax
    je	.LBB8_15
# %bb.1:                                # %bb.add_shape
    movq	$-1, %rax
    cmpq	$9, %rbp
    jne	.LBB8_28
# %bb.2:                                # %next.464
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    movq	32(%r13), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB8_28
# %bb.3:                                # %next.471
    leaq	24(%r13), %rdx
    movl	$40, %ebp
    xorl	%ebx, %ebx
    movq	%rcx, %r8
    xorl	%edi, %edi
.LBB8_4:                                # %bb.apply
    movq	16(%r13), %rsi
    movq	$-1, %rax
    cmpb	$44, (%rsi)
    jne	.LBB8_28
# %bb.5:                                # %next.480
    movq	8(%r13,%rbp), %rsi
    cmpb	$40, (%rsi)
    jne	.LBB8_28
# %bb.6:                                # %next.490
    movq	24(%r13,%rbp), %rsi
    cmpb	$41, (%rsi)
    jne	.LBB8_28
# %bb.7:                                # %next.500
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	(%rdx), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.8:                                # %next.505
    movq	%rax, %r12
    movq	%rbp, (%rsp)                    # 8-byte Spill
    movq	%rbx, 48(%rsp)                  # 8-byte Spill
    addq	$64, %r15
    movq	%r15, %rbx
    .p2align	4
.LBB8_9:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rbp
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB8_27
# %bb.10:                               # %next.22.i
                                        #   in Loop: Header=BB8_9 Depth=1
    movq	8(%rbx), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_9
# %bb.11:                               # %next.512
    movq	(%rbp), %rcx
    movq	32(%rcx), %rbx
    xorl	%edx, %edx
    cmpq	$1, %rbx
    sete	%al
    cmpq	$5, %rbx
    je	.LBB8_27
# %bb.12:                               # %next.512
    movb	%al, %dl
    movq	8(%rsp), %rax                   # 8-byte Reload
    andl	%edx, %eax
    movq	$-1, %rax
    jne	.LBB8_28
# %bb.13:                               # %next.540
    cmpq	$3, %rbx
    jne	.LBB8_30
# %bb.14:                               # %next.540
    movq	rv_address_lo@GOTPCREL(%rip), %rsi
    jmp	.LBB8_31
.LBB8_15:                               # %next.409
    movq	$-1, %rax
    cmpq	$10, %rbp
    jne	.LBB8_28
# %bb.16:                               # %next.418.preheader
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    movq	%rcx, %rbx
    movq	rv_address_access@GOTPCREL(%rip), %rbp
    .p2align	4
.LBB8_17:                               # %next.418
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB8_20
# %bb.18:                               # %next.425
                                        #   in Loop: Header=BB8_17 Depth=1
    cmpb	$0, 8(%rbp)
    leaq	8(%rbp), %rbp
    jne	.LBB8_17
.LBB8_27:
    movq	$-1, %rax
    jmp	.LBB8_28
.LBB8_20:                               # %bb.load_shape
    movzbl	6(%rbp), %edi
    testb	$8, %dil
    jne	.LBB8_22
# %bb.21:                               # %bb.load_shape
    movq	rv_address_widths@GOTPCREL(%rip), %rdx
    jmp	.LBB8_23
.LBB8_22:
    movq	rv_address_store_widths@GOTPCREL(%rip), %rdx
.LBB8_23:                               # %bb.load_shape
    movq	%rbx, %rcx
    movq	$-1, %rax
    movq	56(%r13), %rsi
    cmpb	$40, (%rsi)
    jne	.LBB8_28
# %bb.24:                               # %next.451
    movq	72(%r13), %rsi
    cmpb	$41, (%rsi)
    jne	.LBB8_28
# %bb.25:                               # %next.458
    movl	%edi, %eax
    andl	$7, %eax
    leaq	(%rdx,%rax,4), %rbx
    leaq	64(%r13), %rdx
    xorl	%r8d, %r8d
    testq	%rdi, %rdi
    setne	%r8b
    andl	$8, %edi
    shrl	$3, %edi
    movl	$24, %ebp
    jmp	.LBB8_4
.LBB8_30:
    movq	rv_address_pcrel_lo@GOTPCREL(%rip), %rsi
.LBB8_31:                               # %next.540
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    cmpq	$6, %rbx
    jne	.LBB8_33
# %bb.32:                               # %next.540
    movq	rv_address_tprel_lo@GOTPCREL(%rip), %rsi
.LBB8_33:                               # %next.540
    movq	16(%rcx), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	24(%rcx), %r12
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	(%rax,%r13), %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.34:                               # %next.563
    cmpq	$6, %rbx
    movq	8(%rsp), %rax                   # 8-byte Reload
    cmoveq	%rax, %r12
    cmpq	$3, %rbx
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	16(%r13,%rcx), %rdi
    cmoveq	%rax, %r12
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.35:                               # %next.582
    movq	8(%r13), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.36:                               # %next.589
    movq	%rax, %r13
    cmpb	$48, (%rax)
    setne	%al
    movq	16(%rsp), %r12                  # 8-byte Reload
    orb	%r12b, %al
    testb	$1, %al
    movq	$-1, %rax
    je	.LBB8_28
# %bb.37:                               # %bb.next.i150.preheader
    movq	%rbx, (%rsp)                    # 8-byte Spill
.LBB8_38:                               # %bb.next.i150
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rbx
    movq	(%r15), %r15
    testq	%r15, %r15
    movq	24(%rsp), %rcx                  # 8-byte Reload
    je	.LBB8_41
# %bb.39:                               # %next.22.i155
                                        #   in Loop: Header=BB8_38 Depth=1
    movq	8(%r15), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB8_38
# %bb.40:                               # %asmx_address_register.exit162
    cmpq	%rbp, %rbx
    setne	%cl
    orb	%r12b, %cl
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB8_28
.LBB8_41:                               # %next.623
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
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%xmm0, 8(%rdx)
    orq	40(%rsp), %rcx                  # 8-byte Folded Reload
    je	.LBB8_47
# %bb.42:                               # %bb.output_address
    cmpq	$6, (%rsp)                      # 8-byte Folded Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    jne	.LBB8_49
# %bb.43:                               # %bb.output_address
    movq	rv_address_tls_value@GOTPCREL(%rip), %rsi
    jmp	.LBB8_50
.LBB8_47:                               # %next.631
    movq	%rdx, %rbx
    cmpq	$6, (%rsp)                      # 8-byte Folded Reload
    jne	.LBB8_51
# %bb.48:                               # %next.631
    movq	rv_address_tls_memory@GOTPCREL(%rip), %rsi
    jmp	.LBB8_52
.LBB8_49:
    movq	rv_address_value@GOTPCREL(%rip), %rsi
.LBB8_50:                               # %bb.output_address
    movq	%r14, %rdi
    jmp	.LBB8_56
.LBB8_51:
    movq	rv_address_memory@GOTPCREL(%rip), %rsi
.LBB8_52:                               # %next.631
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    cmpb	$0, 16(%rsp)                    # 1-byte Folded Reload
    je	.LBB8_54
# %bb.53:                               # %next.631
    movq	rv_address_write@GOTPCREL(%rip), %rsi
    jmp	.LBB8_55
.LBB8_54:
    movq	rv_address_read@GOTPCREL(%rip), %rsi
.LBB8_55:                               # %next.631
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	48(%rsp), %rcx                  # 8-byte Reload
.LBB8_56:                               # %bb.release
    callq	asmx_render@PLT
    movq	%rbp, %rdi
    callq	asmx_discard_address@PLT
    movl	$1, %eax
.LBB8_28:                               # %common.ret
    addq	$56, %rsp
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
.Lfunc_end8:
    .size	rv_address_low, .Lfunc_end8-rv_address_low
    .cfi_endproc
                                        # -- End function
    .globl	rv_address_safe_alu             # -- Begin function rv_address_safe_alu
    .type	rv_address_safe_alu,@function
rv_address_safe_alu:                    # @rv_address_safe_alu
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
    movq	$-1, %rbx
    cmpq	$4, %rsi
    jb	.LBB9_9
# %bb.1:                                # %next.687
    movq	%rdx, %r14
    movq	%rdi, %r15
    movq	(%rdi), %r12
    movq	rv_address_safe@GOTPCREL(%rip), %r13
    .p2align	4
.LBB9_3:                                # %next.694
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB9_4
# %bb.2:                                # %bb.next
                                        #   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	.LBB9_3
    jmp	.LBB9_9
.LBB9_4:                                # %bb.destination
    movq	8(%r15), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB9_9
# %bb.5:                                # %next.710
    movq	%rax, %r15
    addq	$64, %r14
    .p2align	4
.LBB9_6:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %r14
    testq	%r14, %r14
    je	.LBB9_7
# %bb.8:                                # %next.22.i
                                        #   in Loop: Header=BB9_6 Depth=1
    movq	8(%r14), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_6
    jmp	.LBB9_9
.LBB9_7:
    xorl	%ebx, %ebx
.LBB9_9:                                # %common.ret
    movq	%rbx, %rax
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
.Lfunc_end9:
    .size	rv_address_safe_alu, .Lfunc_end9-rv_address_safe_alu
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_rv_address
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
    .globl	asmx_lower_rv_address
    .type	asmx_lower_rv_address,@function
asmx_lower_rv_address:                  # @asmx_lower_rv_address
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %r15
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    cmpq	$0, 72(%r8)
    je	.LBB10_7
# %bb.1:                                # %bb.relative_high
    movq	rv_address_auipc@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    setne	%al
    cmpq	$7, %r13
    sete	%cl
    andb	%al, %cl
    movq	$-1, %rax
    cmpb	$1, %cl
    jne	.LBB10_39
# %bb.2:                                # %next.132.i
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB10_39
# %bb.3:                                # %next.139.i
    movq	32(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB10_39
# %bb.4:                                # %next.146.i
    movq	48(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB10_39
# %bb.5:                                # %next.153.i
    movq	24(%r12), %rbp
    movq	rv_address_got_hi@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movl	$1, %r13d
    testq	%rax, %rax
    jne	.LBB10_19
# %bb.6:                                # %next.165.i
    movq	rv_address_pcrel_hi@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r13d
    testq	%rax, %rax
    jne	.LBB10_19
    jmp	.LBB10_38
.LBB10_7:                               # %next.730
    cmpq	$7, %r13
    je	.LBB10_13
# %bb.8:                                # %next.730
    cmpq	$2, %r13
    jne	.LBB10_24
# %bb.9:                                # %next.734
    movq	rv_address_anchor@GOTPCREL(%rip), %rsi
    movl	$10, %edx
    movq	%rdi, %rbp
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB10_24
# %bb.10:                               # %next.743
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB10_24
# %bb.11:                               # %next.750
    movq	%rbp, %rdi
    callq	strdup@PLT
    testq	%rax, %rax
    je	.LBB10_38
# %bb.12:                               # %next.755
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
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 72(%rbx)
    movb	$0, (%r14)
    movl	$1, %eax
    jmp	.LBB10_39
.LBB10_13:                              # %next.787
    movq	rv_address_lui@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_24
# %bb.14:                               # %next.132.i49
    movq	16(%r12), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB10_39
# %bb.15:                               # %next.139.i57
    movq	32(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB10_39
# %bb.16:                               # %next.146.i65
    movq	48(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB10_39
# %bb.17:                               # %next.153.i73
    movq	24(%r12), %rbp
    movq	rv_address_hi@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movl	$3, %r13d
    testq	%rax, %rax
    jne	.LBB10_19
# %bb.18:                               # %next.181.i
    movq	rv_address_tprel_hi@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movl	$5, %r13d
    testq	%rax, %rax
    je	.LBB10_38
.LBB10_19:                              # %bb.operand.i
    movq	8(%r12), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB10_38
# %bb.20:                               # %next.196.i
    movq	%rax, %rbp
    cmpb	$48, (%rax)
    je	.LBB10_38
# %bb.21:                               # %next.202.i
    movq	40(%r12), %r12
    movq	%r12, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB10_38
# %bb.22:                               # %next.209.i
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    callq	asmx_remember_address@PLT
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB10_39
# %bb.23:                               # %next.220.i
    movq	rv_address_kill@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB10_39
.LBB10_24:                              # %bb.maybe_low
    cmpq	$0, 64(%rbx)
    je	.LBB10_27
# %bb.25:                               # %next.813
    cmpq	$11, %r13
    jne	.LBB10_28
# %bb.26:                               # %bb.join_tls
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    addq	$8, %rsp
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
    jmp	rv_address_tls_add@PLT          # TAILCALL
.LBB10_28:                              # %next.817
    .cfi_def_cfa_offset 64
    leaq	-9(%r13), %rax
    cmpq	$2, %rax
    jae	.LBB10_30
# %bb.29:                               # %bb.apply_low
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    movq	%rbx, %r8
    addq	$8, %rsp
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
    jmp	rv_address_low@PLT              # TAILCALL
.LBB10_30:                              # %next.826
    .cfi_def_cfa_offset 64
    movq	$-1, %rax
    cmpq	$4, %r13
    jb	.LBB10_39
# %bb.31:                               # %next.687.i
    addq	$64, %rbx
    movq	(%r12), %r14
    movq	rv_address_safe@GOTPCREL(%rip), %r15
    .p2align	4
.LBB10_32:                              # %next.694.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB10_34
# %bb.33:                               # %bb.next.i
                                        #   in Loop: Header=BB10_32 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	.LBB10_32
    jmp	.LBB10_38
.LBB10_34:                              # %bb.destination.i
    movq	8(%r12), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB10_38
# %bb.35:                               # %bb.next.i.i.preheader
    movq	%rax, %r14
.LBB10_36:                              # %bb.next.i.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB10_27
# %bb.37:                               # %next.22.i.i
                                        #   in Loop: Header=BB10_36 Depth=1
    movq	8(%rbx), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_36
.LBB10_38:
    movq	$-1, %rax
    jmp	.LBB10_39
.LBB10_27:
    xorl	%eax, %eax
.LBB10_39:                              # %common.ret
    addq	$8, %rsp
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
.Lfunc_end10:
    .size	asmx_lower_rv_address, .Lfunc_end10-asmx_lower_rv_address
    .cfi_endproc
                                        # -- End function
    .type	rv_address_anchor,@object       # @rv_address_anchor
    .section	.rodata,"a",@progbits
    .globl	rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"
    .size	rv_address_anchor, 11

    .type	rv_address_auipc,@object        # @rv_address_auipc
    .globl	rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"
    .size	rv_address_auipc, 6

    .type	rv_address_lui,@object          # @rv_address_lui
    .globl	rv_address_lui
rv_address_lui:
    .asciz	"lui"
    .size	rv_address_lui, 4

    .type	rv_address_add,@object          # @rv_address_add
    .globl	rv_address_add
rv_address_add:
    .asciz	"add"
    .size	rv_address_add, 4

    .type	rv_address_addi,@object         # @rv_address_addi
    .globl	rv_address_addi
rv_address_addi:
    .asciz	"addi"
    .size	rv_address_addi, 5

    .type	rv_address_got_hi,@object       # @rv_address_got_hi
    .globl	rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"
    .size	rv_address_got_hi, 14

    .type	rv_address_pcrel_hi,@object     # @rv_address_pcrel_hi
    .globl	rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"
    .size	rv_address_pcrel_hi, 10

    .type	rv_address_pcrel_lo,@object     # @rv_address_pcrel_lo
    .globl	rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"
    .size	rv_address_pcrel_lo, 10

    .type	rv_address_hi,@object           # @rv_address_hi
    .globl	rv_address_hi
rv_address_hi:
    .asciz	"%hi"
    .size	rv_address_hi, 4

    .type	rv_address_lo,@object           # @rv_address_lo
    .globl	rv_address_lo
rv_address_lo:
    .asciz	"%lo"
    .size	rv_address_lo, 4

    .type	rv_address_tprel_hi,@object     # @rv_address_tprel_hi
    .globl	rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"
    .size	rv_address_tprel_hi, 10

    .type	rv_address_tprel_add,@object    # @rv_address_tprel_add
    .globl	rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"
    .size	rv_address_tprel_add, 11

    .type	rv_address_tprel_lo,@object     # @rv_address_tprel_lo
    .globl	rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"
    .size	rv_address_tprel_lo, 10

    .type	rv_address_tp,@object           # @rv_address_tp
    .globl	rv_address_tp
rv_address_tp:
    .asciz	"tp"
    .size	rv_address_tp, 3

    .type	rv_address_x4,@object           # @rv_address_x4
    .globl	rv_address_x4
rv_address_x4:
    .asciz	"x4"
    .size	rv_address_x4, 3

    .type	rv_address_access,@object       # @rv_address_access
    .globl	rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"
    .size	rv_address_access, 89

    .type	rv_address_safe,@object         # @rv_address_safe
    .globl	rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"
    .size	rv_address_safe, 153

    .type	rv_address_widths,@object       # @rv_address_widths
    .globl	rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"
    .size	rv_address_widths, 28

    .type	rv_address_store_widths,@object # @rv_address_store_widths
    .globl	rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"
    .size	rv_address_store_widths, 16

    .type	rv_address_value,@object        # @rv_address_value
    .globl	rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"
    .size	rv_address_value, 17

    .type	rv_address_memory,@object       # @rv_address_memory
    .globl	rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_memory, 30

    .type	rv_address_tls_value,@object    # @rv_address_tls_value
    .globl	rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	rv_address_tls_value, 27

    .type	rv_address_tls_memory,@object   # @rv_address_tls_memory
    .globl	rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"
    .size	rv_address_tls_memory, 40

    .type	rv_address_read,@object         # @rv_address_read
    .globl	rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"
    .size	rv_address_read, 35

    .type	rv_address_write,@object        # @rv_address_write
    .globl	rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"
    .size	rv_address_write, 36

    .type	rv_address_kill,@object         # @rv_address_kill
    .globl	rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"
    .size	rv_address_kill, 19

    .section	".note.GNU-stack","",@progbits
