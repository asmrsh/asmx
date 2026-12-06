    .att_syntax
    .file	"<stdin>"
    .text
    .globl	flag_operand_width              # -- Begin function flag_operand_width
    .type	flag_operand_width,@function
flag_operand_width:                     # @flag_operand_width
# %bb.0:                                # %entry
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    xorl	%edx, %edx
    cmpb	$2, %cl
    cmovbl	%eax, %edx
    movzbl	%dl, %eax
    retq
.Lfunc_end0:
    .size	flag_operand_width, .Lfunc_end0-flag_operand_width
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function flag_arithmetic_ir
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
    .globl	flag_arithmetic_ir
    .type	flag_arithmetic_ir,@function
flag_arithmetic_ir:                     # @flag_arithmetic_ir
    .cfi_startproc
# %bb.0:                                # %entry
    leaq	4(,%r9,2), %r10
    xorl	%eax, %eax
    cmpq	%r10, %rcx
    jne	.LBB1_29
# %bb.1:                                # %next.29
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
    movq	8(%rdx), %r14
    movzbl	(%r14), %ecx
    leal	-119(%rcx), %r10d
    cmpb	$2, %r10b
    cmovael	%eax, %ecx
    testb	%cl, %cl
    je	.LBB1_28
# %bb.2:                                # %next.40
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_9
# %bb.3:                                # %next.48
    movq	%r9, %r13
    shlq	$4, %r13
    movq	16(%rdx,%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_9
# %bb.4:                                # %next.59
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movzbl	%cl, %r12d
    movq	%rdx, %r15
    movq	8(%rdx,%r13), %rdi
    movl	$2, %ecx
    movq	%rsi, %rdx
    movq	%r12, %rsi
    movq	%rdx, %rbx
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB1_9
# %bb.5:                                # %next.72
    movq	%rax, %rbp
    movq	24(%r15,%r13), %rdi
    movl	$2, %ecx
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB1_9
# %bb.6:                                # %next.87
    movq	%rax, %r13
    cmpq	$0, 8(%rsp)                     # 8-byte Folded Reload
    je	.LBB1_13
# %bb.7:                                # %next.89
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    movq	%rax, %r14
    testq	%rax, %rax
    jne	.LBB1_14
.LBB1_9:
    xorl	%eax, %eax
.LBB1_28:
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
.LBB1_29:                               # %common.ret
    retq
.LBB1_13:
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    xorl	%r14d, %r14d
.LBB1_14:                               # %bb.inputs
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r13d, %xmm1
    movq	%r13, %xmm2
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
    movq	%rbx, %rdx
    movdqu	%xmm0, 8(%rbx)
    cmpq	$119, %r12
    setne	%bpl
    movq	flag_inputs64@GOTPCREL(%rip), %rsi
    cmoveq	flag_inputs32@GOTPCREL(%rip), %rsi
    movq	flag_width64@GOTPCREL(%rip), %r12
    cmoveq	flag_width32@GOTPCREL(%rip), %r12
    movq	16(%rsp), %rdi                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	(%rsp), %rdx                    # 8-byte Reload
    cmpq	$1, %rdx
    jne	.LBB1_16
# %bb.15:                               # %bb.inputs
    movq	flag_add@GOTPCREL(%rip), %rcx
    jmp	.LBB1_17
.LBB1_16:
    movq	flag_sub@GOTPCREL(%rip), %rcx
.LBB1_17:                               # %bb.inputs
    cmpq	$2, %rdx
    movq	%rbx, %rdx
    jne	.LBB1_19
# %bb.18:                               # %bb.inputs
    movq	flag_and@GOTPCREL(%rip), %rcx
.LBB1_19:                               # %bb.inputs
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rdx)
    shlb	$5, %bpl
    orb	$31, %bpl
    movzbl	%bpl, %ecx
    movq	%rcx, 24(%rdx)
    movq	flag_calculate@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	(%rsp), %r8                     # 8-byte Reload
    cmpq	$2, %r8
    jne	.LBB1_21
# %bb.20:                               # %bb.logical_flags
    movq	flag_no_overflow@GOTPCREL(%rip), %rsi
    jmp	.LBB1_25
.LBB1_21:                               # %next.161
    movq	flag_arithmetic@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %r15
    callq	asmx_render@PLT
    cmpq	$1, %r15
    jne	.LBB1_23
# %bb.22:                               # %next.161
    movq	flag_addition@GOTPCREL(%rip), %rsi
    jmp	.LBB1_24
