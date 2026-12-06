    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	rv_address_delimiter;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	rv_address_delimiter            # -- Begin function rv_address_delimiter
    .p2align	4
rv_address_delimiter:                   # @rv_address_delimiter
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %r8
    sete	%al
    retq
                                        # -- End function
    .def	asmx_address_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_address_register           # -- Begin function asmx_address_register
    .p2align	4
asmx_address_register:                  # @asmx_address_register
.seh_proc asmx_address_register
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
    movq	%rdx, %rdi
    movq	%rcx, %rbx
    addq	$64, %rbx
    xorl	%esi, %esi
    .p2align	4
.LBB1_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %r14
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	.LBB1_4
# %bb.2:                                # %next.22
                                        #   in Loop: Header=BB1_1 Depth=1
    movq	8(%rbx), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_1
# %bb.3:
    movq	%r14, %rsi
.LBB1_4:                                # %common.ret
    movq	%rsi, %rax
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
    .def	rv_address_discard;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_discard              # -- Begin function rv_address_discard
    .p2align	4
rv_address_discard:                     # @rv_address_discard
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    subq	$40, %rsp
    movq	%rcx, %rsi
    movq	16(%rcx), %rcx
    movq	24(%rsi), %rdi
    callq	free
    movq	%rdi, %rcx
    callq	free
    movq	%rsi, %rcx
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    jmp	free                            # TAILCALL
                                        # -- End function
    .def	asmx_discard_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_discard_address:                   # @asmx_discard_address
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    subq	$40, %rsp
    movq	(%rcx), %rsi
    movq	(%rsi), %rax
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
    movq	%xmm0, (%rcx)
    movq	16(%rsi), %rcx
    movq	24(%rsi), %rdi
    callq	free
    movq	%rdi, %rcx
    callq	free
    movq	%rsi, %rcx
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    jmp	free                            # TAILCALL
                                        # -- End function
    .def	asmx_remember_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_remember_address:                  # @asmx_remember_address
.seh_proc asmx_remember_address
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$120, %rsp
    .seh_stackalloc 120
    movdqa	%xmm10, 96(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm10, 96
    movapd	%xmm9, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm9, 80
    movdqa	%xmm8, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 64
    movapd	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %r15
    movq	%rdx, %r14
    movq	%rcx, %rsi
    leaq	64(%rcx), %r12
    xorl	%ebx, %ebx
    .p2align	4
.LBB4_1:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r12), %r12
    testq	%r12, %r12
    je	.LBB4_3
# %bb.2:                                # %next.22.i
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	8(%r12), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_1
    jmp	.LBB4_5
.LBB4_3:                                # %next.67
    movq	%r15, %rcx
    callq	strdup
    testq	%rax, %rax
    je	.LBB4_4
# %bb.6:                                # %next.72
    movq	%rax, %rbx
    movl	$40, %ecx
    callq	malloc
    testq	%rax, %rax
    je	.LBB4_8
# %bb.7:                                # %next.76
    movq	64(%rsi), %rdx
    movq	72(%rsi), %rcx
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
    movd	%r14d, %xmm6
    movq	%r14, %xmm7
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
    movd	%ebx, %xmm5
    movq	%rbx, %xmm6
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
    movd	%edi, %xmm1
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
    movdqu	%xmm0, 64(%rsi)
    movl	$1, %ebx
    jmp	.LBB4_5
.LBB4_8:                                # %bb.release
    movq	%rbx, %rcx
    callq	free
.LBB4_4:
    xorl	%ebx, %ebx
.LBB4_5:                                # %common.ret
    movq	%rbx, %rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    movaps	64(%rsp), %xmm8                 # 16-byte Reload
    movaps	80(%rsp), %xmm9                 # 16-byte Reload
    movaps	96(%rsp), %xmm10                # 16-byte Reload
    .seh_startepilogue
    addq	$120, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_clear_addresses;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_clear_addresses            # -- Begin function asmx_clear_addresses
    .p2align	4
asmx_clear_addresses:                   # @asmx_clear_addresses
# %bb.0:                                # %entry
    pushq	%rsi
    pushq	%rdi
    pushq	%rbx
    subq	$32, %rsp
    movq	%rcx, %rdi
    movq	72(%rcx), %rcx
    callq	free
    movq	64(%rdi), %rsi
    xorps	%xmm0, %xmm0
    movups	%xmm0, 64(%rdi)
    testq	%rsi, %rsi
    je	.LBB5_2
    .p2align	4
