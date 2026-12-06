    .att_syntax
    .file	"<stdin>"
    .text
    .globl	symbol_hash                     # -- Begin function symbol_hash
    .type	symbol_hash,@function
symbol_hash:                            # @symbol_hash
# %bb.0:                                # %entry
    movabsq	$-3750763034362895579, %rax     # imm = 0xCBF29CE484222325
    movzbl	(%rdi), %edx
    testb	%dl, %dl
    je	.LBB0_3
# %bb.1:                                # %next.4.preheader
    incq	%rdi
    movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
    .p2align	4
.LBB0_2:                                # %next.4
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %rax
    imulq	%rcx, %rax
    movzbl	(%rdi), %edx
    incq	%rdi
    testb	%dl, %dl
    jne	.LBB0_2
.LBB0_3:                                # %bb.done
    ret
    .size	symbol_hash, .-symbol_hash
                                        # -- End function
    .globl	symbol_bucket                   # -- Begin function symbol_bucket
    .type	symbol_bucket,@function
symbol_bucket:                          # @symbol_bucket
# %bb.0:                                # %entry
    andq	8(%rdi), %rsi
    leaq	(,%rsi,8), %rax
    addq	(%rdi), %rax
    ret
    .size	symbol_bucket, .-symbol_bucket
                                        # -- End function
    .globl	symbol_link                     # -- Begin function symbol_link
    .type	symbol_link,@function
symbol_link:                            # @symbol_link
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
    movq	(%rsi), %rax
    movq	8(%rsi), %rcx
    andq	%rdx, %rcx
    leaq	(%rax,%rcx,8), %r15
    movq	(%rax,%rcx,8), %r12
    testq	%r12, %r12
    je	.LBB2_5
# %bb.1:                                # %next.41.preheader
    movq	%rdx, %rbx
    movq	%rdi, %r14
    jmp	.LBB2_2
    .p2align	4
.LBB2_4:                                # %bb.advance
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%r12, %r15
    movq	8(%r12), %r12
    addq	$8, %r15
    testq	%r12, %r12
    je	.LBB2_5
.LBB2_2:                                # %next.41
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rbx, 16(%r12)
    jne	.LBB2_4
# %bb.3:                                # %next.48
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	(%r12), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_5:                                # %bb.found
    movq	%r15, %rax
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
    ret
    .size	symbol_link, .-symbol_link
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_find               # -- Begin function asmx_symbols_find
    .type	asmx_symbols_find,@function
asmx_symbols_find:                      # @asmx_symbols_find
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
    movq	(%rsi), %rax
    testq	%rax, %rax
    je	.LBB3_1
# %bb.3:                                # %next.67
    movq	%rdi, %rbx
    movabsq	$-3750763034362895579, %r15     # imm = 0xCBF29CE484222325
    movzbl	(%rdi), %esi
    testb	%sil, %sil
    je	.LBB3_6
# %bb.4:                                # %next.4.i.preheader
    leaq	1(%rbx), %rcx
    movabsq	$1099511628211, %rdx            # imm = 0x100000001B3
    .p2align	4
.LBB3_5:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%sil, %esi
    xorq	%rsi, %r15
    imulq	%rdx, %r15
    movzbl	(%rcx), %esi
    incq	%rcx
    testb	%sil, %sil
    jne	.LBB3_5
.LBB3_6:                                # %symbol_hash.exit
    movq	(%rax), %rcx
    movq	8(%rax), %rax
    andq	%r15, %rax
    movq	(%rcx,%rax,8), %r12
    testq	%r12, %r12
    je	.LBB3_1
# %bb.7:                                # %next.41.i.preheader
    leaq	(%rcx,%rax,8), %r13
    xorl	%r14d, %r14d
    jmp	.LBB3_8
    .p2align	4
.LBB3_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB3_8 Depth=1
    movq	%r12, %r13
    movq	8(%r12), %r12
    addq	$8, %r13
    testq	%r12, %r12
    je	.LBB3_2
.LBB3_8:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%r15, 16(%r12)
    jne	.LBB3_11
# %bb.9:                                # %next.48.i
                                        #   in Loop: Header=BB3_8 Depth=1
    movq	(%r12), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB3_11
# %bb.10:                               # %next.48.i.symbol_link.exit.loopexit_crit_edge
    movq	(%r13), %r14
    jmp	.LBB3_2
