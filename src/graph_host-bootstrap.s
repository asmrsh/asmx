    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_host_graph_block
.LCPI0_0:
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
.LCPI0_1:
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
.LCPI0_2:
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .text
    .globl	asmx_host_graph_block
    .type	asmx_host_graph_block,@function
asmx_host_graph_block:                  # @asmx_host_graph_block
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movl	$1, %edi
    movl	$56, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB0_2
# %bb.1:                                # %next.5
    movq	8(%rbx), %rcx
    movq	16(%rbx), %rdx
    movq	%rdx, %xmm4
    movq	%rcx, %xmm3
    movdqa	%xmm4, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm4, %xmm1               # xmm1 = xmm4[0,1,0,1]
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm0, %xmm5                    # xmm5 = xmm0[0],xmm5[1]
    movdqa	%xmm4, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm5
    packuswb	%xmm2, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm6
    pandn	%xmm4, %xmm6
    por	%xmm5, %xmm6
    psrlq	$40, %xmm4
    psrlq	$48, %xmm1
    movsd	%xmm4, %xmm1                    # xmm1 = xmm4[0],xmm1[1]
    movdqa	.LCPI0_2(%rip), %xmm4           # xmm4 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm6
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm4, %xmm7
    pandn	%xmm1, %xmm7
    por	%xmm6, %xmm7
    shrq	$56, %rdx
    movdqa	.LCPI0_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm7
    movd	%edx, %xmm5
    psllq	$56, %xmm5
    por	%xmm7, %xmm5
    movdqa	%xmm3, %xmm7
    psrlq	$8, %xmm7
    pshufd	$68, %xmm3, %xmm6               # xmm6 = xmm3[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$16, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    movdqa	%xmm3, %xmm7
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
    movdqa	%xmm2, %xmm7
    pandn	%xmm3, %xmm7
    por	%xmm8, %xmm7
    psrlq	$40, %xmm3
    psrlq	$48, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    pand	%xmm4, %xmm7
    shufps	$232, %xmm6, %xmm6              # xmm6 = xmm6[0,2,2,3]
    pshuflw	$232, %xmm6, %xmm3              # xmm3 = xmm6[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm3, %xmm3            # xmm3 = xmm3[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm3, %xmm3              # xmm3 = xmm3[0,1,0,2,4,5,6,7]
    pandn	%xmm3, %xmm4
    por	%xmm7, %xmm4
    movq	%rcx, %rdx
    shrq	$56, %rdx
    pand	%xmm1, %xmm4
    movd	%edx, %xmm3
    psllq	$56, %xmm3
    por	%xmm4, %xmm3
    punpcklqdq	%xmm3, %xmm5            # xmm5 = xmm5[0],xmm3[0]
    movdqu	%xmm5, (%rax)
    incq	%rcx
    movq	%rcx, %xmm4
    pshufd	$68, %xmm4, %xmm5               # xmm5 = xmm4[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$8, %xmm6
    movdqa	%xmm5, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm6, %xmm3                    # xmm3 = xmm6[0],xmm3[1]
    pandn	%xmm4, %xmm2
    psrlq	$24, %xmm4
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    andpd	%xmm0, %xmm5
    andpd	%xmm0, %xmm3
    packuswb	%xmm5, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    por	%xmm2, %xmm3
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI0_4(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm2
    por	%xmm3, %xmm2
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI0_5(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    movd	%edx, %xmm4
    psllq	$48, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm2, %xmm3
    shrq	$56, %rcx
    pand	%xmm1, %xmm3
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm3, %xmm1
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 8(%rbx)
.LBB0_2:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_host_graph_block, .Lfunc_end0-asmx_host_graph_block
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_host_graph_item
.LCPI1_0:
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
.LCPI1_1:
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
.LCPI1_2:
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
.LCPI1_3:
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
    .globl	asmx_host_graph_item
    .type	asmx_host_graph_item,@function
asmx_host_graph_item:                   # @asmx_host_graph_item
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$16, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB1_2
# %bb.1:                                # %next.32
    movq	32(%r15), %rcx
    movq	(%rcx,%rbx), %rdx
    movq	%rdx, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI1_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm3, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI1_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    shrq	$56, %rdx
    pand	.LCPI1_3(%rip), %xmm2
    movd	%edx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rax)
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
    movq	%xmm1, (%rcx,%rbx)
.LBB1_2:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_host_graph_item, .Lfunc_end1-asmx_host_graph_item
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_host_graph_read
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
.LCPI2_1:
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
.LCPI2_2:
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
.LCPI2_3:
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
    .globl	asmx_host_graph_read
    .type	asmx_host_graph_read,@function
asmx_host_graph_read:                   # @asmx_host_graph_read
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$24, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %next.56
    movq	32(%r15), %rcx
    movq	32(%rcx), %rdx
    movq	%rdx, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm3, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI2_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    shrq	$56, %rdx
    pand	.LCPI2_3(%rip), %xmm2
    movd	%edx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rax)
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
    movq	%xmm1, 16(%rax)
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
    movq	%xmm1, 32(%rcx)
.LBB2_2:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_host_graph_read, .Lfunc_end2-asmx_host_graph_read
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_host_graph_effect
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
    .globl	asmx_host_graph_effect
    .type	asmx_host_graph_effect,@function
