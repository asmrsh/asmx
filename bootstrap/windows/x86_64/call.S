    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	emit_call_text;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	emit_call_text                  # -- Begin function emit_call_text
    .p2align	4
emit_call_text:                         # @emit_call_text
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	asmx_emit_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_call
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
    .text
    .globl	asmx_emit_call
    .p2align	4
asmx_emit_call:                         # @asmx_emit_call
.seh_proc asmx_emit_call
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
    subq	$104, %rsp
    .seh_stackalloc 104
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    testq	%r8, %r8
    je	.LBB1_2
# %bb.1:
    movl	$2, %r14d
    movl	$8, %r8d
.LBB1_5:                                # %bb.signature
    movq	%rdx, %r12
    subq	%r14, %r12
    setb	%r9b
    movl	$1, %eax
    orb	%r9b, %dl
    testb	$1, %dl
    jne	.LBB1_15
# %bb.6:                                # %next.42
    movq	%rcx, %r15
    movq	(%r8,%rcx), %rbx
    leaq	112(%rsi), %rdx
    movq	%rbx, %rcx
    callq	asmx_find_contract
    testq	%rax, %rax
    je	.LBB1_14
# %bb.7:                                # %next.58
    xorl	%ecx, %ecx
    cmpq	$6, (%rax)
    sete	%cl
    cmpq	%rcx, %rdi
    jne	.LBB1_14
# %bb.8:                                # %next.67
    movq	8(%rax), %rdx
    shrq	%r12
    cmpq	%rdx, %r12
    jne	.LBB1_14
# %bb.9:                                # %next.79
    movq	%rax, %r12
    leaq	104(%rsi), %r9
    leaq	120(%rsi), %rax
    movq	%rax, 32(%rsp)
    movq	%rbx, %rcx
                                        # kill: def $edx killed $edx killed $rdx
    xorl	%r8d, %r8d
    callq	asmx_reference_function
    testl	%eax, %eax
    movl	$1, %eax
    je	.LBB1_15
# %bb.10:                               # %next.91
    movq	%r15, %rdx
    movq	224(%rsp), %r15
    movq	216(%rsp), %r11
    movq	208(%rsp), %r10
    movq	200(%rsp), %r8
    movq	192(%rsp), %rax
    leaq	(%rdx,%r14,8), %rcx
    testq	%rdi, %rdi
    je	.LBB1_12
# %bb.11:
    xorl	%r9d, %r9d
    jmp	.LBB1_13
.LBB1_2:                                # %next.21
    movl	$1, %eax
    cmpq	$4, %rdx
    jb	.LBB1_15
# %bb.3:                                # %next.25
    movq	16(%rcx), %r8
    cmpb	$44, (%r8)
    jne	.LBB1_15
# %bb.4:
    movl	$4, %r14d
    movl	$24, %r8d
    jmp	.LBB1_5
