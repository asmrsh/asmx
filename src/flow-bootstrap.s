    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_graph_facts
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
.LCPI0_3:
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
.LCPI0_4:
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
    .globl	asmx_graph_facts
    .type	asmx_graph_facts,@function
asmx_graph_facts:                       # @asmx_graph_facts
# %bb.0:                                # %entry
    testq	%rsi, %rsi
    je	.LBB0_3
# %bb.1:                                # %next.3.preheader
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI0_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI0_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI0_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI0_4(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    .p2align	4
.LBB0_2:                                # %next.3
                                        # =>This Inner Loop Header: Depth=1
    movq	8(%rsi), %rdx
    movq	%rdx, %rax
    shrq	$6, %rax
    movq	(%rdi,%rax,8), %rcx
    btsq	%rdx, %rcx
    movq	%rcx, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$8, %xmm8
    movdqa	%xmm7, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1]
    movdqa	%xmm1, %xmm8
    pandn	%xmm6, %xmm8
    psrlq	$24, %xmm6
    psrlq	$32, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm5
    packuswb	%xmm7, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm8, %xmm5
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm2, %xmm5
    movd	%edx, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm5, %xmm7
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm3, %xmm7
    movd	%edx, %xmm5
    psllq	$48, %xmm5
    movdqa	%xmm3, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    pand	%xmm4, %xmm6
    shrq	$56, %rcx
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm6, %xmm5
    movq	%xmm5, (%rdi,%rax,8)
    movq	(%rsi), %rsi
    testq	%rsi, %rsi
    jne	.LBB0_2
.LBB0_3:                                # %bb.done
    xorl	%eax, %eax
    retq
.Lfunc_end0:
    .size	asmx_graph_facts, .Lfunc_end0-asmx_graph_facts
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_graph_effects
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
.LCPI1_3:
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
.LCPI1_4:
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
    .globl	asmx_graph_effects
    .type	asmx_graph_effects,@function
asmx_graph_effects:                     # @asmx_graph_effects
# %bb.0:                                # %entry
    testq	%rdx, %rdx
    je	.LBB1_5
# %bb.1:                                # %next.31.preheader
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI1_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI1_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI1_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI1_4(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB1_2
    .p2align	4
.LBB1_4:                                # %bb.advance
                                        #   in Loop: Header=BB1_2 Depth=1
    movq	(%rdx), %rdx
    testq	%rdx, %rdx
    je	.LBB1_5
.LBB1_2:                                # %next.31
                                        # =>This Inner Loop Header: Depth=1
    movq	8(%rdx), %rcx
    movq	%rcx, %r8
    shrq	$6, %r8
    movl	$1, %eax
    shlq	%cl, %rax
    movq	(%rdi,%r8,8), %r10
    movq	(%rsi,%r8,8), %r9
    movq	%r9, %r11
    orq	%r10, %r11
    btq	%rcx, %r11
    jb	.LBB1_4
# %bb.3:                                # %next.55
                                        #   in Loop: Header=BB1_2 Depth=1
    leaq	(%rdi,%r8,8), %r11
    leaq	(%rsi,%r8,8), %rcx
    cmpq	$0, 16(%rdx)
    cmoveq	%r10, %r9
    cmoveq	%r11, %rcx
    orq	%r9, %rax
    movq	%rax, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$8, %xmm8
    movdqa	%xmm7, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1]
    movdqa	%xmm1, %xmm8
    pandn	%xmm6, %xmm8
    psrlq	$24, %xmm6
    psrlq	$32, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm5
    packuswb	%xmm7, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm8, %xmm5
    movq	%rax, %r8
    shrq	$40, %r8
    pand	%xmm2, %xmm5
    movd	%r8d, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm5, %xmm7
    movq	%rax, %r8
    shrq	$48, %r8
    pand	%xmm3, %xmm7
    movd	%r8d, %xmm5
    psllq	$48, %xmm5
    movdqa	%xmm3, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    pand	%xmm4, %xmm6
    shrq	$56, %rax
    movd	%eax, %xmm5
    psllq	$56, %xmm5
    por	%xmm6, %xmm5
    movq	%xmm5, (%rcx)
    jmp	.LBB1_4
.LBB1_5:                                # %bb.done
    xorl	%eax, %eax
    retq
.Lfunc_end1:
    .size	asmx_graph_effects, .Lfunc_end1-asmx_graph_effects
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_graph_validate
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
.LCPI2_3:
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
.LCPI2_4:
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
    .globl	asmx_graph_validate
    .type	asmx_graph_validate,@function