.LBB3_1:
    xorl	%r14d, %r14d
.LBB3_2:                                # %common.ret
    movq	%r14, %rax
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
    ret
    .size	asmx_symbols_find, .-asmx_symbols_find
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function symbol_table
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
    .text
    .globl	symbol_table
    .type	symbol_table,@function
symbol_table:                           # @symbol_table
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
    movq	%rdi, %rbx
    movl	$1, %edi
    movl	$24, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB4_1
# %bb.3:                                # %next.88
    movq	%rax, %r14
    movl	$8, %edi
    movl	$8, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB4_5
# %bb.4:                                # %next.93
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
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movl	$7, %eax
    movq	%rax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movq	%r14, %rax
    movdqu	%xmm1, (%r14)
    movd	%eax, %xmm1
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
    movq	%xmm1, (%rbx)
    jmp	.LBB4_2
.LBB4_5:                                # %bb.release
    movq	%r14, %rdi
    callq	free@PLT
.LBB4_1:
    xorl	%eax, %eax
.LBB4_2:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    ret
    .size	symbol_table, .-symbol_table
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function symbol_grow
.LCPI5_0:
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
.LCPI5_1:
    .long	1                               # 0x1
    .long	0                               # 0x0
    .long	0                               # 0x0
    .long	0                               # 0x0
.LCPI5_2:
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
.LCPI5_3:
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
.LCPI5_4:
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
.LCPI5_5:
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
.LCPI5_6:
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
    .globl	symbol_grow
    .type	symbol_grow,@function
symbol_grow:                            # @symbol_grow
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
    cmpq	$536870910, %rsi                # imm = 0x1FFFFFFE
    ja	.LBB5_7
# %bb.1:                                # %next.112
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	2(,%rsi,2), %rdi
    movl	$8, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB5_7