.LBB5_1:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %rbx
    movq	16(%rsi), %rcx
    movq	24(%rsi), %rdi
    callq	free
    movq	%rdi, %rcx
    callq	free
    movq	%rsi, %rcx
    callq	free
    movq	%rbx, %rsi
    testq	%rbx, %rbx
    jne	.LBB5_1
.LBB5_2:                                # %bb.done
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    retq
                                        # -- End function
    .def	rv_address_high;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_high                 # -- Begin function rv_address_high
    .p2align	4
rv_address_high:                        # @rv_address_high
.seh_proc rv_address_high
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
    movq	$-1, %rax
    cmpq	$7, %r9
    jne	.LBB6_19
# %bb.1:                                # %next.132
    movq	16(%r8), %r9
    cmpb	$44, (%r9)
    jne	.LBB6_19
# %bb.2:                                # %next.139
    movq	32(%r8), %r9
    cmpb	$40, (%r9)
    jne	.LBB6_19
# %bb.3:                                # %next.146
    movq	48(%r8), %r9
    cmpb	$41, (%r9)
    jne	.LBB6_19
# %bb.4:                                # %next.153
    movq	%rcx, %rdi
    movq	%rdx, %rsi
    movq	%r8, %r15
    movq	24(%r8), %r14
    cmpq	$0, 120(%rsp)
    je	.LBB6_8