.LBB1_23:
    movq	flag_subtraction@GOTPCREL(%rip), %rsi
.LBB1_24:                               # %next.161
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	flag_overflow@GOTPCREL(%rip), %rsi
.LBB1_25:                               # %bb.write_register
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpq	$0, 8(%rsp)                     # 8-byte Folded Reload
    je	.LBB1_28
# %bb.26:                               # %next.204
    cmpb	$48, (%r14)
    je	.LBB1_28
# %bb.27:                               # %next.210
    movq	flag_assign@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB1_28
.Lfunc_end1:
    .size	flag_arithmetic_ir, .Lfunc_end1-flag_arithmetic_ir
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function flag_fp_ir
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
    .globl	flag_fp_ir
    .type	flag_fp_ir,@function
flag_fp_ir:                             # @flag_fp_ir
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$4, %rcx
    jne	.LBB2_5
# %bb.1:                                # %next.230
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
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	8(%rdx), %rdi
    movzbl	(%rdi), %ebp
    xorl	%r14d, %r14d
    cmpb	$115, %bpl
    sete	%r14b
    xorq	$5, %r14
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_float_register@PLT
    testq	%rax, %rax
    je	.LBB2_6
# %bb.2:                                # %next.247
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_6
# %bb.3:                                # %next.255
    movq	%rax, %r13
    movq	24(%r15), %r15
    movq	flag_zero_float@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_8
# %bb.4:
    movq	flag_zero_bits@GOTPCREL(%rip), %rax
    jmp	.LBB2_9
.LBB2_5:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB2_8:                                # %next.265
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_float_register@PLT
    testq	%rax, %rax
    je	.LBB2_6
.LBB2_9:                                # %bb.emit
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, 8(%rbx)
    cmpb	$115, %bpl
    jne	.LBB2_11
# %bb.10:                               # %bb.emit
    movq	flag_float32@GOTPCREL(%rip), %rcx
    jmp	.LBB2_12
.LBB2_6:
    xorl	%eax, %eax
    jmp	.LBB2_13
.LBB2_11:
    movq	flag_float64@GOTPCREL(%rip), %rcx
.LBB2_12:                               # %bb.emit
    movq	%r12, %rdi
    movq	flag_fp_compare@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
.LBB2_13:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.Lfunc_end2:
    .size	flag_fp_ir, .Lfunc_end2-flag_fp_ir
    .cfi_endproc
                                        # -- End function
    .globl	flag_condition                  # -- Begin function flag_condition
    .type	flag_condition,@function
flag_condition:                         # @flag_condition
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	arm_conditions@GOTPCREL(%rip), %r13
    xorl	%r15d, %r15d
    .p2align	4
.LBB3_1:                                # %next.307
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_3
# %bb.2:                                # %next.314
                                        #   in Loop: Header=BB3_1 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	.LBB3_1
    jmp	.LBB3_14
.LBB3_3:                                # %bb.found
    movzbl	3(%r13), %r12d
    decq	%r12
    movq	%r12, %rax
    shrq	%rax
    cmpq	$6, %rax
    ja	.LBB3_4
# %bb.5:                                # %bb.found
    leaq	.LJTI3_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB3_6:
    movq	flag_condition_z@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_10:                               # %bb.hi
    movq	flag_condition_hi@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_8:                                # %bb.n
    movq	flag_condition_n@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_9:                                # %bb.v
    movq	flag_condition_v@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_4:
    xorl	%r15d, %r15d
    jmp	.LBB3_14
.LBB3_7:                                # %bb.c
    movq	flag_condition_c@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_11:                               # %bb.ge
    movq	flag_condition_ge@GOTPCREL(%rip), %rsi
    jmp	.LBB3_13
.LBB3_12:                               # %bb.gt
    movq	flag_condition_gt@GOTPCREL(%rip), %rsi
.LBB3_13:                               # %bb.emit
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r15
    testb	$1, %r12b
    jne	.LBB3_15
.LBB3_14:                               # %common.ret
    movq	%r15, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB3_15:                               # %next.342
    .cfi_def_cfa_offset 48
    movq	flag_condition_invert@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end3:
    .size	flag_condition, .Lfunc_end3-flag_condition
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_7-.LJTI3_0
    .long	.LBB3_8-.LJTI3_0
    .long	.LBB3_9-.LJTI3_0
    .long	.LBB3_10-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_12-.LJTI3_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm_flags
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
    .globl	asmx_lower_arm_flags
    .type	asmx_lower_arm_flags,@function