# %bb.2:                                # %next.122
    leaq	(%rbx,%rbx), %rcx
    movq	(%r14), %rdi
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
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    leal	(%rbx,%rbx), %eax
    movl	%eax, %edx
    andl	$65280, %edx                    # imm = 0xFF00
    movzbl	%cl, %ecx
    orl	%edx, %ecx
    movl	%eax, %edx
    andl	$16711680, %edx                 # imm = 0xFF0000
    orl	%ecx, %edx
    andl	$-16777216, %eax                # imm = 0xFF000000
    orl	%edx, %eax
    movd	%eax, %xmm2
    por	.LCPI5_1(%rip), %xmm2
    xorpd	%xmm3, %xmm3
    movss	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1,2,3]
    punpcklqdq	%xmm3, %xmm1            # xmm1 = xmm1[0],xmm3[0]
    movdqu	%xmm1, (%r14)
    xorl	%eax, %eax
    movdqa	.LCPI5_2(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI5_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI5_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI5_5(%rip), %xmm4           # xmm4 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI5_6(%rip), %xmm5           # xmm5 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    jmp	.LBB5_3
    .p2align	4
.LBB5_5:                                # %bb.advance
                                        #   in Loop: Header=BB5_3 Depth=1
    cmpq	%rbx, %rax
    leaq	1(%rax), %rax
    je	.LBB5_6
.LBB5_3:                                # %next.137
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_4 Depth 2
    movq	(%rdi,%rax,8), %rcx
    testq	%rcx, %rcx
    je	.LBB5_5
    .p2align	4
.LBB5_4:                                # %next.144
                                        #   Parent Loop BB5_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rcx, %xmm6
    movq	8(%rcx), %rdx
    movq	(%r14), %rsi
    movq	8(%r14), %r8
    andq	16(%rcx), %r8
    movq	(%rsi,%r8,8), %r9
    movq	%r9, %xmm8
    movdqa	%xmm8, %xmm9
    psrlq	$8, %xmm9
    pshufd	$68, %xmm8, %xmm7               # xmm7 = xmm8[0,1,0,1]
    movdqa	%xmm7, %xmm10
    psrlq	$16, %xmm10
    movsd	%xmm9, %xmm10                   # xmm10 = xmm9[0],xmm10[1]
    movdqa	%xmm8, %xmm9
    psrlq	$24, %xmm9
    movdqa	%xmm7, %xmm11
    psrlq	$32, %xmm11
    movsd	%xmm9, %xmm11                   # xmm11 = xmm9[0],xmm11[1]
    andpd	%xmm0, %xmm11
    andpd	%xmm0, %xmm10
    packuswb	%xmm11, %xmm10
    packuswb	%xmm10, %xmm10
    packuswb	%xmm10, %xmm10
    psllq	$8, %xmm10
    movdqa	%xmm1, %xmm9
    pandn	%xmm8, %xmm9
    por	%xmm10, %xmm9
    psrlq	$40, %xmm8
    psrlq	$48, %xmm7
    movsd	%xmm8, %xmm7                    # xmm7 = xmm8[0],xmm7[1]
    pand	%xmm2, %xmm9
    shufps	$232, %xmm7, %xmm7              # xmm7 = xmm7[0,2,2,3]
    pshuflw	$232, %xmm7, %xmm7              # xmm7 = xmm7[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm7, %xmm7            # xmm7 = xmm7[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm7, %xmm7              # xmm7 = xmm7[0,1,0,2,4,5,6,7]
    movdqa	%xmm2, %xmm8
    pandn	%xmm7, %xmm8
    por	%xmm9, %xmm8
    shrq	$56, %r9
    pand	%xmm3, %xmm8
    movd	%r9d, %xmm7
    psllq	$56, %xmm7
    por	%xmm8, %xmm7
    movq	%xmm7, 8(%rcx)
    pshufd	$68, %xmm6, %xmm8               # xmm8 = xmm6[0,1,0,1]
    movdqa	%xmm6, %xmm9
    psrlq	$8, %xmm9
    movdqa	%xmm8, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm9, %xmm7                    # xmm7 = xmm9[0],xmm7[1]
    movdqa	%xmm1, %xmm9
    pandn	%xmm6, %xmm9
    psrlq	$24, %xmm6
    psrlq	$32, %xmm8
    movsd	%xmm6, %xmm8                    # xmm8 = xmm6[0],xmm8[1]
    andpd	%xmm0, %xmm8
    andpd	%xmm0, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    por	%xmm9, %xmm7
    movq	%rcx, %r9
    shrq	$40, %r9
    pand	%xmm4, %xmm7
    movd	%r9d, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm4, %xmm8
    pandn	%xmm6, %xmm8
    por	%xmm7, %xmm8
    movq	%rcx, %r9
    shrq	$48, %r9
    pand	%xmm5, %xmm8
    movd	%r9d, %xmm6
    psllq	$48, %xmm6
    movdqa	%xmm5, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm8, %xmm7
    shrq	$56, %rcx
    pand	%xmm3, %xmm7
    movd	%ecx, %xmm6
    psllq	$56, %xmm6
    por	%xmm7, %xmm6
    movq	%xmm6, (%rsi,%r8,8)
    movq	%rdx, %rcx
    testq	%rdx, %rdx
    jne	.LBB5_4
    jmp	.LBB5_5
.LBB5_7:                                # %bb.done
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    ret
.LBB5_6:                                # %bb.release
    .cfi_def_cfa_offset 32
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    jmp	free@PLT                        # TAILCALL
    .size	symbol_grow, .-symbol_grow
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_symbols_insert
.LCPI6_0:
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
.LCPI6_1:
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
.LCPI6_2:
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
.LCPI6_3:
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
    .globl	asmx_symbols_insert
    .type	asmx_symbols_insert,@function
asmx_symbols_insert:                    # @asmx_symbols_insert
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
    movq	%rdi, %r14
    movq	(%rsi), %rbx
    testq	%rbx, %rbx
    je	.LBB6_14
.LBB6_1:                                # %bb.search
    movabsq	$-3750763034362895579, %r15     # imm = 0xCBF29CE484222325
    movzbl	(%r14), %edx
    testb	%dl, %dl
    je	.LBB6_4
# %bb.2:                                # %next.4.i.preheader
    leaq	1(%r14), %rax
    movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
    .p2align	4
.LBB6_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %r15
    imulq	%rcx, %r15
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB6_3
.LBB6_4:                                # %symbol_hash.exit
    movq	(%rbx), %rax
    movq	8(%rbx), %rcx
    andq	%r15, %rcx
    movq	(%rax,%rcx,8), %r12
    testq	%r12, %r12
    je	.LBB6_10
# %bb.5:                                # %next.41.i.preheader
    leaq	(%rax,%rcx,8), %r13
    jmp	.LBB6_7
    .p2align	4
.LBB6_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB6_7 Depth=1
    movq	%r12, %r13
    movq	8(%r12), %r12
    addq	$8, %r13
    testq	%r12, %r12
    je	.LBB6_10
.LBB6_7:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%r15, 16(%r12)
    jne	.LBB6_6
# %bb.8:                                # %next.48.i
                                        #   in Loop: Header=BB6_7 Depth=1
    movq	(%r12), %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_6
# %bb.9:                                # %symbol_link.exit
    movq	(%r13), %rax
    testq	%rax, %rax
    jne	.LBB6_21
.LBB6_10:                               # %next.191
    movl	$24, %edi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB6_20
# %bb.11:                               # %next.195
    movq	8(%rbx), %rsi
    movq	16(%rbx), %r12
    cmpq	%rsi, %r12
    jbe	.LBB6_13
# %bb.12:                               # %next.204
    movq	%rbx, %rdi
    movq	%rax, %r13
    callq	symbol_grow@PLT
    movq	%r13, %rax
    movq	8(%rbx), %rsi
.LBB6_13:                               # %bb.place
    movq	(%rbx), %rcx
    andq	%r15, %rsi
    movq	(%rcx,%rsi,8), %rdx
    movq	%rdx, %xmm2
    movd	%r14d, %xmm1
    movq	%r14, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	.LCPI6_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    movdqa	%xmm3, %xmm6
    psrlq	$32, %xmm6
    movsd	%xmm4, %xmm6                    # xmm6 = xmm4[0],xmm6[1]
    andpd	%xmm0, %xmm6
    andpd	%xmm0, %xmm5
    packuswb	%xmm6, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    movdqa	.LCPI6_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    por	%xmm5, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	.LCPI6_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    shufps	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
    pshuflw	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm3, %xmm3            # xmm3 = xmm3[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm3, %xmm3              # xmm3 = xmm3[0,1,0,2,4,5,6,7]
    pandn	%xmm3, %xmm2
    por	%xmm4, %xmm2
    shrq	$56, %rdx
    pand	.LCPI6_3(%rip), %xmm2
    movd	%edx, %xmm3
    psllq	$56, %xmm3
    por	%xmm2, %xmm3
    punpcklqdq	%xmm3, %xmm1            # xmm1 = xmm1[0],xmm3[0]
    movdqu	%xmm1, (%rax)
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
    movq	%xmm1, (%rcx,%rsi,8)
    incq	%r12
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
    movq	%xmm1, 16(%rbx)
    jmp	.LBB6_21
.LBB6_14:                               # %next.172
    movq	%rsi, %r15
    movl	$1, %edi
    movl	$24, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB6_20
# %bb.15:                               # %next.88.i
    movq	%rax, %rbx
    movl	$8, %edi
    movl	$8, %esi
    callq	calloc@PLT
    testq	%rax, %rax
    je	.LBB6_19
# %bb.16:                               # %symbol_table.exit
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
    movapd	.LCPI6_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movl	$7, %eax
    movq	%rax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rbx)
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
    movq	%xmm1, (%r15)
    jmp	.LBB6_1