# %bb.5:                                # %bb.absolute_high
    leaq	rv_address_hi(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$3, %ebx
    testq	%rax, %rax
    jne	.LBB6_10
# %bb.6:                                # %next.181
    leaq	rv_address_tprel_hi(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$5, %ebx
    testq	%rax, %rax
    jne	.LBB6_10
    jmp	.LBB6_18
.LBB6_8:                                # %next.157
    leaq	rv_address_got_hi(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$1, %ebx
    testq	%rax, %rax
    jne	.LBB6_10
# %bb.9:                                # %next.165
    leaq	rv_address_pcrel_hi(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movl	$2, %ebx
    testq	%rax, %rax
    je	.LBB6_18
.LBB6_10:                               # %bb.operand
    movq	8(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_18
# %bb.11:                               # %next.196
    movq	%rax, %r14
    cmpb	$48, (%rax)
    je	.LBB6_18
# %bb.14:                               # %next.202
    movq	40(%r15), %r15
    movq	%r15, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB6_18
# %bb.15:                               # %next.209
    movq	112(%rsp), %rcx
    movq	%r14, %rdx
    movq	%r15, %r8
    movq	%rbx, %r9
    callq	asmx_remember_address
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB6_19
# %bb.16:                               # %next.220
    leaq	rv_address_kill(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB6_19
.LBB6_18:
    movq	$-1, %rax
.LBB6_19:                               # %common.ret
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
    .def	rv_address_tls_add;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_tls_add              # -- Begin function rv_address_tls_add
    .p2align	4
rv_address_tls_add:                     # @rv_address_tls_add
.seh_proc rv_address_tls_add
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rcx
    leaq	rv_address_add(%rip), %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_32
# %bb.1:                                # %next.246
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_32
# %bb.2:                                # %next.253
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_32
# %bb.3:                                # %next.260
    movq	48(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB7_32
# %bb.4:                                # %next.267
    movq	64(%r14), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB7_32
# %bb.5:                                # %next.274
    movq	80(%r14), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB7_32
# %bb.6:                                # %next.281
    movq	56(%r14), %rcx
    leaq	rv_address_tprel_add(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_19
# %bb.7:                                # %next.291
    movq	40(%r14), %r15
    leaq	rv_address_tp(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB7_9
# %bb.8:                                # %next.301
    leaq	rv_address_x4(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_19
.LBB7_9:                                # %bb.high_register
    movq	24(%r14), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB7_19
# %bb.10:                               # %next.316
    movq	%rax, %r15
    leaq	64(%rbx), %r13
    movq	%r13, %rbp
.LBB7_11:                               # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %r12
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	.LBB7_19
# %bb.12:                               # %next.22.i
                                        #   in Loop: Header=BB7_11 Depth=1
    movq	8(%rbp), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_11
# %bb.13:                               # %next.323
    movq	(%r12), %rbp
    cmpq	$5, 32(%rbp)
    jne	.LBB7_19
# %bb.14:                               # %next.331
    movq	16(%rbp), %r12
    movq	72(%r14), %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_19
# %bb.15:                               # %next.342
    movq	8(%r14), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB7_19
# %bb.16:                               # %next.349
    movq	%rax, %r14
    cmpb	$48, (%rax)
    movq	$-1, %rax
    je	.LBB7_32
# %bb.17:                               # %next.355
    cmpq	%r15, %r14
    jne	.LBB7_26
# %bb.18:                               # %bb.joined
    movq	$6, 32(%rbp)
    movb	$0, (%rdi)
    jmp	.LBB7_31
.LBB7_19:
    movq	$-1, %rax
.LBB7_32:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB7_26:                               # %next.360
    movl	$6, %r9d
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%r12, %r8
    callq	asmx_remember_address
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB7_32
.LBB7_27:                               # %bb.next.i98
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rbx
    movq	(%r13), %r13
    testq	%r13, %r13
    je	.LBB7_29
# %bb.28:                               # %next.22.i103
                                        #   in Loop: Header=BB7_27 Depth=1
    movq	8(%r13), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB7_27
    jmp	.LBB7_30
.LBB7_29:
    xorl	%ebx, %ebx
.LBB7_30:                               # %asmx_address_register.exit110
    movq	%rbx, %rcx
    callq	asmx_discard_address
    leaq	rv_address_kill(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
.LBB7_31:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB7_32
    .seh_endproc
                                        # -- End function
    .def	rv_address_low;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
rv_address_low:                         # @rv_address_low
.seh_proc rv_address_low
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
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rbx
    leaq	rv_address_addi(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movq	$-1, %rcx
    testq	%rax, %rax
    je	.LBB8_23
# %bb.1:                                # %bb.add_shape
    cmpq	$9, %r15
    jne	.LBB8_33
# %bb.2:                                # %next.464
    movq	32(%r14), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB8_33
# %bb.3:                                # %next.471
    leaq	24(%r14), %rdx
    movl	$40, %ebx
    xorl	%ebp, %ebp
    movq	%rax, %r13
    xorl	%r15d, %r15d
.LBB8_4:                                # %bb.apply
    movq	16(%r14), %r8
    movq	$-1, %rcx
    cmpb	$44, (%r8)
    jne	.LBB8_33
# %bb.5:                                # %next.480
    movq	8(%r14,%rbx), %r8
    cmpb	$40, (%r8)
    jne	.LBB8_33
# %bb.6:                                # %next.490
    movq	24(%r14,%rbx), %r8
    cmpb	$41, (%r8)
    jne	.LBB8_33
# %bb.7:                                # %next.500
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	(%rdx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB8_32
# %bb.8:                                # %next.505
    movq	%rax, %r12
    movq	%rbp, 64(%rsp)                  # 8-byte Spill
    movq	%r15, 80(%rsp)                  # 8-byte Spill
    movq	192(%rsp), %r15
    addq	$64, %r15
    movq	%r15, 72(%rsp)                  # 8-byte Spill
    .p2align	4
.LBB8_9:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rbp
    movq	(%r15), %r15
    testq	%r15, %r15
    je	.LBB8_32
# %bb.10:                               # %next.22.i
                                        #   in Loop: Header=BB8_9 Depth=1
    movq	8(%r15), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_9
# %bb.11:                               # %next.512
    movq	(%rbp), %rax
    movq	32(%rax), %r15
    xorl	%r9d, %r9d
    cmpq	$1, %r15
    sete	%cl
    cmpq	$5, %r15
    je	.LBB8_32
# %bb.12:                               # %next.512
    movb	%cl, %r9b
    andl	%r9d, %r13d
    jne	.LBB8_32
# %bb.13:                               # %next.540
    movq	%r9, 56(%rsp)                   # 8-byte Spill
    movq	16(%rax), %r13
    movq	24(%rax), %r12
    cmpq	$3, %r15
    leaq	rv_address_lo(%rip), %rax
    leaq	rv_address_pcrel_lo(%rip), %rcx
    cmoveq	%rax, %rcx
    cmpq	$6, %r15
    leaq	rv_address_tprel_lo(%rip), %rdx
    cmovneq	%rcx, %rdx
    movq	(%rbx,%r14), %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_32
# %bb.14:                               # %next.563
    cmpq	$6, %r15
    cmoveq	%r13, %r12
    movq	%r15, 40(%rsp)                  # 8-byte Spill
    cmpq	$3, %r15
    movq	16(%r14,%rbx), %rcx
    movq	%r13, %rbx
    cmoveq	%r13, %r12
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_32
# %bb.15:                               # %next.582
    movq	8(%r14), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB8_32
# %bb.16:                               # %next.589
    movq	%rax, %r14
    cmpb	$48, (%rax)
    setne	%al
    movq	80(%rsp), %r15                  # 8-byte Reload
    orb	%r15b, %al
    testb	$1, %al
    movq	$-1, %rcx
    je	.LBB8_33
# %bb.17:                               # %bb.next.i150.preheader
    movq	%rbx, %r12
    movq	72(%rsp), %r13                  # 8-byte Reload
.LBB8_18:                               # %bb.next.i150
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rbx
    movq	(%r13), %r13
    testq	%r13, %r13
    movq	48(%rsp), %rax                  # 8-byte Reload
    je	.LBB8_21
# %bb.19:                               # %next.22.i155
                                        #   in Loop: Header=BB8_18 Depth=1
    movq	8(%r13), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    movq	$-1, %rcx
    testq	%rax, %rax
    je	.LBB8_18
# %bb.20:                               # %asmx_address_register.exit162
    cmpq	%rbp, %rbx
    setne	%al
    orb	%r15b, %al
    movq	48(%rsp), %rax                  # 8-byte Reload
    jne	.LBB8_33
.LBB8_21:                               # %next.623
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
    movq	%xmm0, 8(%rsi)
    orq	56(%rsp), %rax                  # 8-byte Folded Reload
    je	.LBB8_39
# %bb.22:                               # %bb.output_address
    cmpq	$6, 40(%rsp)                    # 8-byte Folded Reload
    leaq	rv_address_tls_value(%rip), %rax
    leaq	rv_address_value(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r12, %r9
    jmp	.LBB8_40
.LBB8_23:                               # %next.409
    cmpq	$10, %r15
    jne	.LBB8_33
# %bb.24:                               # %next.418.preheader
    movq	%rax, %r12
    leaq	rv_address_access(%rip), %r15
    .p2align	4
.LBB8_25:                               # %next.418
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB8_28
# %bb.26:                               # %next.425
                                        #   in Loop: Header=BB8_25 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	.LBB8_25
.LBB8_32:
    movq	$-1, %rcx
    jmp	.LBB8_33
.LBB8_28:                               # %bb.load_shape
    movzbl	6(%r15), %r15d
    testb	$8, %r15b
    leaq	rv_address_widths(%rip), %rax
    leaq	rv_address_store_widths(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	56(%r14), %rax
    cmpb	$40, (%rax)
    movq	$-1, %rcx
    jne	.LBB8_33
# %bb.29:                               # %next.451
    movq	72(%r14), %r8
    cmpb	$41, (%r8)
    jne	.LBB8_33
# %bb.30:                               # %next.458
    movq	%r12, %rax
    movl	%r15d, %ecx
    andl	$7, %ecx
    leaq	(%rdx,%rcx,4), %rbp
    leaq	64(%r14), %rdx
    xorl	%r13d, %r13d
    testq	%r15, %r15
    setne	%r13b
    andl	$8, %r15d
    shrl	$3, %r15d
    movl	$24, %ebx
    jmp	.LBB8_4
.LBB8_39:                               # %next.631
    cmpq	$6, 40(%rsp)                    # 8-byte Folded Reload
    leaq	rv_address_tls_memory(%rip), %rax
    leaq	rv_address_memory(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    movq	%r12, %r9
    callq	asmx_render
    leaq	rv_address_write(%rip), %rcx
    leaq	rv_address_read(%rip), %rdx
    testb	%r15b, %r15b
    cmovneq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	64(%rsp), %r9                   # 8-byte Reload
.LBB8_40:                               # %bb.release
    callq	asmx_render
    movq	%rbp, %rcx
    callq	asmx_discard_address
    movl	$1, %ecx
.LBB8_33:                               # %common.ret
    movq	%rcx, %rax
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
    .seh_endproc
                                        # -- End function
    .def	rv_address_safe_alu;
    .scl	2;
    .type	32;
    .endef
    .globl	rv_address_safe_alu             # -- Begin function rv_address_safe_alu
    .p2align	4
rv_address_safe_alu:                    # @rv_address_safe_alu
.seh_proc rv_address_safe_alu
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
    movq	$-1, %rsi
    cmpq	$4, %rdx
    jb	.LBB9_9
# %bb.1:                                # %next.687
    movq	%r8, %rdi
    movq	%rcx, %rbx
    movq	(%rcx), %r14
    leaq	rv_address_safe(%rip), %r15
    .p2align	4
.LBB9_3:                                # %next.694
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB9_4
# %bb.2:                                # %bb.next
                                        #   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	.LBB9_3
    jmp	.LBB9_9
.LBB9_4:                                # %bb.destination
    movq	8(%rbx), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB9_9
# %bb.5:                                # %next.710
    movq	%rax, %rbx
    addq	$64, %rdi
    .p2align	4
.LBB9_6:                                # %bb.next.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rdi), %rdi
    testq	%rdi, %rdi
    je	.LBB9_7
# %bb.8:                                # %next.22.i
                                        #   in Loop: Header=BB9_6 Depth=1
    movq	8(%rdi), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_6
    jmp	.LBB9_9
.LBB9_7:
    xorl	%esi, %esi
.LBB9_9:                                # %common.ret
    movq	%rsi, %rax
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
    .def	asmx_lower_rv_address;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_rv_address:                  # @asmx_lower_rv_address
.seh_proc asmx_lower_rv_address
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %r14
    movq	%rdx, %rbx
    movq	%rcx, %rdi
    movq	128(%rsp), %rsi
    movq	(%r8), %rcx
    cmpq	$0, 72(%rsi)
    je	.LBB10_7
# %bb.1:                                # %bb.relative_high
    leaq	rv_address_auipc(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$7, %r15
    sete	%cl
    andb	%al, %cl
    movq	$-1, %rax
    cmpb	$1, %cl
    jne	.LBB10_39
# %bb.2:                                # %next.132.i
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB10_39
# %bb.3:                                # %next.139.i
    movq	32(%r14), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB10_39
# %bb.4:                                # %next.146.i
    movq	48(%r14), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB10_39
# %bb.5:                                # %next.153.i
    movq	24(%r14), %r12
    leaq	rv_address_got_hi(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$1, %r15d
    testq	%rax, %rax
    jne	.LBB10_19
# %bb.6:                                # %next.165.i
    leaq	rv_address_pcrel_hi(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$2, %r15d
    testq	%rax, %rax
    jne	.LBB10_19
    jmp	.LBB10_38
.LBB10_7:                               # %next.730
    cmpq	$7, %r15
    je	.LBB10_13
# %bb.8:                                # %next.730
    cmpq	$2, %r15
    jne	.LBB10_24
# %bb.9:                                # %next.734
    leaq	rv_address_anchor(%rip), %rdx
    movl	$10, %r8d
    movq	%rcx, %r12
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB10_24
# %bb.10:                               # %next.743
    movq	8(%r14), %rax
    cmpb	$58, (%rax)
    jne	.LBB10_24
# %bb.11:                               # %next.750
    movq	%r12, %rcx
    callq	strdup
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
    movq	%xmm0, 72(%rsi)
    movb	$0, (%rdi)
    movl	$1, %eax
    jmp	.LBB10_39
.LBB10_13:                              # %next.787
    leaq	rv_address_lui(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_24
# %bb.14:                               # %next.132.i49
    movq	16(%r14), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB10_39
# %bb.15:                               # %next.139.i57
    movq	32(%r14), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB10_39
# %bb.16:                               # %next.146.i65
    movq	48(%r14), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB10_39
# %bb.17:                               # %next.153.i73
    movq	24(%r14), %r12
    leaq	rv_address_hi(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$3, %r15d
    testq	%rax, %rax
    jne	.LBB10_19
# %bb.18:                               # %next.181.i
    leaq	rv_address_tprel_hi(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movl	$5, %r15d
    testq	%rax, %rax
    je	.LBB10_38
.LBB10_19:                              # %bb.operand.i
    movq	8(%r14), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB10_38
# %bb.20:                               # %next.196.i
    movq	%rax, %r12
    cmpb	$48, (%rax)
    je	.LBB10_38
# %bb.21:                               # %next.202.i
    movq	40(%r14), %r14
    movq	%r14, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB10_38
# %bb.22:                               # %next.209.i
    movq	%rsi, %rcx
    movq	%r12, %rdx
    movq	%r14, %r8
    movq	%r15, %r9
    callq	asmx_remember_address
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB10_39
# %bb.23:                               # %next.220.i
    leaq	rv_address_kill(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rbx, %r8
    movq	%r12, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB10_39
.LBB10_24:                              # %bb.maybe_low
    cmpq	$0, 64(%rsi)
    je	.LBB10_27
# %bb.25:                               # %next.813
    cmpq	$11, %r15
    jne	.LBB10_28
# %bb.26:                               # %bb.join_tls
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r14, %r8
    movq	%rsi, %r9
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	rv_address_tls_add              # TAILCALL
.LBB10_28:                              # %next.817
    leaq	-9(%r15), %rax
    cmpq	$2, %rax
    jae	.LBB10_30
# %bb.29:                               # %bb.apply_low
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r14, %r8
    movq	%r15, %r9
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	rv_address_low                  # TAILCALL
.LBB10_30:                              # %next.826
    movq	$-1, %rax
    cmpq	$4, %r15
    jb	.LBB10_39
# %bb.31:                               # %next.687.i
    addq	$64, %rsi
    movq	(%r14), %rdi
    leaq	rv_address_safe(%rip), %rbx
    .p2align	4
.LBB10_32:                              # %next.694.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB10_34
# %bb.33:                               # %bb.next.i
                                        #   in Loop: Header=BB10_32 Depth=1
    cmpb	$0, 8(%rbx)
    leaq	8(%rbx), %rbx
    jne	.LBB10_32
    jmp	.LBB10_38
.LBB10_34:                              # %bb.destination.i
    movq	8(%r14), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB10_38
# %bb.35:                               # %bb.next.i.i.preheader
    movq	%rax, %rdi
.LBB10_36:                              # %bb.next.i.i
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsi), %rsi
    testq	%rsi, %rsi
    je	.LBB10_27
# %bb.37:                               # %next.22.i.i
                                        #   in Loop: Header=BB10_36 Depth=1
    movq	8(%rsi), %rdx
    movq	%rdi, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_36
.LBB10_38:
    movq	$-1, %rax
    jmp	.LBB10_39
.LBB10_27:
    xorl	%eax, %eax
.LBB10_39:                              # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	rv_address_anchor               # @rv_address_anchor
rv_address_anchor:
    .asciz	".Lpcrel_hi"

    .globl	rv_address_auipc                # @rv_address_auipc
rv_address_auipc:
    .asciz	"auipc"

    .globl	rv_address_lui                  # @rv_address_lui
rv_address_lui:
    .asciz	"lui"

    .globl	rv_address_add                  # @rv_address_add
rv_address_add:
    .asciz	"add"

    .globl	rv_address_addi                 # @rv_address_addi
rv_address_addi:
    .asciz	"addi"

    .globl	rv_address_got_hi               # @rv_address_got_hi
rv_address_got_hi:
    .asciz	"%got_pcrel_hi"

    .globl	rv_address_pcrel_hi             # @rv_address_pcrel_hi
rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"

    .globl	rv_address_pcrel_lo             # @rv_address_pcrel_lo
rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"

    .globl	rv_address_hi                   # @rv_address_hi
rv_address_hi:
    .asciz	"%hi"

    .globl	rv_address_lo                   # @rv_address_lo
rv_address_lo:
    .asciz	"%lo"

    .globl	rv_address_tprel_hi             # @rv_address_tprel_hi
rv_address_tprel_hi:
    .asciz	"%tprel_hi"

    .globl	rv_address_tprel_add            # @rv_address_tprel_add
rv_address_tprel_add:
    .asciz	"%tprel_add"

    .globl	rv_address_tprel_lo             # @rv_address_tprel_lo
rv_address_tprel_lo:
    .asciz	"%tprel_lo"

    .globl	rv_address_tp                   # @rv_address_tp
rv_address_tp:
    .asciz	"tp"

    .globl	rv_address_x4                   # @rv_address_x4
rv_address_x4:
    .asciz	"x4"

    .globl	rv_address_access               # @rv_address_access
rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"

    .globl	rv_address_safe                 # @rv_address_safe
rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"

    .globl	rv_address_widths               # @rv_address_widths
rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"

    .globl	rv_address_store_widths         # @rv_address_store_widths
rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"

    .globl	rv_address_value                # @rv_address_value
rv_address_value:
    .asciz	"    addr #b, #s\n"

    .globl	rv_address_memory               # @rv_address_memory
rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"

    .globl	rv_address_tls_value            # @rv_address_tls_value
rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	rv_address_tls_memory           # @rv_address_tls_memory
rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"

    .globl	rv_address_read                 # @rv_address_read
rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"

    .globl	rv_address_write                # @rv_address_write
rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"

    .globl	rv_address_kill                 # @rv_address_kill
rv_address_kill:
    .asciz	"    .asmx_kill #s\n"