asmx_host_graph_effect:                 # @asmx_host_graph_effect
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$24, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB3_2
# %bb.1:                                # %next.81
    movq	32(%r15), %rcx
    movq	24(%rcx), %rdx
    movq	%rdx, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm3, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI3_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    shrq	$56, %rdx
    pand	.LCPI3_3(%rip), %xmm2
    movd	%edx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rax)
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
    movq	%xmm1, 16(%rax)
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
    movq	%xmm1, 24(%rcx)
.LBB3_2:                                # %bb.done
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	asmx_host_graph_effect, .Lfunc_end3-asmx_host_graph_effect
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_validate        # -- Begin function asmx_host_graph_validate
    .type	asmx_host_graph_validate,@function
asmx_host_graph_validate:               # @asmx_host_graph_validate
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
    movq	%rdi, %r14
    movq	(%rdi), %rbx
    movq	8(%rdi), %rdi
    addq	$63, %rbx
    shrq	$6, %rbx
    cmpq	$1, %rbx
    adcq	$0, %rbx
    movq	%rbx, %rsi
    shlq	$5, %rsi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB4_1
# %bb.3:                                # %next.122
    movq	16(%r14), %rsi
    movq	24(%r14), %rdi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    movq	%rax, %rbx
    callq	asmx_graph_validate@PLT
    movq	%rax, %r14
    movq	%rbx, %rdi
    callq	free@PLT
    movq	%r14, %rax
    jmp	.LBB4_2
.LBB4_1:                                # %common.ret
    xorl	%eax, %eax
.LBB4_2:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	asmx_host_graph_validate, .Lfunc_end4-asmx_host_graph_validate
    .cfi_endproc
                                        # -- End function
    .globl	asmx_host_graph_free_list       # -- Begin function asmx_host_graph_free_list
    .type	asmx_host_graph_free_list,@function
asmx_host_graph_free_list:              # @asmx_host_graph_free_list
# %bb.0:                                # %entry
    testq	%rdi, %rdi
    je	.LBB5_4
# %bb.1:                                # %next.143.preheader
    pushq	%rbx
    .p2align	4
.LBB5_2:                                # %next.143
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rdi), %rbx
    callq	free@PLT
    movq	%rbx, %rdi
    testq	%rbx, %rbx
    jne	.LBB5_2
# %bb.3:
    popq	%rbx
.LBB5_4:                                # %bb.done
    retq
.Lfunc_end5:
    .size	asmx_host_graph_free_list, .Lfunc_end5-asmx_host_graph_free_list
                                        # -- End function
    .globl	asmx_host_graph_discard         # -- Begin function asmx_host_graph_discard
    .type	asmx_host_graph_discard,@function
asmx_host_graph_discard:                # @asmx_host_graph_discard
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    movq	16(%rdi), %r14
    testq	%r14, %r14
    jne	.LBB6_1
.LBB6_10:                               # %bb.done
    xorps	%xmm0, %xmm0
    movups	%xmm0, (%rbx)
    movups	%xmm0, 16(%rbx)
    movq	$0, 32(%rbx)
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .p2align	4
.LBB6_9:                                # %asmx_host_graph_free_list.exit36
                                        #   in Loop: Header=BB6_1 Depth=1
    movq	%r14, %rdi
    callq	free@PLT
    movq	%r15, %r14 # asff: allow because the prologue saves rbp before this loop
    testq	%r15, %r15
    je	.LBB6_10
.LBB6_1:                                # %next.153
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_2 Depth 2
                                        #     Child Loop BB6_5 Depth 2
                                        #     Child Loop BB6_8 Depth 2
    movq	(%r14), %r15
    movq	16(%r14), %rdi
    movq	24(%r14), %r13
    movq	32(%r14), %r12
    testq	%rdi, %rdi
    je	.LBB6_3
    .p2align	4
.LBB6_2:                                # %next.143.i
                                        #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %rbp
    callq	free@PLT
    movq	%rbp, %rdi
    testq	%rbp, %rbp
    jne	.LBB6_2
.LBB6_3:                                # %asmx_host_graph_free_list.exit
                                        #   in Loop: Header=BB6_1 Depth=1
    testq	%r13, %r13
    je	.LBB6_6
# %bb.4:                                # %next.143.i23.preheader
                                        #   in Loop: Header=BB6_1 Depth=1
    movq	%r13, %rdi
    .p2align	4
.LBB6_5:                                # %next.143.i23
                                        #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %r13
    callq	free@PLT
    movq	%r13, %rdi
    testq	%r13, %r13
    jne	.LBB6_5
.LBB6_6:                                # %asmx_host_graph_free_list.exit28
                                        #   in Loop: Header=BB6_1 Depth=1
    testq	%r12, %r12
    je	.LBB6_9
# %bb.7:                                # %next.143.i31.preheader
                                        #   in Loop: Header=BB6_1 Depth=1
    movq	%r12, %rdi
    .p2align	4
.LBB6_8:                                # %next.143.i31
                                        #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %r12
    callq	free@PLT
    movq	%r12, %rdi
    testq	%r12, %r12
    jne	.LBB6_8
    jmp	.LBB6_9
.Lfunc_end6:
    .size	asmx_host_graph_discard, .Lfunc_end6-asmx_host_graph_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