asmx_lower_arm_flags:                   # @asmx_lower_arm_flags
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
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    movq	flag_cmp@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_4
# %bb.1:
    xorl	%r9d, %r9d
    jmp	.LBB4_2
.LBB4_4:                                # %next.368
    movq	flag_subs@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_6
# %bb.5:
    movl	$1, %r9d
.LBB4_2:                                # %bb.arithmetic
    xorl	%r8d, %r8d
.LBB4_3:                                # %bb.arithmetic
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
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
    jmp	flag_arithmetic_ir@PLT          # TAILCALL
.LBB4_6:                                # %next.376
    .cfi_def_cfa_offset 64
    movq	flag_cmn@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_8
# %bb.7:
    movl	$1, %r8d
    xorl	%r9d, %r9d
    jmp	.LBB4_3
.LBB4_8:                                # %next.384
    movq	flag_adds@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$1, %r9d
    testq	%rax, %rax
    je	.LBB4_10
# %bb.9:
    movl	$1, %r8d
    jmp	.LBB4_3
.LBB4_10:                               # %next.392
    movq	flag_tst@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r8d
    testq	%rax, %rax
    je	.LBB4_12
# %bb.11:
    xorl	%r9d, %r9d
    jmp	.LBB4_3
.LBB4_12:                               # %next.400
    movq	flag_ands@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r8d
    testq	%rax, %rax
    movl	$1, %r9d
    jne	.LBB4_3
# %bb.13:                               # %next.408
    movq	flag_fcmp@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_21
# %bb.14:                               # %next.416
    movq	flag_fcmpe@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_15
.LBB4_21:                               # %bb.fp_compare
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r12, %rcx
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
    jmp	flag_fp_ir@PLT                  # TAILCALL
.LBB4_15:                               # %next.424
    .cfi_def_cfa_offset 64
    movzwl	(%r13), %eax
    cmpl	$11874, %eax                    # imm = 0x2E62
    jne	.LBB4_16
# %bb.22:                               # %bb.branch_on_condition
    cmpq	$2, %r12
    jne	.LBB4_19
# %bb.23:                               # %next.484
    movq	8(%r15), %rdi
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.24:                               # %next.491
    movq	%rax, %r15
    addq	$2, %r13
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    callq	flag_condition@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.25:                               # %next.502
    movq	flag_ir_jump@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
.LBB4_38:                               # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB4_20
.LBB4_16:                               # %next.430
    movq	flag_cset@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rbp
    testq	%rax, %rax
    jne	.LBB4_26
# %bb.17:                               # %next.438
    movq	flag_csetm@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_18
.LBB4_26:                               # %bb.set
    cmpq	$4, %r12
    jne	.LBB4_19
# %bb.27:                               # %next.517
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.28:                               # %next.525
    movq	8(%r15), %rdi
    movzbl	(%rdi), %r13d
    leal	-121(%r13), %eax
    cmpb	$-2, %al
    jb	.LBB4_19
# %bb.29:                               # %next.532
    movzbl	%r13b, %esi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.30:                               # %next.541
    movq	%rax, %r12
    movq	24(%r15), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	flag_condition@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.31:                               # %next.552
    testq	%rbp, %rbp
    je	.LBB4_32
# %bb.36:                               # %bb.set_bit
    movq	flag_ir_set@GOTPCREL(%rip), %rsi
.LBB4_37:                               # %common.ret
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    jmp	.LBB4_38
.LBB4_18:                               # %next.446
    movq	flag_csel@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    setne	%al
    cmpq	$8, %r12
    sete	%cl
    testb	%cl, %al
    je	.LBB4_19
# %bb.39:                               # %next.591
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.40:                               # %next.607
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.41:                               # %next.607
    movq	48(%r15), %rax
    cmpb	$44, (%rax)
    movl	$0, %eax
    jne	.LBB4_20
# %bb.42:                               # %next.615
    movq	8(%r15), %rdi
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    xorl	%edx, %edx
    cmpb	$2, %cl
    cmovael	%edx, %eax
    testb	%al, %al
    je	.LBB4_19
