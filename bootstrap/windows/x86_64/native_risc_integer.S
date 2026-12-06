    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	integer_lookup;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	integer_lookup                  # -- Begin function integer_lookup
    .p2align	4
integer_lookup:                         # @integer_lookup
.seh_proc integer_lookup
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpb	$0, (%rcx)
    je	.LBB0_4
# %bb.1:                                # %next.5.preheader
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    .p2align	4
.LBB0_2:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, 17(%rsi)
    leaq	17(%rsi), %rsi
    jne	.LBB0_2
.LBB0_4:
    xorl	%esi, %esi
.LBB0_5:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	integer_comma;
    .scl	2;
    .type	32;
    .endef
    .globl	integer_comma                   # -- Begin function integer_comma
    .p2align	4
integer_comma:                          # @integer_comma
# %bb.0:                                # %entry
    movq	(%rdx,%rcx), %rcx
    xorl	%eax, %eax
    cmpb	$44, (%rcx)
    sete	%al
    retq
                                        # -- End function
    .def	arm_integer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function arm_integer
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
    .globl	arm_integer
    .p2align	4
arm_integer:                            # @arm_integer
.seh_proc arm_integer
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movapd	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	176(%rsp), %r13
    movzbl	16(%r13), %ebp
    cmpb	$5, %bpl
    setne	%al
    cmpb	$8, %bpl
    setb	%bl
    andb	%al, %bl
    movl	%ebx, %eax
    xorb	$1, %al
    movzbl	%al, %eax
    leaq	6(,%rax,2), %rax
    cmpq	%rax, %r9
    jne	.LBB2_7
