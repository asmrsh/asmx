    .att_syntax
    .file	"<stdin>"
    .text
    .globl	integer_lookup                  # -- Begin function integer_lookup
    .type	integer_lookup,@function
integer_lookup:                         # @integer_lookup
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
    cmpb	$0, (%rdi)
    je	.LBB0_4
# %bb.1:                                # %next.5.preheader
    movq	%rsi, %r14
    movq	%rdi, %rbx
    .p2align	4
.LBB0_2:                                # %next.5
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.12
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, 17(%rbx)
    leaq	17(%rbx), %rbx
    jne	.LBB0_2
.LBB0_4:
    xorl	%ebx, %ebx
.LBB0_5:                                # %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	integer_lookup, .Lfunc_end0-integer_lookup
    .cfi_endproc
                                        # -- End function
    .globl	integer_comma                   # -- Begin function integer_comma
    .type	integer_comma,@function
integer_comma:                          # @integer_comma
# %bb.0:                                # %entry
    movq	(%rsi,%rdi), %rcx
    xorl	%eax, %eax
    cmpb	$44, (%rcx)
    sete	%al
    retq
.Lfunc_end1:
    .size	integer_comma, .Lfunc_end1-integer_comma
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	arm_integer,@function
arm_integer:                            # @arm_integer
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
    movzbl	16(%r8), %ebp
    cmpb	$5, %bpl
    setne	%al
    cmpb	$8, %bpl
    setb	%r14b
    andb	%al, %r14b
    movl	%r14d, %eax
    xorb	$1, %al
    movzbl	%al, %eax
    leaq	6(,%rax,2), %rax
    cmpq	%rax, %rcx
    jne	.LBB2_7
# %bb.1:                                # %next.51
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_7
# %bb.2:                                # %next.57
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_7
# %bb.3:                                # %next.63
    movq	8(%rdx), %rax
    movzbl	(%rax), %ebx
    leal	-121(%rbx), %ecx
    cmpb	$-2, %cl
    jb	.LBB2_7
# %bb.9:                                # %next.76
    cmpb	$3, %bpl
    setne	%cl
    cmpb	$6, %bpl
    setb	%r9b
    testb	%cl, %r9b
    jne	.LBB2_12
# %bb.10:                               # %next.76
    cmpb	$119, %bl
    je	.LBB2_7