.LBB6_19:                               # %bb.release.i
    movq	%rbx, %rdi
    callq	free@PLT
.LBB6_20:                               # %common.ret
    xorl	%eax, %eax
.LBB6_21:                               # %common.ret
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
    ret
    .size	asmx_symbols_insert, .-asmx_symbols_insert
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_symbols_remove
.LCPI7_0:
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
.LCPI7_1:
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
.LCPI7_2:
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
.LCPI7_3:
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
.LCPI7_4:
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
.LCPI7_5:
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
    .globl	asmx_symbols_remove
    .type	asmx_symbols_remove,@function
asmx_symbols_remove:                    # @asmx_symbols_remove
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
    movq	(%rsi), %r14
    testq	%r14, %r14
    je	.LBB7_10
# %bb.1:                                # %next.241
    movq	%rdi, %rbx
    movabsq	$-3750763034362895579, %r12     # imm = 0xCBF29CE484222325
    movzbl	(%rdi), %edx
    testb	%dl, %dl
    je	.LBB7_4
# %bb.2:                                # %next.4.i.preheader
    leaq	1(%rbx), %rax
    movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
    .p2align	4
.LBB7_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %r12
    imulq	%rcx, %r12
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB7_3
.LBB7_4:                                # %symbol_hash.exit
    movq	(%r14), %rax
    movq	8(%r14), %rcx
    andq	%r12, %rcx
    movq	(%rax,%rcx,8), %r13
    testq	%r13, %r13
    je	.LBB7_10
