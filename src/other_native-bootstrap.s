    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_other_register             # -- Begin function asmx_other_register
    .p2align 4
    .type	asmx_other_register,@function
asmx_other_register:                    # @asmx_other_register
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
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movzbl	(%rdi), %eax
    cmpq	$11, %rsi
    jbe	.LBB0_7
# %bb.1:                                # %bb.mips_register
    cmpb	$36, %al
    jne	.LBB0_22
# %bb.2:                                # %next.163
    movq	loong_zero_register@GOTPCREL(%rip), %rsi
    movq	%rdi, %r15
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_11
# %bb.3:                                # %next.171
    movq	%r15, %rdi
    incq	%rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_22
# %bb.4:                                # %next.180
    movq	(%rbx), %rax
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
    cmpq	$8, %rsi
    je	.LBB0_13
# %bb.8:                                # %next.9
    cmpq	$9, %rsi
    jne	.LBB0_19
# %bb.9:                                # %bb.loong_register
    cmpb	$36, %al
    jne	.LBB0_22
# %bb.10:                               # %next.84
    movq	loong_zero_register@GOTPCREL(%rip), %rsi
    movq	%rdi, %r15
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_26
.LBB0_11:                               # %bb.constant_zero
    testq	%r14, %r14
    jne	.LBB0_22
# %bb.12:
    movq	other_zero@GOTPCREL(%rip), %rax
    jmp	.LBB0_23
.LBB0_13:                               # %bb.s390_register
    cmpb	$37, %al
    jne	.LBB0_22
# %bb.14:                               # %next.52
    cmpb	$114, 1(%rdi)
    jne	.LBB0_22
# %bb.15:                               # %next.58
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_22
# %bb.16:                               # %next.67
    movq	(%rbx), %rax
    cmpq	$6, %rax
    ja	.LBB0_22
# %bb.17:                               # %next.73
    setne	%cl
    testb	$1, %r14b
.LBB0_18:                               # %next.73
    sete	%dl
    orb	%cl, %dl
    je	.LBB0_22
    jmp	.LBB0_25
.LBB0_19:                               # %next.17
    xorl	%ecx, %ecx
    cmpb	$37, %al
    sete	%cl
    xorl	%eax, %eax
    cmpb	$114, (%rdi,%rcx)
    sete	%al
    addq	%rdi, %rax
    addq	%rcx, %rax
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_22
# %bb.20:                               # %next.36
    movq	(%rbx), %rax
    testq	%rax, %rax
    je	.LBB0_24
# %bb.21:                               # %next.40
    leaq	-13(%rax), %rcx
    cmpq	$-10, %rcx
    jae	.LBB0_25
.LBB0_22:                               # %bb.invalid
    xorl	%eax, %eax
.LBB0_23:                               # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB0_24:
    .cfi_def_cfa_offset 32
    xorl	%eax, %eax
.LBB0_25:                               # %bb.found
    shlq	$2, %rax
    addq	common_registers@GOTPCREL(%rip), %rax
    jmp	.LBB0_23
.LBB0_26:                               # %next.92
    movq	%r15, %rdi
    movzbl	1(%r15), %eax
    addq	$2, %rdi
    cmpl	$97, %eax
    je	.LBB0_33
# %bb.27:                               # %next.92
    cmpl	$116, %eax
    je	.LBB0_32
# %bb.28:                               # %next.92
    cmpl	$114, %eax
    jne	.LBB0_22
# %bb.29:                               # %next.108
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_22
# %bb.30:                               # %next.115
    movq	(%rbx), %rax
    testq	%rax, %rax
    je	.LBB0_11
# %bb.31:                               # %next.121
    leaq	-21(%rax), %rcx
    cmpq	$-17, %rcx
    jb	.LBB0_22
    jmp	.LBB0_25
.LBB0_32:                               # %bb.loong_temporary
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    jmp	.LBB0_22
.LBB0_33:                               # %bb.loong_argument
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_22
# %bb.34:                               # %next.136
    movq	(%rbx), %rax
    cmpq	$7, %rax
    ja	.LBB0_22
# %bb.35:                               # %next.142
    addq	$4, %rax
    jmp	.LBB0_25
.Lfunc_end0:
    .size	asmx_other_register, .Lfunc_end0-asmx_other_register
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .p2align 4
    .type	asmx_lower_other,@function
