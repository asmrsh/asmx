    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_arm_vector_low             # -- Begin function asmx_arm_vector_low
    .type	asmx_arm_vector_low,@function
asmx_arm_vector_low:                    # @asmx_arm_vector_low
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    cmpq	$1, %rax
    jne	.LBB0_1
# %bb.2:                                # %entry
    movq	arm_float_unpack_low@GOTPCREL(%rip), %rsi
    jmp	.LBB0_3
.LBB0_1:
    movq	arm_float_clear_upper@GOTPCREL(%rip), %rsi
.LBB0_3:                                # %entry
    testq	%rax, %rax
    jne	asmx_render@PLT                 # TAILCALL
# %bb.4:                                # %entry
    movq	arm_float_pack_low@GOTPCREL(%rip), %rsi
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end0:
    .size	asmx_arm_vector_low, .Lfunc_end0-asmx_arm_vector_low
    .cfi_endproc
                                        # -- End function
    .globl	asmx_arm_fp_name                # -- Begin function asmx_arm_fp_name
    .type	asmx_arm_fp_name,@function
asmx_arm_fp_name:                       # @asmx_arm_fp_name
# %bb.0:                                # %entry
    leaq	(,%rdi,4), %rcx
    addq	arm_float_registers@GOTPCREL(%rip), %rcx
    xorl	%eax, %eax
    cmpq	$32, %rdi
    cmovbq	%rcx, %rax
    retq
.Lfunc_end1:
    .size	asmx_arm_fp_name, .Lfunc_end1-asmx_arm_fp_name
                                        # -- End function
    .globl	arm_float_precision             # -- Begin function arm_float_precision
    .type	arm_float_precision,@function
arm_float_precision:                    # @arm_float_precision
# %bb.0:                                # %entry
    movzbl	(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,4), %rcx
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%rcx, %rax
    retq
.Lfunc_end2:
    .size	arm_float_precision, .Lfunc_end2-arm_float_precision
                                        # -- End function
    .globl	asmx_arm_float_register         # -- Begin function asmx_arm_float_register
    .type	asmx_arm_float_register,@function
asmx_arm_float_register:                # @asmx_arm_float_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movzbl	(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,4), %rcx
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%rcx, %rax
    cmpq	%rsi, %rax
    setne	%cl
    testq	%rax, %rax
    sete	%al
    orb	%cl, %al
    jne	.LBB3_2
# %bb.1:                                # %next.70
    movq	%rdx, %rbx
    incq	%rdi
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_2
# %bb.4:                                # %next.79
    movq	(%rbx), %rcx
    leaq	(,%rcx,4), %rdx
    addq	arm_float_registers@GOTPCREL(%rip), %rdx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    cmovbq	%rdx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB3_2:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	asmx_arm_float_register, .Lfunc_end3-asmx_arm_float_register
    .cfi_endproc
                                        # -- End function
    .globl	arm_float_gp                    # -- Begin function arm_float_gp
    .type	arm_float_gp,@function
arm_float_gp:                           # @arm_float_gp
    .cfi_startproc
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$4, %rsi
    setne	%al
    addq	$119, %rax
    movq	%rax, %rsi
    jmp	asmx_arm_register@PLT           # TAILCALL
.Lfunc_end4:
    .size	arm_float_gp, .Lfunc_end4-arm_float_gp
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm_float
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
    .text
    .globl	asmx_lower_arm_float
    .type	asmx_lower_arm_float,@function
asmx_lower_arm_float:                   # @asmx_lower_arm_float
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
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    leaq	-4(%rcx), %rax
    cmpq	$5, %rax
    setae	%al
    movl	%ecx, %r8d
    orb	%al, %r8b
    testb	$1, %r8b
    jne	.LBB5_8