# %bb.43:                               # %next.622
    movzbl	%al, %r13d
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.44:                               # %next.631
    movq	%rax, %r12
    movq	24(%r15), %rdi
    movl	$2, %ecx
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	asmx_risc_operand@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.45:                               # %next.643
    movq	%rax, %rbp
    movq	40(%r15), %rdi
    movl	$2, %ecx
    movq	%r13, %rsi
    movq	%rbx, %rdx
    callq	asmx_risc_operand@PLT
    movq	%rax, (%rsp)                    # 8-byte Spill
    testq	%rax, %rax
    je	.LBB4_19
# %bb.46:                               # %next.655
    movq	56(%r15), %rdx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    callq	flag_condition@PLT
    testq	%rax, %rax
    je	.LBB4_19
# %bb.47:                               # %next.666
    movd	%r12d, %xmm1
    movq	%r12, %xmm0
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 8(%rbx)
    movq	(%rsp), %rcx                    # 8-byte Reload
    movd	%ecx, %xmm1
    movq	%rcx, %xmm2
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
    movq	%xmm1, 24(%rbx)
    movq	flag_ir_select@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpl	$119, %r13d
    jne	.LBB4_48
# %bb.49:                               # %next.688
    movq	flag_ir_narrow@GOTPCREL(%rip), %rsi
    jmp	.LBB4_37
.LBB4_19:
    xorl	%eax, %eax
.LBB4_20:                               # %common.ret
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
.LBB4_32:                               # %next.554
    .cfi_def_cfa_offset 64
    cmpb	$119, %r13b
    jne	.LBB4_33
# %bb.34:                               # %next.554
    movq	flag_width32@GOTPCREL(%rip), %rcx
    jmp	.LBB4_35
.LBB4_33:
    movq	flag_width64@GOTPCREL(%rip), %rcx
.LBB4_35:                               # %next.554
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbx)
    movq	flag_ir_set_mask@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    jmp	.LBB4_38
.LBB4_48:
    movl	$1, %eax
    jmp	.LBB4_20
.Lfunc_end4:
    .size	asmx_lower_arm_flags, .Lfunc_end4-asmx_lower_arm_flags
    .cfi_endproc
                                        # -- End function
    .type	arm_conditions,@object          # @arm_conditions
    .section	.rodata,"a",@progbits
    .globl	arm_conditions
arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"
    .size	arm_conditions, 65

    .type	flag_cmp,@object                # @flag_cmp
    .globl	flag_cmp
flag_cmp:
    .asciz	"cmp"
    .size	flag_cmp, 4

    .type	flag_cmn,@object                # @flag_cmn
    .globl	flag_cmn
flag_cmn:
    .asciz	"cmn"
    .size	flag_cmn, 4

    .type	flag_tst,@object                # @flag_tst
    .globl	flag_tst
flag_tst:
    .asciz	"tst"
    .size	flag_tst, 4

    .type	flag_subs,@object               # @flag_subs
    .globl	flag_subs
flag_subs:
    .asciz	"subs"
    .size	flag_subs, 5

    .type	flag_adds,@object               # @flag_adds
    .globl	flag_adds
flag_adds:
    .asciz	"adds"
    .size	flag_adds, 5

    .type	flag_ands,@object               # @flag_ands
    .globl	flag_ands
flag_ands:
    .asciz	"ands"
    .size	flag_ands, 5

    .type	flag_cset,@object               # @flag_cset
    .globl	flag_cset
flag_cset:
    .asciz	"cset"
    .size	flag_cset, 5

    .type	flag_csetm,@object              # @flag_csetm
    .globl	flag_csetm
flag_csetm:
    .asciz	"csetm"
    .size	flag_csetm, 6

    .type	flag_csel,@object               # @flag_csel
    .globl	flag_csel
flag_csel:
    .asciz	"csel"
    .size	flag_csel, 5

    .type	flag_fcmp,@object               # @flag_fcmp
    .globl	flag_fcmp
flag_fcmp:
    .asciz	"fcmp"
    .size	flag_fcmp, 5

    .type	flag_fcmpe,@object              # @flag_fcmpe
    .globl	flag_fcmpe
flag_fcmpe:
    .asciz	"fcmpe"
    .size	flag_fcmpe, 6

    .type	flag_zero_float,@object         # @flag_zero_float
    .globl	flag_zero_float
flag_zero_float:
    .asciz	"#0.0"
    .size	flag_zero_float, 5

    .type	flag_zero_bits,@object          # @flag_zero_bits
    .globl	flag_zero_bits
flag_zero_bits:
    .asciz	"0"
    .size	flag_zero_bits, 2

    .type	flag_float32,@object            # @flag_float32
    .globl	flag_float32
