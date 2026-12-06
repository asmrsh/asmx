    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_arm_vector_low;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_arm_vector_low             # -- Begin function asmx_arm_vector_low
    .p2align	4
asmx_arm_vector_low:                    # @asmx_arm_vector_low
# %bb.0:                                # %entry
    movq	%r8, %rax
    movq	%rdx, %r8
    cmpq	$1, %r9
    leaq	arm_float_unpack_low(%rip), %rdx
    leaq	arm_float_clear_upper(%rip), %r10
    cmoveq	%rdx, %r10
    testq	%r9, %r9
    leaq	arm_float_pack_low(%rip), %rdx
    cmovneq	%r10, %rdx
    movq	%rax, %r9
    jmp	asmx_render                     # TAILCALL
                                        # -- End function
    .def	asmx_arm_fp_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_fp_name                # -- Begin function asmx_arm_fp_name
    .p2align	4
asmx_arm_fp_name:                       # @asmx_arm_fp_name
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$32, %rcx
    leaq	arm_float_registers(%rip), %rdx
    leaq	(%rdx,%rcx,4), %rcx
    cmovbq	%rcx, %rax
    retq
                                        # -- End function
    .def	arm_float_precision;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_float_precision             # -- Begin function arm_float_precision
    .p2align	4
arm_float_precision:                    # @arm_float_precision
# %bb.0:                                # %entry
    movzbl	(%rcx), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,4), %rcx
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_arm_float_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_arm_float_register         # -- Begin function asmx_arm_float_register
    .p2align	4
asmx_arm_float_register:                # @asmx_arm_float_register
.seh_proc asmx_arm_float_register
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r8, %rsi
    movzbl	(%rcx), %eax
    xorl	%r8d, %r8d
    cmpb	$100, %al
    sete	%r8b
    leaq	(%r8,%r8,4), %r8
    cmpb	$115, %al
    movl	$4, %eax
    cmovneq	%r8, %rax
    cmpq	%rdx, %rax
    setne	%dl
    testq	%rax, %rax
    sete	%al
    orb	%dl, %al
    jne	.LBB3_2
# %bb.1:                                # %next.70
    incq	%rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_2
# %bb.4:                                # %next.79
    movq	(%rsi), %rcx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    leaq	arm_float_registers(%rip), %rdx
    leaq	(%rdx,%rcx,4), %rcx
    cmovbq	%rcx, %rax
    jmp	.LBB3_3
.LBB3_2:
    xorl	%eax, %eax
.LBB3_3:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	arm_float_gp;
    .scl	2;
    .type	32;
    .endef
    .globl	arm_float_gp                    # -- Begin function arm_float_gp
    .p2align	4
arm_float_gp:                           # @arm_float_gp
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$4, %rdx
    setne	%al
    addq	$119, %rax
    movq	%rax, %rdx
    jmp	asmx_arm_register               # TAILCALL
                                        # -- End function
    .def	asmx_lower_arm_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_arm_float:                   # @asmx_lower_arm_float
.seh_proc asmx_lower_arm_float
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
    subq	$136, %rsp
    .seh_stackalloc 136
    movdqa	%xmm6, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 112
    .seh_endprologue
    leaq	-4(%r9), %rax
    cmpq	$5, %rax
    setae	%al
    movl	%r9d, %r10d
    orb	%al, %r10b
    testb	$1, %r10b
    jne	.LBB5_8
# %bb.1:                                # %next.117
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_8
# %bb.2:                                # %next.129
    movq	(%r8), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	8(%r8), %r11
    movq	24(%r8), %rdi
    movzbl	(%r11), %esi
    xorl	%eax, %eax
    cmpl	$100, %esi
    sete	%al
    movzbl	(%rdi), %r14d
    xorl	%r10d, %r10d
    cmpb	$100, %r14b
    sete	%r10b
    leaq	(%r10,%r10,4), %rbx
    cmpb	$115, %r14b
    sete	55(%rsp)                        # 1-byte Folded Spill
    movl	$4, %r10d
    cmoveq	%r10, %rbx
    cmpl	$115, %esi
    sete	64(%rsp)                        # 1-byte Folded Spill
    leaq	(%rax,%rax,4), %r12
    cmoveq	%r10, %r12
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    movq	%r11, 96(%rsp)                  # 8-byte Spill
    je	.LBB5_4
