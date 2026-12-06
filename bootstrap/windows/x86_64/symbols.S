    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	symbol_hash;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	symbol_hash                     # -- Begin function symbol_hash
    .p2align	4
symbol_hash:                            # @symbol_hash
# %bb.0:                                # %entry
    movabsq	$-3750763034362895579, %rax     # imm = 0xCBF29CE484222325
    movzbl	(%rcx), %r8d
    testb	%r8b, %r8b
    je	.LBB0_3
# %bb.1:                                # %next.4.preheader
    incq	%rcx
    movabsq	$1099511628211, %rdx            # imm = 0x100000001B3
    .p2align	4
.LBB0_2:                                # %next.4
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%r8b, %r8d
    xorq	%r8, %rax
    imulq	%rdx, %rax
    movzbl	(%rcx), %r8d
    incq	%rcx
    testb	%r8b, %r8b
    jne	.LBB0_2
.LBB0_3:                                # %bb.done
    retq
                                        # -- End function
    .def	symbol_bucket;
    .scl	2;
    .type	32;
    .endef
    .globl	symbol_bucket                   # -- Begin function symbol_bucket
    .p2align	4
symbol_bucket:                          # @symbol_bucket
# %bb.0:                                # %entry
    andq	8(%rcx), %rdx
    leaq	(,%rdx,8), %rax
    addq	(%rcx), %rax
    retq
                                        # -- End function
    .def	symbol_link;
    .scl	2;
    .type	32;
    .endef
    .globl	symbol_link                     # -- Begin function symbol_link
    .p2align	4
symbol_link:                            # @symbol_link
.seh_proc symbol_link
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rdi
    movq	(%rdx), %rax
    movq	8(%rdx), %rcx
    andq	%r8, %rcx
    leaq	(%rax,%rcx,8), %rbx
    movq	(%rax,%rcx,8), %r14
    testq	%r14, %r14
    je	.LBB2_5
# %bb.1:                                # %next.41.preheader
    movq	%r8, %rsi
    jmp	.LBB2_2
    .p2align	4
.LBB2_4:                                # %bb.advance
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	%r14, %rbx
    movq	8(%r14), %r14
    addq	$8, %rbx
    testq	%r14, %r14
    je	.LBB2_5
.LBB2_2:                                # %next.41
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rsi, 16(%r14)
    jne	.LBB2_4
# %bb.3:                                # %next.48
                                        #   in Loop: Header=BB2_2 Depth=1
    movq	(%r14), %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_4
.LBB2_5:                                # %bb.found
    movq	%rbx, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_symbols_find;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_symbols_find               # -- Begin function asmx_symbols_find
    .p2align	4
asmx_symbols_find:                      # @asmx_symbols_find
.seh_proc asmx_symbols_find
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
    movq	(%rdx), %rax
    testq	%rax, %rax
    je	.LBB3_1
# %bb.3:                                # %next.67
    movq	%rcx, %rsi
    movabsq	$-3750763034362895579, %rbx     # imm = 0xCBF29CE484222325
    movzbl	(%rcx), %r8d
    testb	%r8b, %r8b
    je	.LBB3_6
# %bb.4:                                # %next.4.i.preheader
    leaq	1(%rsi), %rcx
    movabsq	$1099511628211, %rdx            # imm = 0x100000001B3
    .p2align	4
.LBB3_5:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%r8b, %r8d
    xorq	%r8, %rbx
    imulq	%rdx, %rbx
    movzbl	(%rcx), %r8d
    incq	%rcx
    testb	%r8b, %r8b
    jne	.LBB3_5
.LBB3_6:                                # %symbol_hash.exit
    movq	(%rax), %rcx
    movq	8(%rax), %rax
    andq	%rbx, %rax
    movq	(%rcx,%rax,8), %r14
    testq	%r14, %r14
    je	.LBB3_1
# %bb.7:                                # %next.41.i.preheader
    leaq	(%rcx,%rax,8), %r15
    xorl	%edi, %edi
    jmp	.LBB3_8
    .p2align	4
.LBB3_11:                               # %bb.advance.i
                                        #   in Loop: Header=BB3_8 Depth=1
    movq	%r14, %r15
    movq	8(%r14), %r14
    addq	$8, %r15
    testq	%r14, %r14
    je	.LBB3_2
.LBB3_8:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rbx, 16(%r14)
    jne	.LBB3_11