.LBB1_14:                               # %bb.invalid_signature
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%bx, %eax
    movzbl	80(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	88(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 128(%rsi)
    movl	$2, %eax
.LBB1_15:                               # %common.ret
    .seh_startepilogue
    addq	$104, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB1_12:                               # %next.98
    movq	8(%rdx), %r9
.LBB1_13:                               # %bb.emit
    movq	%r12, %rdx
    movq	%r15, 72(%rsp)
    movq	%r11, 64(%rsp)
    movq	%r10, 56(%rsp)
    movq	%r8, 48(%rsp)
    movq	%rax, 40(%rsp)
    movq	%rsi, 32(%rsp)
    movq	%rbx, %r8
    callq	asmx_emit_bound_call
    jmp	.LBB1_15
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_indirect_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_indirect_call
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
    .globl	asmx_emit_indirect_call
    .p2align	4
asmx_emit_indirect_call:                # @asmx_emit_indirect_call
.seh_proc asmx_emit_indirect_call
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
    subq	$120, %rsp
    .seh_stackalloc 120
    movapd	%xmm6, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 96
    .seh_endprologue
    xorl	%eax, %eax
    testq	%r8, %r8
    sete	%al
    leaq	4(,%rax,2), %rsi
    movq	%rdx, %rbx
    subq	%rsi, %rbx
    setb	%al
    orb	%al, %dl
    testb	$1, %dl
    jne	.LBB2_11
# %bb.1:                                # %next.148
    testq	%r8, %r8
    je	.LBB2_3
# %bb.2:
    xorl	%edi, %edi
    jmp	.LBB2_5
.LBB2_3:                                # %next.150
    movq	16(%rcx), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_11
# %bb.4:
    movq	8(%rcx), %rdi
.LBB2_5:                                # %bb.fetch
    shll	$3, %esi
    movq	-16(%rcx,%rsi), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_11
# %bb.6:                                # %next.178
    movq	-24(%rcx,%rsi), %rax
    movq	-8(%rcx,%rsi), %r15
    leaq	112(%r9), %rdx
    movq	%rcx, %r13
    movq	%rax, %rcx
    movq	%r9, %rbp
    movq	%r8, %r14
    callq	asmx_find_contract
    testq	%rax, %rax
    je	.LBB2_11
# %bb.7:                                # %next.192
    shrq	%rbx
    cmpq	8(%rax), %rbx
    jne	.LBB2_11
# %bb.8:                                # %next.204
    xorl	%edx, %edx
    cmpq	$6, (%rax)
    sete	%dl
    cmpq	%rdx, %r14
    jne	.LBB2_11
# %bb.9:                                # %next.213
    movq	%rbp, %r8
    movq	248(%rsp), %r9
    movq	232(%rsp), %rbx
    leaq	8624(%rbx), %r12
    movq	%r15, %rcx
    movq	%r12, %rdx
    movq	%rax, %r14
    callq	asmx_read_operand
    testl	%eax, %eax
    je	.LBB2_10
.LBB2_11:                               # %common.ret
    movl	$1, %eax
.LBB2_12:                               # %common.ret
    movaps	96(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$120, %rsp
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
.LBB2_10:                               # %next.226
    movq	16(%rbp), %r15
    leaq	1(%r15), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm0               # xmm0 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm1
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    leaq	8576(%rbx), %rdx
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm1
    movq	%rax, %r8
    shrq	$40, %r8
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%r8d, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    movq	%rax, %r8
    shrq	$48, %r8
    movdqa	.LCPI2_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%r8d, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rbp)
    movq	%r15, 32(%rsp)
    movq	$1, 40(%rsp)
    movl	$3, %r8d
    movq	%rbx, %rcx
    movq	%r12, %r9
    callq	asmx_render_cast
    movq	8(%rbp), %rdx
    movq	%rbx, %rcx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB2_11
# %bb.13:                               # %next.255
    movq	%r13, %rcx
    movq	%rbp, %r13
    movq	%r14, %r10
    movq	256(%rsp), %rbp
    leaq	8704(%rbx), %r12
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%r15w, %eax
    movzbl	80(%rsp), %edx
    shll	$16, %edx
    orl	%eax, %edx
    movl	88(%rsp), %eax
    shll	$24, %eax
    orl	%edx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 8576(%rbx)
    leaq	call_pointer(%rip), %rdx
    movq	%rcx, %r14
    movq	%r12, %rcx
    leaq	8576(%rbx), %r8
    xorl	%r9d, %r9d
    movq	%r10, %r15
    callq	asmx_render
    addq	%r14, %rsi
    movq	%rbp, 72(%rsp)
    movq	248(%rsp), %rax
    movq	%rax, 64(%rsp)
    movq	240(%rsp), %rax
    movq	%rax, 56(%rsp)
    movq	%rbx, 48(%rsp)
    movq	224(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%rsi, %rcx
    movq	%r15, %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
    callq	asmx_emit_bound_call
    jmp	.LBB2_12
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_bound_call;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_bound_call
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
.LCPI3_5:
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
    .text
    .globl	asmx_emit_bound_call
    .p2align	4
asmx_emit_bound_call:                   # @asmx_emit_bound_call
.seh_proc asmx_emit_bound_call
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
    subq	$424, %rsp                      # imm = 0x1A8
    .seh_stackalloc 424
    movdqa	%xmm13, 400(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm13, 400
    movdqa	%xmm12, 384(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm12, 384
    movdqa	%xmm11, 368(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 368
    movdqa	%xmm10, 352(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 352
    movdqa	%xmm9, 336(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 336
    movdqa	%xmm8, 320(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 320
    movapd	%xmm7, 304(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 304
    movdqa	%xmm6, 288(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 288
    .seh_endprologue
    movq	%r9, 128(%rsp)                  # 8-byte Spill
    movq	%rcx, %rbx
    movq	568(%rsp), %r9
    movq	544(%rsp), %r15
    movq	536(%rsp), %r10
    movq	528(%rsp), %rax
    movq	(%rdx), %rcx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movq	8(%rdx), %rcx
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    movq	(%rax), %rcx
    movq	%rcx, 184(%rsp)                 # 8-byte Spill
    movq	8(%rax), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movzbl	(%r10), %eax
    movq	%rax, 160(%rsp)                 # 8-byte Spill
    movzbl	3(%r10), %eax
    movb	%al, 82(%rsp)                   # 1-byte Spill
    movzbl	(%r8), %eax
    testq	%r9, %r9
    movq	%rdx, 144(%rsp)                 # 8-byte Spill
    movq	%r8, 136(%rsp)                  # 8-byte Spill
    movb	%al, 83(%rsp)                   # 1-byte Spill
    je	.LBB3_1
# %bb.2:                                # %next.328
    movq	%r9, %rcx
    callq	asmx_target_class
    movl	%eax, %eax
    movq	%rax, 152(%rsp)                 # 8-byte Spill
    jmp	.LBB3_3
.LBB3_1:
    movq	$0, 152(%rsp)                   # 8-byte Folded Spill
.LBB3_3:                                # %bb.workspace
    leaq	8192(%r15), %rax
    movq	%rax, 208(%rsp)                 # 8-byte Spill
    leaq	8576(%r15), %r12
    leaq	8624(%r15), %rdi
    cmpq	$0, 104(%rsp)                   # 8-byte Folded Reload
    movq	%r12, 112(%rsp)                 # 8-byte Spill
    movq	%rdi, 192(%rsp)                 # 8-byte Spill
    je	.LBB3_15
# %bb.4:                                # %next.344.lr.ph
    movzbl	82(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm6
    movq	144(%rsp), %rax                 # 8-byte Reload
    leaq	16(%rax), %r14
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI3_1(%rip), %xmm8           # xmm8 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_2(%rip), %xmm9           # xmm9 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_3(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_4(%rip), %xmm11          # xmm11 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_5(%rip), %xmm12          # xmm12 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    leaq	8192(%r15), %r8
    movq	104(%rsp), %r13                 # 8-byte Reload
    jmp	.LBB3_5
    .p2align	4
.LBB3_14:                               # %bb.advance
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	216(%rsp), %r14                 # 8-byte Reload
    addq	$8, %r14
    movq	120(%rsp), %r8                  # 8-byte Reload
    addq	$8, %r8
    movq	168(%rsp), %rbx                 # 8-byte Reload
    addq	$16, %rbx
    decq	%rax
    movq	544(%rsp), %r15
    movq	112(%rsp), %r12                 # 8-byte Reload
    movq	192(%rsp), %rdi                 # 8-byte Reload
    movq	%rax, %r13
    je	.LBB3_15
.LBB3_5:                                # %next.344
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %rax
    movl	$1, 84(%rsp)                    # 4-byte Folded Spill
    cmpb	$44, (%rax)
    jne	.LBB3_43
# %bb.6:                                # %next.357
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	8(%rbx), %rdx
    movq	(%r14), %rsi
    cmpq	$6, %rsi
    movq	%rbx, 168(%rsp)                 # 8-byte Spill
    movq	%r14, 216(%rsp)                 # 8-byte Spill
    movq	%r8, 120(%rsp)                  # 8-byte Spill
    jbe	.LBB3_7
# %bb.9:                                # %bb.vector_argument
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%r13, 200(%rsp)                 # 8-byte Spill
    movq	528(%rsp), %r9
    movq	16(%r9), %rbx
    movq	%rbx, %xmm0
    leaq	1(%rbx), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm4, %xmm1                    # xmm1 = xmm4[0],xmm1[1]
    movdqa	%xmm8, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$24, %xmm2
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm1
    packuswb	%xmm3, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm4, %xmm1
    movq	%rax, %r10
    shrq	$40, %r10
    pand	%xmm9, %xmm1
    movd	%r10d, %xmm2
    psllq	$40, %xmm2
    movdqa	%xmm9, %xmm3
    pandn	%xmm2, %xmm3
    por	%xmm1, %xmm3
    movq	%rax, %r10
    shrq	$48, %r10
    pand	%xmm10, %xmm3
    movd	%r10d, %xmm1
    psllq	$48, %xmm1
    movdqa	%xmm10, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    shrq	$56, %rax
    pand	%xmm11, %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%r9)
    movdqa	%xmm0, %xmm2
    psrlq	$24, %xmm2
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm0, %xmm2
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	%xmm4, 256(%rsp)
    movapd	%xmm3, 272(%rsp)
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    movzbl	264(%rsp), %r15d
    movzbl	256(%rsp), %r12d
    movzbl	280(%rsp), %r13d
    psllq	$8, %xmm4
    movdqa	%xmm8, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm4, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	%xmm1, 240(%rsp)
    movzbl	248(%rsp), %eax
    movl	%eax, 180(%rsp)                 # 4-byte Spill
    pand	%xmm12, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm12, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rbx, %rdi
    shrq	$56, %rdi
    movl	240(%rsp), %r14d
    movl	272(%rsp), %ebp
    pand	%xmm11, %xmm1
    movd	%edi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%r8)
    movq	560(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	552(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	536(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	%rsi, %rcx
    movq	%rbx, %r8
    callq	asmx_send_vector
    testl	%eax, %eax
    jne	.LBB3_43
# %bb.10:                               # %next.439
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpq	$13, %rsi
    movq	200(%rsp), %rax                 # 8-byte Reload
    jb	.LBB3_14
# %bb.11:                               # %next.439
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpb	$0, 82(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_14
# %bb.12:                               # %next.445
                                        #   in Loop: Header=BB3_5 Depth=1
    shll	$8, %r14d
    orl	%r13d, %r14d
    movzbl	%bl, %eax
    shll	$8, %r12d
    orl	%eax, %r12d
    shll	$16, %r15d
    orl	%r12d, %r15d
    shll	$24, %ebp
    orl	%r15d, %ebp
    movd	%ebp, %xmm13
    pinsrw	$2, %r14d, %xmm13
    shll	$8, %edi
    addl	180(%rsp), %edi                 # 4-byte Folded Reload
    pinsrw	$3, %edi, %xmm13
    movq	%rsi, %rcx
    callq	asmx_llvm_type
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    punpcklqdq	%xmm0, %xmm13           # xmm13 = xmm13[0],xmm0[0]
    movq	544(%rsp), %rsi
    movdqu	%xmm13, 8576(%rsi)
    movq	%xmm6, 8592(%rsi)
    movq	%rsi, %rcx
    leaq	call_alloc_argument(%rip), %rdx
    movq	112(%rsp), %rdi                 # 8-byte Reload
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rcx
    movq	184(%rsp), %rdx                 # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB3_43
# %bb.13:                               # %next.473
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%rsi, %rcx
    leaq	call_store_argument(%rip), %rdx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    movq	200(%rsp), %rax                 # 8-byte Reload
    jne	.LBB3_14
    jmp	.LBB3_43
    .p2align	4
.LBB3_7:                                # %next.370
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%rsi, %rbp
    movq	%rdx, %rcx
    movq	%rdi, %rdx
    movq	528(%rsp), %rsi
    movq	%rsi, %r8
    movq	560(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB3_43
# %bb.8:                                # %next.381
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	16(%rsi), %rax
    movq	%rax, %xmm0
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm4, %xmm1                    # xmm1 = xmm4[0],xmm1[1]
    movdqa	%xmm8, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$24, %xmm2
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm1
    packuswb	%xmm3, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm4, %xmm1
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm9, %xmm1
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    movdqa	%xmm9, %xmm3
    pandn	%xmm2, %xmm3
    por	%xmm1, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm10, %xmm3
    movd	%edx, %xmm1
    psllq	$48, %xmm1
    movdqa	%xmm10, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    shrq	$56, %rcx
    pand	%xmm11, %xmm2
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%rsi)
    movdqa	%xmm0, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm0, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm8, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    pand	%xmm12, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm12, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rax, %rcx
    shrq	$56, %rcx
    pand	%xmm11, %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	120(%rsp), %rcx                 # 8-byte Reload
    movq	%xmm0, (%rcx)
    movq	%rax, 32(%rsp)
    movq	$1, 40(%rsp)
    movq	%r15, %rcx
    movq	%r12, %rdx
    movq	%rbp, %r8
    movq	%rdi, %r9
    callq	asmx_render_cast
    movq	%r15, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    movq	%r13, %rax
    jne	.LBB3_14
    jmp	.LBB3_43
.LBB3_15:                               # %bb.header
    movq	96(%rsp), %rdx                  # 8-byte Reload
    cmpq	$13, %rdx
    setae	%al
    cmpb	$0, 82(%rsp)                    # 1-byte Folded Reload
    setne	%cl
    andb	%al, %cl
    movzbl	%cl, %ebx
    cmpq	$6, %rdx
    jne	.LBB3_16
# %bb.20:                               # %bb.untyped_call
    cmpb	$37, 83(%rsp)                   # 1-byte Folded Reload
    leaq	call_indirect_void(%rip), %rax
    leaq	call_void(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	136(%rsp), %r9                  # 8-byte Reload
    callq	asmx_render
    xorl	%esi, %esi
    movq	144(%rsp), %r14                 # 8-byte Reload
    jmp	.LBB3_23
.LBB3_16:                               # %next.500
    movq	528(%rsp), %rdx
    movq	16(%rdx), %rsi
    movq	%rsi, %xmm0
    leaq	1(%rsi), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm7, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm2, %xmm5                    # xmm5 = xmm2[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI3_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm4
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm4, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    movdqa	.LCPI3_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%eax, %xmm3
    psllq	$56, %xmm3
    por	%xmm2, %xmm3
    movq	%xmm3, 16(%rdx)
    movdqa	%xmm0, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm2, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    andpd	%xmm6, %xmm5
    andpd	%xmm6, %xmm4
    packuswb	%xmm5, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	%xmm7, %xmm3
    pandn	%xmm0, %xmm3
    por	%xmm4, %xmm3
    psrlq	$40, %xmm0
    psrlq	$48, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movdqa	.LCPI3_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm0              # xmm0 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm8, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    movq	%rsi, %rax
    shrq	$56, %rax
    pand	%xmm1, %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, (%r12)
    testq	%rbx, %rbx
    movq	144(%rsp), %r14                 # 8-byte Reload
    je	.LBB3_17
# %bb.18:                               # %bb.hidden_result
    movq	96(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_llvm_type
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movzbl	82(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8584(%r15)
    leaq	call_alloc_result(%rip), %rdx
    movq	%r15, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rcx
    movq	184(%rsp), %rdx                 # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB3_19
# %bb.21:                               # %next.588
    cmpb	$37, 83(%rsp)                   # 1-byte Folded Reload
    leaq	call_indirect_void(%rip), %rax
    leaq	call_void(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	136(%rsp), %r9                  # 8-byte Reload
    callq	asmx_render
    leaq	call_hidden_result(%rip), %rdx
    movq	%rax, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    jmp	.LBB3_22
.LBB3_17:                               # %next.512
    leaq	8608(%r15), %rax
    movq	%rax, 32(%rsp)
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movq	160(%rsp), %rdx                 # 8-byte Reload
    movq	152(%rsp), %r8                  # 8-byte Reload
    movq	568(%rsp), %r9
    callq	asmx_llvm_contract
    movq	8608(%r15), %rcx
    movq	%rcx, %xmm0
    shrq	$56, %rcx
    cmpb	$37, 83(%rsp)                   # 1-byte Folded Reload
    movdqa	%xmm0, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm0, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    pandn	%xmm0, %xmm7
    por	%xmm3, %xmm7
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    pand	%xmm8, %xmm7
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm8
    por	%xmm7, %xmm8
    pand	.LCPI3_4(%rip), %xmm8
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm8, %xmm0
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
    movdqu	%xmm0, 8584(%r15)
    leaq	call_indirect_result(%rip), %rax
    leaq	call_result(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	136(%rsp), %r9                  # 8-byte Reload
.LBB3_22:                               # %bb.parameters
    callq	asmx_render
.LBB3_23:                               # %bb.parameters
    movq	%r15, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    movl	$1, 84(%rsp)                    # 4-byte Folded Spill
    cmpl	$-1, %eax
    je	.LBB3_43
# %bb.24:                               # %next.604
    movq	%rbx, 120(%rsp)                 # 8-byte Spill
    movq	%rsi, 168(%rsp)                 # 8-byte Spill
    movq	536(%rsp), %rax
    movb	$0, 2(%rax)
    cmpq	$0, 104(%rsp)                   # 8-byte Folded Reload
    je	.LBB3_39
# %bb.25:                               # %next.613.lr.ph
    movzbl	82(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm6
    movq	208(%rsp), %rax                 # 8-byte Reload
    addq	$16, %r14
    xorl	%esi, %esi
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI3_1(%rip), %xmm8           # xmm8 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_5(%rip), %xmm9           # xmm9 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB3_26
    .p2align	4
.LBB3_35:                               # %bb.native_parameter
                                        #   in Loop: Header=BB3_26 Depth=1
    leaq	8608(%r15), %rax
    movq	%rax, 32(%rsp)
    movq	%rbp, %rcx
    movq	160(%rsp), %rdx                 # 8-byte Reload
    movq	152(%rsp), %r8                  # 8-byte Reload
    movq	568(%rsp), %r9
    callq	asmx_llvm_contract
    movq	8616(%r15), %rcx
    movq	%rcx, %xmm1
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
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm2, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    andpd	%xmm7, %xmm5
    andpd	%xmm7, %xmm4
    packuswb	%xmm5, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	%xmm8, %xmm3
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    psrlq	$40, %xmm1
    psrlq	$48, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    pand	%xmm9, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm1              # xmm1 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm9, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    pand	%xmm10, %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8584(%r15)
    leaq	call_scalar_operand(%rip), %rdx
.LBB3_36:                               # %bb.render_parameter
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	%rdi, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB3_43
.LBB3_38:                               # %bb.next_parameter
                                        #   in Loop: Header=BB3_26 Depth=1
    incq	%rsi
    addq	$8, %r14
    movq	%r13, %rax
    addq	$8, %rax
    cmpq	%rsi, 104(%rsp)                 # 8-byte Folded Reload
    je	.LBB3_39
.LBB3_26:                               # %next.613
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %r13
    movq	(%rax), %rbx
    movq	(%r14), %rbp
    cmpb	$3, 160(%rsp)                   # 1-byte Folded Reload
    jne	.LBB3_29
# %bb.27:                               # %next.625
                                        #   in Loop: Header=BB3_26 Depth=1
    cmpq	$6, %rbp
    jbe	.LBB3_28
# %bb.37:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	552(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	536(%rsp), %r9
    callq	asmx_n64_argument
    testl	%eax, %eax
    je	.LBB3_38
    jmp	.LBB3_43
    .p2align	4
.LBB3_28:                               # %next.629
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	536(%rsp), %rax
    incb	2(%rax)
.LBB3_29:                               # %bb.ordinary
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	%rsi, %rax
    orq	120(%rsp), %rax                 # 8-byte Folded Reload
    je	.LBB3_30
# %bb.31:                               # %next.642
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	%r15, %rcx
    leaq	call_comma(%rip), %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    jmp	.LBB3_32
    .p2align	4
.LBB3_30:                               #   in Loop: Header=BB3_26 Depth=1
    movq	%r15, %rdi
.LBB3_32:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 224(%rsp)
    movzwl	%bx, %eax
    movzbl	224(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	232(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm7, %xmm0
    andpd	%xmm7, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, (%r12)
    cmpq	$13, %rbp
    jb	.LBB3_35
# %bb.33:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_26 Depth=1
    cmpb	$0, 82(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_35
# %bb.34:                               # %next.660
                                        #   in Loop: Header=BB3_26 Depth=1
    movq	%xmm6, 8584(%r15)
    leaq	call_wide_operand(%rip), %rdx
    jmp	.LBB3_36
.LBB3_39:                               # %bb.close
    leaq	call_close(%rip), %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 84(%rsp)                  # 4-byte Spill
    je	.LBB3_43
# %bb.40:                               # %bb.close
    cmpq	$6, 96(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_43
# %bb.41:                               # %next.724
    movq	168(%rsp), %rbx                 # 8-byte Reload
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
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
    movq	112(%rsp), %rsi                 # 8-byte Reload
    movq	%xmm0, (%rsi)
    leaq	call_temporary(%rip), %rdx
    movq	192(%rsp), %rdi                 # 8-byte Reload
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	96(%rsp), %r8                   # 8-byte Reload
    cmpq	$6, %r8
    jbe	.LBB3_42
# %bb.46:                               # %bb.receive_vector
    movq	560(%rsp), %rax
    movq	%rax, 64(%rsp)
    movq	552(%rsp), %rax
    movq	%rax, 56(%rsp)
    movq	536(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	528(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	$0, 32(%rsp)
    movq	%r8, %rcx
    movq	128(%rsp), %rdx                 # 8-byte Reload
    movq	%rdi, %r8
    movq	%rbx, %r9
    callq	asmx_receive_vector
    jmp	.LBB3_44
.LBB3_42:                               # %next.740
    movq	%rbx, 32(%rsp)
    movq	$0, 40(%rsp)
    movq	544(%rsp), %rcx
    movq	%rsi, %rdx
    movq	%rdi, %r9
    callq	asmx_render_cast
    movq	%rax, %rsi
    movq	128(%rsp), %rcx                 # 8-byte Reload
    movq	528(%rsp), %rdx
    movq	560(%rsp), %r8
    callq	asmx_write_register
    movl	$1, 84(%rsp)                    # 4-byte Folded Spill
    testq	%rax, %rax
    je	.LBB3_43
# %bb.45:                               # %next.761
    leaq	call_assign_result(%rip), %rdx
    movq	%rsi, %rcx
    movq	112(%rsp), %r8                  # 8-byte Reload
    movq	128(%rsp), %r9                  # 8-byte Reload
    callq	asmx_render
    movq	544(%rsp), %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 84(%rsp)                  # 4-byte Spill
    jmp	.LBB3_43
.LBB3_19:
    movl	$1, 84(%rsp)                    # 4-byte Folded Spill
.LBB3_43:                               # %common.ret
    movl	84(%rsp), %eax                  # 4-byte Reload
.LBB3_44:                               # %common.ret
    movaps	288(%rsp), %xmm6                # 16-byte Reload
    movaps	304(%rsp), %xmm7                # 16-byte Reload
    movaps	320(%rsp), %xmm8                # 16-byte Reload
    movaps	336(%rsp), %xmm9                # 16-byte Reload
    movaps	352(%rsp), %xmm10               # 16-byte Reload
    movaps	368(%rsp), %xmm11               # 16-byte Reload
    movaps	384(%rsp), %xmm12               # 16-byte Reload
    movaps	400(%rsp), %xmm13               # 16-byte Reload
    .seh_startepilogue
    addq	$424, %rsp                      # imm = 0x1A8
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
    .section	.rdata,"dr"
    .globl	call_result                     # @call_result
call_result:
    .asciz	"  %call.#0 = call #b#c @#s("

    .globl	call_void                       # @call_void
call_void:
    .asciz	"  call void @#s("

    .globl	call_indirect_result            # @call_indirect_result
call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("

    .globl	call_indirect_void              # @call_indirect_void
call_indirect_void:
    .asciz	"  call void #s("

    .globl	call_pointer                    # @call_pointer
call_pointer:
    .asciz	"%out.#0"

    .globl	call_temporary                  # @call_temporary
call_temporary:
    .asciz	"%call.#0"

    .globl	call_scalar_operand             # @call_scalar_operand
call_scalar_operand:
    .asciz	"#b#c %out.#0"

    .globl	call_wide_operand               # @call_wide_operand
call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"

    .globl	call_alloc_argument             # @call_alloc_argument
call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"

    .globl	call_alloc_result               # @call_alloc_result
call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"

    .globl	call_store_argument             # @call_store_argument
call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"

    .globl	call_hidden_result              # @call_hidden_result
call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"

    .globl	call_assign_result              # @call_assign_result
call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	call_comma                      # @call_comma
call_comma:
    .asciz	", "

    .globl	call_close                      # @call_close
call_close:
    .asciz	")\n"