asmx_lower_other:                       # @asmx_lower_other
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    cmpq	$1, %rcx
    je	.LBB1_6
# %bb.1:                                # %entry
    movq	%rdx, %r13
    cmpq	$2, %rcx
    jne	.LBB1_10
# %bb.2:                                # %bb.return_register
    cmpq	$11, %r8
    jbe	.LBB1_13
# %bb.3:                                # %bb.mips_return
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    movq	mips_jr@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.4:                                # %next.505
    movq	8(%r13), %r15
    movq	mips_return_alias@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r14d
    movq	other_s390_return@GOTPCREL(%rip), %rsi
    testq	%rax, %rax
    jne	.LBB1_25
# %bb.5:                                # %next.515
    movq	mips_return_reg@GOTPCREL(%rip), %rax
    jmp	.LBB1_17
.LBB1_6:                                # %bb.return_single
    cmpq	$12, %r8
    setae	%al
    cmpq	$8, %r8
    sete	%cl
    orb	%al, %cl
    jne	.LBB1_18
# %bb.7:                                # %next.452
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    cmpq	$9, %r8
    jne	.LBB1_23
# %bb.8:                                # %bb.loong_return_single
    movq	other_loong_ret@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.9:
    movl	$2, %r14d
    movq	other_loong_return@GOTPCREL(%rip), %rsi
    jmp	.LBB1_25
.LBB1_10:                               # %next.236
    movq	%rcx, %rax
    andq	$-3, %rax
    cmpq	$4, %rax
    jne	.LBB1_18
# %bb.11:                               # %next.245
    cmpq	$8, %r8
    jne	.LBB1_27
# %bb.12:                               # %next.245
    movq	s390_codes@GOTPCREL(%rip), %rsi
    jmp	.LBB1_28
.LBB1_13:                               # %next.474
    cmpq	$9, %r8
    jne	.LBB1_19
# %bb.14:                               # %bb.loong_return_register
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    movq	other_loong_jr@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.15:                               # %next.532
    movq	8(%r13), %r15
    movq	other_loong_ra@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r14d
    movq	other_loong_return@GOTPCREL(%rip), %rsi
    testq	%rax, %rax
    jne	.LBB1_25
# %bb.16:                               # %next.542
    movq	other_loong_r1@GOTPCREL(%rip), %rax
.LBB1_17:                               # %next.542
    movq	%r15, %rdi
    movq	%rsi, %r15
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    movq	%r15, %rsi
    testq	%rax, %rax
    jne	.LBB1_25
    jmp	.LBB1_18
.LBB1_19:                               # %next.476
    cmpq	$8, %r8
    jne	.LBB1_18
# %bb.20:                               # %next.478
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    movq	other_s390_br@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.21:                               # %next.486
    movq	8(%r13), %rdi
    movq	other_s390_ret_reg@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.22:
    movl	$2, %r14d
    movq	other_s390_return@GOTPCREL(%rip), %rsi
    jmp	.LBB1_25
.LBB1_23:                               # %next.454
    movq	other_ppc_ret@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.24:
    movl	$2, %r14d
    movq	other_ppc_return@GOTPCREL(%rip), %rsi
.LBB1_25:                               # %common.ret.sink.split
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rax
    jmp	.LBB1_26
.LBB1_27:
    movq	ppc_codes@GOTPCREL(%rip), %rsi
.LBB1_28:                               # %next.245
    cmpq	$9, %r8
    sete	%r12b
    jne	.LBB1_30
# %bb.29:                               # %next.245
    movq	loong_codes@GOTPCREL(%rip), %rsi
.LBB1_30:                               # %next.245
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    movq	%r8, %r15
    cmpq	$12, %r8
    setae	%bpl
    jb	.LBB1_32
# %bb.31:                               # %next.245
    movq	mips_codes@GOTPCREL(%rip), %rsi