# %bb.3:                                # %next.129
    cmpl	$100, %esi
    jne	.LBB5_10
.LBB5_4:                                # %next.70.i
    movq	%r9, %r15
    movq	%rcx, %rbp
    leaq	1(%r11), %rcx
    movq	%rdx, %r13
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_8
# %bb.5:                                # %next.79.i
    movq	%r13, %rdx
    movq	(%r13), %rax
    cmpq	$32, %rax
    setae	%cl
    leaq	arm_float_registers(%rip), %r8
    leaq	(%r8,%rax,4), %r13
    testq	%r13, %r13
    sete	%al
    orb	%cl, %al
    movq	%rbp, %rcx
    movq	%r15, %r9
    jne	.LBB5_8
# %bb.11:                               # %bb.describe_input
    testq	%rbx, %rbx
    je	.LBB5_17
.LBB5_12:                               # %next.151
    xorl	%eax, %eax
    cmpb	$115, %r14b
    sete	%al
    movzbl	(%rdi), %r8d
    xorl	%r10d, %r10d
    cmpb	$100, %r8b
    sete	%r10b
    leaq	(%r10,%r10,4), %r10
    xorl	%r11d, %r11d
    cmpl	%ebx, %r10d
    sete	%r11b
    cmpb	$115, %r8b
    cmovnel	%r11d, %eax
    cmpb	$1, %al
    jne	.LBB5_8
# %bb.13:                               # %next.70.i177
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    movq	%r9, %r15
    movq	%rcx, %rbp
    leaq	1(%rdi), %rcx
    movq	%rdx, %r13
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_8
# %bb.14:                               # %next.79.i181
    movq	%r13, %rdx
    movq	(%r13), %rax
    cmpq	$32, %rax
    setae	%cl
    leaq	arm_float_registers(%rip), %r8
    leaq	(%r8,%rax,4), %r8
    testq	%r8, %r8
    sete	%al
    orb	%cl, %al
    movq	%rbp, %rcx
    movq	%r15, %r9
    movq	40(%rsp), %r13                  # 8-byte Reload
    jne	.LBB5_8
    jmp	.LBB5_18
.LBB5_10:
    xorl	%r13d, %r13d
    testq	%rbx, %rbx
    jne	.LBB5_12
.LBB5_17:
    xorl	%r8d, %r8d
.LBB5_18:                               # %bb.classify
    cmpb	$115, %sil
    leaq	arm_float_f32(%rip), %rax
    leaq	arm_float_f64(%rip), %rbp
    cmoveq	%rax, %rbp
    cmpq	$4, %r9
    jne	.LBB5_60
# %bb.19:                               # %next.172
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%r9, 104(%rsp)                  # 8-byte Spill
    movq	%rcx, 72(%rsp)                  # 8-byte Spill
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    leaq	arm_float_fmov(%rip), %rdx
    movq	80(%rsp), %r15                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_26
# %bb.20:                               # %bb.move
    testq	%r13, %r13
    je	.LBB5_32
# %bb.21:                               # %bb.move_into_float
    movq	56(%rsp), %rax                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB5_35
# %bb.22:                               # %bb.move_same
    cmpl	%r12d, %ebx
    movzbl	64(%rsp), %r8d                  # 1-byte Folded Reload
    jne	.LBB5_8
    jmp	.LBB5_37