.LBB2_12:                               # %next.88
    movq	%rdx, %r13
    movq	%r8, %r15
    movq	%rdi, 24(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%rsi, %rdx
    movq	%rbx, %rsi
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB2_7
# %bb.13:                               # %next.97
    cmpb	$48, (%rax)
    jne	.LBB2_17
# %bb.14:                               # %bb.ignore
    movq	24(%rsp), %rax                  # 8-byte Reload
    movb	$0, (%rax)
.LBB2_15:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB2_8
.LBB2_17:                               # %next.103
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    cmpb	$6, %bpl
    movl	$119, %r12d
    cmovbq	%rbx, %r12
    movq	24(%r13), %rdi
    movq	%r12, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB2_7
# %bb.18:                               # %next.117
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	40(%r13), %rdi
    movq	%r12, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB2_7
# %bb.19:                               # %next.128
    testb	%r14b, %r14b
    je	.LBB2_23
# %bb.20:
    movq	risc_integer_zero@GOTPCREL(%rip), %r12
    jmp	.LBB2_25
.LBB2_23:                               # %next.131
    movq	48(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_7
# %bb.24:                               # %next.137
    movq	56(%r13), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rax, %r14
    callq	asmx_arm_register@PLT
    movq	%rax, %r12
    movq	%r14, %rax
    testq	%r12, %r12
    je	.LBB2_7
.LBB2_25:                               # %bb.operands
    addq	$8, %r15
    movq	32(%rsp), %rdx                  # 8-byte Reload
    movd	%edx, %xmm0
    movq	%rdx, %xmm1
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
    movq	8(%rsp), %r13                   # 8-byte Reload
    movdqu	%xmm0, 8(%r13)
    cmpb	$5, %bpl
    ja	.LBB2_28
# %bb.26:                               # %bb.operands
    cmpb	$119, %bl
    je	.LBB2_28
# %bb.27:
    movq	24(%rsp), %rdi                  # 8-byte Reload
    jmp	.LBB2_33
.LBB2_7:
    xorl	%eax, %eax
.LBB2_8:                                # %common.ret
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
.LBB2_28:                               # %next.171
    .cfi_def_cfa_offset 96
    cmpb	$2, %bpl
    sete	%al
    movzbl	%bpl, %edx
    cmpb	$7, %bpl
    movl	$6, %esi
    cmovael	%edx, %esi
    andb	$1, %sil
    orb	%al, %sil
    movq	24(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB2_31
# %bb.29:                               # %next.171
    movq	risc_integer_low_words@GOTPCREL(%rip), %rsi
    jmp	.LBB2_32
.LBB2_31:
    movq	risc_integer_signed_words@GOTPCREL(%rip), %rsi
.LBB2_32:                               # %next.171
    movq	8(%rsp), %r13                   # 8-byte Reload
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	risc_integer_left@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	risc_integer_right@GOTPCREL(%rip), %xmm1 # xmm1 = mem[0],zero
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
    movdqu	%xmm0, 8(%r13)
.LBB2_33:                               # %bb.arithmetic
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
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
    movq	%xmm0, (%r13)
    cmpb	$3, %bpl
    jbe	.LBB2_35
# %bb.34:                               # %bb.multiply
    movq	risc_integer_product@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r13)
    movq	risc_integer_post_product@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB2_38
.LBB2_35:                               # %next.200
    jne	.LBB2_37
# %bb.36:                               # %bb.high
    movq	risc_integer_alu@GOTPCREL(%rip), %rsi
    jmp	.LBB2_40
.LBB2_37:                               # %next.202
    movq	risc_integer_divisor@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	risc_integer_alu@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	16(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	risc_integer_arm_div@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rdx
    movq	%r13, %rcx
.LBB2_38:                               # %bb.narrow
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$119, %ebx
    jne	.LBB2_8
# %bb.39:                               # %next.265
    movq	risc_integer_word@GOTPCREL(%rip), %rsi
.LBB2_40:                               # %common.ret
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    jmp	.LBB2_15
.Lfunc_end2:
    .size	arm_integer, .Lfunc_end2-arm_integer
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	rv_integer,@function
rv_integer:                             # @rv_integer
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$6, %rcx
    jne	.LBB3_7
# %bb.1:                                # %next.290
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_16
# %bb.2:                                # %next.296
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_16
# %bb.3:                                # %next.302
    movq	%r8, %r13
    movq	%rdi, %r14
    movq	%r9, %r12
    movq	%rsi, %rbx
    movq	%rdx, %rbp
    movq	8(%rdx), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.4:                                # %next.309
    cmpb	$48, (%rax)
    jne	.LBB3_11
# %bb.5:                                # %bb.ignore
    movb	$0, (%r14)
.LBB3_6:
    movl	$1, %eax
    jmp	.LBB3_17
.LBB3_7:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB3_11:                               # %next.315
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	24(%rbp), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.12:                               # %next.322
    movq	%rax, %r15
    movq	40(%rbp), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB3_16
# %bb.13:                               # %next.329
    movq	%r13, %r8
    movzbl	16(%r13), %ebp
    leal	-3(%rbp), %ecx
    xorl	%r13d, %r13d
    cmpb	$2, %cl
    setb	%dl
    movq	%r12, %rcx
    testb	%dl, %cl
    je	.LBB3_18
.LBB3_16:
    xorl	%eax, %eax
.LBB3_17:
    addq	$24, %rsp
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB3_18:                               # %next.340
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movb	%dl, %r13b
    addq	$8, %r8
    orq	%rcx, %r13
    je	.LBB3_21
# %bb.19:                               # %next.347
    testb	$1, %bpl
    movq	%rbx, %rcx
    jne	.LBB3_22
# %bb.20:                               # %next.347
    movq	risc_integer_signed_words@GOTPCREL(%rip), %rsi
    jmp	.LBB3_23
.LBB3_21:
    movq	%rbx, %rdx
    movq	%r14, %rdi
    jmp	.LBB3_26
.LBB3_22:
    movq	risc_integer_low_words@GOTPCREL(%rip), %rsi
.LBB3_23:                               # %next.347
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    cmpb	$7, %bpl
    jne	.LBB3_25
# %bb.24:                               # %next.347
    movq	risc_integer_mixed_words@GOTPCREL(%rip), %rsi
.LBB3_25:                               # %next.347
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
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
    movdqu	%xmm0, 8(%rcx)
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdx
    movq	%rax, %rdi
    movq	risc_integer_left@GOTPCREL(%rip), %r15
    movq	risc_integer_right@GOTPCREL(%rip), %rax
    movq	%r12, %rcx
    movq	16(%rsp), %r8                   # 8-byte Reload
.LBB3_26:                               # %bb.arithmetic
    movd	%r8d, %xmm1
    movq	%r8, %xmm0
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
    cmpb	$5, %bpl
    setb	%al
    testb	$1, %cl
    sete	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    jne	.LBB3_30
# %bb.27:                               # %next.394
    movq	risc_integer_alu@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%r13, %r13
    je	.LBB3_17
# %bb.28:                               # %next.406
    testq	%r12, %r12
    jne	.LBB3_31
# %bb.29:                               # %next.406
    movq	risc_integer_sign_word@GOTPCREL(%rip), %rsi
    jmp	.LBB3_32
.LBB3_30:                               # %bb.product32
    movq	risc_integer_product@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	risc_integer_rv_high32@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    callq	asmx_render@PLT
    jmp	.LBB3_6
.LBB3_31:
    movq	risc_integer_word@GOTPCREL(%rip), %rsi
.LBB3_32:                               # %next.406
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    jmp	.LBB3_6
.Lfunc_end3:
    .size	rv_integer, .Lfunc_end3-rv_integer
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_risc_integer         # -- Begin function asmx_lower_risc_integer
    .type	asmx_lower_risc_integer,@function
asmx_lower_risc_integer:                # @asmx_lower_risc_integer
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r13
    movq	%rcx, (%rsp)                    # 8-byte Spill
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %r12
    cmpq	$2, %r8
    jne	.LBB4_1
# %bb.2:                                # %entry
    movq	risc_integer_arm@GOTPCREL(%rip), %rbp
    jmp	.LBB4_3
.LBB4_1:
    movq	risc_integer_rv@GOTPCREL(%rip), %rbp
.LBB4_3:                                # %entry
    movq	(%r14), %rbx
    cmpb	$0, (%rbp)
    je	.LBB4_6
    .p2align	4
.LBB4_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_8
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB4_4 Depth=1
    cmpb	$0, 17(%rbp)
    leaq	17(%rbp), %rbp
    jne	.LBB4_4
    jmp	.LBB4_6
.LBB4_8:                                # %integer_lookup.exit
    testq	%rbp, %rbp
    je	.LBB4_6
# %bb.9:                                # %next.467
    cmpq	$2, %r13
    jne	.LBB4_12
# %bb.10:                               # %bb.lower_arm
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	%rbp, %r8
    addq	$8, %rsp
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
    jmp	arm_integer@PLT                 # TAILCALL
.LBB4_6:                                # %bb.extra
    .cfi_def_cfa_offset 64
    cmpq	$2, %r13
    jne	.LBB4_7
# %bb.11:                               # %common.ret
    xorl	%eax, %eax
    addq	$8, %rsp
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
.LBB4_7:                                # %next.501
    .cfi_def_cfa_offset 64
    xorl	%r9d, %r9d
    cmpq	$11, %r13
    sete	%r9b
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	%rbx, %r8
    addq	$8, %rsp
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
    jmp	risc_rv_extra@PLT               # TAILCALL
.LBB4_12:                               # %next.469
    .cfi_def_cfa_offset 64
    xorl	%r9d, %r9d
    cmpq	$11, %r13
    sete	%r9b
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	%rbp, %r8
    addq	$8, %rsp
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
    jmp	rv_integer@PLT                  # TAILCALL
.Lfunc_end4:
    .size	asmx_lower_risc_integer, .Lfunc_end4-asmx_lower_risc_integer
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	risc_rv_extra,@function
risc_rv_extra:                          # @risc_rv_extra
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
    xorl	%ebp, %ebp
    cmpq	$4, %rcx
    sete	%r15b
    movq	%rcx, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB5_6
# %bb.1:                                # %next.534
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_6
# %bb.2:                                # %next.540
    movq	%r8, %r12
    movq	%rcx, %r13
    movq	%r9, 24(%rsp)                   # 8-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, %r14
    movq	8(%rdx), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB5_6
# %bb.3:                                # %next.547
    movq	%rax, %rbx
    movb	%r15b, %bpl
    movzbl	(%rax), %eax
    movb	%al, 7(%rsp)                    # 1-byte Spill
    movq	risc_rv_comparisons@GOTPCREL(%rip), %r15
    .p2align	4
.LBB5_4:                                # %next.5.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_9
# %bb.5:                                # %next.12.i
                                        #   in Loop: Header=BB5_4 Depth=1
    cmpb	$0, 17(%r15)
    leaq	17(%r15), %r15
    jne	.LBB5_4
    jmp	.LBB5_17
.LBB5_9:                                # %integer_lookup.exit
    testq	%r15, %r15
    je	.LBB5_17
# %bb.10:                               # %next.559
    movzbl	16(%r15), %r12d
    movl	%r12d, %r13d
    andl	$4, %r13d
    movl	%r13d, %eax
    shrl	$2, %eax
    cmpl	%ebp, %eax
    jne	.LBB5_6
# %bb.11:                               # %next.576
    movq	24(%r14), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB5_6
# %bb.12:                               # %next.583
    testq	%r13, %r13
    jne	.LBB5_28
# %bb.13:                               # %next.586
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    movq	8(%rsp), %rsi                   # 8-byte Reload
    jne	.LBB5_6
# %bb.14:                               # %next.592
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	40(%r14), %rdi
    testb	$2, %r12b
    jne	.LBB5_34
# %bb.15:                               # %next.596
    callq	asmx_rv_register@PLT
    movq	%rax, %r14
    testq	%rax, %rax
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %rax                  # 8-byte Reload
    jne	.LBB5_29
    jmp	.LBB5_6
.LBB5_17:                               # %bb.upper_immediate
    cmpq	$4, %r13
    jne	.LBB5_6
# %bb.18:                               # %next.676
    movq	risc_rv_lui_name@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_6
# %bb.19:                               # %next.684
    movq	24(%r14), %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_6
# %bb.20:                               # %next.693
    cmpb	$48, 7(%rsp)                    # 1-byte Folded Reload
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rbp                  # 8-byte Reload
    je	.LBB5_30
# %bb.21:                               # %next.695
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	(%rax), %rcx
    movq	%rcx, %xmm0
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
    movq	%rcx, %rdx
    shrq	$28, %rdx
    movdqa	.LCPI5_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    movq	%rcx, %rdx
    shrq	$36, %rdx
    movdqa	.LCPI5_3(%rip), %xmm0           # xmm0 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    shrq	$44, %rcx
    pand	.LCPI5_4(%rip), %xmm0
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, (%rax)
    testq	%rbp, %rbp
    jne	.LBB5_31
# %bb.22:                               # %next.695
    movq	risc_rv_lui_sign@GOTPCREL(%rip), %rsi
    jmp	.LBB5_32
.LBB5_28:
    movq	risc_rv_zero@GOTPCREL(%rip), %r14
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
.LBB5_29:                               # %bb.compare
    cmpb	$48, 7(%rsp)                    # 1-byte Folded Reload
    jne	.LBB5_36
.LBB5_30:                               # %bb.noop
    movb	$0, (%rdi)
    jmp	.LBB5_44
.LBB5_31:
    movq	risc_rv_lui_word@GOTPCREL(%rip), %rsi
.LBB5_32:                               # %next.695
    movq	8(%rsp), %rdx                   # 8-byte Reload
    jmp	.LBB5_43
.LBB5_34:                               # %bb.constant
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_6
# %bb.35:                               # %next.608
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	(%rdx), %rax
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
    movq	%xmm0, (%rdx)
    leaq	128(%rdx), %r14
    movq	risc_rv_immediate@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %rax                  # 8-byte Reload
    cmpb	$48, 7(%rsp)                    # 1-byte Folded Reload
    je	.LBB5_30
.LBB5_36:                               # %next.630
    addq	$8, %r15
    testq	%rcx, %rcx
    je	.LBB5_39
# %bb.37:                               # %next.632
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movq	8(%rsp), %rax                   # 8-byte Reload
    movdqu	%xmm0, 8(%rax)
    testb	$1, %r12b
    jne	.LBB5_40
# %bb.38:                               # %next.632
    movq	risc_integer_low_words@GOTPCREL(%rip), %rsi
    jmp	.LBB5_41
.LBB5_6:
    xorl	%eax, %eax
.LBB5_45:                               # %common.ret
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
.LBB5_39:
    .cfi_def_cfa_offset 96
    movq	8(%rsp), %rdx                   # 8-byte Reload
    jmp	.LBB5_42
.LBB5_40:
    movq	risc_integer_signed_words@GOTPCREL(%rip), %rsi
.LBB5_41:                               # %next.632
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rdx
    movq	%rax, %rdi
    movq	risc_integer_right@GOTPCREL(%rip), %r14
    movq	risc_integer_left@GOTPCREL(%rip), %rax
.LBB5_42:                               # %bb.emit
    movd	%r15d, %xmm1
    movq	%r15, %xmm0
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
    movdqu	%xmm1, (%rdx)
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
    movq	%xmm1, 16(%rdx)
    movq	risc_rv_comparison@GOTPCREL(%rip), %rsi
.LBB5_43:                               # %common.ret
    movq	%rbx, %rcx
    callq	asmx_render@PLT
.LBB5_44:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_45
.Lfunc_end5:
    .size	risc_rv_extra, .Lfunc_end5-risc_rv_extra
    .cfi_endproc
                                        # -- End function
    .type	risc_integer_arm,@object        # @risc_integer_arm
    .section	.rodata,"a",@progbits
    .globl	risc_integer_arm
risc_integer_arm:
    .asciz	"udiv\000\000\000\000udiv\000\000\000\000\001sdiv\000\000\000\000sdiv\000\000\000\000\002umulh\000\000\000umulhi\000\000\003smulh\000\000\000smulhi\000\000\003mneg\000\000\000\000sub\000\000\000\000\000\004madd\000\000\000\000add\000\000\000\000\000\005msub\000\000\000\000sub\000\000\000\000\000\005umull\000\000\000add\000\000\000\000\000\006smull\000\000\000add\000\000\000\000\000\007umaddl\000\000add\000\000\000\000\000\bsmaddl\000\000add\000\000\000\000\000\tumsubl\000\000sub\000\000\000\000\000\bsmsubl\000\000sub\000\000\000\000\000\t"
    .size	risc_integer_arm, 222

    .type	risc_integer_rv,@object         # @risc_integer_rv
    .globl	risc_integer_rv
risc_integer_rv:
    .asciz	"divu\000\000\000\000udiv\000\000\000\000\001div\000\000\000\000\000sdiv\000\000\000\000\002remu\000\000\000\000urem\000\000\000\000\001rem\000\000\000\000\000srem\000\000\000\000\002divuw\000\000\000udiv\000\000\000\000\003divw\000\000\000\000sdiv\000\000\000\000\004remuw\000\000\000urem\000\000\000\000\003remw\000\000\000\000srem\000\000\000\000\004mulhu\000\000\000umulhi\000\000\005mulh\000\000\000\000smulhi\000\000\006mulhsu\000\000sumulhi\000\007"
    .size	risc_integer_rv, 188

    .type	risc_integer_zero,@object       # @risc_integer_zero
    .globl	risc_integer_zero
risc_integer_zero:
    .asciz	"0"
    .size	risc_integer_zero, 2

    .type	risc_integer_left,@object       # @risc_integer_left
    .globl	risc_integer_left
risc_integer_left:
    .asciz	"__asmx_int_left"
    .size	risc_integer_left, 16

    .type	risc_integer_right,@object      # @risc_integer_right
    .globl	risc_integer_right
risc_integer_right:
    .asciz	"__asmx_int_right"
    .size	risc_integer_right, 17

    .type	risc_integer_low_words,@object  # @risc_integer_low_words
    .globl	risc_integer_low_words
risc_integer_low_words:
    .asciz	"    mov32 __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_low_words, 62

    .type	risc_integer_signed_words,@object # @risc_integer_signed_words
    .globl	risc_integer_signed_words
risc_integer_signed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32s __asmx_int_right, #c\n"
    .size	risc_integer_signed_words, 64

    .type	risc_integer_mixed_words,@object # @risc_integer_mixed_words
    .globl	risc_integer_mixed_words
risc_integer_mixed_words:
    .asciz	"    mov32s __asmx_int_left, #b\n    mov32 __asmx_int_right, #c\n"
    .size	risc_integer_mixed_words, 63

    .type	risc_integer_alu,@object        # @risc_integer_alu
    .globl	risc_integer_alu
risc_integer_alu:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_integer_alu, 19

    .type	risc_integer_word,@object       # @risc_integer_word
    .globl	risc_integer_word
risc_integer_word:
    .asciz	"    mov32 #s, #s\n"
    .size	risc_integer_word, 18

    .type	risc_integer_sign_word,@object  # @risc_integer_sign_word
    .globl	risc_integer_sign_word
risc_integer_sign_word:
    .asciz	"    mov32s #s, #s\n"
    .size	risc_integer_sign_word, 19

    .type	risc_integer_divisor,@object    # @risc_integer_divisor
    .globl	risc_integer_divisor
risc_integer_divisor:
    .asciz	"    eq __asmx_int_zero, #c, 0\n"
    .size	risc_integer_divisor, 31

    .type	risc_integer_arm_div,@object    # @risc_integer_arm_div
    .globl	risc_integer_arm_div
risc_integer_arm_div:
    .asciz	"    select #s, __asmx_int_zero, 0, #s\n"
    .size	risc_integer_arm_div, 39

    .type	risc_integer_product,@object    # @risc_integer_product
    .globl	risc_integer_product
risc_integer_product:
    .asciz	"    mul __asmx_int_product, #b, #c\n"
    .size	risc_integer_product, 36

    .type	risc_integer_post_product,@object # @risc_integer_post_product
    .globl	risc_integer_post_product
risc_integer_post_product:
    .asciz	"    #a #s, #b, __asmx_int_product\n"
    .size	risc_integer_post_product, 35

    .type	risc_integer_rv_high32,@object  # @risc_integer_rv_high32
    .globl	risc_integer_rv_high32
risc_integer_rv_high32:
    .asciz	"    lshr #s, __asmx_int_product, 32\n"
    .size	risc_integer_rv_high32, 37

    .type	risc_rv_comparisons,@object     # @risc_rv_comparisons
    .globl	risc_rv_comparisons
risc_rv_comparisons:
    .asciz	"slt\000\000\000\000\000slt\000\000\000\000\000\001sltu\000\000\000\000ult\000\000\000\000\000\000slti\000\000\000\000slt\000\000\000\000\000\003sltiu\000\000\000ult\000\000\000\000\000\002seqz\000\000\000\000eq\000\000\000\000\000\000\004snez\000\000\000\000ne\000\000\000\000\000\000\004sltz\000\000\000\000slt\000\000\000\000\000\005sgtz\000\000\000\000sgt\000\000\000\000\000\005"
    .size	risc_rv_comparisons, 137

    .type	risc_rv_zero,@object            # @risc_rv_zero
    .globl	risc_rv_zero
risc_rv_zero:
    .asciz	"0"
    .size	risc_rv_zero, 2

    .type	risc_rv_immediate,@object       # @risc_rv_immediate
    .globl	risc_rv_immediate
risc_rv_immediate:
    .asciz	"#0"
    .size	risc_rv_immediate, 3

    .type	risc_rv_comparison,@object      # @risc_rv_comparison
    .globl	risc_rv_comparison
risc_rv_comparison:
    .asciz	"    #a #s, #b, #c\n"
    .size	risc_rv_comparison, 19

    .type	risc_rv_lui_name,@object        # @risc_rv_lui_name
    .globl	risc_rv_lui_name
risc_rv_lui_name:
    .asciz	"lui"
    .size	risc_rv_lui_name, 4

    .type	risc_rv_lui_word,@object        # @risc_rv_lui_word
    .globl	risc_rv_lui_word
risc_rv_lui_word:
    .asciz	"    mov32 #s, #0\n"
    .size	risc_rv_lui_word, 18

    .type	risc_rv_lui_sign,@object        # @risc_rv_lui_sign
    .globl	risc_rv_lui_sign
risc_rv_lui_sign:
    .asciz	"    mov32s #s, #0\n"
    .size	risc_rv_lui_sign, 19

    .section	".note.GNU-stack","",@progbits