asmx_graph_validate:                    # @asmx_graph_validate
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, %r8
    movq	%rdi, -8(%rsp)                  # 8-byte Spill
    leaq	(,%rdx,8), %r9
    movq	%rdx, -16(%rsp)                 # 8-byte Spill
    movq	%rdx, %r10
    shlq	$5, %r10
    movq	%rsi, -24(%rsp)                 # 8-byte Spill
    testq	%rsi, %rsi
    je	.LBB2_11
# %bb.1:                                # %next.87.lr.ph
    movabsq	$2305843009213693944, %rax      # imm = 0x1FFFFFFFFFFFFFF8
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI2_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI2_4(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movq	-24(%rsp), %rdx                 # 8-byte Reload
    jmp	.LBB2_2
    .p2align	4
.LBB2_10:                               # %asmx_graph_facts.exit
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	(%rdx), %rdx
    testq	%rdx, %rdx
    je	.LBB2_11
.LBB2_2:                                # %next.87
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_4 Depth 2
                                        #     Child Loop BB2_8 Depth 2
    movq	8(%rdx), %r15
    imulq	%r10, %r15
    addq	%r9, %r15
    addq	%r8, %r15
    leaq	(%r15,%r9), %r14
    movq	24(%rdx), %r12
    testq	%r12, %r12
    je	.LBB2_7
# %bb.3:                                # %next.31.i.preheader
                                        #   in Loop: Header=BB2_2 Depth=1
    leaq	(%r14,%r9), %r13
    jmp	.LBB2_4
    .p2align	4
.LBB2_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB2_4 Depth=2
    movq	(%r12), %r12
    testq	%r12, %r12
    je	.LBB2_7
.LBB2_4:                                # %next.31.i
                                        #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	8(%r12), %rcx
    movq	%rcx, %rbp
    shrq	$3, %rbp
    andq	%rax, %rbp
    movl	$1, %edi
    shlq	%cl, %rdi
    movq	(%rbp,%r15), %rbx
    movq	(%r13,%rbp), %rsi
    movq	%rsi, %r11
    orq	%rbx, %r11
    btq	%rcx, %r11
    jb	.LBB2_6
# %bb.5:                                # %next.55.i
                                        #   in Loop: Header=BB2_4 Depth=2
    movq	%r13, %rcx
    addq	%rbp, %rcx
    addq	%r15, %rbp
    cmpq	$0, 16(%r12)
    cmoveq	%rbx, %rsi
    cmovneq	%rcx, %rbp
    orq	%rdi, %rsi
    movq	%rsi, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$8, %xmm8
    movdqa	%xmm7, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1]
    movdqa	%xmm1, %xmm8
    pandn	%xmm6, %xmm8
    psrlq	$24, %xmm6
    psrlq	$32, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm5
    packuswb	%xmm7, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm8, %xmm5
    movq	%rsi, %rcx
    shrq	$40, %rcx
    pand	%xmm2, %xmm5
    movd	%ecx, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm5, %xmm7
    movq	%rsi, %rcx
    shrq	$48, %rcx
    pand	%xmm3, %xmm7
    movd	%ecx, %xmm5
    psllq	$48, %xmm5
    movdqa	%xmm3, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    shrq	$56, %rsi
    pand	%xmm4, %xmm6
    movd	%esi, %xmm5
    psllq	$56, %xmm5
    por	%xmm6, %xmm5
    movq	%xmm5, (%rbp)
    jmp	.LBB2_6
    .p2align	4
.LBB2_7:                                # %asmx_graph_effects.exit
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	32(%rdx), %rcx
    testq	%rcx, %rcx
    je	.LBB2_10
    .p2align	4
.LBB2_8:                                # %next.3.i
                                        #   Parent Loop BB2_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	8(%rcx), %rsi
    movq	%rsi, %r11
    shrq	$3, %r11
    andq	%rax, %r11
    movq	(%r11,%r14), %r15
    btsq	%rsi, %r15
    movq	%r15, %xmm6
    pshufd	$68, %xmm6, %xmm7               # xmm7 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm8
    psrlq	$8, %xmm8
    movdqa	%xmm7, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm8, %xmm5                    # xmm5 = xmm8[0],xmm5[1]
    movdqa	%xmm1, %xmm8
    pandn	%xmm6, %xmm8
    psrlq	$24, %xmm6
    psrlq	$32, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm5
    packuswb	%xmm7, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm8, %xmm5
    movq	%r15, %rsi
    shrq	$40, %rsi
    pand	%xmm2, %xmm5
    movd	%esi, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm2, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm5, %xmm7
    movq	%r15, %rsi
    shrq	$48, %rsi
    pand	%xmm3, %xmm7
    movd	%esi, %xmm5
    psllq	$48, %xmm5
    movdqa	%xmm3, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    shrq	$56, %r15
    pand	%xmm4, %xmm6
    movd	%r15d, %xmm5
    psllq	$56, %xmm5
    por	%xmm6, %xmm5
    movq	%xmm5, (%r11,%r14)
    movq	(%rcx), %rcx
    testq	%rcx, %rcx
    jne	.LBB2_8
    jmp	.LBB2_10