# %bb.1:                                # %next.117
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_8
# %bb.2:                                # %next.129
    movq	(%rdx), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	8(%rdx), %r9
    movq	24(%rdx), %r10
    movzbl	(%r9), %r15d
    xorl	%eax, %eax
    cmpl	$100, %r15d
    sete	%al
    movzbl	(%r10), %r11d
    xorl	%r8d, %r8d
    cmpb	$100, %r11b
    sete	%r8b
    leaq	(%r8,%r8,4), %rbp
    movb	%r11b, 48(%rsp)                 # 1-byte Spill
    cmpb	$115, %r11b
    sete	31(%rsp)                        # 1-byte Folded Spill
    movl	$4, %r8d
    cmoveq	%r8, %rbp
    cmpl	$115, %r15d
    sete	15(%rsp)                        # 1-byte Folded Spill
    leaq	(%rax,%rax,4), %rax
    cmoveq	%r8, %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    movq	%r9, 88(%rsp)                   # 8-byte Spill
    je	.LBB5_4
# %bb.3:                                # %next.129
    cmpl	$100, %r15d
    jne	.LBB5_10
.LBB5_4:                                # %next.70.i
    movq	%r10, %rbx
    movq	%rcx, %r12
    movq	%rdi, %r14
    leaq	1(%r9), %rdi
    movq	%rsi, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.5:                                # %next.79.i
    movq	%r13, %rsi
    movq	(%r13), %r13
    cmpq	$32, %r13
    setae	%al
    shlq	$2, %r13
    addq	arm_float_registers@GOTPCREL(%rip), %r13
    sete	%cl
    orb	%al, %cl
    movq	%r14, %rdi
    movq	%r12, %rcx
    movq	%rbx, %r10
    jne	.LBB5_8
# %bb.11:                               # %bb.describe_input
    testq	%rbp, %rbp
    je	.LBB5_17
.LBB5_12:                               # %next.151
    xorl	%eax, %eax
    cmpb	$115, 48(%rsp)                  # 1-byte Folded Reload
    sete	%al
    movzbl	(%r10), %edx
    xorl	%r8d, %r8d
    cmpb	$100, %dl
    sete	%r8b
    leaq	(%r8,%r8,4), %r8
    xorl	%r9d, %r9d
    cmpl	%ebp, %r8d
    sete	%r9b
    cmpb	$115, %dl
    cmovnel	%r9d, %eax
    cmpb	$1, %al
    jne	.LBB5_8
# %bb.13:                               # %next.70.i177
    movq	%r13, 16(%rsp)                  # 8-byte Spill
    movq	%rcx, %r12
    movq	%rdi, %r14
    movq	%r10, %rbx
    leaq	1(%r10), %rdi
    movq	%rsi, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.14:                               # %next.79.i181
    movq	%r13, %rsi
    movq	(%r13), %rdx
    cmpq	$32, %rdx
    setae	%al
    shlq	$2, %rdx
    addq	arm_float_registers@GOTPCREL(%rip), %rdx
    sete	%cl
    orb	%al, %cl
    movq	%r14, %rdi
    movq	%r12, %rcx
    movq	16(%rsp), %r13                  # 8-byte Reload
    movq	%rbx, %r10
    jne	.LBB5_8
    jmp	.LBB5_18
.LBB5_10:
    xorl	%r13d, %r13d
    testq	%rbp, %rbp
    jne	.LBB5_12
.LBB5_17:
    xorl	%edx, %edx
.LBB5_18:                               # %bb.classify
    cmpb	$115, %r15b
    jne	.LBB5_21
# %bb.19:                               # %bb.classify
    movq	arm_float_f32@GOTPCREL(%rip), %r12
    jmp	.LBB5_22
.LBB5_21:
    movq	arm_float_f64@GOTPCREL(%rip), %r12
.LBB5_22:                               # %bb.classify
    movq	56(%rsp), %r14                  # 8-byte Reload
    cmpq	$4, %rcx
    jne	.LBB5_71
# %bb.23:                               # %next.172
    movq	%r10, 72(%rsp)                  # 8-byte Spill
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	arm_float_fmov@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_29
# %bb.24:                               # %bb.move
    testq	%r13, %r13
    je	.LBB5_35