# %bb.9:                                # %next.48.i
                                        #   in Loop: Header=BB3_8 Depth=1
    movq	(%r14), %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB3_11
# %bb.10:                               # %next.48.i.symbol_link.exit.loopexit_crit_edge
    movq	(%r15), %rdi
    jmp	.LBB3_2
.LBB3_1:
    xorl	%edi, %edi
.LBB3_2:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	symbol_table;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
symbol_table:                           # @symbol_table
.seh_proc symbol_table
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rcx, %rsi
    movl	$1, %ecx
    movl	$24, %edx
    callq	calloc
    testq	%rax, %rax
    je	.LBB4_1
# %bb.3:                                # %next.88
    movq	%rax, %rdi
    movl	$8, %ecx
    movl	$8, %edx
    callq	calloc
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
    movq	%rdi, %rax
    movdqu	%xmm1, (%rdi)
    movd	%eax, %xmm1
    movq	%rdi, %xmm2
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
    movq	%xmm1, (%rsi)
    jmp	.LBB4_2
.LBB4_5:                                # %bb.release
    movq	%rdi, %rcx
    callq	free
.LBB4_1:
    xorl	%eax, %eax
.LBB4_2:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	symbol_grow;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
symbol_grow:                            # @symbol_grow
.seh_proc symbol_grow
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$136, %rsp
    .seh_stackalloc 136
    movapd	%xmm11, 112(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 112
    movdqa	%xmm10, 96(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm10, 96
    movdqa	%xmm9, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm9, 80
    movdqa	%xmm8, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 64
    movdqa	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    cmpq	$536870910, %rdx                # imm = 0x1FFFFFFE
    ja	.LBB5_7
# %bb.1:                                # %next.112
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	2(,%rdx,2), %rcx
    movl	$8, %edx
    callq	calloc
    testq	%rax, %rax
    je	.LBB5_7
# %bb.2:                                # %next.122
    leaq	(%rsi,%rsi), %rdx
    movq	(%rdi), %rcx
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
    leal	(%rsi,%rsi), %eax
    movl	%eax, %r8d
    andl	$65280, %r8d                    # imm = 0xFF00
    movzbl	%dl, %edx
    orl	%r8d, %edx
    movl	%eax, %r8d
    andl	$16711680, %r8d                 # imm = 0xFF0000
    orl	%edx, %r8d
    andl	$-16777216, %eax                # imm = 0xFF000000
    orl	%r8d, %eax
    movd	%eax, %xmm2
    por	.LCPI5_1(%rip), %xmm2
    xorpd	%xmm3, %xmm3
    movss	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1,2,3]
    punpcklqdq	%xmm3, %xmm1            # xmm1 = xmm1[0],xmm3[0]
    movdqu	%xmm1, (%rdi)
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
    cmpq	%rsi, %rax
    leaq	1(%rax), %rax
    je	.LBB5_6
.LBB5_3:                                # %next.137
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB5_4 Depth 2
    movq	(%rcx,%rax,8), %rdx
    testq	%rdx, %rdx
    je	.LBB5_5
    .p2align	4
.LBB5_4:                                # %next.144
                                        #   Parent Loop BB5_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rdx, %xmm6
    movq	8(%rdx), %r8
    movq	(%rdi), %r9
    movq	8(%rdi), %r10
    andq	16(%rdx), %r10
    movq	(%r9,%r10,8), %r11
    movq	%r11, %xmm8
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
    shrq	$56, %r11
    pand	%xmm3, %xmm8
    movd	%r11d, %xmm7
    psllq	$56, %xmm7
    por	%xmm8, %xmm7
    movq	%xmm7, 8(%rdx)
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
    movq	%rdx, %r11
    shrq	$40, %r11
    pand	%xmm4, %xmm7
    movd	%r11d, %xmm6
    psllq	$40, %xmm6
    movdqa	%xmm4, %xmm8
    pandn	%xmm6, %xmm8
    por	%xmm7, %xmm8
    movq	%rdx, %r11
    shrq	$48, %r11
    pand	%xmm5, %xmm8
    movd	%r11d, %xmm6
    psllq	$48, %xmm6
    movdqa	%xmm5, %xmm7
    pandn	%xmm6, %xmm7
    por	%xmm8, %xmm7
    shrq	$56, %rdx
    pand	%xmm3, %xmm7
    movd	%edx, %xmm6
    psllq	$56, %xmm6
    por	%xmm7, %xmm6
    movq	%xmm6, (%r9,%r10,8)
    movq	%r8, %rdx
    testq	%r8, %r8
    jne	.LBB5_4
    jmp	.LBB5_5
.LBB5_7:                                # %bb.done
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    movaps	64(%rsp), %xmm8                 # 16-byte Reload
    movaps	80(%rsp), %xmm9                 # 16-byte Reload
    movaps	96(%rsp), %xmm10                # 16-byte Reload
    movaps	112(%rsp), %xmm11               # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB5_6:                                # %bb.release
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    movaps	64(%rsp), %xmm8                 # 16-byte Reload
    movaps	80(%rsp), %xmm9                 # 16-byte Reload
    movaps	96(%rsp), %xmm10                # 16-byte Reload
    movaps	112(%rsp), %xmm11               # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	free                            # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_symbols_insert;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_symbols_insert:                    # @asmx_symbols_insert
.seh_proc asmx_symbols_insert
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
    subq	$48, %rsp
    .seh_stackalloc 48
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%rcx, %rdi
    movq	(%rdx), %rsi
    testq	%rsi, %rsi
    je	.LBB6_14
.LBB6_1:                                # %bb.search
    movabsq	$-3750763034362895579, %rbx     # imm = 0xCBF29CE484222325
    movzbl	(%rdi), %edx
    testb	%dl, %dl
    je	.LBB6_4
# %bb.2:                                # %next.4.i.preheader
    leaq	1(%rdi), %rax
    movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
    .p2align	4
.LBB6_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %rbx
    imulq	%rcx, %rbx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB6_3
.LBB6_4:                                # %symbol_hash.exit
    movq	(%rsi), %rax
    movq	8(%rsi), %rcx
    andq	%rbx, %rcx
    movq	(%rax,%rcx,8), %r14
    testq	%r14, %r14
    je	.LBB6_10
# %bb.5:                                # %next.41.i.preheader
    leaq	(%rax,%rcx,8), %r15
    jmp	.LBB6_7
    .p2align	4
.LBB6_6:                                # %bb.advance.i
                                        #   in Loop: Header=BB6_7 Depth=1
    movq	%r14, %r15
    movq	8(%r14), %r14
    addq	$8, %r15
    testq	%r14, %r14
    je	.LBB6_10
.LBB6_7:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%rbx, 16(%r14)
    jne	.LBB6_6
# %bb.8:                                # %next.48.i
                                        #   in Loop: Header=BB6_7 Depth=1
    movq	(%r14), %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_6
# %bb.9:                                # %symbol_link.exit
    movq	(%r15), %rax
    testq	%rax, %rax
    jne	.LBB6_21
.LBB6_10:                               # %next.191
    movl	$24, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB6_20
# %bb.11:                               # %next.195
    movq	8(%rsi), %rdx
    movq	16(%rsi), %r14
    cmpq	%rdx, %r14
    jbe	.LBB6_13
# %bb.12:                               # %next.204
    movq	%rsi, %rcx
    movq	%rax, %r15
    callq	symbol_grow
    movq	%r15, %rax
    movq	8(%rsi), %rdx
.LBB6_13:                               # %bb.place
    movq	(%rsi), %rcx
    andq	%rbx, %rdx
    movq	(%rcx,%rdx,8), %r8
    movq	%r8, %xmm2
    movd	%edi, %xmm1
    movq	%rdi, %xmm0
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
    shrq	$56, %r8
    pand	.LCPI6_3(%rip), %xmm2
    movd	%r8d, %xmm3
    psllq	$56, %xmm3
    por	%xmm2, %xmm3
    punpcklqdq	%xmm3, %xmm1            # xmm1 = xmm1[0],xmm3[0]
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
    movq	%xmm1, (%rcx,%rdx,8)
    incq	%r14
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
    movq	%xmm1, 16(%rsi)
    jmp	.LBB6_21
.LBB6_14:                               # %next.172
    movq	%rdx, %rbx
    movl	$1, %ecx
    movl	$24, %edx
    callq	calloc
    testq	%rax, %rax
    je	.LBB6_20
# %bb.15:                               # %next.88.i
    movq	%rax, %rsi
    movl	$8, %ecx
    movl	$8, %edx
    callq	calloc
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
    movdqu	%xmm1, (%rsi)
    movd	%esi, %xmm1
    movq	%rsi, %xmm2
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
    jmp	.LBB6_1
.LBB6_19:                               # %bb.release.i
    movq	%rsi, %rcx
    callq	free
.LBB6_20:                               # %common.ret
    xorl	%eax, %eax
.LBB6_21:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_symbols_remove;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_symbols_remove:                    # @asmx_symbols_remove
.seh_proc asmx_symbols_remove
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
    subq	$48, %rsp
    .seh_stackalloc 48
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	(%rdx), %rdi
    testq	%rdi, %rdi
    je	.LBB7_10
# %bb.1:                                # %next.241
    movq	%rcx, %rsi
    movabsq	$-3750763034362895579, %r14     # imm = 0xCBF29CE484222325
    movzbl	(%rcx), %edx
    testb	%dl, %dl
    je	.LBB7_4
# %bb.2:                                # %next.4.i.preheader
    leaq	1(%rsi), %rax
    movabsq	$1099511628211, %rcx            # imm = 0x100000001B3
    .p2align	4
.LBB7_3:                                # %next.4.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%dl, %edx
    xorq	%rdx, %r14
    imulq	%rcx, %r14
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB7_3
.LBB7_4:                                # %symbol_hash.exit
    movq	(%rdi), %rax
    movq	8(%rdi), %rcx
    andq	%r14, %rcx
    movq	(%rax,%rcx,8), %r15
    testq	%r15, %r15
    je	.LBB7_10
# %bb.5:                                # %next.41.i.preheader
    leaq	(%rax,%rcx,8), %rbx
    jmp	.LBB7_6
    .p2align	4
.LBB7_8:                                # %bb.advance.i
                                        #   in Loop: Header=BB7_6 Depth=1
    movq	%r15, %rbx
    movq	8(%r15), %r15
    addq	$8, %rbx
    testq	%r15, %r15
    je	.LBB7_10
.LBB7_6:                                # %next.41.i
                                        # =>This Inner Loop Header: Depth=1
    cmpq	%r14, 16(%r15)
    jne	.LBB7_8
# %bb.7:                                # %next.48.i
                                        #   in Loop: Header=BB7_6 Depth=1
    movq	(%r15), %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_8
# %bb.9:                                # %symbol_link.exit
    movq	(%rbx), %rcx
    testq	%rcx, %rcx
    je	.LBB7_10
# %bb.11:                               # %next.255
    movq	8(%rcx), %rax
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
    movq	%xmm4, (%rbx)
    movq	16(%rdi), %rax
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
    movq	%rax, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI7_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%rax, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI7_5(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%edx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	%xmm0, %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 16(%rdi)
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	free                            # TAILCALL
.LBB7_10:                               # %bb.done
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_symbols_discard;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_symbols_discard            # -- Begin function asmx_symbols_discard
    .p2align	4
asmx_symbols_discard:                   # @asmx_symbols_discard
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    subq	$32, %rsp
    movq	(%rcx), %rsi
    testq	%rsi, %rsi
    je	.LBB8_8
# %bb.1:                                # %next.275
    movq	%rdx, %rdi
    movq	$0, (%rcx)
    movq	(%rsi), %rbx
    movq	8(%rsi), %r15
    xorl	%r12d, %r12d
    jmp	.LBB8_2
    .p2align	4
.LBB8_6:                                # %bb.advance
                                        #   in Loop: Header=BB8_2 Depth=1
    incq	%r12
    cmpq	%r15, %r12
    ja	.LBB8_7
.LBB8_2:                                # %next.288
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB8_3 Depth 2
    movq	(%rbx,%r12,8), %r14
    testq	%r14, %r14
    jne	.LBB8_3
    jmp	.LBB8_6
    .p2align	4
.LBB8_5:                                # %bb.release_entry
                                        #   in Loop: Header=BB8_3 Depth=2
    movq	%r14, %rcx
    callq	free
    movq	%r13, %r14
    testq	%r13, %r13
    je	.LBB8_6
.LBB8_3:                                # %next.295
                                        #   Parent Loop BB8_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	8(%r14), %r13
    cmpq	$-1, %rdi
    je	.LBB8_5
# %bb.4:                                # %next.299
                                        #   in Loop: Header=BB8_3 Depth=2
    movq	(%r14), %rcx
    subq	%rdi, %rcx
    callq	free
    jmp	.LBB8_5
.LBB8_7:                                # %bb.release
    movq	%rbx, %rcx
    callq	free
    movq	%rsi, %rcx
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	free                            # TAILCALL
.LBB8_8:                                # %bb.done
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
                                        # -- End function