.LBB1_32:                               # %next.245
    movl	$24, %edx
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.33:                               # %next.263
    movq	%rax, %r14
    movzbl	20(%rax), %eax
    movb	%al, 7(%rsp)                    # 1-byte Spill
    movq	8(%r13), %rdi
    movl	$1, %ecx
    movq	%r15, %rsi
    movq	%rbx, %rdx
    callq	asmx_other_register@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.34:                               # %next.279
    movq	16(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB1_18
# %bb.35:                               # %next.287
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    orb	%r12b, %bpl
    movq	24(%r13), %r12
    cmpb	$105, 7(%rsp)                   # 1-byte Folded Reload
    jne	.LBB1_39
# %bb.36:                               # %bb.move_constant
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.37:                               # %next.353
    testb	%bpl, %bpl
    je	.LBB1_52
# %bb.38:
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB1_53
.LBB1_39:                               # %next.293
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_other_register@PLT
    movq	%rax, %r12
    xorl	%eax, %eax
    testq	%r12, %r12
    je	.LBB1_26
# %bb.40:                               # %next.303
    movzbl	7(%rsp), %edx                   # 1-byte Folded Reload
    cmpb	$102, %dl
    je	.LBB1_55
# %bb.41:                               # %next.303
    movzbl	%dl, %eax
    cmpl	$109, %eax
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    je	.LBB1_53
# %bb.42:                               # %next.311
    cmpq	$6, %rcx
    jne	.LBB1_18
# %bb.43:                               # %next.315
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_18
# %bb.44:                               # %next.323
    movq	40(%r13), %r13
    cmpb	$107, %dl
    jne	.LBB1_58
# %bb.45:                               # %bb.binary_constant
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_18
# %bb.46:                               # %next.387
    movq	$-2048, %rax                    # imm = 0xF800
    addq	(%rbx), %rax
    cmpq	$-4096, %rax                    # imm = 0xF000
    jb	.LBB1_18
# %bb.47:                               # %next.398
    testb	%bpl, %bpl
    jne	.LBB1_60
# %bb.48:                               # %next.403
    cmpb	$48, 1(%r12)
    jne	.LBB1_60
# %bb.49:                               # %next.409
    movq	ppc_addi@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_51
# %bb.50:                               # %next.417
    movq	ppc_subi@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_60
.LBB1_51:                               # %bb.zero_base
    movq	other_zero@GOTPCREL(%rip), %rdx
    jmp	.LBB1_61
.LBB1_52:                               # %bb.check_constant
    movq	$-2048, %rax                    # imm = 0xF800
    addq	(%rbx), %rax
    cmpq	$-4096, %rax                    # imm = 0xF000
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jb	.LBB1_18
.LBB1_53:                               # %bb.emit_move
    cmpq	$4, %rcx
    jne	.LBB1_18
# %bb.54:
    movq	other_move@GOTPCREL(%rip), %rsi
    jmp	.LBB1_57
.LBB1_55:                               # %bb.inplace_binary
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	%rax, %rdx
    cmpq	$4, 24(%rsp)                    # 8-byte Folded Reload
    jne	.LBB1_18
.LBB1_56:                               # %bb.emit_binary
    movq	%r12, %xmm1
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
    movq	%r12, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI1_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%r12, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI1_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %r12
    pand	.LCPI1_4(%rip), %xmm1
    movd	%r12d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 24(%rbx)
    movq	other_binary@GOTPCREL(%rip), %rsi
    movq	%rdx, %r12
.LBB1_57:                               # %bb.emit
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
    movdqu	%xmm1, (%rbx)
    movq	%r12, %xmm2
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
    movq	%r12, %rax
    shrq	$40, %rax
    movdqa	.LCPI1_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm4
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm4, %xmm0
    movq	%r12, %rax
    shrq	$48, %rax
    movdqa	.LCPI1_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%eax, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %r12
    pand	.LCPI1_4(%rip), %xmm1
    movd	%r12d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rbx)
    movl	$1, %r14d
    jmp	.LBB1_25
.LBB1_18:
    xorl	%eax, %eax
.LBB1_26:                               # %common.ret
    addq	$40, %rsp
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
.LBB1_58:                               # %next.329
    .cfi_def_cfa_offset 96
    movq	%r13, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_other_register@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	.LBB1_26
# %bb.59:                               # %next.339
    cmpb	$114, 7(%rsp)                   # 1-byte Folded Reload
    movq	%r12, %rdx
    cmoveq	%rcx, %rdx
    cmovneq	%rcx, %r12
    jmp	.LBB1_62
.LBB1_60:
    movq	%r12, %rdx
.LBB1_61:                               # %bb.emit_binary
    movq	%r13, %r12
.LBB1_62:                               # %bb.emit_binary
    movq	8(%rsp), %rax                   # 8-byte Reload
    jmp	.LBB1_56