.LBB5_26:                               # %next.180
    leaq	arm_float_fcvt(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_42
# %bb.27:                               # %bb.convert
    xorl	%r15d, %r15d
    testq	%r13, %r13
    je	.LBB5_9
# %bb.28:                               # %bb.convert
    cmpq	$0, 56(%rsp)                    # 8-byte Folded Reload
    je	.LBB5_9
# %bb.29:                               # %bb.convert
    cmpl	%r12d, %ebx
    je	.LBB5_9
# %bb.30:                               # %next.400
    cmpb	$115, %sil
    leaq	arm_float_truncate(%rip), %rax
    leaq	arm_float_extend(%rip), %rdx
    cmoveq	%rax, %rdx
.LBB5_31:                               # %bb.single_operation
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	56(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB5_38
.LBB5_32:                               # %next.355
    cmpq	$0, 56(%rsp)                    # 8-byte Folded Reload
    je	.LBB5_8
# %bb.33:                               # %next.357
    xorl	%edx, %edx
    cmpb	$115, %r14b
    setne	%dl
    addq	$119, %rdx
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.34:
    movq	%rax, %r13
    movzbl	55(%rsp), %r8d                  # 1-byte Folded Reload
    movq	56(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB5_37
.LBB5_35:                               # %next.369
    xorl	%edx, %edx
    cmpb	$115, %sil
    setne	%dl
    addq	$119, %rdx
    movq	%rdi, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.36:
    movzbl	64(%rsp), %r8d                  # 1-byte Folded Reload
.LBB5_37:                               # %bb.move_bits
    leaq	arm_float_move_word(%rip), %rcx
    leaq	arm_float_move(%rip), %rdx
    testb	%r8b, %r8b
    cmovneq	%rcx, %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	72(%rsp), %rcx                  # 8-byte Reload
.LBB5_38:                               # %bb.single_operation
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
    movdqu	%xmm0, 8(%r8)
    movq	%rbp, %r9
.LBB5_39:                               # %bb.success
    callq	asmx_render
.LBB5_40:                               # %bb.success
    movl	$1, %r15d
    cmpb	$118, (%r13)
    jne	.LBB5_9
# %bb.41:                               # %next.344
    leaq	arm_float_clear_upper(%rip), %rdx
    movq	%rax, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%r13, %r9
    callq	asmx_render
    jmp	.LBB5_9
.LBB5_42:                               # %next.188
    leaq	arm_float_scvtf(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    jne	.LBB5_44
# %bb.43:                               # %next.196
    leaq	arm_float_ucvtf(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_53
.LBB5_44:                               # %bb.from_int
    xorl	%r15d, %r15d
    testq	%rbx, %rbx
    jne	.LBB5_9
# %bb.45:                               # %bb.from_int
    testq	%r13, %r13
    je	.LBB5_9
# %bb.46:                               # %bb.gp_input
    movq	%r13, %rsi
    movzbl	(%rdi), %ebx
    xorl	%edx, %edx
    cmpb	$119, %bl
    setne	%dl
    addq	$119, %rdx
    movq	%rdi, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.47:                               # %next.425
    cmpb	$119, %bl
    jne	.LBB5_80
# %bb.48:                               # %next.427
    movq	64(%rsp), %rbx                  # 8-byte Reload
    testq	%rbx, %rbx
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
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	%xmm0, 16(%rdi)
    leaq	arm_float_zero_word(%rip), %rax
    leaq	arm_float_sign_word(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %r8
    movq	%rax, %rcx
    leaq	arm_float_integer(%rip), %rax
    movq	%rsi, %r13
    jmp	.LBB5_81
.LBB5_53:                               # %next.204
    leaq	arm_float_fcvtzs(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movq	%rax, %rdi
    testq	%rax, %rax
    movq	56(%rsp), %r8                   # 8-byte Reload
    jne	.LBB5_55
# %bb.54:                               # %next.212
    leaq	arm_float_fcvtzu(%rip), %rdx
    movq	80(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_streq
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	104(%rsp), %r9                  # 8-byte Reload
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    testq	%rax, %rax
    je	.LBB5_60
.LBB5_55:                               # %bb.to_int
    xorl	%r15d, %r15d
    testq	%r8, %r8
    je	.LBB5_9
# %bb.56:                               # %switch.early.test
    cmpb	$100, %sil
    je	.LBB5_9
# %bb.57:                               # %switch.early.test
    movzbl	%sil, %eax
    cmpl	$115, %eax
    je	.LBB5_9
# %bb.58:                               # %next.455
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movzbl	(%rcx), %ebx
    xorl	%edx, %edx
    cmpb	$119, %bl
    setne	%dl
    addq	$119, %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.59:                               # %next.470
    movq	%rax, %r13
    cmpb	$115, %r14b
    leaq	arm_float_f64(%rip), %rbp
    leaq	arm_float_f32(%rip), %rax
    cmoveq	%rax, %rbp
    cmpb	$119, %bl
    leaq	arm_float_to_signed32(%rip), %rax
    leaq	arm_float_to_signed(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	arm_float_to_unsigned32(%rip), %rax
    leaq	arm_float_to_unsigned(%rip), %rdx
    cmoveq	%rax, %rdx
    testq	%rdi, %rdi
    cmovneq	%rcx, %rdx
    jmp	.LBB5_31
.LBB5_60:                               # %bb.common
    xorl	%r15d, %r15d
    testq	%r13, %r13
    je	.LBB5_9
# %bb.61:                               # %bb.common
    testq	%r8, %r8
    je	.LBB5_9
# %bb.62:                               # %bb.common
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    movq	%rbp, 64(%rsp)                  # 8-byte Spill
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    cmpl	%ebx, %r12d
    movq	80(%rsp), %rdi                  # 8-byte Reload
    jne	.LBB5_9
# %bb.63:                               # %next.234.preheader
    movq	%r13, %rbp
    movq	%r9, %rsi
    movq	%rcx, %r14
    leaq	arm_float_operations(%rip), %r13
    xorl	%r15d, %r15d
    .p2align	4
.LBB5_64:                               # %next.234
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%r13, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_66
# %bb.65:                               # %next.241
                                        #   in Loop: Header=BB5_64 Depth=1
    cmpb	$0, 17(%r13)
    leaq	17(%r13), %r13
    jne	.LBB5_64
    jmp	.LBB5_9
.LBB5_66:                               # %bb.operands
    movzbl	16(%r13), %edi
    leaq	2(,%rdi,2), %rax
    cmpq	%rax, %rsi
    jne	.LBB5_8
# %bb.67:                               # %next.254
    cmpb	$1, %dil
    jne	.LBB5_73
# %bb.68:
    leaq	arm_float_unary(%rip), %rdx
    xorl	%edi, %edi
    xorl	%eax, %eax
.LBB5_69:                               # %bb.render
    xorl	%esi, %esi
    movq	%r14, %rcx
.LBB5_70:                               # %bb.render
    movq	56(%rsp), %r9                   # 8-byte Reload
    addq	$8, %r13
    movd	%r13d, %xmm1
    movq	%r13, %xmm0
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
    movq	%rbp, %r13
    movd	%r13d, %xmm2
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm1, (%r8)
    movd	%r9d, %xmm1
    movq	%r9, %xmm2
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
    movdqu	%xmm1, 16(%r8)
    movq	64(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    testb	%sil, %sil
    je	.LBB5_40
# %bb.71:                               # %next.328
    leaq	arm_float_fused_tail(%rip), %rdx
    movq	%rax, %rcx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%rdi, %r9
    jmp	.LBB5_39
.LBB5_73:                               # %next.260
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_8
# %bb.74:                               # %next.268
    movq	40(%rax), %rcx
    movq	%r12, %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_float_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.75:                               # %next.279
    cmpb	$3, %dil
    jne	.LBB5_83
# %bb.76:                               # %bb.fused_operand
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	48(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_8
# %bb.77:                               # %next.292
    movq	%rax, %rbx
    movq	56(%rcx), %rcx
    movq	%r12, %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    callq	asmx_arm_float_register
    testq	%rax, %rax
    je	.LBB5_8
# %bb.78:
    movq	%rax, %rdi
    leaq	arm_float_fused_head(%rip), %rdx
    movb	$1, %sil
    movq	%r14, %rcx
    movq	%rbx, %rax
    jmp	.LBB5_70
.LBB5_8:
    xorl	%r15d, %r15d
.LBB5_9:                                # %common.ret
    movq	%r15, %rax
    movaps	112(%rsp), %xmm6                # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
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
.LBB5_80:
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%rsi, %r13
    movq	64(%rsp), %rbx                  # 8-byte Reload
.LBB5_81:                               # %bb.from_int_cast
    testq	%rbx, %rbx
    leaq	arm_float_int_unsigned(%rip), %r9
    leaq	arm_float_int_signed(%rip), %rdx
    cmoveq	%r9, %rdx
    jmp	.LBB5_38
.LBB5_83:
    leaq	arm_float_binary(%rip), %rdx
    xorl	%edi, %edi
    jmp	.LBB5_69
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	arm_float_registers             # @arm_float_registers
arm_float_registers:
    .asciz	"v0\000\000v1\000\000v2\000\000v3\000\000v4\000\000v5\000\000v6\000\000v7\000\000v8\000\000v9\000\000v10\000v11\000v12\000v13\000v14\000v15\000v16\000v17\000v18\000v19\000v20\000v21\000v22\000v23\000v24\000v25\000v26\000v27\000v28\000v29\000v30\000v31"

    .globl	arm_float_operations            # @arm_float_operations
arm_float_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002fsub\000\000\000\000fsub\000\000\000\000\002fmul\000\000\000\000fmul\000\000\000\000\002fdiv\000\000\000\000fdiv\000\000\000\000\002fneg\000\000\000\000fneg\000\000\000\000\001fabs\000\000\000\000fabs\000\000\000\000\001fsqrt\000\000\000sqrt\000\000\000\000\001fmadd\000\000\000fma\000\000\000\000\000\003"

    .globl	arm_float_f32                   # @arm_float_f32
arm_float_f32:
    .asciz	".f32"

    .globl	arm_float_f64                   # @arm_float_f64
arm_float_f64:
    .asciz	".f64"

    .globl	arm_float_fmov                  # @arm_float_fmov
arm_float_fmov:
    .asciz	"fmov"

    .globl	arm_float_fcvt                  # @arm_float_fcvt
arm_float_fcvt:
    .asciz	"fcvt"

    .globl	arm_float_scvtf                 # @arm_float_scvtf
arm_float_scvtf:
    .asciz	"scvtf"

    .globl	arm_float_ucvtf                 # @arm_float_ucvtf
arm_float_ucvtf:
    .asciz	"ucvtf"

    .globl	arm_float_fcvtzs                # @arm_float_fcvtzs
arm_float_fcvtzs:
    .asciz	"fcvtzs"

    .globl	arm_float_fcvtzu                # @arm_float_fcvtzu
arm_float_fcvtzu:
    .asciz	"fcvtzu"

    .globl	arm_float_extend                # @arm_float_extend
arm_float_extend:
    .asciz	"    fpext.f64 #b, #c\n"

    .globl	arm_float_truncate              # @arm_float_truncate
arm_float_truncate:
    .asciz	"    fptrunc.f32 #b, #c\n"

    .globl	arm_float_move                  # @arm_float_move
arm_float_move:
    .asciz	"    mov #b, #c\n"

    .globl	arm_float_move_word             # @arm_float_move_word
arm_float_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	arm_float_sign_word             # @arm_float_sign_word
arm_float_sign_word:
    .asciz	"    mov32s __asmx_fp_integer, #c\n"

    .globl	arm_float_zero_word             # @arm_float_zero_word
arm_float_zero_word:
    .asciz	"    mov32 __asmx_fp_integer, #c\n"

    .globl	arm_float_integer               # @arm_float_integer
arm_float_integer:
    .asciz	"__asmx_fp_integer"

    .globl	arm_float_int_signed            # @arm_float_int_signed
arm_float_int_signed:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	arm_float_int_unsigned          # @arm_float_int_unsigned
arm_float_int_unsigned:
    .asciz	"    uitofp#s #b, #c\n"

    .globl	arm_float_to_signed             # @arm_float_to_signed
arm_float_to_signed:
    .asciz	"    fptosi#s #b, #c\n"

    .globl	arm_float_to_unsigned           # @arm_float_to_unsigned
arm_float_to_unsigned:
    .asciz	"    fptoui#s #b, #c\n"

    .globl	arm_float_to_signed32           # @arm_float_to_signed32
arm_float_to_signed32:
    .asciz	"    fptosi32#s #b, #c\n"

    .globl	arm_float_to_unsigned32         # @arm_float_to_unsigned32
arm_float_to_unsigned32:
    .asciz	"    fptoui32#s #b, #c\n"

    .globl	arm_float_unary                 # @arm_float_unary
arm_float_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	arm_float_binary                # @arm_float_binary
arm_float_binary:
    .asciz	"    #a#s #b, #c, #d\n"

    .globl	arm_float_fused_head            # @arm_float_fused_head
arm_float_fused_head:
    .asciz	"    #a#s #b, #c, #d, "

    .globl	arm_float_fused_tail            # @arm_float_fused_tail
arm_float_fused_tail:
    .asciz	"#s\n"

    .globl	arm_float_pack_low              # @arm_float_pack_low
arm_float_pack_low:
    .asciz	"    mov __asmx_v_#s_0, #s\n"

    .globl	arm_float_unpack_low            # @arm_float_unpack_low
arm_float_unpack_low:
    .asciz	"    mov #s, __asmx_v_#s_0\n"

    .globl	arm_float_clear_upper           # @arm_float_clear_upper
arm_float_clear_upper:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