# %bb.25:                               # %bb.move_into_float
    movq	40(%rsp), %rax                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB5_38
# %bb.26:                               # %bb.move_same
    cmpl	64(%rsp), %ebp                  # 4-byte Folded Reload
    movzbl	15(%rsp), %ecx                  # 1-byte Folded Reload
    jne	.LBB5_8
    jmp	.LBB5_40
.LBB5_29:                               # %next.180
    movq	arm_float_fcvt@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_44
# %bb.30:                               # %bb.convert
    movq	%r12, %rax
    xorl	%r12d, %r12d
    testq	%r13, %r13
    je	.LBB5_9
# %bb.31:                               # %bb.convert
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    je	.LBB5_9
# %bb.32:                               # %bb.convert
    cmpl	64(%rsp), %ebp                  # 4-byte Folded Reload
    je	.LBB5_9
# %bb.33:                               # %next.400
    cmpb	$115, %r15b
    jne	.LBB5_53
# %bb.34:                               # %next.400
    movq	arm_float_truncate@GOTPCREL(%rip), %rsi
    jmp	.LBB5_54
.LBB5_35:                               # %next.355
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    je	.LBB5_8
# %bb.36:                               # %next.357
    xorl	%esi, %esi
    cmpb	$115, 48(%rsp)                  # 1-byte Folded Reload
    setne	%sil
    addq	$119, %rsi
    movq	88(%rsp), %rdi                  # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.37:
    movq	%rax, %r13
    movzbl	31(%rsp), %ecx                  # 1-byte Folded Reload
    movq	40(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB5_40
.LBB5_38:                               # %next.369
    xorl	%esi, %esi
    cmpb	$115, %r15b
    setne	%sil
    addq	$119, %rsi
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.39:
    movzbl	15(%rsp), %ecx                  # 1-byte Folded Reload
.LBB5_40:                               # %bb.move_bits
    testb	%cl, %cl
    je	.LBB5_42
# %bb.41:                               # %bb.move_bits
    movq	arm_float_move_word@GOTPCREL(%rip), %rsi
    jmp	.LBB5_43
.LBB5_42:
    movq	arm_float_move@GOTPCREL(%rip), %rsi
.LBB5_43:                               # %bb.move_bits
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	32(%rsp), %rdi                  # 8-byte Reload
    jmp	.LBB5_56
.LBB5_44:                               # %next.188
    movq	arm_float_scvtf@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    jne	.LBB5_46
# %bb.45:                               # %next.196
    movq	arm_float_ucvtf@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_63
.LBB5_46:                               # %bb.from_int
    movq	%r12, %r14
    xorl	%r12d, %r12d
    testq	%rbp, %rbp
    jne	.LBB5_9
# %bb.47:                               # %bb.from_int
    testq	%r13, %r13
    je	.LBB5_9
# %bb.48:                               # %bb.gp_input
    movq	%rbx, %r15
    movq	72(%rsp), %rdi                  # 8-byte Reload
    movzbl	(%rdi), %ebx
    xorl	%esi, %esi
    cmpb	$119, %bl
    setne	%sil
    addq	$119, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.49:                               # %next.425
    cmpb	$119, %bl
    jne	.LBB5_91
# %bb.50:                               # %next.427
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
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%xmm0, 16(%rax)
    testq	%r15, %r15
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %r12
    jne	.LBB5_94
# %bb.51:                               # %next.427
    movq	arm_float_zero_word@GOTPCREL(%rip), %rsi
    jmp	.LBB5_95
.LBB5_53:
    movq	arm_float_extend@GOTPCREL(%rip), %rsi
.LBB5_54:                               # %next.400
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%rax, %r12
.LBB5_55:                               # %bb.single_operation
    movq	40(%rsp), %rax                  # 8-byte Reload
.LBB5_56:                               # %bb.single_operation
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, 8(%rdx)
    movq	%r12, %rcx
.LBB5_57:                               # %bb.success
    callq	asmx_render@PLT
.LBB5_58:                               # %bb.success
    movl	$1, %r12d
    cmpb	$118, (%r13)
    jne	.LBB5_9
# %bb.59:                               # %next.344
    movq	arm_float_clear_upper@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r13, %rcx
    callq	asmx_render@PLT
    jmp	.LBB5_9
.LBB5_63:                               # %next.204
    movq	arm_float_fcvtzs@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    movq	40(%rsp), %rdx                  # 8-byte Reload
    jne	.LBB5_65
# %bb.64:                               # %next.212
    movq	arm_float_fcvtzu@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	56(%rsp), %r14                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	16(%rsp), %rsi                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB5_71
.LBB5_65:                               # %bb.to_int
    xorl	%r12d, %r12d
    testq	%rdx, %rdx
    je	.LBB5_9
# %bb.66:                               # %switch.early.test
    cmpb	$100, %r15b
    je	.LBB5_9
# %bb.67:                               # %switch.early.test
    movzbl	%r15b, %eax
    cmpl	$115, %eax
    je	.LBB5_9
# %bb.68:                               # %next.455
    movq	88(%rsp), %rdi                  # 8-byte Reload
    movzbl	(%rdi), %ebp
    xorl	%esi, %esi
    cmpb	$119, %bpl
    setne	%sil
    addq	$119, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.69:                               # %next.470
    movq	%rax, %r13
    cmpb	$115, 48(%rsp)                  # 1-byte Folded Reload
    jne	.LBB5_102
# %bb.70:                               # %next.470
    movq	arm_float_f32@GOTPCREL(%rip), %r12
    jmp	.LBB5_103
.LBB5_71:                               # %bb.common
    movq	%r12, 48(%rsp)                  # 8-byte Spill
    xorl	%r12d, %r12d
    testq	%r13, %r13
    je	.LBB5_9
# %bb.72:                               # %bb.common
    testq	%rdx, %rdx
    je	.LBB5_9
# %bb.73:                               # %bb.common
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	64(%rsp), %rax                  # 8-byte Reload
    cmpl	%ebp, %eax
    jne	.LBB5_9
# %bb.74:                               # %next.234.preheader
    movq	%rdx, %rbx
    movq	%rcx, %r15
    movq	%rax, %rbp
    movq	%r14, %rdi
    movq	arm_float_operations@GOTPCREL(%rip), %r14
    xorl	%r12d, %r12d
    .p2align	4
.LBB5_75:                               # %next.234
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_77
# %bb.76:                               # %next.241
                                        #   in Loop: Header=BB5_75 Depth=1
    cmpb	$0, 17(%r14)
    leaq	17(%r14), %r14
    movq	56(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB5_75
    jmp	.LBB5_9
.LBB5_77:                               # %bb.operands
    movzbl	16(%r14), %r12d
    leaq	2(,%r12,2), %rax
    cmpq	%rax, %r15
    jne	.LBB5_8
# %bb.78:                               # %next.254
    cmpb	$1, %r12b
    jne	.LBB5_84
# %bb.79:
    movq	arm_float_unary@GOTPCREL(%rip), %rsi
    xorl	%r15d, %r15d
    xorl	%eax, %eax
.LBB5_80:                               # %bb.render
    xorl	%r12d, %r12d
.LBB5_81:                               # %bb.render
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
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%r13d, %xmm2
    movq	%r13, %xmm3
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
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movdqu	%xmm1, (%rdx)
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
    movdqu	%xmm1, 16(%rdx)
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    testb	%r12b, %r12b
    je	.LBB5_58
# %bb.82:                               # %next.328
    movq	arm_float_fused_tail@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    jmp	.LBB5_57
.LBB5_84:                               # %next.260
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_8
# %bb.85:                               # %next.268
    movq	40(%rax), %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_float_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.86:                               # %next.279
    cmpb	$3, %r12b
    jne	.LBB5_93
# %bb.87:                               # %bb.fused_operand
    movq	80(%rsp), %rcx                  # 8-byte Reload
    movq	48(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_8
# %bb.88:                               # %next.292
    movq	%rbp, %rsi
    movq	%rax, %rbp
    movq	56(%rcx), %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_arm_float_register@PLT
    testq	%rax, %rax
    je	.LBB5_8
# %bb.89:
    movq	%rax, %r15
    movq	arm_float_fused_head@GOTPCREL(%rip), %rsi
    movb	$1, %r12b
    movq	%rbp, %rax
    jmp	.LBB5_81
.LBB5_8:
    xorl	%r12d, %r12d
.LBB5_9:                                # %common.ret
    movq	%r12, %rax
    addq	$104, %rsp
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
.LBB5_91:
    .cfi_def_cfa_offset 160
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%r14, %r12
    jmp	.LBB5_96
.LBB5_93:
    movq	arm_float_binary@GOTPCREL(%rip), %rsi
    xorl	%r15d, %r15d
    jmp	.LBB5_80
.LBB5_94:
    movq	arm_float_sign_word@GOTPCREL(%rip), %rsi
.LBB5_95:                               # %next.427
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	arm_float_integer@GOTPCREL(%rip), %rax
.LBB5_96:                               # %bb.from_int_cast
    testq	%r15, %r15
    jne	.LBB5_98
# %bb.97:                               # %bb.from_int_cast
    movq	arm_float_int_unsigned@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    jmp	.LBB5_56
.LBB5_98:
    movq	arm_float_int_signed@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    jmp	.LBB5_56
.LBB5_102:
    movq	arm_float_f64@GOTPCREL(%rip), %r12
.LBB5_103:                              # %next.470
    cmpb	$119, %bpl
    movq	arm_float_to_signed@GOTPCREL(%rip), %rax
    cmoveq	arm_float_to_signed32@GOTPCREL(%rip), %rax
    movq	arm_float_to_unsigned@GOTPCREL(%rip), %rsi
    cmoveq	arm_float_to_unsigned32@GOTPCREL(%rip), %rsi
    testq	%rbx, %rbx
    cmovneq	%rax, %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	32(%rsp), %rdi                  # 8-byte Reload
    jmp	.LBB5_55
.Lfunc_end5:
    .size	asmx_lower_arm_float, .Lfunc_end5-asmx_lower_arm_float
    .cfi_endproc
                                        # -- End function
    .type	arm_float_registers,@object     # @arm_float_registers
    .section	.rodata,"a",@progbits
    .globl	arm_float_registers
arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"
    .size	arm_float_registers, 128

    .type	arm_float_operations,@object    # @arm_float_operations
    .globl	arm_float_operations
arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"
    .size	arm_float_operations, 137

    .type	arm_float_f32,@object           # @arm_float_f32
    .globl	arm_float_f32
arm_float_f32:
    .asciz	".f32"
    .size	arm_float_f32, 5

    .type	arm_float_f64,@object           # @arm_float_f64
    .globl	arm_float_f64
arm_float_f64:
    .asciz	".f64"
    .size	arm_float_f64, 5

    .type	arm_float_fmov,@object          # @arm_float_fmov
    .globl	arm_float_fmov
arm_float_fmov:
    .asciz	"fmov"
    .size	arm_float_fmov, 5

    .type	arm_float_fcvt,@object          # @arm_float_fcvt
    .globl	arm_float_fcvt
arm_float_fcvt:
    .asciz	"fcvt"
    .size	arm_float_fcvt, 5

    .type	arm_float_scvtf,@object         # @arm_float_scvtf
    .globl	arm_float_scvtf
arm_float_scvtf:
    .asciz	"scvtf"
    .size	arm_float_scvtf, 6

    .type	arm_float_ucvtf,@object         # @arm_float_ucvtf
    .globl	arm_float_ucvtf
arm_float_ucvtf:
    .asciz	"ucvtf"
    .size	arm_float_ucvtf, 6

    .type	arm_float_fcvtzs,@object        # @arm_float_fcvtzs
    .globl	arm_float_fcvtzs
arm_float_fcvtzs:
    .asciz	"fcvtzs"
    .size	arm_float_fcvtzs, 7

    .type	arm_float_fcvtzu,@object        # @arm_float_fcvtzu
    .globl	arm_float_fcvtzu
arm_float_fcvtzu:
    .asciz	"fcvtzu"
    .size	arm_float_fcvtzu, 7

    .type	arm_float_extend,@object        # @arm_float_extend
    .globl	arm_float_extend
arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"
    .size	arm_float_extend, 22

    .type	arm_float_truncate,@object      # @arm_float_truncate
    .globl	arm_float_truncate
arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"
    .size	arm_float_truncate, 24

    .type	arm_float_move,@object          # @arm_float_move
    .globl	arm_float_move
arm_float_move:
    .asciz	"    mov #b, #c\n"
    .size	arm_float_move, 16

    .type	arm_float_move_word,@object     # @arm_float_move_word
    .globl	arm_float_move_word
arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	arm_float_move_word, 18

    .type	arm_float_sign_word,@object     # @arm_float_sign_word
    .globl	arm_float_sign_word
arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"
    .size	arm_float_sign_word, 34

    .type	arm_float_zero_word,@object     # @arm_float_zero_word
    .globl	arm_float_zero_word
arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"
    .size	arm_float_zero_word, 33

    .type	arm_float_integer,@object       # @arm_float_integer
    .globl	arm_float_integer
arm_float_integer:
    .asciz	"__asmx_fp_integer"
    .size	arm_float_integer, 18

    .type	arm_float_int_signed,@object    # @arm_float_int_signed
    .globl	arm_float_int_signed
arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"
    .size	arm_float_int_signed, 21

    .type	arm_float_int_unsigned,@object  # @arm_float_int_unsigned
    .globl	arm_float_int_unsigned
arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"
    .size	arm_float_int_unsigned, 21

    .type	arm_float_to_signed,@object     # @arm_float_to_signed
    .globl	arm_float_to_signed
arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"
    .size	arm_float_to_signed, 21

    .type	arm_float_to_unsigned,@object   # @arm_float_to_unsigned
    .globl	arm_float_to_unsigned
arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"
    .size	arm_float_to_unsigned, 21

    .type	arm_float_to_signed32,@object   # @arm_float_to_signed32
    .globl	arm_float_to_signed32
arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"
    .size	arm_float_to_signed32, 23

    .type	arm_float_to_unsigned32,@object # @arm_float_to_unsigned32
    .globl	arm_float_to_unsigned32
arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"
    .size	arm_float_to_unsigned32, 23

    .type	arm_float_unary,@object         # @arm_float_unary
    .globl	arm_float_unary
arm_float_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	arm_float_unary, 17

    .type	arm_float_binary,@object        # @arm_float_binary
    .globl	arm_float_binary
arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	arm_float_binary, 21

    .type	arm_float_fused_head,@object    # @arm_float_fused_head
    .globl	arm_float_fused_head
arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "
    .size	arm_float_fused_head, 22

    .type	arm_float_fused_tail,@object    # @arm_float_fused_tail
    .globl	arm_float_fused_tail
arm_float_fused_tail:
    .asciz	"#s\n"
    .size	arm_float_fused_tail, 4

    .type	arm_float_pack_low,@object      # @arm_float_pack_low
    .globl	arm_float_pack_low
arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"
    .size	arm_float_pack_low, 27

    .type	arm_float_unpack_low,@object    # @arm_float_unpack_low
    .globl	arm_float_unpack_low
arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"
    .size	arm_float_unpack_low, 27

    .type	arm_float_clear_upper,@object   # @arm_float_clear_upper
    .globl	arm_float_clear_upper
arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	arm_float_clear_upper, 26

    .section	".note.GNU-stack","",@progbits