.Lfunc_end1:
    .size	asmx_lower_other, .Lfunc_end1-asmx_lower_other
    .cfi_endproc
                                        # -- End function
    .type	ppc_codes,@object               # @ppc_codes
    .section	.rodata,"a",@progbits
    .globl	ppc_codes
ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	ppc_codes, 384

    .type	loong_codes,@object             # @loong_codes
    .globl	loong_codes
loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	loong_codes, 432

    .type	s390_codes,@object              # @s390_codes
    .globl	s390_codes
s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	s390_codes, 408

    .type	mips_codes,@object              # @mips_codes
    .globl	mips_codes
mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	mips_codes, 528

    .type	common_registers,@object        # @common_registers
    .globl	common_registers
common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"
    .size	common_registers, 128

    .type	other_move,@object              # @other_move
    .globl	other_move
other_move:
    .asciz	"    #a #b, #c\n"
    .size	other_move, 15

    .type	other_binary,@object            # @other_binary
    .globl	other_binary
other_binary:
    .asciz	"    #a #b, #c, #d\n"
    .size	other_binary, 19

    .type	other_ppc_ret,@object           # @other_ppc_ret
    .globl	other_ppc_ret
other_ppc_ret:
    .asciz	"blr"
    .size	other_ppc_ret, 4

    .type	other_ppc_return,@object        # @other_ppc_return
    .globl	other_ppc_return
other_ppc_return:
    .asciz	"    ret r3\n"
    .size	other_ppc_return, 12

    .type	other_s390_br,@object           # @other_s390_br
    .globl	other_s390_br
other_s390_br:
    .asciz	"br"
    .size	other_s390_br, 3

    .type	other_s390_ret_reg,@object      # @other_s390_ret_reg
    .globl	other_s390_ret_reg
other_s390_ret_reg:
    .asciz	"%r14"
    .size	other_s390_ret_reg, 5

    .type	other_s390_return,@object       # @other_s390_return
    .globl	other_s390_return
other_s390_return:
    .asciz	"    ret r2\n"
    .size	other_s390_return, 12

    .type	other_loong_ret,@object         # @other_loong_ret
    .globl	other_loong_ret
other_loong_ret:
    .asciz	"ret"
    .size	other_loong_ret, 4

    .type	other_loong_jr,@object          # @other_loong_jr
    .globl	other_loong_jr
other_loong_jr:
    .asciz	"jr"
    .size	other_loong_jr, 3

    .type	other_loong_ra,@object          # @other_loong_ra
    .globl	other_loong_ra
other_loong_ra:
    .asciz	"$ra"
    .size	other_loong_ra, 4

    .type	other_loong_r1,@object          # @other_loong_r1
    .globl	other_loong_r1
other_loong_r1:
    .asciz	"$r1"
    .size	other_loong_r1, 4

    .type	other_loong_return,@object      # @other_loong_return
    .globl	other_loong_return
other_loong_return:
    .asciz	"    ret r4\n"
    .size	other_loong_return, 12

    .type	other_zero,@object              # @other_zero
    .globl	other_zero
other_zero:
    .asciz	"0"
    .size	other_zero, 2

    .type	ppc_addi,@object                # @ppc_addi
    .globl	ppc_addi
ppc_addi:
    .asciz	"addi"
    .size	ppc_addi, 5

    .type	ppc_subi,@object                # @ppc_subi
    .globl	ppc_subi
ppc_subi:
    .asciz	"subi"
    .size	ppc_subi, 5

    .type	loong_zero_register,@object     # @loong_zero_register
    .globl	loong_zero_register
loong_zero_register:
    .asciz	"$zero"
    .size	loong_zero_register, 6

    .type	mips_jr,@object                 # @mips_jr
    .globl	mips_jr
mips_jr:
    .asciz	"jr"
    .size	mips_jr, 3

    .type	mips_return_alias,@object       # @mips_return_alias
    .globl	mips_return_alias
mips_return_alias:
    .asciz	"$ra"
    .size	mips_return_alias, 4

    .type	mips_return_reg,@object         # @mips_return_reg
    .globl	mips_return_reg
mips_return_reg:
    .asciz	"$31"
    .size	mips_return_reg, 4

    .section	".note.GNU-stack","",@progbits
