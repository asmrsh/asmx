    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_native_label;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_label               # -- Begin function asmx_native_label
    .p2align	4
asmx_native_label:                      # @asmx_native_label
.seh_proc asmx_native_label
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$46, (%rcx)
    jne	.LBB0_2
# %bb.1:                                # %next.6
    movq	%rcx, %rsi
    incq	%rsi
    movq	%rsi, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    jne	.LBB0_3
.LBB0_2:                                # %bb.invalid
    xorl	%esi, %esi
.LBB0_3:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_risc_table;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_risc_table                 # -- Begin function asmx_risc_table
    .p2align	4
asmx_risc_table:                        # @asmx_risc_table
.seh_proc asmx_risc_table
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpb	$0, (%rcx)
    je	.LBB1_4
# %bb.1:                                # %next.22.preheader
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    .p2align	4
.LBB1_2:                                # %next.22
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_5
# %bb.3:                                # %next.29
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 20(%rsi)
    leaq	20(%rsi), %rsi
    jne	.LBB1_2
.LBB1_4:
    xorl	%esi, %esi
.LBB1_5:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_risc_flow;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_risc_flow:                         # @asmx_risc_flow
.seh_proc asmx_risc_flow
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
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	176(%rsp), %rdi
    cmpq	$2, %rdi
    leaq	arm_flow(%rip), %rax
    leaq	rv_flow(%rip), %rbp
    cmoveq	%rax, %rbp
    cmpb	$0, (%rbp)
    je	.LBB2_46
# %bb.1:                                # %next.22.i.preheader
    movq	%r9, %rbx
    movq	%r8, %r15
    movq	%rcx, 40(%rsp)                  # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	(%r8), %r12
    leaq	20(%rbp), %rsi
    xorl	%r14d, %r14d
    xorl	%r13d, %r13d
    .p2align	4
.LBB2_2:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%rsi), %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_5
# %bb.3:                                # %next.29.i
                                        #   in Loop: Header=BB2_2 Depth=1
    addq	$-20, %r13
    cmpb	$0, (%rsi)
    leaq	20(%rsi), %rsi
    jne	.LBB2_2
    jmp	.LBB2_47
.LBB2_5:                                # %asmx_risc_table.exit
    cmpq	%rbp, %r13
    je	.LBB2_46
# %bb.6:                                # %next.54
    subq	%r13, %rbp
    movzbl	16(%rbp), %eax
    addq	$8, %rbp
    cmpl	$98, %eax
    je	.LBB2_19
# %bb.7:                                # %next.54
    cmpl	$100, %eax
    jne	.LBB2_25
# %bb.8:                                # %bb.binary_branch
    cmpq	$6, %rbx
    jne	.LBB2_46
