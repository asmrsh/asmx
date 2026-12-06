    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_other_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_other_register             # -- Begin function asmx_other_register
    .p2align	4
asmx_other_register:                    # @asmx_other_register
.seh_proc asmx_other_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rsi
    movzbl	(%rcx), %eax
    cmpq	$11, %rdx
    jbe	.LBB0_7
# %bb.1:                                # %bb.mips_register
    cmpb	$36, %al
    jne	.LBB0_22
# %bb.2:                                # %next.163
    leaq	loong_zero_register(%rip), %rdx
    movq	%rcx, %rbx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_11
# %bb.3:                                # %next.171
    movq	%rbx, %rcx
    incq	%rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_22
# %bb.4:                                # %next.180
    movq	(%rsi), %rax
    testq	%rax, %rax
    je	.LBB0_11
# %bb.5:                                # %next.180
    cmpq	$1, %rax
    je	.LBB0_22
# %bb.6:                                # %next.188
    cmpq	$16, %rax
    setb	%cl
    movq	%rax, %rdx
    andq	$-2, %rdx
    cmpq	$24, %rdx
    jmp	.LBB0_18
.LBB0_7:                                # %next.9
    cmpq	$8, %rdx
    je	.LBB0_13
# %bb.8:                                # %next.9
    cmpq	$9, %rdx
    jne	.LBB0_19
# %bb.9:                                # %bb.loong_register
    cmpb	$36, %al
    jne	.LBB0_22
# %bb.10:                               # %next.84
    leaq	loong_zero_register(%rip), %rdx
    movq	%rcx, %rbx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_26
.LBB0_11:                               # %bb.constant_zero
    testq	%rdi, %rdi
    jne	.LBB0_22
# %bb.12:
    leaq	other_zero(%rip), %rax
    jmp	.LBB0_23
.LBB0_13:                               # %bb.s390_register
    cmpb	$37, %al
    jne	.LBB0_22
# %bb.14:                               # %next.52
    cmpb	$114, 1(%rcx)
    jne	.LBB0_22
# %bb.15:                               # %next.58
    addq	$2, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_22
# %bb.16:                               # %next.67
    movq	(%rsi), %rax
    cmpq	$6, %rax
    ja	.LBB0_22
# %bb.17:                               # %next.73
    setne	%cl
    testb	$1, %dil
.LBB0_18:                               # %next.73
    sete	%dl
    orb	%cl, %dl
    je	.LBB0_22
    jmp	.LBB0_25
.LBB0_19:                               # %next.17
    xorl	%edx, %edx
    cmpb	$37, %al
    sete	%dl
    xorl	%eax, %eax
    cmpb	$114, (%rcx,%rdx)
    sete	%al
    addq	%rcx, %rax
    addq	%rdx, %rax
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_22
# %bb.20:                               # %next.36
    movq	(%rsi), %rax
    testq	%rax, %rax
    je	.LBB0_24
# %bb.21:                               # %next.40
    leaq	-13(%rax), %rcx
    cmpq	$-10, %rcx
    jae	.LBB0_25
.LBB0_22:                               # %bb.invalid
    xorl	%eax, %eax
.LBB0_23:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB0_24:
    xorl	%eax, %eax