# %bb.5:                                # %next.41.i.preheader
    leaq	(%rax,%rcx,8), %r15
    jmp	.LBB7_6
    .p2align	4
.LBB7_8:                                # %bb.advance.i
                                        #   in Loop: Header=BB7_6 Depth=1
    movq	%r13, %r15
    movq	8(%r13), %r13
    addq	$8, %r15
    testq	%r13, %r13
    je	.LBB7_10
.LBB7_6:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%r12, 16(%r13)
    jne	.LBB7_8
# %bb.7:                                # %next.48.i
                                        #   in Loop: Header=BB7_6 Depth=1
    movq	(%r13), %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB7_8
# %bb.9:                                # %symbol_link.exit
    movq	(%r15), %rdi
    testq	%rdi, %rdi
    je	.LBB7_10
# %bb.11:                               # %next.255
    movq	8(%rdi), %rax
    movq	%rax, %xmm3
    movdqa	%xmm3, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm3, %xmm0               # xmm0 = xmm3[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	%xmm3, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI7_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm3, %xmm5
    por	%xmm4, %xmm5
    psrlq	$40, %xmm3
    psrlq	$48, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI7_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm3
    por	%xmm5, %xmm3
    shrq	$56, %rax
    movdqa	.LCPI7_3(%rip), %xmm0           # xmm0 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%eax, %xmm4
    psllq	$56, %xmm4
    por	%xmm3, %xmm4
    movq	%xmm4, (%r15)
    movq	16(%r14), %rax
    decq	%rax
    movq	%rax, %xmm4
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
    andpd	%xmm1, %xmm5
    andpd	%xmm1, %xmm3
    packuswb	%xmm5, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    por	%xmm2, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI7_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI7_5(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	%xmm0, %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 16(%r14)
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
    jmp	free@PLT                        # TAILCALL
.LBB7_10:                               # %bb.done
    .cfi_def_cfa_offset 48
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
    ret
    .size	asmx_symbols_remove, .-asmx_symbols_remove
    .cfi_endproc
                                        # -- End function
    .globl	asmx_symbols_discard            # -- Begin function asmx_symbols_discard
    .type	asmx_symbols_discard,@function
asmx_symbols_discard:                   # @asmx_symbols_discard
# %bb.0:                                # %entry
    movq	(%rdi), %rax
    testq	%rax, %rax
    je	.LBB8_8
# %bb.1:                                # %next.275
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rsi, %r14
    movq	$0, (%rdi)
    movq	(%rax), %r15
    movq	%rax, (%rsp)                    # 8-byte Spill
    movq	8(%rax), %r13
    xorl	%ebp, %ebp
    jmp	.LBB8_2
    .p2align	4
.LBB8_6:                                # %bb.advance
                                        #   in Loop: Header=BB8_2 Depth=1
    incq	%rbp
    cmpq	%r13, %rbp
    ja	.LBB8_7
.LBB8_2:                                # %next.288
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_3 Depth 2
    movq	(%r15,%rbp,8), %r12
    testq	%r12, %r12
    jne	.LBB8_3
    jmp	.LBB8_6
    .p2align	4
.LBB8_5:                                # %bb.release_entry
                                        #   in Loop: Header=BB8_3 Depth=2
    movq	%r12, %rdi
    callq	free@PLT
    movq	%rbx, %r12
    testq	%rbx, %rbx
    je	.LBB8_6
.LBB8_3:                                # %next.295
                                        #   Parent Loop BB8_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	8(%r12), %rbx
    cmpq	$-1, %r14
    je	.LBB8_5
# %bb.4:                                # %next.299
                                        #   in Loop: Header=BB8_3 Depth=2
    movq	(%r12), %rdi
    subq	%r14, %rdi
    callq	free@PLT
    jmp	.LBB8_5
.LBB8_7:                                # %bb.release
    movq	%r15, %rdi
    callq	free@PLT
    movq	(%rsp), %rdi                    # 8-byte Reload
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	free@PLT                        # TAILCALL
.LBB8_8:                                # %bb.done
    ret
    .size	asmx_symbols_discard, .-asmx_symbols_discard
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