# %bb.9:                                # %next.130
    movq	8(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB2_46
# %bb.10:                               # %next.137
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_46
# %bb.11:                               # %next.145
    movq	%rax, %r12
    movq	24(%r15), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB2_46
# %bb.12:                               # %next.152
    movq	32(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_46
# %bb.13:                               # %next.160
    movq	40(%r15), %rbx
    cmpb	$46, (%rbx)
    jne	.LBB2_46
# %bb.14:                               # %next.6.i91
    movq	%rax, %r15
    leaq	1(%rbx), %rcx
    callq	asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%rbx
    je	.LBB2_47
# %bb.15:                               # %next.6.i91
    testq	%rax, %rax
    je	.LBB2_47
# %bb.16:                               # %next.167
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
    movq	32(%rsp), %rax                  # 8-byte Reload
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
    movd	%ebx, %xmm2
    movq	%rbx, %xmm3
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
    cmpq	$11, %rdi
    jne	.LBB2_48
# %bb.17:                               # %next.184
    cmpb	$115, (%rbp)
    leaq	flow_rv32_signed(%rip), %rax
    leaq	flow_compare(%rip), %rdx
    cmoveq	%rax, %rdx
    jmp	.LBB2_24
.LBB2_19:                               # %bb.simple_jump
    cmpq	$2, %rbx
    jne	.LBB2_46
# %bb.20:                               # %next.195
    movq	8(%r15), %rdi
    cmpb	$46, (%rdi)
    jne	.LBB2_46
# %bb.21:                               # %next.6.i102
    leaq	1(%rdi), %rcx
    callq	asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%rdi
    je	.LBB2_47
# %bb.22:                               # %next.6.i102
    testq	%rax, %rax
    je	.LBB2_47
# %bb.23:                               # %next.202
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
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
    movd	%edi, %xmm2
    movq	%rdi, %xmm3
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
    movq	32(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm0, (%rax)
    leaq	flow_jump(%rip), %rdx
.LBB2_24:                               # %bb.render
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %r14d
    jmp	.LBB2_47
.LBB2_25:                               # %next.66
    cmpq	$4, %rbx
    jne	.LBB2_46
# %bb.26:                               # %next.70
    movq	8(%r15), %rcx
    movl	$120, %ebx
    cmpq	$2, %rdi
    jne	.LBB2_32
# %bb.27:                               # %next.74
    movzbl	(%rcx), %ebx
    leal	-121(%rbx), %eax
    cmpb	$-2, %al
    jb	.LBB2_46
.LBB2_32:                               # %bb.single_register
    movq	%rbx, %rdx
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	%rdi, %r9
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB2_46
# %bb.33:                               # %next.96
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_46
# %bb.34:                               # %next.104
    movq	24(%r15), %rdi
    cmpb	$46, (%rdi)
    jne	.LBB2_46
# %bb.35:                               # %next.6.i
    movq	%rax, %r15
    leaq	1(%rdi), %rcx
    callq	asmx_is_identifier
    xorl	%r14d, %r14d
    incq	%rdi
    je	.LBB2_47
# %bb.36:                               # %next.6.i
    testq	%rax, %rax
    je	.LBB2_47
# %bb.37:                               # %next.111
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
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    movq	32(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm1, (%rax)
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
    movq	%xmm1, 16(%rax)
    cmpl	$119, %ebx
    leaq	flow_narrow_branch(%rip), %rax
    leaq	flow_branch(%rip), %rdx
    cmoveq	%rax, %rdx
    jmp	.LBB2_24
.LBB2_46:
    xorl	%r14d, %r14d
.LBB2_47:                               # %common.ret
    movq	%r14, %rax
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
.LBB2_48:
    leaq	flow_compare(%rip), %rdx
    jmp	.LBB2_24
    .seh_endproc
                                        # -- End function
    .def	asmx_risc_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_risc_memory:                       # @asmx_risc_memory
.seh_proc asmx_risc_memory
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
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    cmpq	$6, %r9
    jb	.LBB3_14
# %bb.2:                                # %next.230
    movq	176(%rsp), %r13
    cmpq	$2, %r13
    leaq	arm_mem(%rip), %rax
    leaq	rv_mem(%rip), %r14
    cmoveq	%rax, %r14
    cmpb	$0, (%r14)
    je	.LBB3_14
# %bb.3:                                # %next.22.i.preheader
    movq	%r9, %rbp
    movq	%rcx, %r15
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%r8, %r12
    movq	(%r8), %rdi
    leaq	20(%r14), %rsi
    xorl	%ebx, %ebx
    .p2align	4
.LBB3_4:                                # %next.22.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%rsi), %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_8
# %bb.5:                                # %next.29.i
                                        #   in Loop: Header=BB3_4 Depth=1
    addq	$-20, %rbx
    cmpb	$0, (%rsi)
    leaq	20(%rsi), %rsi
    jne	.LBB3_4
    jmp	.LBB3_14
.LBB3_8:                                # %asmx_risc_table.exit
    cmpq	%r14, %rbx
    je	.LBB3_14
# %bb.9:                                # %next.243
    movq	%r12, %rcx
    movq	16(%r12), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB3_14
# %bb.10:                               # %next.255
    subq	%rbx, %r14
    movzbl	16(%r14), %ebx
    addq	$8, %r14
    movq	8(%rcx), %rcx
    cmpq	$2, %r13
    jne	.LBB3_16
# %bb.11:                               # %next.259
    movzbl	(%rcx), %r13d
    leal	-121(%r13), %eax
    cmpb	$-2, %al
    jb	.LBB3_14
# %bb.20:                               # %next.270
    movzbl	%r13b, %edx
    movq	32(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB3_14
# %bb.21:                               # %next.279
    cmpb	$48, (%rax)
    je	.LBB3_14
# %bb.31:                               # %next.285
    movq	24(%r12), %rdx
    cmpb	$91, (%rdx)
    jne	.LBB3_14
# %bb.32:                               # %next.293
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	32(%r12), %rcx
    movl	$120, %edx
    movq	32(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB3_14
# %bb.33:                               # %next.303
    cmpq	$6, %rbp
    je	.LBB3_43
# %bb.34:                               # %next.303
    cmpq	$8, %rbp
    jne	.LBB3_14
# %bb.35:                               # %next.311
    movq	%r12, %rcx
    movq	40(%r12), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB3_14
# %bb.36:                               # %next.319
    movq	48(%rcx), %rcx
    xorl	%edi, %edi
    cmpb	$35, (%rcx)
    sete	%dil
    addq	%rcx, %rdi
    movq	%rdi, %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %rsi
    callq	asmx_literal
    movq	%r15, %rcx
    movq	%rax, %rdx
    movq	%rsi, %rax
    movl	$56, %r8d
    testq	%rdx, %rdx
    movq	40(%rsp), %rbp                  # 8-byte Reload
    jne	.LBB3_44
    jmp	.LBB3_14
.LBB3_16:                               # %bb.riscv
    cmpq	$7, %rbp
    jne	.LBB3_14
# %bb.17:                               # %next.364
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_14
# %bb.18:                               # %next.369
    cmpb	$48, (%rax)
    je	.LBB3_14
# %bb.26:                               # %next.375
    movq	%rax, %rbp
    movq	24(%r12), %rdi
    movq	%rdi, %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_14
# %bb.27:                               # %next.384
    movq	32(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB3_14
# %bb.28:                               # %next.392
    movq	40(%r12), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB3_14
# %bb.29:                               # %next.399
    movq	48(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB3_14
# %bb.30:                               # %next.407
    cmpq	$11, %r13
    setne	%cl
    cmpb	$116, %bl
    sete	%r12b
    orb	%cl, %r12b
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	%r15, %rcx
    jmp	.LBB3_56
.LBB3_43:
    leaq	memory_zero(%rip), %rdi
    movl	$40, %r8d
    movq	%r15, %rcx
    movq	40(%rsp), %rbp                  # 8-byte Reload
.LBB3_44:                               # %bb.arm_end
    movq	(%r12,%r8), %r8
    cmpb	$93, (%r8)
    jne	.LBB3_14
# %bb.45:                               # %next.346
    movb	$1, %r12b
    cmpb	$119, %r13b
    jne	.LBB3_53
# %bb.46:                               # %next.348
    cmpb	$114, %bl
    movq	32(%rsp), %r8                   # 8-byte Reload
    je	.LBB3_54
# %bb.47:                               # %next.348
    movzbl	%bl, %r9d
    cmpl	$117, %r9d
    jne	.LBB3_55
# %bb.48:                               # %bb.narrow_store
    leaq	memory_w_store(%rip), %r14
    jmp	.LBB3_56
.LBB3_14:
    xorl	%eax, %eax
.LBB3_15:                               # %common.ret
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
.LBB3_53:
    movq	32(%rsp), %r8                   # 8-byte Reload
    jmp	.LBB3_56
.LBB3_54:
    leaq	memory_w_load(%rip), %r14
    jmp	.LBB3_56
.LBB3_55:                               # %next.356
    cmpb	$115, %bl
    setne	%r12b
.LBB3_56:                               # %bb.choose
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%r8)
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
    movq	%rdi, %xmm3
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
    movq	%rdi, %rax
    shrq	$40, %rax
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%eax, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%rdi, %rax
    shrq	$48, %rax
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%eax, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    pand	.LCPI3_4(%rip), %xmm2
    shrq	$56, %rdi
    movd	%edi, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%r8)
    andb	$-2, %bl
    cmpb	$116, %bl
    leaq	memory_store(%rip), %rax
    leaq	memory_load(%rip), %rdx
    cmoveq	%rax, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testb	%r12b, %r12b
    jne	.LBB3_15
# %bb.57:                               # %next.448
    leaq	memory_w_sign(%rip), %rdx
    movq	32(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB3_15
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_risc_full;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_risc_full            # -- Begin function asmx_lower_risc_full
    .p2align	4
asmx_lower_risc_full:                   # @asmx_lower_risc_full
.seh_proc asmx_lower_risc_full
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
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	128(%rsp), %r15
    movq	%r15, 32(%rsp)
    callq	asmx_lower_risc
    testq	%rax, %rax
    jne	.LBB4_2
# %bb.1:                                # %next.477
    movq	%r15, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_risc_flow
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB4_3
.LBB4_2:                                # %bb.done
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB4_3:                                # %next.490
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_risc_memory                # TAILCALL
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	arm_flow                        # @arm_flow
arm_flow:
    .asciz	"b\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000cbz\000\000\000\000\000brz\000\000\000\000\000c\000\000\000cbnz\000\000\000\000br\000\000\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	rv_flow                         # @rv_flow
rv_flow:
    .asciz	"j\000\000\000\000\000\000\000jmp\000\000\000\000\000b\000\000\000beqz\000\000\000\000brz\000\000\000\000\000c\000\000\000bnez\000\000\000\000br\000\000\000\000\000\000c\000\000\000beq\000\000\000\000\000eq\000\000\000\000\000\000d\000\000\000bne\000\000\000\000\000ne\000\000\000\000\000\000d\000\000\000blt\000\000\000\000\000slt\000\000\000\000\000d\000\000\000bge\000\000\000\000\000sge\000\000\000\000\000d\000\000\000bltu\000\000\000\000ult\000\000\000\000\000d\000\000\000bgeu\000\000\000\000uge\000\000\000\000\000d\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	arm_mem                         # @arm_mem
arm_mem:
    .asciz	"ldrb\000\000\000\000load8\000\000\000w\000\000\000ldrh\000\000\000\000load16\000\000w\000\000\000ldr\000\000\000\000\000load64\000\000r\000\000\000ldur\000\000\000\000load64\000\000r\000\000\000ldrsb\000\000\000load8s\000\000s\000\000\000ldrsh\000\000\000load16s\000s\000\000\000ldrsw\000\000\000load32s\000x\000\000\000strb\000\000\000\000store8\000\000t\000\000\000strh\000\000\000\000store16\000t\000\000\000str\000\000\000\000\000store64\000u\000\000\000stur\000\000\000\000store64\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	rv_mem                          # @rv_mem
rv_mem:
    .asciz	"lb\000\000\000\000\000\000load8s\000\000r\000\000\000lbu\000\000\000\000\000load8\000\000\000r\000\000\000lh\000\000\000\000\000\000load16s\000r\000\000\000lhu\000\000\000\000\000load16\000\000r\000\000\000lw\000\000\000\000\000\000load32s\000r\000\000\000lwu\000\000\000\000\000load32\000\000r\000\000\000ld\000\000\000\000\000\000load64\000\000r\000\000\000sb\000\000\000\000\000\000store8\000\000t\000\000\000sh\000\000\000\000\000\000store16\000t\000\000\000sw\000\000\000\000\000\000store32\000t\000\000\000sd\000\000\000\000\000\000store64\000t\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	flow_jump                       # @flow_jump
flow_jump:
    .asciz	"    #a asmx_bb_#b\n"

    .globl	flow_branch                     # @flow_branch
flow_branch:
    .asciz	"    #a #b, asmx_bb_#c\n"

    .globl	flow_narrow_branch              # @flow_narrow_branch
flow_narrow_branch:
    .asciz	"    mov32 _asmx_cond, #b\n    #a _asmx_cond, asmx_bb_#c\n"

    .globl	flow_rv32_signed                # @flow_rv32_signed
flow_rv32_signed:
    .asciz	"    mov32s _asmx_signed_left, #b\n    mov32s _asmx_signed_right, #c\n    #a _asmx_cond, _asmx_signed_left, _asmx_signed_right\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	flow_compare                    # @flow_compare
flow_compare:
    .asciz	"    #a _asmx_cond, #b, #c\n    br _asmx_cond, asmx_bb_#d\n"

    .globl	memory_load                     # @memory_load
memory_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	memory_store                    # @memory_store
memory_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	memory_zero                     # @memory_zero
memory_zero:
    .asciz	"0"

    .globl	memory_w_load                   # @memory_w_load
memory_w_load:
    .asciz	"load32"

    .globl	memory_w_store                  # @memory_w_store
memory_w_store:
    .asciz	"store32"

    .globl	memory_w_sign                   # @memory_w_sign
memory_w_sign:
    .asciz	"    mov32 #b, #b\n"