# %bb.1:                                # %next.51
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_7
# %bb.2:                                # %next.57
    movq	32(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_7
# %bb.3:                                # %next.63
    movq	8(%r8), %rax
    movzbl	(%rax), %esi
    leal	-121(%rsi), %r9d
    cmpb	$-2, %r9b
    jb	.LBB2_7
# %bb.9:                                # %next.76
    cmpb	$3, %bpl
    setne	%r9b
    cmpb	$6, %bpl
    setb	%r10b
    testb	%r9b, %r10b
    jne	.LBB2_12
# %bb.10:                               # %next.76
    cmpb	$119, %sil
    je	.LBB2_7
.LBB2_12:                               # %next.88
    movq	%r8, %rdi
    movq	%rcx, %r15
    movq	%rax, %rcx
    movq	%rdx, %r8
    movq	%rsi, %rdx
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB2_7
# %bb.13:                               # %next.97
    cmpb	$48, (%rax)
    jne	.LBB2_17
# %bb.14:                               # %bb.ignore
    movb	$0, (%r15)
.LBB2_15:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB2_8
.LBB2_17:                               # %next.103
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    cmpb	$6, %bpl
    movl	$119, %r14d
    cmovbq	%rsi, %r14
    movq	24(%rdi), %rcx
    movq	%r14, %rdx
    movq	32(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB2_7
# %bb.18:                               # %next.117
    movq	%rax, %r12
    movq	40(%rdi), %rcx
    movq	%r14, %rdx
    movq	32(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB2_7
# %bb.19:                               # %next.128
    testb	%bl, %bl
    je	.LBB2_23
# %bb.20:
    leaq	risc_integer_zero(%rip), %r14
    jmp	.LBB2_25
.LBB2_23:                               # %next.131
    movq	48(%rdi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_7
# %bb.24:                               # %next.137
    movq	56(%rdi), %rcx
    movq	%rsi, %rdx
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	%rax, %rdi
    callq	asmx_arm_register
    movq	%rax, %r14
    movq	%rdi, %rax
    testq	%r14, %r14
    je	.LBB2_7
.LBB2_25:                               # %bb.operands
    addq	$8, %r13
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
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movq	32(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm0, 8(%r8)
    cmpb	$5, %bpl
    ja	.LBB2_28
# %bb.26:                               # %bb.operands
    cmpb	$119, %sil
    je	.LBB2_28
# %bb.27:
    movq	%r15, %rcx
    jmp	.LBB2_29
.LBB2_7:
    xorl	%eax, %eax
.LBB2_8:                                # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB2_28:                               # %next.171
    cmpb	$2, %bpl
    sete	%al
    movzbl	%bpl, %ecx
    cmpb	$7, %bpl
    movl	$6, %edx
    cmovael	%ecx, %edx
    andb	$1, %dl
    orb	%al, %dl
    leaq	risc_integer_low_words(%rip), %rax
    leaq	risc_integer_signed_words(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r15, %rcx
    movq	32(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	%rax, %rcx
    leaq	risc_integer_left(%rip), %rax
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
    leaq	risc_integer_right(%rip), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    pshufd	$68, %xmm1, %xmm3               # xmm3 = xmm1[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movdqa	%xmm1, %xmm2
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8(%r8)
.LBB2_29:                               # %bb.arithmetic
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%r8)
    cmpb	$3, %bpl
    jbe	.LBB2_31
# %bb.30:                               # %bb.multiply
    leaq	risc_integer_product(%rip), %rdx
    movq	%r8, %r15
    xorl	%r9d, %r9d
    callq	asmx_render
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r15)
    leaq	risc_integer_post_product(%rip), %rdx
    movq	%rax, %rcx
    movq	%r15, %r8
    movq	40(%rsp), %r9                   # 8-byte Reload
    jmp	.LBB2_35
.LBB2_31:                               # %next.200
    jne	.LBB2_34
# %bb.32:                               # %bb.high
    leaq	risc_integer_alu(%rip), %rdx
    jmp	.LBB2_37
.LBB2_34:                               # %next.202
    leaq	risc_integer_divisor(%rip), %rdx
    movq	32(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	risc_integer_alu(%rip), %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	40(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %r9
    callq	asmx_render
    leaq	risc_integer_arm_div(%rip), %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	%r15, %r9
.LBB2_35:                               # %bb.narrow
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpl	$119, %esi
    jne	.LBB2_8
# %bb.36:                               # %next.265
    leaq	risc_integer_word(%rip), %rdx
.LBB2_37:                               # %common.ret
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	40(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    jmp	.LBB2_15
    .seh_endproc
                                        # -- End function
    .def	rv_integer;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function rv_integer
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
    .globl	rv_integer
    .p2align	4
rv_integer:                             # @rv_integer
.seh_proc rv_integer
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
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    cmpq	$6, %r9
    jne	.LBB3_16
# %bb.1:                                # %next.290
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_16
# %bb.2:                                # %next.296
    movq	32(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_16
# %bb.3:                                # %next.302
    movq	%rcx, %rbx
    movq	%rdx, %rsi
    movq	%r8, %r15
    movq	8(%r8), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_16
# %bb.4:                                # %next.309
    cmpb	$48, (%rax)
    jne	.LBB3_11
# %bb.5:                                # %bb.ignore
    movb	$0, (%rbx)
.LBB3_6:                                # %common.ret
    movl	$1, %eax
    jmp	.LBB3_17
.LBB3_11:                               # %next.315
    movq	%rax, %rdi
    movq	24(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_16
# %bb.12:                               # %next.322
    movq	%rax, %r14
    movq	40(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_16
# %bb.13:                               # %next.329
    movq	168(%rsp), %r15
    movq	160(%rsp), %rbp
    movzbl	16(%rbp), %r13d
    leal	-3(%r13), %ecx
    xorl	%r12d, %r12d
    cmpb	$2, %cl
    setb	%cl
    testb	%cl, %r15b
    je	.LBB3_18
.LBB3_16:
    xorl	%eax, %eax
.LBB3_17:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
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
.LBB3_18:                               # %next.340
    movb	%cl, %r12b
    addq	$8, %rbp
    orq	%r15, %r12
    je	.LBB3_20
# %bb.19:                               # %next.347
    testb	$1, %r13b
    leaq	risc_integer_signed_words(%rip), %rcx
    leaq	risc_integer_low_words(%rip), %r8
    cmoveq	%rcx, %r8
    cmpb	$7, %r13b
    leaq	risc_integer_mixed_words(%rip), %rdx
    cmovneq	%r8, %rdx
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, 8(%rsi)
    movq	%rbx, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rdx
    movq	%rax, %rcx
    leaq	risc_integer_left(%rip), %r14
    leaq	risc_integer_right(%rip), %rax
    jmp	.LBB3_21
.LBB3_20:
    movq	%rsi, %rdx
    movq	%rbx, %rcx
.LBB3_21:                               # %bb.arithmetic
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
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    movdqu	%xmm1, (%rdx)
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
    movq	%xmm1, 16(%rdx)
    cmpb	$5, %r13b
    setb	%al
    testb	$1, %r15b
    sete	%dl
    orb	%al, %dl
    cmpb	$1, %dl
    jne	.LBB3_24
# %bb.22:                               # %next.394
    leaq	risc_integer_alu(%rip), %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%r12, %r12
    je	.LBB3_17
# %bb.23:                               # %next.406
    testq	%r15, %r15
    leaq	risc_integer_sign_word(%rip), %rax
    leaq	risc_integer_word(%rip), %rdx
    cmoveq	%rax, %rdx
    jmp	.LBB3_25
.LBB3_24:                               # %bb.product32
    leaq	risc_integer_product(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	risc_integer_rv_high32(%rip), %rdx
    movq	%rax, %rcx
.LBB3_25:                               # %common.ret
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    jmp	.LBB3_6
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_risc_integer;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_risc_integer         # -- Begin function asmx_lower_risc_integer
    .p2align	4
asmx_lower_risc_integer:                # @asmx_lower_risc_integer
.seh_proc asmx_lower_risc_integer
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
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	144(%rsp), %r13
    movq	(%r8), %r15
    cmpq	$2, %r13
    leaq	risc_integer_arm(%rip), %rax
    leaq	risc_integer_rv(%rip), %r12
    cmoveq	%rax, %r12
    cmpb	$0, (%r12)
    je	.LBB4_3
    .p2align	4
.LBB4_1:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_5
# %bb.2:                                # %next.12.i
                                        #   in Loop: Header=BB4_1 Depth=1
    cmpb	$0, 17(%r12)
    leaq	17(%r12), %r12
    jne	.LBB4_1
    jmp	.LBB4_3
.LBB4_5:                                # %integer_lookup.exit
    testq	%r12, %r12
    je	.LBB4_3
# %bb.6:                                # %next.467
    cmpq	$2, %r13
    jne	.LBB4_7
# %bb.10:                               # %bb.lower_arm
    movq	%r12, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	arm_integer
    jmp	.LBB4_9
.LBB4_3:                                # %bb.extra
    cmpq	$2, %r13
    jne	.LBB4_4
# %bb.8:                                # %common.ret
    xorl	%eax, %eax
    jmp	.LBB4_9
.LBB4_4:                                # %next.501
    xorl	%eax, %eax
    cmpq	$11, %r13
    sete	%al
    movq	%r15, 32(%rsp)
    movq	%rax, 40(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	risc_rv_extra
    nop
.LBB4_9:                                # %common.ret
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
.LBB4_7:                                # %next.469
    xorl	%eax, %eax
    cmpq	$11, %r13
    sete	%al
    movq	%r12, 32(%rsp)
    movq	%rax, 40(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	rv_integer
    jmp	.LBB4_9
    .seh_endproc
                                        # -- End function
    .def	risc_rv_extra;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function risc_rv_extra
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
.LCPI5_2:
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
.LCPI5_3:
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
    .text
    .globl	risc_rv_extra
    .p2align	4
risc_rv_extra:                          # @risc_rv_extra
.seh_proc risc_rv_extra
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    xorl	%r12d, %r12d
    cmpq	$4, %r9
    sete	%bl
    movq	%r9, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_6
# %bb.1:                                # %next.534
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_6
# %bb.2:                                # %next.540
    movq	%r9, %rbp
    movq	%rcx, %r13
    movq	%rdx, %rdi
    movq	%r8, %r15
    movq	8(%r8), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB5_6
# %bb.3:                                # %next.547
    movq	%rax, %rsi
    movq	176(%rsp), %r14
    movb	%bl, %r12b
    movzbl	(%rax), %eax
    movb	%al, 39(%rsp)                   # 1-byte Spill
    leaq	risc_rv_comparisons(%rip), %rbx
    .p2align	4
.LBB5_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_9
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB5_4 Depth=1
    cmpb	$0, 17(%rbx)
    leaq	17(%rbx), %rbx
    jne	.LBB5_4
    jmp	.LBB5_17
.LBB5_9:                                # %integer_lookup.exit
    testq	%rbx, %rbx
    je	.LBB5_17
# %bb.10:                               # %next.559
    movzbl	16(%rbx), %r14d
    movl	%r14d, %ebp
    andl	$4, %ebp
    movl	%ebp, %eax
    shrl	$2, %eax
    cmpl	%r12d, %eax
    jne	.LBB5_6
# %bb.11:                               # %next.576
    movq	24(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB5_6
# %bb.12:                               # %next.583
    testq	%rbp, %rbp
    jne	.LBB5_27
# %bb.13:                               # %next.586
    movq	32(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_6
# %bb.14:                               # %next.592
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	40(%r15), %rcx
    testb	$2, %r14b
    jne	.LBB5_31
# %bb.15:                               # %next.596
    callq	asmx_rv_register
    movq	%rax, %r15
    testq	%rax, %rax
    movq	%r13, %rcx
    movq	40(%rsp), %rax                  # 8-byte Reload
    jne	.LBB5_28
    jmp	.LBB5_6
.LBB5_17:                               # %bb.upper_immediate
    cmpq	$4, %rbp
    jne	.LBB5_6
# %bb.18:                               # %next.676
    leaq	risc_rv_lui_name(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_6
# %bb.19:                               # %next.684
    movq	24(%r15), %rcx
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_6
# %bb.20:                               # %next.693
    cmpb	$48, 39(%rsp)                   # 1-byte Folded Reload
    movq	%r13, %rcx
    je	.LBB5_29
# %bb.21:                               # %next.695
    movq	(%rdi), %rax
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    psllq	$12, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    psrlq	$32, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI5_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm1
    andpd	%xmm2, %xmm0
    packuswb	%xmm1, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    movq	%rax, %rdx
    shrq	$28, %rdx
    movdqa	.LCPI5_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    movq	%rax, %rdx
    shrq	$36, %rdx
    movdqa	.LCPI5_3(%rip), %xmm0           # xmm0 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    shrq	$44, %rax
    pand	.LCPI5_4(%rip), %xmm0
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, (%rdi)
    cmpq	$0, 184(%rsp)
    leaq	risc_rv_lui_sign(%rip), %rax
    leaq	risc_rv_lui_word(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %r8
    jmp	.LBB5_37
.LBB5_27:
    leaq	risc_rv_zero(%rip), %r15
    movq	%r13, %rcx
.LBB5_28:                               # %bb.compare
    cmpb	$48, 39(%rsp)                   # 1-byte Folded Reload
    jne	.LBB5_33
.LBB5_29:                               # %bb.noop
    movb	$0, (%rcx)
    jmp	.LBB5_38
.LBB5_31:                               # %bb.constant
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_6
# %bb.32:                               # %next.608
    movq	%rdi, %r8
    movq	(%rdi), %rax
    movq	%rax, %xmm0
    shlq	$52, %rax
    sarq	$52, %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI5_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm1
    por	%xmm4, %xmm1
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI5_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI5_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI5_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rdi)
    leaq	128(%rdi), %r15
    leaq	risc_rv_immediate(%rip), %rdx
    movq	%r15, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r13, %rcx
    movq	40(%rsp), %rax                  # 8-byte Reload
    cmpb	$48, 39(%rsp)                   # 1-byte Folded Reload
    je	.LBB5_29
.LBB5_33:                               # %next.630
    addq	$8, %rbx
    cmpq	$0, 184(%rsp)
    je	.LBB5_35
# %bb.34:                               # %next.632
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 8(%rdi)
    testb	$1, %r14b
    leaq	risc_integer_low_words(%rip), %rax
    leaq	risc_integer_signed_words(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %r8
    movq	%rax, %rcx
    leaq	risc_integer_right(%rip), %r15
    leaq	risc_integer_left(%rip), %rax
    jmp	.LBB5_36
.LBB5_6:
    xorl	%eax, %eax
.LBB5_39:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB5_35:
    movq	%rdi, %r8
.LBB5_36:                               # %bb.emit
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
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    movdqu	%xmm1, (%r8)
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
    movq	%xmm1, 16(%r8)
    leaq	risc_rv_comparison(%rip), %rdx
.LBB5_37:                               # %common.ret
    movq	%rsi, %r9
    callq	asmx_render
.LBB5_38:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_39
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	risc_integer_arm                # @risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"

    .globl	risc_integer_rv                 # @risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"

    .globl	risc_integer_zero               # @risc_integer_zero
risc_integer_zero:
    .asciz	"0"

    .globl	risc_integer_left               # @risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"

    .globl	risc_integer_right              # @risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"

    .globl	risc_integer_low_words          # @risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	risc_integer_signed_words       # @risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"

    .globl	risc_integer_mixed_words        # @risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"

    .globl	risc_integer_alu                # @risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"

    .globl	risc_integer_word               # @risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"

    .globl	risc_integer_sign_word          # @risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	risc_integer_divisor            # @risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"

    .globl	risc_integer_arm_div            # @risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"

    .globl	risc_integer_product            # @risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"

    .globl	risc_integer_post_product       # @risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"

    .globl	risc_integer_rv_high32          # @risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"

    .globl	risc_rv_comparisons             # @risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"

    .globl	risc_rv_zero                    # @risc_rv_zero
risc_rv_zero:
    .asciz	"0"

    .globl	risc_rv_immediate               # @risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"

    .globl	risc_rv_comparison              # @risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"

    .globl	risc_rv_lui_name                # @risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"

    .globl	risc_rv_lui_word                # @risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"

    .globl	risc_rv_lui_sign                # @risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"