.LBB2_11:                               # %bb.entry_prepare
    movq	-8(%rsp), %rax                  # 8-byte Reload
    movq	$1, 40(%rax)
    testq	%r9, %r9
    je	.LBB2_17
# %bb.12:                               # %next.137.preheader
    movq	8(%rax), %rcx
    imulq	%r10, %rcx
    leaq	-8(%r9), %rdx
    movq	%rdx, %r11
    shrq	$3, %r11
    incq	%r11
    movl	%r11d, %eax
    andl	$7, %eax
    cmpq	$56, %rdx
    jae	.LBB2_22
# %bb.13:
    xorl	%edi, %edi
    jmp	.LBB2_15
.LBB2_22:                               # %next.137.preheader.new
    andq	$-8, %r11
    leaq	(%r8,%rcx), %rbx
    xorl	%edi, %edi
    pcmpeqd	%xmm0, %xmm0
    .p2align	4
.LBB2_23:                               # %next.137
                                        # =>This Inner Loop Header: Depth=1
    movdqu	%xmm0, (%rbx,%rdi)
    movdqu	%xmm0, 16(%rbx,%rdi)
    movdqu	%xmm0, 32(%rbx,%rdi)
    movdqu	%xmm0, 48(%rbx,%rdi)
    addq	$64, %rdi
    addq	$-8, %r11
    jne	.LBB2_23
# %bb.14:                               # %bb.step.preheader.loopexit.unr-lcssa
    testq	%rax, %rax
    je	.LBB2_17
.LBB2_15:                               # %next.137.epil.preheader
    addq	%r8, %rdi
    addq	%rcx, %rdi
    shll	$3, %eax
    .p2align	4
.LBB2_16:                               # %next.137.epil
                                        # =>This Inner Loop Header: Depth=1
    movq	$-1, (%rdi)
    addq	$8, %rdi
    addq	$-8, %rax
    jne	.LBB2_16
    jmp	.LBB2_17
    .p2align	4
.LBB2_29:                               # %bb.next_step
                                        #   in Loop: Header=BB2_17 Depth=1
    testq	%rax, %rax
    je	.LBB2_30
.LBB2_17:                               # %bb.step
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_19 Depth 2
                                        #       Child Loop BB2_25 Depth 3
                                        #         Child Loop BB2_27 Depth 4
    movq	-24(%rsp), %rcx                 # 8-byte Reload
    testq	%rcx, %rcx
    je	.LBB2_38
# %bb.18:                               # %next.145.preheader
                                        #   in Loop: Header=BB2_17 Depth=1
    xorl	%eax, %eax
    jmp	.LBB2_19
    .p2align	4
.LBB2_28:                               # %bb.advance
                                        #   in Loop: Header=BB2_19 Depth=2
    movq	(%rcx), %rcx
    testq	%rcx, %rcx
    je	.LBB2_29
.LBB2_19:                               # %next.145
                                        #   Parent Loop BB2_17 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB2_25 Depth 3
                                        #         Child Loop BB2_27 Depth 4
    cmpq	$0, 40(%rcx)
    je	.LBB2_28
# %bb.20:                               # %next.149
                                        #   in Loop: Header=BB2_19 Depth=2
    movq	16(%rcx), %rdi
    testq	%rdi, %rdi
    je	.LBB2_28
# %bb.21:                               # %next.169.preheader
                                        #   in Loop: Header=BB2_19 Depth=2
    movq	8(%rcx), %r11
    movq	%r11, %rbx
    imulq	%r10, %rbx
    addq	%r8, %rbx
    leaq	(%rbx,%r9), %r14
    shlq	$5, %r11
    orq	$24, %r11
    imulq	-16(%rsp), %r11                 # 8-byte Folded Reload
    addq	%r8, %r11
    jmp	.LBB2_25
    .p2align	4
.LBB2_24:                               # %bb.visit_edge.loopexit
                                        #   in Loop: Header=BB2_25 Depth=3
    movq	(%rdi), %rdi
    testq	%rdi, %rdi
    je	.LBB2_28
.LBB2_25:                               # %next.169
                                        #   Parent Loop BB2_17 Depth=1
                                        #     Parent Loop BB2_19 Depth=2
                                        # =>    This Loop Header: Depth=3
                                        #         Child Loop BB2_27 Depth 4
    movq	%rax, %rdx
    movq	8(%rdi), %rsi
    xorl	%eax, %eax
    cmpq	$1, 40(%rsi)
    setne	%al
    orq	%rdx, %rax
    movq	8(%rsi), %r15
    imulq	%r10, %r15
    movq	$1, 40(%rsi)
    testq	%r9, %r9
    je	.LBB2_24