flag_float32:
    .asciz	".f32"
    .size	flag_float32, 5

    .type	flag_float64,@object            # @flag_float64
    .globl	flag_float64
flag_float64:
    .asciz	".f64"
    .size	flag_float64, 5

    .type	flag_inputs64,@object           # @flag_inputs64
    .globl	flag_inputs64
flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"
    .size	flag_inputs64, 51

    .type	flag_inputs32,@object           # @flag_inputs32
    .globl	flag_inputs32
flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"
    .size	flag_inputs32, 55

    .type	flag_sub,@object                # @flag_sub
    .globl	flag_sub
flag_sub:
    .asciz	"sub"
    .size	flag_sub, 4

    .type	flag_add,@object                # @flag_add
    .globl	flag_add
flag_add:
    .asciz	"add"
    .size	flag_add, 4

    .type	flag_and,@object                # @flag_and
    .globl	flag_and
flag_and:
    .asciz	"and"
    .size	flag_and, 4

    .type	flag_width32,@object            # @flag_width32
    .globl	flag_width32
flag_width32:
    .asciz	"32"
    .size	flag_width32, 3

    .type	flag_width64,@object            # @flag_width64
    .globl	flag_width64
flag_width64:
    .zero	1
    .size	flag_width64, 1

    .type	flag_calculate,@object          # @flag_calculate
    .globl	flag_calculate
flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"
    .size	flag_calculate, 134

    .type	flag_arithmetic,@object         # @flag_arithmetic
    .globl	flag_arithmetic
flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"
    .size	flag_arithmetic, 101

    .type	flag_addition,@object           # @flag_addition
    .globl	flag_addition
flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"
    .size	flag_addition, 91

    .type	flag_subtraction,@object        # @flag_subtraction
    .globl	flag_subtraction
flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"
    .size	flag_subtraction, 50

    .type	flag_overflow,@object           # @flag_overflow
    .globl	flag_overflow
flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"
    .size	flag_overflow, 128

    .type	flag_no_overflow,@object        # @flag_no_overflow
    .globl	flag_no_overflow
flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"
    .size	flag_no_overflow, 49

    .type	flag_assign,@object             # @flag_assign
    .globl	flag_assign
flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"
    .size	flag_assign, 28

    .type	flag_fp_compare,@object         # @flag_fp_compare
    .globl	flag_fp_compare
flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"
    .size	flag_fp_compare, 311

    .type	flag_condition_z,@object        # @flag_condition_z
    .globl	flag_condition_z
flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"
    .size	flag_condition_z, 39

    .type	flag_condition_c,@object        # @flag_condition_c
    .globl	flag_condition_c
flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"
    .size	flag_condition_c, 39

    .type	flag_condition_n,@object        # @flag_condition_n
    .globl	flag_condition_n
flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"
    .size	flag_condition_n, 39

    .type	flag_condition_v,@object        # @flag_condition_v
    .globl	flag_condition_v
flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"
    .size	flag_condition_v, 39

    .type	flag_condition_hi,@object       # @flag_condition_hi
    .globl	flag_condition_hi
flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"
    .size	flag_condition_hi, 99

    .type	flag_condition_ge,@object       # @flag_condition_ge
    .globl	flag_condition_ge
flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"
    .size	flag_condition_ge, 52

    .type	flag_condition_gt,@object       # @flag_condition_gt
    .globl	flag_condition_gt
flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"
    .size	flag_condition_gt, 153

    .type	flag_condition_invert,@object   # @flag_condition_invert
    .globl	flag_condition_invert
flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"
    .size	flag_condition_invert, 45

    .type	flag_ir_jump,@object            # @flag_ir_jump
    .globl	flag_ir_jump
flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"
    .size	flag_ir_jump, 36

    .type	flag_ir_set,@object             # @flag_ir_set
    .globl	flag_ir_set
flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"
    .size	flag_ir_set, 29

    .type	flag_ir_set_mask,@object        # @flag_ir_set_mask
    .globl	flag_ir_set_mask
flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"
    .size	flag_ir_set_mask, 34

    .type	flag_ir_select,@object          # @flag_ir_select
    .globl	flag_ir_select
flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"
    .size	flag_ir_select, 40

    .type	flag_ir_narrow,@object          # @flag_ir_narrow
    .globl	flag_ir_narrow
flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	flag_ir_narrow, 18

    .section	".note.GNU-stack","",@progbits