.LBB0_25:                               # %bb.found
    leaq	common_registers(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    jmp	.LBB0_23
.LBB0_26:                               # %next.92
    movq	%rbx, %rcx
    movzbl	1(%rbx), %eax
    addq	$2, %rcx
    cmpl	$97, %eax
    je	.LBB0_33
# %bb.27:                               # %next.92
    cmpl	$116, %eax
    je	.LBB0_32
# %bb.28:                               # %next.92
    cmpl	$114, %eax
    jne	.LBB0_22
# %bb.29:                               # %next.108
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_22
# %bb.30:                               # %next.115
    movq	(%rsi), %rax
    testq	%rax, %rax
    je	.LBB0_11
# %bb.31:                               # %next.121
    leaq	-21(%rax), %rcx
    cmpq	$-17, %rcx
    jb	.LBB0_22
    jmp	.LBB0_25
.LBB0_32:                               # %bb.loong_temporary
    movq	%rsi, %rdx
    callq	asmx_literal
    jmp	.LBB0_22
.LBB0_33:                               # %bb.loong_argument
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_22
# %bb.34:                               # %next.136
    movq	(%rsi), %rax
    cmpq	$7, %rax
    ja	.LBB0_22
# %bb.35:                               # %next.142
    addq	$4, %rax
    jmp	.LBB0_25
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_other;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_other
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
    .globl	asmx_lower_other
    .p2align	4
asmx_lower_other:                       # @asmx_lower_other
.seh_proc asmx_lower_other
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
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	192(%rsp), %r12
    movq	(%r8), %rcx
    cmpq	$1, %r9
    je	.LBB1_6
# %bb.1:                                # %entry
    movq	%r8, %r15
    cmpq	$2, %r9
    jne	.LBB1_10
# %bb.2:                                # %bb.return_register
    cmpq	$11, %r12
    jbe	.LBB1_18
# %bb.3:                                # %bb.mips_return
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    leaq	mips_jr(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.4:                                # %next.505
    movq	8(%r15), %rbx
    leaq	mips_return_alias(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movl	$2, %r14d
    leaq	other_s390_return(%rip), %rdx
    testq	%rax, %rax
    jne	.LBB1_30
# %bb.5:                                # %next.515
    leaq	mips_return_reg(%rip), %rax
    jmp	.LBB1_22
.LBB1_6:                                # %bb.return_single
    cmpq	$12, %r12
    setae	%al
    cmpq	$8, %r12
    sete	%dl
    orb	%al, %dl
    jne	.LBB1_23
# %bb.7:                                # %next.452
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    cmpq	$9, %r12
    jne	.LBB1_28
# %bb.8:                                # %bb.loong_return_single
    leaq	other_loong_ret(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.9:
    movl	$2, %r14d
    leaq	other_loong_return(%rip), %rdx
    jmp	.LBB1_30
.LBB1_10:                               # %next.236
    movq	%r9, %rax
    andq	$-3, %rax
    cmpq	$4, %rax
    jne	.LBB1_23
# %bb.11:                               # %next.245
    movq	%r9, %rbx
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    cmpq	$8, %r12
    leaq	s390_codes(%rip), %rax
    leaq	ppc_codes(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpq	$9, %r12
    sete	%dil
    leaq	loong_codes(%rip), %rax
    cmovneq	%rdx, %rax
    cmpq	$12, %r12
    setae	%bpl
    leaq	mips_codes(%rip), %rdx
    cmovbq	%rax, %rdx
    movl	$24, %r8d
    movq	%rcx, 56(%rsp)                  # 8-byte Spill
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB1_23
# %bb.12:                               # %next.263
    movq	%rax, %r14
    movzbl	20(%rax), %r13d
    movq	8(%r15), %rcx
    movl	$1, %r9d
    movq	%r12, %rdx
    movq	%rsi, %r8
    callq	asmx_other_register
    testq	%rax, %rax
    je	.LBB1_23
# %bb.13:                               # %next.279
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB1_23
# %bb.14:                               # %next.287
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    orb	%dil, %bpl
    movq	24(%r15), %rdi
    cmpb	$105, %r13b
    jne	.LBB1_32
# %bb.15:                               # %bb.move_constant
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_23
# %bb.16:                               # %next.353
    testb	%bpl, %bpl
    je	.LBB1_45
# %bb.17:
    movq	40(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB1_46
.LBB1_18:                               # %next.474
    cmpq	$9, %r12
    jne	.LBB1_24
# %bb.19:                               # %bb.loong_return_register
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    leaq	other_loong_jr(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.20:                               # %next.532
    movq	8(%r15), %rbx
    leaq	other_loong_ra(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    movl	$2, %r14d
    leaq	other_loong_return(%rip), %rdx
    testq	%rax, %rax
    jne	.LBB1_30
# %bb.21:                               # %next.542
    leaq	other_loong_r1(%rip), %rax
.LBB1_22:                               # %next.542
    movq	%rbx, %rcx
    movq	%rdx, %rdi
    movq	%rax, %rdx
    callq	asmx_streq
    movq	%rdi, %rdx
    testq	%rax, %rax
    jne	.LBB1_30
    jmp	.LBB1_23
.LBB1_24:                               # %next.476
    cmpq	$8, %r12
    jne	.LBB1_23
# %bb.25:                               # %next.478
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    leaq	other_s390_br(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.26:                               # %next.486
    movq	8(%r15), %rcx
    leaq	other_s390_ret_reg(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.27:
    movl	$2, %r14d
    leaq	other_s390_return(%rip), %rdx
    jmp	.LBB1_30
.LBB1_28:                               # %next.454
    leaq	other_ppc_ret(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_23
# %bb.29:
    movl	$2, %r14d
    leaq	other_ppc_return(%rip), %rdx
.LBB1_30:                               # %common.ret.sink.split
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r14, %rax
    jmp	.LBB1_31
.LBB1_32:                               # %next.293
    movq	%rdi, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_other_register
    movq	%rax, %rdi
    xorl	%eax, %eax
    testq	%rdi, %rdi
    je	.LBB1_31
# %bb.33:                               # %next.303
    cmpb	$102, %r13b
    je	.LBB1_48
# %bb.34:                               # %next.303
    movzbl	%r13b, %eax
    cmpl	$109, %eax
    movq	40(%rsp), %rax                  # 8-byte Reload
    je	.LBB1_46
# %bb.35:                               # %next.311
    cmpq	$6, %rbx
    jne	.LBB1_23
# %bb.36:                               # %next.315
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_23
# %bb.37:                               # %next.323
    movq	40(%r15), %r15
    cmpb	$107, %r13b
    jne	.LBB1_51
# %bb.38:                               # %bb.binary_constant
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB1_23
# %bb.39:                               # %next.387
    movq	$-2048, %rax                    # imm = 0xF800
    addq	(%rsi), %rax
    cmpq	$-4096, %rax                    # imm = 0xF000
    jb	.LBB1_23
# %bb.40:                               # %next.398
    testb	%bpl, %bpl
    jne	.LBB1_53
# %bb.41:                               # %next.403
    cmpb	$48, 1(%rdi)
    jne	.LBB1_53
# %bb.42:                               # %next.409
    leaq	ppc_addi(%rip), %rdx
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_44
# %bb.43:                               # %next.417
    leaq	ppc_subi(%rip), %rdx
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_53
.LBB1_44:                               # %bb.zero_base
    leaq	other_zero(%rip), %r8
    jmp	.LBB1_54
.LBB1_45:                               # %bb.check_constant
    movq	$-2048, %rax                    # imm = 0xF800
    addq	(%rsi), %rax
    cmpq	$-4096, %rax                    # imm = 0xF000
    movq	40(%rsp), %rax                  # 8-byte Reload
    jb	.LBB1_23
.LBB1_46:                               # %bb.emit_move
    cmpq	$4, %rbx
    jne	.LBB1_23
# %bb.47:
    leaq	other_move(%rip), %rdx
    jmp	.LBB1_50
.LBB1_48:                               # %bb.inplace_binary
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	%rax, %r8
    cmpq	$4, %rbx
    jne	.LBB1_23
.LBB1_49:                               # %bb.emit_binary
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI1_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rdi, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI1_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rdi, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI1_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rdi
    pand	.LCPI1_4(%rip), %xmm1
    movd	%edi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 24(%rsi)
    leaq	other_binary(%rip), %rdx
    movq	%r8, %rdi
.LBB1_50:                               # %bb.emit
    addq	$8, %r14
    movd	%r14d, %xmm1
    movq	%r14, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm1, (%rsi)
    movq	%rdi, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI1_1(%rip), %xmm4           # xmm4 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm4
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm2, %xmm5                    # xmm5 = xmm2[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rdi, %rax
    shrq	$40, %rax
    movdqa	.LCPI1_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm4
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm4, %xmm0
    movq	%rdi, %rax
    shrq	$48, %rax
    movdqa	.LCPI1_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%eax, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rdi
    pand	.LCPI1_4(%rip), %xmm1
    movd	%edi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rsi)
    movl	$1, %r14d
    jmp	.LBB1_30
.LBB1_23:
    xorl	%eax, %eax
.LBB1_31:                               # %common.ret
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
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
.LBB1_51:                               # %next.329
    movq	%r15, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_other_register
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB1_31
# %bb.52:                               # %next.339
    cmpb	$114, %r13b
    movq	%rdi, %r8
    cmoveq	%rcx, %r8
    cmovneq	%rcx, %rdi
    jmp	.LBB1_55
.LBB1_53:
    movq	%rdi, %r8
.LBB1_54:                               # %bb.emit_binary
    movq	%r15, %rdi
.LBB1_55:                               # %bb.emit_binary
    movq	40(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB1_49
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	ppc_codes                       # @ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	loong_codes                     # @loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	s390_codes                      # @s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	mips_codes                      # @mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	common_registers                # @common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"

    .globl	other_move                      # @other_move
other_move:
    .asciz	"    #a #b, #c\n"

    .globl	other_binary                    # @other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	other_ppc_ret                   # @other_ppc_ret
other_ppc_ret:
    .asciz	"blr"

    .globl	other_ppc_return                # @other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"

    .globl	other_s390_br                   # @other_s390_br
other_s390_br:
    .asciz	"br"

    .globl	other_s390_ret_reg              # @other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"

    .globl	other_s390_return               # @other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"

    .globl	other_loong_ret                 # @other_loong_ret
other_loong_ret:
    .asciz	"ret"

    .globl	other_loong_jr                  # @other_loong_jr
other_loong_jr:
    .asciz	"jr"

    .globl	other_loong_ra                  # @other_loong_ra
other_loong_ra:
    .asciz	"$ra"

    .globl	other_loong_r1                  # @other_loong_r1
other_loong_r1:
    .asciz	"$r1"

    .globl	other_loong_return              # @other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"

    .globl	other_zero                      # @other_zero
other_zero:
    .asciz	"0"

    .globl	ppc_addi                        # @ppc_addi
ppc_addi:
    .asciz	"addi"

    .globl	ppc_subi                        # @ppc_subi
ppc_subi:
    .asciz	"subi"

    .globl	loong_zero_register             # @loong_zero_register
loong_zero_register:
    .asciz	"$zero"

    .globl	mips_jr                         # @mips_jr
mips_jr:
    .asciz	"jr"

    .globl	mips_return_alias               # @mips_return_alias
mips_return_alias:
    .asciz	"$ra"

    .globl	mips_return_reg                 # @mips_return_reg
mips_return_reg:
    .asciz	"$31"