# %bb.26:                               # %next.193.preheader
                                        #   in Loop: Header=BB2_25 Depth=3
    addq	%r8, %r15
    xorl	%r12d, %r12d
    .p2align	4
.LBB2_27:                               # %next.193
                                        #   Parent Loop BB2_17 Depth=1
                                        #     Parent Loop BB2_19 Depth=2
                                        #       Parent Loop BB2_25 Depth=3
                                        # =>      This Inner Loop Header: Depth=4
    movq	(%r14,%r12), %r13
    notq	%r13
    andq	(%rbx,%r12), %r13
    orq	(%r11,%r12), %r13
    movq	(%r15,%r12), %rbp
    orq	%rbp, %r13
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    xorl	%edx, %edx
    cmpq	%r13, %rbp
    setne	%dl
    orq	%rdx, %rax
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm2
    movq	%r13, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm2
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm2, %xmm0
    movq	%r13, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI2_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %r13
    pand	.LCPI2_4(%rip), %xmm1
    movd	%r13d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%r15,%r12)
    addq	$8, %r12
    cmpq	%r9, %r12
    jb	.LBB2_27
    jmp	.LBB2_24
.LBB2_30:                               # %next.237.preheader
    movq	-24(%rsp), %rax                 # 8-byte Reload
    jmp	.LBB2_31
    .p2align	4
.LBB2_37:                               # %bb.check_next
                                        #   in Loop: Header=BB2_31 Depth=1
    movq	(%rdx), %rax
    testq	%rax, %rax
    je	.LBB2_38
.LBB2_31:                               # %next.237
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_35 Depth 2
    movq	%rax, %rdx
    cmpq	$0, 40(%rax)
    je	.LBB2_37
# %bb.32:                               # %next.241
                                        #   in Loop: Header=BB2_31 Depth=1
    movq	48(%rdx), %rax
    testq	%rax, %rax
    jne	.LBB2_39
# %bb.33:                               # %next.245
                                        #   in Loop: Header=BB2_31 Depth=1
    testq	%r9, %r9
    je	.LBB2_37
# %bb.34:                               # %next.264.preheader
                                        #   in Loop: Header=BB2_31 Depth=1
    movq	8(%rdx), %rax
    movq	%rax, %r11
    imulq	%r10, %r11
    addq	%r8, %r11
    shlq	$5, %rax
    orq	$16, %rax
    imulq	-16(%rsp), %rax                 # 8-byte Folded Reload
    addq	%r8, %rax
    xorl	%ecx, %ecx
    .p2align	4
.LBB2_35:                               # %next.264
                                        #   Parent Loop BB2_31 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	(%rax,%rcx), %rdi
    andq	(%r11,%rcx), %rdi
    jne	.LBB2_40
# %bb.36:                               # %next.275
                                        #   in Loop: Header=BB2_35 Depth=2
    addq	$8, %rcx
    cmpq	%r9, %rcx
    jb	.LBB2_35
    jmp	.LBB2_37
.LBB2_38:
    movl	$1, %eax
    jmp	.LBB2_39
.LBB2_40:                               # %bb.find_requirement
    movq	32(%rdx), %rdx
    testq	%rdx, %rdx
    je	.LBB2_41
# %bb.42:                               # %next.286.preheader
    movabsq	$2305843009213693944, %rsi      # imm = 0x1FFFFFFFFFFFFFF8
    xorl	%eax, %eax
    jmp	.LBB2_43
    .p2align	4
.LBB2_45:                               # %bb.next_requirement
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	(%rdx), %rdx
    testq	%rdx, %rdx
    je	.LBB2_39
.LBB2_43:                               # %next.286
                                        # =>This Inner Loop Header: Depth=1
    movq	8(%rdx), %r8
    movq	%r8, %r9
    shrq	$3, %r9
    andq	%rsi, %r9
    cmpq	%rcx, %r9
    jne	.LBB2_45
# %bb.44:                               # %next.297
                                        #   in Loop: Header=BB2_43 Depth=1
    btq	%r8, %rdi
    jae	.LBB2_45
# %bb.46:                               # %bb.register_name
    movq	16(%rdx), %rax
    jmp	.LBB2_39
.LBB2_41:
    xorl	%eax, %eax
.LBB2_39:                               # %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.Lfunc_end2:
    .size	asmx_graph_validate, .Lfunc_end2-asmx_graph_validate
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
