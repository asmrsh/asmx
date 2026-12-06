    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_x86_find                   # -- Begin function asmx_x86_find
    .type	asmx_x86_find,@function
asmx_x86_find:                          # @asmx_x86_find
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
    cmpb	$0, (%rsi)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r15
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r14)
    leaq	(%rbx,%r14), %rbx
    jne	.LBB0_2
.LBB0_4:
    xorl	%ebx, %ebx
.LBB0_5:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_x86_find, .Lfunc_end0-asmx_x86_find
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_operand                # -- Begin function asmx_x86_operand
    .type	asmx_x86_operand,@function
asmx_x86_operand:                       # @asmx_x86_operand
    .cfi_startproc
# %bb.0:                                # %entry
    cmpb	$36, (%rdi)
    jne	asmx_x86_register@PLT           # TAILCALL
# %bb.1:                                # %bb.constant
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    incq	%rdi
    movq	%rdi, %rbx
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    cmovneq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_x86_operand, .Lfunc_end1-asmx_x86_operand
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_control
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
    .globl	asmx_x86_control
    .type	asmx_x86_control,@function
asmx_x86_control:                       # @asmx_x86_control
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %rbp
    movq	%rsi, %r15
    movq	%rdi, %rbx
    movq	(%rdx), %r13
    movq	x86_compare_codes@GOTPCREL(%rip), %r12
    .p2align	4
.LBB2_1:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_9
# %bb.2:                                # %next.13.i
                                        #   in Loop: Header=BB2_1 Depth=1
    cmpb	$0, 20(%r12)
    leaq	20(%r12), %r12
    jne	.LBB2_1
    jmp	.LBB2_3
.LBB2_9:                                # %asmx_x86_find.exit
    testq	%r12, %r12
    je	.LBB2_3
# %bb.10:                               # %next.63
    cmpq	$4, %r14
    jne	.LBB2_8
# %bb.11:                               # %next.67
    movq	16(%rbp), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_8
# %bb.12:                               # %next.77
    movzbl	16(%r12), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    movzbl	%al, %r13d
    movq	24(%rbp), %rdi
    movq	%r13, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB2_8
# %bb.13:                               # %next.86
    movq	%rax, %r14
    movq	8(%rbp), %rbp
    cmpb	$36, (%rbp)
    jne	.LBB2_14
# %bb.18:                               # %bb.constant.i
    incq	%rbp
    movq	%rbp, %rdi
    movq	%r15, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    jne	.LBB2_15
    jmp	.LBB2_8
.LBB2_3:                                # %bb.branch
    cmpq	$2, %r14
    jne	.LBB2_27
# %bb.4:                                # %next.126
    movq	8(%rbp), %rdi
    callq	asmx_native_label@PLT
    testq	%rax, %rax
    je	.LBB2_8
# %bb.5:                                # %next.133
    movq	%rax, %r12
    movq	x86_jmp@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_28
# %bb.6:                                # %next.141
    movq	x86_jmpq@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_7
.LBB2_28:                               # %bb.unconditional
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
    movq	%xmm0, 8(%r15)
    movq	16(%rsp), %rax                  # 8-byte Reload
    movb	$0, (%rax)
    movq	x86_branch_jump@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
.LBB2_25:                               # %bb.emit
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB2_26
.LBB2_27:                               # %bb.conditional_move
    movq	%rbx, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    movq	16(%rsp), %r8                   # 8-byte Reload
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
    jmp	x86_lift_cmov@PLT               # TAILCALL
.LBB2_7:                                # %next.149
    .cfi_def_cfa_offset 80
    movq	%rbx, %rdi
    movq	%r15, %rsi
    movq	%r13, %rdx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    callq	x86_read_condition@PLT
    testq	%rax, %rax
    je	.LBB2_8
# %bb.24:                               # %next.160
    movq	%rax, %rdi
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
    movq	%xmm0, 8(%r15)
    movq	x86_branch@GOTPCREL(%rip), %rsi
    jmp	.LBB2_25
.LBB2_14:                               # %next.28.i
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	asmx_x86_register@PLT
    movq	%rax, %rbp
.LBB2_15:                               # %asmx_x86_operand.exit
    testq	%rbp, %rbp
    je	.LBB2_8
# %bb.16:                               # %next.97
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, (%r15)
    cmpl	$52, %r13d
    jne	.LBB2_17
# %bb.19:                               # %next.97
    movq	x86_compare_word@GOTPCREL(%rip), %rsi
    jmp	.LBB2_20
.LBB2_8:
    xorl	%eax, %eax
.LBB2_26:                               # %common.ret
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
    retq
.LBB2_17:
    .cfi_def_cfa_offset 80
    movq	x86_compare_wide@GOTPCREL(%rip), %rsi
.LBB2_20:                               # %next.97
    movq	%rbx, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movzbl	15(%rsp), %r8d                  # 1-byte Folded Reload
    movzbl	8(%r12), %eax
    cmpq	$52, %r13
    jne	.LBB2_21
# %bb.22:                               # %next.97
    movq	x86_test_word@GOTPCREL(%rip), %rcx
    jmp	.LBB2_23
.LBB2_21:
    movq	x86_test_wide@GOTPCREL(%rip), %rcx
.LBB2_23:                               # %next.97
    cmpb	$116, %al
    cmoveq	%rcx, %rsi
    movb	%r8b, (%rdx)
    jmp	.LBB2_25
.Lfunc_end2:
    .size	asmx_x86_control, .Lfunc_end2-asmx_x86_control
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_read_condition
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
    .globl	x86_read_condition
    .type	x86_read_condition,@function
x86_read_condition:                     # @x86_read_condition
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
    movzbl	(%rcx), %eax
    testq	%rax, %rax
    je	.LBB3_11
# %bb.1:                                # %entry
    movq	%rdx, %r14
    cmpl	$1, %eax
    jne	.LBB3_3
# %bb.2:                                # %bb.float
    movq	%r14, %rdx
    callq	asmx_x86_float_condition@PLT
    jmp	.LBB3_11
.LBB3_3:                                # %next.6.i.preheader
    movq	%rdi, (%rsp)                    # 8-byte Spill
    movq	%rax, %r13
    movq	%rsi, %rbx
    movq	x86_branch_codes@GOTPCREL(%rip), %r12
    leaq	20(%r12), %r15
    xorl	%ebp, %ebp
    .p2align	4
.LBB3_4:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r15), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_7
# %bb.5:                                # %next.13.i
                                        #   in Loop: Header=BB3_4 Depth=1
    addq	$-20, %rbp
    cmpb	$0, (%r15)
    leaq	20(%r15), %r15
    jne	.LBB3_4
    jmp	.LBB3_10
.LBB3_7:                                # %asmx_x86_find.exit
    cmpq	x86_branch_codes@GOTPCREL(%rip), %rbp
    je	.LBB3_10
# %bb.8:                                # %next.214
    subq	%rbp, %r12
    cmpb	$106, 8(%r12)
    jne	.LBB3_12
.LBB3_10:
    xorl	%eax, %eax
.LBB3_11:                               # %common.ret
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
.LBB3_12:                               # %next.222
    .cfi_def_cfa_offset 64
    movq	%r13, %rax
    leaq	8(%r12), %rdx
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rbx)
    movzbl	16(%r12), %ecx
    xorb	$115, %cl
    xorb	$52, %al
    orb	%cl, %al
    je	.LBB3_14
# %bb.13:                               # %next.222
    movq	x86_condition@GOTPCREL(%rip), %rsi
    jmp	.LBB3_15
.LBB3_14:
    movq	x86_condition_sign@GOTPCREL(%rip), %rsi
.LBB3_15:                               # %next.222
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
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
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end3:
    .size	x86_read_condition, .Lfunc_end3-x86_read_condition
    .cfi_endproc
                                        # -- End function
    .globl	x86_condition_name              # -- Begin function x86_condition_name
    .type	x86_condition_name,@function
x86_condition_name:                     # @x86_condition_name
# %bb.0:                                # %entry
    movb	$106, (%rsi)
    movzbl	(%rdi), %eax
    testb	%al, %al
    je	.LBB4_10
# %bb.1:                                # %next.266.preheader
    movb	%al, 1(%rsi)
    movzbl	1(%rdi), %eax
    testb	%al, %al
    je	.LBB4_2
# %bb.4:                                # %next.266.1
    movb	%al, 2(%rsi)
    movzbl	2(%rdi), %eax
    testb	%al, %al
    je	.LBB4_5
# %bb.6:                                # %next.266.2
    movb	%al, 3(%rsi)
    movzbl	3(%rdi), %eax
    testb	%al, %al
    je	.LBB4_7
# %bb.8:                                # %next.266.3
    movb	%al, 4(%rsi)
    cmpb	$0, 4(%rdi)
    je	.LBB4_9
.LBB4_10:
    xorl	%eax, %eax
    retq
.LBB4_2:
    movl	$2, %eax
    movb	$0, (%rax,%rsi)
    retq
.LBB4_5:
    movl	$3, %eax
    movb	$0, (%rax,%rsi)
    retq
.LBB4_7:
    movl	$4, %eax
    movb	$0, (%rax,%rsi)
    retq
.LBB4_9:
    movl	$5, %eax
    movb	$0, (%rax,%rsi)
    retq
.Lfunc_end4:
    .size	x86_condition_name, .Lfunc_end4-x86_condition_name
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_lift_cmov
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
    .globl	x86_lift_cmov
    .type	x86_lift_cmov,@function
x86_lift_cmov:                          # @x86_lift_cmov
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$4, %rcx
    jne	.LBB5_1
# %bb.3:                                # %next.297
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
    movq	(%rdx), %rax
    movd	(%rax), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1987013987, %ecx               # imm = 0x766F6D63
    jne	.LBB5_51
# %bb.4:                                # %next.305
    movb	$106, 80(%rsi)
    movzbl	4(%rax), %ecx
    testb	%cl, %cl
    je	.LBB5_51
# %bb.5:                                # %next.266.preheader.i
    movb	%cl, 81(%rsi)
    movzbl	5(%rax), %ecx
    testb	%cl, %cl
    je	.LBB5_6
# %bb.7:                                # %next.266.1.i
    movb	%cl, 82(%rsi)
    movzbl	6(%rax), %ecx
    testb	%cl, %cl
    je	.LBB5_8
# %bb.9:                                # %next.266.2.i
    movb	%cl, 83(%rsi)
    movzbl	7(%rax), %ecx
    testb	%cl, %cl
    je	.LBB5_10
# %bb.11:                               # %next.266.3.i
    movb	%cl, 84(%rsi)
    cmpb	$0, 8(%rax)
    jne	.LBB5_51
# %bb.12:
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movl	$5, %r13d
    jmp	.LBB5_13
.LBB5_1:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB5_6:
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movl	$2, %r13d
    jmp	.LBB5_13
.LBB5_8:
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movl	$3, %r13d
    jmp	.LBB5_13
.LBB5_10:
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movl	$4, %r13d
.LBB5_13:                               # %next.316
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    leaq	80(%rsi), %r14
    movb	$0, (%r13,%r14)
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movzbl	(%r8), %r12d
    testl	%r12d, %r12d
    je	.LBB5_18
# %bb.14:                               # %next.316
    cmpl	$1, %r12d
    jne	.LBB5_15
# %bb.28:                               # %bb.float.i
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%r14, %rdx
    callq	asmx_x86_float_condition@PLT
    testq	%rax, %rax
    je	.LBB5_18
.LBB5_30:
    xorl	%r14d, %r14d
    movq	24(%rsp), %rcx                  # 8-byte Reload
    jmp	.LBB5_44
.LBB5_15:                               # %next.6.i.i.preheader
    movq	x86_branch_codes@GOTPCREL(%rip), %rbx
    leaq	20(%rbx), %r15
    xorl	%ebp, %ebp
    .p2align	4
.LBB5_16:                               # %next.6.i.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r15), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_22
# %bb.17:                               # %next.13.i.i
                                        #   in Loop: Header=BB5_16 Depth=1
    addq	$-20, %rbp
    cmpb	$0, (%r15)
    leaq	20(%r15), %r15
    jne	.LBB5_16
    jmp	.LBB5_18
.LBB5_22:                               # %asmx_x86_find.exit.i
    cmpq	x86_branch_codes@GOTPCREL(%rip), %rbp
    je	.LBB5_18
# %bb.23:                               # %next.214.i
    subq	%rbp, %rbx
    cmpb	$106, 8(%rbx)
    je	.LBB5_18
# %bb.24:                               # %next.222.i
    leaq	8(%rbx), %rax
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
    movq	%xmm0, (%rax)
    movzbl	16(%rbx), %eax
    xorb	$115, %al
    xorb	$52, %r12b
    orb	%al, %r12b
    je	.LBB5_25
# %bb.26:                               # %next.222.i
    movq	x86_condition@GOTPCREL(%rip), %rsi
    jmp	.LBB5_27
.LBB5_25:
    movq	x86_condition_sign@GOTPCREL(%rip), %rsi
.LBB5_27:                               # %next.222.i
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testq	%rax, %rax
    jne	.LBB5_30
.LBB5_18:                               # %next.327
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movzbl	79(%rsi,%r13), %eax
    cmpl	$113, %eax
    je	.LBB5_20
# %bb.19:                               # %next.327
    cmpl	$108, %eax
    jne	.LBB5_51
.LBB5_20:                               # %next.341
    xorl	%r12d, %r12d
    cmpb	$108, %al
    setne	%bl
    movb	$0, 79(%rsi,%r13)
    movq	32(%rsp), %rax                  # 8-byte Reload
    movzbl	(%rax), %r13d
    testq	%r13, %r13
    movq	8(%rsp), %rdi                   # 8-byte Reload
    je	.LBB5_21
# %bb.31:                               # %next.341
    cmpl	$1, %r13d
    jne	.LBB5_32
# %bb.41:                               # %bb.float.i49
    movq	%r14, %rdx
    callq	asmx_x86_float_condition@PLT
.LBB5_42:                               # %x86_read_condition.exit105
    testq	%rax, %rax
    movq	24(%rsp), %rcx                  # 8-byte Reload
    je	.LBB5_51
# %bb.43:
    movb	%bl, %r12b
    leaq	52(,%r12,4), %r14
.LBB5_44:                               # %bb.operands
    movq	16(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_51
# %bb.45:                               # %next.365
    movq	%rax, %r15
    movq	%rcx, %rbx
    movq	24(%rcx), %rdi
    testq	%r14, %r14
    jne	.LBB5_47
# %bb.46:                               # %next.369
    movl	$52, %esi
    movq	%rdi, %r14
    callq	asmx_x86_register@PLT
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    testq	%rax, %rax
    sete	%cl
    leaq	52(,%rcx,4), %r14
.LBB5_47:                               # %bb.explicit
    movq	%r14, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB5_51
# %bb.48:                               # %next.382
    movq	%rax, %r12
    movq	8(%rbx), %rdi
    movq	%r14, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB5_51
# %bb.49:                               # %next.391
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
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movdqu	%xmm0, 8(%rdx)
    movq	x86_cmov@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$52, %r14d
    jne	.LBB5_52
# %bb.50:                               # %next.410
    movq	x86_load_trunc@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB5_52
.LBB5_21:
    movq	%r13, %rax
    jmp	.LBB5_52
.LBB5_32:                               # %next.6.i.i53.preheader
    movb	%bl, 32(%rsp)                   # 1-byte Spill
    movq	x86_branch_codes@GOTPCREL(%rip), %rbx
    leaq	20(%rbx), %r15
    xorl	%ebp, %ebp
    .p2align	4
.LBB5_33:                               # %next.6.i.i53
                                        # =>This Inner Loop Header: Depth=1
    leaq	-20(%r15), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_35
# %bb.34:                               # %next.13.i.i99
                                        #   in Loop: Header=BB5_33 Depth=1
    addq	$-20, %rbp
    cmpb	$0, (%r15)
    leaq	20(%r15), %r15
    movl	$0, %eax
    jne	.LBB5_33
    jmp	.LBB5_52
.LBB5_35:                               # %asmx_x86_find.exit.i57
    cmpq	x86_branch_codes@GOTPCREL(%rip), %rbp
    movq	16(%rsp), %rax                  # 8-byte Reload
    je	.LBB5_51
# %bb.36:                               # %next.214.i59
    subq	%rbp, %rbx
    cmpb	$106, 8(%rbx)
    jne	.LBB5_37
.LBB5_51:
    xorl	%eax, %eax
.LBB5_52:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.LBB5_37:                               # %next.222.i65
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    leaq	8(%rbx), %rcx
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rax)
    movzbl	16(%rbx), %eax
    xorb	$115, %al
    xorb	$52, %r13b
    orb	%al, %r13b
    je	.LBB5_38
# %bb.39:                               # %next.222.i65
    movq	x86_condition@GOTPCREL(%rip), %rsi
    jmp	.LBB5_40
.LBB5_38:
    movq	x86_condition_sign@GOTPCREL(%rip), %rsi
.LBB5_40:                               # %next.222.i65
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movzbl	32(%rsp), %ebx                  # 1-byte Folded Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB5_42
.Lfunc_end5:
    .size	x86_lift_cmov, .Lfunc_end5-x86_lift_cmov
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_setcc
.LCPI6_0:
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
    .globl	asmx_lower_x86_setcc
    .type	asmx_lower_x86_setcc,@function
asmx_lower_x86_setcc:                   # @asmx_lower_x86_setcc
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
    movq	%rdx, %rbx
    movq	168(%r9), %r14
    movq	(%rdx), %r12
    testq	%r14, %r14
    je	.LBB6_8
# %bb.1:                                # %bb.extend
    movq	$-1, %rax
    cmpq	$4, %rcx
    jne	.LBB6_32
# %bb.2:                                # %next.487
    movq	%rdi, %r13
    movq	%rsi, %r15
    movq	%r9, (%rsp)                     # 8-byte Spill
    movq	x86_movzbl@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movl	$52, %ebp
    testq	%rax, %rax
    jne	.LBB6_4
# %bb.3:                                # %next.495
    movq	x86_movzbq@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    movl	$56, %ebp
    testq	%rax, %rax
    je	.LBB6_22
.LBB6_4:                                # %bb.decode
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB6_22
# %bb.5:                                # %next.513
    movq	8(%rbx), %rdi
    movl	$49, %esi
    callq	asmx_x86_register@PLT
    cmpq	%r14, %rax
    jne	.LBB6_22
# %bb.6:                                # %next.524
    movq	24(%rbx), %rdi
    movq	%rbp, %rsi
    callq	asmx_x86_register@PLT
    cmpq	%r14, %rax
    movq	$-1, %rax
    jne	.LBB6_32
# %bb.7:                                # %next.536
    movq	x86_set_value@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    pxor	%xmm0, %xmm0
    jmp	.LBB6_31
.LBB6_8:                                # %next.433
    cmpq	$2, %rcx
    jne	.LBB6_17
# %bb.9:                                # %next.437
    movzwl	(%r12), %eax
    cmpl	$25971, %eax                    # imm = 0x6573
    jne	.LBB6_17
# %bb.10:                               # %next.443
    cmpb	$116, 2(%r12)
    jne	.LBB6_17
# %bb.11:                               # %next.449
    movb	$106, 80(%rsi)
    movzbl	3(%r12), %eax
    testb	%al, %al
    je	.LBB6_17
# %bb.12:                               # %next.266.preheader.i
    movb	%al, 81(%rsi)
    movzbl	4(%r12), %eax
    testb	%al, %al
    je	.LBB6_24
# %bb.13:                               # %next.266.1.i
    movb	%al, 82(%rsi)
    movzbl	5(%r12), %eax
    testb	%al, %al
    je	.LBB6_25
# %bb.14:                               # %next.266.2.i
    movb	%al, 83(%rsi)
    movzbl	6(%r12), %eax
    testb	%al, %al
    je	.LBB6_26
# %bb.15:                               # %next.266.3.i
    movb	%al, 84(%rsi)
    cmpb	$0, 7(%r12)
    jne	.LBB6_17
# %bb.27:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     # 8-byte Spill
    movl	$5, %eax
    jmp	.LBB6_28
.LBB6_22:
    movq	$-1, %rax
    jmp	.LBB6_32
.LBB6_24:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     # 8-byte Spill
    movl	$2, %eax
    jmp	.LBB6_28
.LBB6_25:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     # 8-byte Spill
    movl	$3, %eax
    jmp	.LBB6_28
.LBB6_26:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     # 8-byte Spill
    movl	$4, %eax
.LBB6_28:                               # %next.460
    movq	%rsi, %r12
    leaq	80(%rsi), %r13
    movb	$0, (%rax,%r13)
    movq	8(%rbx), %rdi
    movl	$49, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB6_17
# %bb.29:                               # %next.468
    movq	%rax, %rbx
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	x86_read_condition@PLT
    testq	%rax, %rax
    je	.LBB6_17
# %bb.30:                               # %next.479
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
.LBB6_31:                               # %common.ret.sink.split
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	%xmm0, 168(%rax)
    movl	$1, %eax
    jmp	.LBB6_32
.LBB6_17:
    xorl	%eax, %eax
.LBB6_32:                               # %common.ret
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
.Lfunc_end6:
    .size	asmx_lower_x86_setcc, .Lfunc_end6-asmx_lower_x86_setcc
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_mark_initial_tls
.LCPI7_0:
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
    .globl	asmx_x86_mark_initial_tls
    .type	asmx_x86_mark_initial_tls,@function
asmx_x86_mark_initial_tls:              # @asmx_x86_mark_initial_tls
# %bb.0:                                # %entry
    movq	x86_fs_name@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movapd	.LCPI7_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, (%rsi,%rdi)
    retq
.Lfunc_end7:
    .size	asmx_x86_mark_initial_tls, .Lfunc_end7-asmx_x86_mark_initial_tls
                                        # -- End function
    .globl	asmx_x86_initial_symbol         # -- Begin function asmx_x86_initial_symbol
    .type	asmx_x86_initial_symbol,@function
asmx_x86_initial_symbol:                # @asmx_x86_initial_symbol
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    .p2align	4
.LBB8_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    testl	%eax, %eax
    je	.LBB8_6
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB8_1 Depth=1
    cmpl	$64, %eax
    je	.LBB8_4
# %bb.3:                                # %next.568
                                        #   in Loop: Header=BB8_1 Depth=1
    incq	%rbx
    jmp	.LBB8_1
.LBB8_4:                                # %bb.model
    movq	x86_initial_relocation@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB8_7
# %bb.5:                                # %next.578
    movq	x86_initial_relocation_lower@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB8_7
.LBB8_6:                                # %bb.invalid
    xorl	%ebx, %ebx
.LBB8_7:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end8:
    .size	asmx_x86_initial_symbol, .Lfunc_end8-asmx_x86_initial_symbol
    .cfi_endproc
                                        # -- End function
    .globl	asmx_x86_module_symbol          # -- Begin function asmx_x86_module_symbol
    .type	asmx_x86_module_symbol,@function
asmx_x86_module_symbol:                 # @asmx_x86_module_symbol
# %bb.0:                                # %entry
    movq	%rdi, %rax
    .p2align	4
.LBB9_1:                                # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    testl	%ecx, %ecx
    je	.LBB9_6
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB9_1 Depth=1
    cmpl	$64, %ecx
    je	.LBB9_4
# %bb.3:                                # %next.599
                                        #   in Loop: Header=BB9_1 Depth=1
    incq	%rax
    jmp	.LBB9_1
.LBB9_4:                                # %bb.model
    movd	1(%rax), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    andl	$-538976289, %ecx               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %ecx               # imm = 0x4F505444
    jne	.LBB9_6
# %bb.5:                                # %next.609
    movzwl	5(%rax), %ecx
    andl	$57311, %ecx                    # imm = 0xDFDF
    cmpl	$17990, %ecx                    # imm = 0x4646
    je	.LBB9_7
.LBB9_6:                                # %bb.invalid
    xorl	%eax, %eax
.LBB9_7:                                # %common.ret
    retq
.Lfunc_end9:
    .size	asmx_x86_module_symbol, .Lfunc_end9-asmx_x86_module_symbol
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_initial_tls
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
    .globl	asmx_x86_initial_tls
    .type	asmx_x86_initial_tls,@function
asmx_x86_initial_tls:                   # @asmx_x86_initial_tls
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
    movq	%rcx, %r13
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdx, %rbx
    .p2align	4
.LBB10_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    testl	%eax, %eax
    je	.LBB10_8
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB10_1 Depth=1
    cmpl	$64, %eax
    je	.LBB10_4
# %bb.3:                                # %next.568.i
                                        #   in Loop: Header=BB10_1 Depth=1
    incq	%rbx
    jmp	.LBB10_1
.LBB10_4:                               # %bb.model.i
    movq	%rdi, %r12
    movq	x86_initial_relocation@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB10_6
# %bb.5:                                # %next.578.i
    movq	x86_initial_relocation_lower@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_8
.LBB10_6:                               # %next.629
    movb	$0, (%rbx)
    movq	%r14, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB10_9
# %bb.7:                                # %next.636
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
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r15)
    movq	x86_tls_address@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    jmp	.LBB10_10
.LBB10_8:                               # %common.ret.loopexit
    xorl	%eax, %eax
    jmp	.LBB10_11
.LBB10_9:
    xorl	%eax, %eax
.LBB10_10:                              # %common.ret
    movb	$64, (%rbx)
.LBB10_11:                              # %common.ret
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
.Lfunc_end10:
    .size	asmx_x86_initial_tls, .Lfunc_end10-asmx_x86_initial_tls
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_address
.LCPI11_0:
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
.LCPI11_1:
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
.LCPI11_2:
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
.LCPI11_3:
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
.LCPI11_4:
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
    .globl	asmx_x86_address
    .type	asmx_x86_address,@function
asmx_x86_address:                       # @asmx_x86_address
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
    movq	%rdi, %rax
    movq	(%rsi), %rbx
    cmpq	%rbx, 32(%rcx)
    jne	.LBB11_5
# %bb.1:
    movq	%rbx, %r13
    .p2align	4
.LBB11_2:                               # %bb.scan.i.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r13), %edx
    testl	%edx, %edx
    je	.LBB11_52
# %bb.3:                                # %bb.scan.i.i
                                        #   in Loop: Header=BB11_2 Depth=1
    cmpl	$64, %edx
    je	.LBB11_42
# %bb.4:                                # %next.599.i.i
                                        #   in Loop: Header=BB11_2 Depth=1
    incq	%r13
    jmp	.LBB11_2
.LBB11_5:                               # %next.670
    cmpq	x86_fs_name@GOTPCREL(%rip), %rbx
    jne	.LBB11_6
# %bb.55:                               # %bb.initial_pointer
    movq	x86_initial_tls_slot@GOTPCREL(%rip), %r12
    cmpq	$5, %rdx
    je	.LBB11_56
# %bb.57:                               # %bb.initial_pointer
    cmpq	$6, %rdx
    jne	.LBB11_52
# %bb.58:                               # %next.809
    movq	16(%rsi), %rbx
    jmp	.LBB11_59
.LBB11_42:                              # %bb.model.i.i
    movd	1(%r13), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    andl	$-538976289, %edx               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %edx               # imm = 0x4F505444
    jne	.LBB11_52
# %bb.43:                               # %next.609.i.i
    movzwl	5(%r13), %edx
    andl	$57311, %edx                    # imm = 0xDFDF
    cmpl	$17990, %edx                    # imm = 0x4646
    jne	.LBB11_52
# %bb.44:                               # %next.996.i
    movzbl	7(%r13), %edx
    testl	%edx, %edx
    je	.LBB11_45
# %bb.46:                               # %next.996.i
    cmpl	$45, %edx
    je	.LBB11_48
# %bb.47:                               # %next.996.i
    cmpl	$43, %edx
    jne	.LBB11_52
.LBB11_48:                              # %next.1012.i
    movq	%rax, %r14
    leaq	7(%r13), %rdi
    movq	%rcx, %rbp
    movq	%rcx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB11_52
# %bb.49:
    movq	x86_tls_displaced@GOTPCREL(%rip), %r15
    jmp	.LBB11_50
.LBB11_6:                               # %next.676
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rcx, %r14
    movq	%rax, %r15
    movq	x86_fs_name@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB11_7
# %bb.23:                               # %bb.thread_pointer
    cmpq	$3, %r13
    jne	.LBB11_52
# %bb.24:                               # %next.931.i
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB11_52
# %bb.25:                               # %next.939.i
    movq	16(%r12), %rbx
    movq	%rbx, %rbp
    movq	%r14, %rsi
    .p2align	4
.LBB11_26:                              # %bb.modifier.i.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbp), %eax
    testl	%eax, %eax
    je	.LBB11_52
# %bb.27:                               # %bb.modifier.i.i
                                        #   in Loop: Header=BB11_26 Depth=1
    cmpl	$64, %eax
    je	.LBB11_29
# %bb.28:                               # %next.971.i.i
                                        #   in Loop: Header=BB11_26 Depth=1
    incq	%rbp
    jmp	.LBB11_26
.LBB11_7:                               # %next.683
    cmpb	$40, (%rbx)
    movq	%r14, %rsi
    movq	%r13, %rcx
    jne	.LBB11_9
# %bb.8:
    movq	%r12, %rdx
    movq	x86_zero_offset@GOTPCREL(%rip), %rbx
    xorl	%r12d, %r12d
    jmp	.LBB11_11
.LBB11_56:
    movq	x86_zero_offset@GOTPCREL(%rip), %rbx
.LBB11_59:                              # %bb.ready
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rbx, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI11_1(%rip), %xmm5          # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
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
    movq	%rbx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI11_2(%rip), %xmm1          # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm5
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm5, %xmm1
    movq	%rbx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI11_3(%rip), %xmm2          # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%edx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rbx
    pand	.LCPI11_4(%rip), %xmm2
    movd	%ebx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rcx)
    jmp	.LBB11_53
.LBB11_9:                               # %next.689
    cmpq	$4, %rcx
    jb	.LBB11_52
# %bb.10:                               # %next.693
    movq	%rbx, %rdi
    callq	asmx_literal@PLT
    movq	%r13, %rcx
    movq	%r12, %rdx
    movq	%r14, %rsi
    xorl	%r12d, %r12d
    testq	%rax, %rax
    cmoveq	%rbx, %r12
    addq	$8, %rdx
    decq	%rcx
.LBB11_11:                              # %bb.base
    movq	(%rdx), %rax
    cmpb	$40, (%rax)
    jne	.LBB11_52
# %bb.12:                               # %next.715
    cmpq	$3, %rcx
    jne	.LBB11_17
# %bb.13:                               # %next.719
    movq	16(%rdx), %rax
    cmpb	$41, (%rax)
    jne	.LBB11_52
# %bb.14:                               # %next.727
    movq	8(%rdx), %r13
    movq	x86_rip_name@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB11_15
# %bb.20:                               # %bb.pc_relative
    testq	%r12, %r12
    je	.LBB11_52
# %bb.21:                               # %next.761
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	x86_rip_relative@PLT
    testq	%rax, %rax
    je	.LBB11_52
# %bb.22:
    movq	x86_rip_slot@GOTPCREL(%rip), %r12
    jmp	.LBB11_41
.LBB11_29:                              # %bb.suffix.i.i
    movd	1(%rbp), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB11_52
# %bb.30:                               # %next.981.i.i
    movzbl	5(%rbp), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB11_52
# %bb.31:                               # %bb.address.i.i
    movzbl	6(%rbp), %eax
    testl	%eax, %eax
    je	.LBB11_32
# %bb.33:                               # %bb.address.i.i
    cmpl	$45, %eax
    je	.LBB11_35
# %bb.34:                               # %bb.address.i.i
    cmpl	$43, %eax
    jne	.LBB11_52
.LBB11_35:                              # %next.1012.i.i
    leaq	6(%rbp), %rdi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB11_52
# %bb.36:
    movq	x86_tls_displaced@GOTPCREL(%rip), %r13
    jmp	.LBB11_37
.LBB11_17:                              # %bb.indexed
    testq	%r12, %r12
    jne	.LBB11_52
# %bb.18:                               # %next.747
    movq	%r15, %rdi
    callq	x86_indexed_address@PLT
    testq	%rax, %rax
    je	.LBB11_52
# %bb.19:
    movq	x86_index_slot@GOTPCREL(%rip), %r12
    movq	%r14, %rcx
    jmp	.LBB11_59
.LBB11_45:
    movq	%rcx, %rbp
    movq	%rax, %r14
    movq	x86_tls_address@GOTPCREL(%rip), %r15
.LBB11_50:                              # %bb.named.i
    movb	$0, (%r13)
    movq	%rbx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB11_51
# %bb.54:                               # %x86_tls_symbol.exit
    movq	x86_tls_slot@GOTPCREL(%rip), %r12
    movq	%r12, %xmm0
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%rbp, %rdx
    movq	%xmm0, 8(%rbp)
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbp, %r14
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movb	$64, (%r13)
    testq	%rax, %rax
    je	.LBB11_52
.LBB11_41:
    movq	x86_zero_offset@GOTPCREL(%rip), %rbx
    movq	%r14, %rcx
    jmp	.LBB11_59
.LBB11_51:                              # %x86_tls_symbol.exit.thread66
    movb	$64, (%r13)
.LBB11_52:                              # %common.ret.loopexit102
    xorl	%eax, %eax
.LBB11_53:                              # %common.ret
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
.LBB11_15:                              # %next.737
    .cfi_def_cfa_offset 64
    testq	%r12, %r12
    jne	.LBB11_52
# %bb.16:                               # %next.739
    movl	$56, %esi
    movq	%r13, %rdi
    callq	asmx_x86_register@PLT
    movq	%rax, %r12
    testq	%rax, %rax
    movq	%r15, %rax
    movq	%r14, %rcx
    jne	.LBB11_59
    jmp	.LBB11_52
.LBB11_32:
    movq	x86_tls_address@GOTPCREL(%rip), %r13
.LBB11_37:                              # %bb.named.i.i
    movb	$0, (%rbp)
    movq	%rbx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB11_38
# %bb.39:                               # %x86_fs_address.exit
    movq	x86_tls_slot@GOTPCREL(%rip), %r12
    movq	%r12, %xmm0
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
    movapd	.LCPI11_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%r14, %rdx
    movq	%xmm0, 8(%r14)
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movb	$64, (%rbp)
    testq	%rax, %rax
    jne	.LBB11_41
    jmp	.LBB11_52
.LBB11_38:                              # %x86_fs_address.exit.thread61
    movb	$64, (%rbp)
    jmp	.LBB11_52
.Lfunc_end11:
    .size	asmx_x86_address, .Lfunc_end11-asmx_x86_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_indexed_address
.LCPI12_0:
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
    .globl	x86_indexed_address
    .type	x86_indexed_address,@function
x86_indexed_address:                    # @x86_indexed_address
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
    cmpq	$4, %rcx
    jb	.LBB12_16
# %bb.1:                                # %next.828
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	8(%rdx), %rdi
    cmpb	$44, (%rdi)
    jne	.LBB12_3
# %bb.2:
    movq	x86_zero_offset@GOTPCREL(%rip), %r15
    jmp	.LBB12_5
.LBB12_3:                               # %next.836
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB12_16
# %bb.4:                                # %next.842
    movq	%rax, %r15
    addq	$8, %r12
    decq	%r13
.LBB12_5:                               # %bb.punctuation
    movq	%r13, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	.LBB12_16
# %bb.6:                                # %next.856
    movq	8(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB12_16
# %bb.7:                                # %next.864
    movq	16(%r12), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB12_16
# %bb.8:                                # %next.872
    movq	24(%r12), %rdx
    cmpq	$4, %r13
    jne	.LBB12_10
# %bb.9:
    xorl	%ecx, %ecx
    cmpb	$41, (%rdx)
    jne	.LBB12_16
.LBB12_17:                              # %next.902
    movzbl	%cl, %ecx
    movd	%ecx, %xmm1
    movd	%r15d, %xmm2
    movq	%r15, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	.LCPI12_0(%rip), %xmm0          # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm2            # xmm2 = xmm2[0],xmm5[0],xmm2[1],xmm5[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rbx)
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
    movq	%xmm1, 16(%rbx)
    movq	x86_index_address@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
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
.LBB12_10:                              # %next.876
    .cfi_def_cfa_offset 48
    cmpb	$44, (%rdx)
    jne	.LBB12_16
# %bb.11:                               # %next.882
    movq	32(%r12), %rdi
    movq	%rbx, %rsi
    movq	%rax, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB12_16
# %bb.12:                               # %next.891
    movq	(%rbx), %rcx
    leaq	-1(%rcx), %rdx
    movq	%rcx, %rsi
    xorq	%rdx, %rsi
    cmpq	%rdx, %rsi
    jbe	.LBB12_16
# %bb.13:                               # %next.891.split
    rep		bsfq	%rcx, %rcx
    cmpq	$3, %rcx
    ja	.LBB12_16
# %bb.14:                               # %bb.end_scale
    movq	%r13, %rax
    movq	40(%r12), %rdx
    cmpb	$41, (%rdx)
    je	.LBB12_17
.LBB12_16:                              # %common.ret
    xorl	%eax, %eax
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
.Lfunc_end12:
    .size	x86_indexed_address, .Lfunc_end12-x86_indexed_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_fs_address
.LCPI13_0:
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
    .globl	x86_fs_address
    .type	x86_fs_address,@function
x86_fs_address:                         # @x86_fs_address
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$3, %rcx
    jne	.LBB13_6
# %bb.1:                                # %next.931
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
    movq	8(%rdx), %rax
    cmpb	$58, (%rax)
    jne	.LBB13_7
# %bb.2:                                # %next.939
    movq	16(%rdx), %rbx
    movq	%rbx, %r12
    .p2align	4
.LBB13_3:                               # %bb.modifier.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	.LBB13_7
# %bb.4:                                # %bb.modifier.i
                                        #   in Loop: Header=BB13_3 Depth=1
    cmpl	$64, %eax
    je	.LBB13_9
# %bb.5:                                # %next.971.i
                                        #   in Loop: Header=BB13_3 Depth=1
    incq	%r12
    jmp	.LBB13_3
.LBB13_6:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB13_9:                               # %bb.suffix.i
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movd	1(%r12), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB13_7
# %bb.10:                               # %next.981.i
    movzbl	5(%r12), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB13_7
# %bb.11:                               # %bb.address.i
    movzbl	6(%r12), %eax
    testl	%eax, %eax
    je	.LBB13_18
# %bb.12:                               # %bb.address.i
    cmpl	$45, %eax
    je	.LBB13_14
# %bb.13:                               # %bb.address.i
    cmpl	$43, %eax
    jne	.LBB13_7
.LBB13_14:                              # %next.1012.i
    movq	%rdi, %r14
    leaq	6(%r12), %rdi
    movq	%rsi, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB13_7
# %bb.15:
    movq	x86_tls_displaced@GOTPCREL(%rip), %r15
    jmp	.LBB13_19
.LBB13_7:                               # %common.ret.loopexit
    xorl	%eax, %eax
.LBB13_8:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.LBB13_18:
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    movq	%rsi, %r13
    movq	x86_tls_address@GOTPCREL(%rip), %r15
.LBB13_19:                              # %bb.named.i
    movb	$0, (%r12)
    movq	%rbx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB13_22
# %bb.20:                               # %next.1027.i
    movq	x86_tls_slot@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movapd	.LCPI13_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%r13, %rdx
    movq	%xmm0, 8(%r13)
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    jmp	.LBB13_23
.LBB13_22:
    xorl	%eax, %eax
.LBB13_23:                              # %bb.restore.i
    movb	$64, (%r12)
    jmp	.LBB13_8
.Lfunc_end13:
    .size	x86_fs_address, .Lfunc_end13-x86_fs_address
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_tls_symbol
.LCPI14_0:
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
    .globl	x86_tls_symbol
    .type	x86_tls_symbol,@function
x86_tls_symbol:                         # @x86_tls_symbol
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
    movq	%rdx, %r12
    testq	%r8, %r8
    je	.LBB14_4
    .p2align	4
.LBB14_1:                               # %bb.scan.i
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	.LBB14_21
# %bb.2:                                # %bb.scan.i
                                        #   in Loop: Header=BB14_1 Depth=1
    cmpl	$64, %eax
    je	.LBB14_10
# %bb.3:                                # %next.599.i
                                        #   in Loop: Header=BB14_1 Depth=1
    incq	%r12
    jmp	.LBB14_1
    .p2align	4
.LBB14_6:                               # %next.971
                                        #   in Loop: Header=BB14_4 Depth=1
    incq	%r12
.LBB14_4:                               # %bb.modifier
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	.LBB14_21
# %bb.5:                                # %bb.modifier
                                        #   in Loop: Header=BB14_4 Depth=1
    cmpl	$64, %eax
    jne	.LBB14_6
# %bb.7:                                # %bb.suffix
    movd	1(%r12), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               # imm = 0x464F5054
    jne	.LBB14_21
# %bb.8:                                # %next.981
    movzbl	5(%r12), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	.LBB14_21
# %bb.9:                                # %bb.address
    movq	%r12, %rax
    addq	$6, %rax
    jmp	.LBB14_13
.LBB14_10:                              # %bb.model.i
    movd	1(%r12), %xmm0                  # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               # imm = 0xDFDFDFDF
    cmpl	$1330664516, %eax               # imm = 0x4F505444
    jne	.LBB14_21
# %bb.11:                               # %next.609.i
    movzwl	5(%r12), %eax
    andl	$57311, %eax                    # imm = 0xDFDF
    cmpl	$17990, %eax                    # imm = 0x4646
    jne	.LBB14_21
# %bb.12:                               # %next.996
    movq	%r12, %rax
    addq	$7, %rax
.LBB14_13:                              # %bb.addend
    movzbl	(%rax), %r8d
    testl	%r8d, %r8d
    je	.LBB14_14
# %bb.15:                               # %bb.addend
    cmpl	$45, %r8d
    je	.LBB14_17
# %bb.16:                               # %bb.addend
    cmpl	$43, %r8d
    jne	.LBB14_21
.LBB14_17:                              # %next.1012
    movq	%rcx, %rbp
    movq	%rdi, %rbx
    movq	%rdx, %r15
    movq	%rax, %rdi
    movq	%rsi, %r13
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB14_21
# %bb.18:
    movq	x86_tls_displaced@GOTPCREL(%rip), %r14
    movq	%r15, %rdx
    jmp	.LBB14_19
.LBB14_21:                              # %common.ret.loopexit58
    xorl	%eax, %eax
.LBB14_22:                              # %common.ret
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
.LBB14_14:
    .cfi_def_cfa_offset 64
    movq	%rcx, %rbp
    movq	%rdi, %rbx
    movq	%rsi, %r13
    movq	x86_tls_address@GOTPCREL(%rip), %r14
.LBB14_19:                              # %bb.named
    movb	$0, (%r12)
    movq	%rdx, %r15
    movq	%rdx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB14_20
# %bb.23:                               # %next.1027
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
    movapd	.LCPI14_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r13, %rdx
    movq	%xmm0, 8(%r13)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%r15, %rcx
    callq	asmx_render@PLT
    movb	$64, (%r12)
    jmp	.LBB14_22
.LBB14_20:
    xorl	%eax, %eax
    movb	$64, (%r12)
    jmp	.LBB14_22
.Lfunc_end14:
    .size	x86_tls_symbol, .Lfunc_end14-x86_tls_symbol
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_tls_pointer
.LCPI15_0:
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
    .globl	asmx_lower_x86_tls_pointer
    .type	asmx_lower_x86_tls_pointer,@function
asmx_lower_x86_tls_pointer:             # @asmx_lower_x86_tls_pointer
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
    movq	%rdx, %rbx
    movq	160(%r8), %r14
    movq	(%rdx), %r13
    testq	%r14, %r14
    je	.LBB15_6
# %bb.1:                                # %bb.complete_pointer
    movq	$-1, %rax
    cmpq	$7, %rcx
    jne	.LBB15_37
# %bb.2:                                # %next.1132
    movq	%rdi, %r12
    movq	%rsi, %r15
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	x86_lea_q@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_15
# %bb.3:                                # %bb.complete_address.thread
    movq	16(%rbx), %rcx
    cmpb	$40, (%rcx)
    jne	.LBB15_26
# %bb.4:                                # %next.1162
    movq	%rax, %rbp
    movq	24(%rbx), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    cmpq	%r14, %rax
    je	.LBB15_18
    jmp	.LBB15_26
.LBB15_6:                               # %next.1058
    cmpq	$6, %rcx
    jne	.LBB15_14
# %bb.7:                                # %next.1062
    movq	%rdi, %r15
    movq	%rsi, %r14
    movq	%r8, %r12
    movq	x86_move_q@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_14
# %bb.8:                                # %next.1070
    movq	8(%rbx), %rdi
    movq	x86_fs_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_14
# %bb.9:                                # %next.1080
    movq	16(%rbx), %rax
    cmpb	$58, (%rax)
    jne	.LBB15_14
# %bb.10:                               # %next.1088
    movq	24(%rbx), %rdi
    movq	x86_zero_offset@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_14
# %bb.11:                               # %next.1098
    movq	32(%rbx), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	.LBB15_37
# %bb.12:                               # %next.1106
    movq	40(%rbx), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	.LBB15_37
# %bb.13:                               # %next.1114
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
    movapd	.LCPI15_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 160(%r12)
    movq	x86_tls_kill_base@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    callq	asmx_render@PLT
    jmp	.LBB15_36
.LBB15_14:
    xorl	%eax, %eax
    jmp	.LBB15_37
.LBB15_15:                              # %next.1140
    movq	%rax, %rbp
    movq	x86_add_q@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_26
# %bb.16:                               # %bb.complete_address
    movq	16(%rbx), %rax
    cmpb	$40, (%rax)
    jne	.LBB15_26
# %bb.17:                               # %bb.initial_rip
    movq	24(%rbx), %rdi
    movq	x86_rip_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB15_26
.LBB15_18:                              # %bb.closing_paren
    movq	32(%rbx), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	.LBB15_37
# %bb.19:                               # %next.1187
    movq	40(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB15_37
# %bb.20:                               # %next.1195
    movq	48(%rbx), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB15_26
# %bb.21:                               # %next.1203
    movq	8(%rbx), %rdx
    testq	%rbp, %rbp
    je	.LBB15_32
# %bb.22:                               # %next.1207
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rax, %rcx
    xorl	%r8d, %r8d
    callq	x86_tls_symbol@PLT
    movq	(%rsp), %rcx                    # 8-byte Reload
    jmp	.LBB15_34
.LBB15_32:                              # %bb.initial_tls
    cmpq	%r14, %rax
    jne	.LBB15_26
# %bb.33:                               # %next.1222
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rcx
    callq	asmx_x86_initial_tls@PLT
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	$0, 40(%rcx)
.LBB15_34:                              # %bb.validated
    testq	%rax, %rax
    movq	$-1, %rax
    je	.LBB15_37
# %bb.35:                               # %next.1235
    movq	$0, 160(%rcx)
.LBB15_36:                              # %common.ret
    movl	$1, %eax
    jmp	.LBB15_37
.LBB15_26:
    movq	$-1, %rax
.LBB15_37:                              # %common.ret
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
.Lfunc_end15:
    .size	asmx_lower_x86_tls_pointer, .Lfunc_end15-asmx_lower_x86_tls_pointer
    .cfi_endproc
                                        # -- End function
    .globl	x86_rip_relative                # -- Begin function x86_rip_relative
    .type	x86_rip_relative,@function
x86_rip_relative:                       # @x86_rip_relative
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	%rdx, %r12
    .p2align	4
.LBB16_1:                               # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %ebp
    testl	%ebp, %ebp
    je	.LBB16_5
# %bb.2:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cmpl	$43, %ebp
    je	.LBB16_9
# %bb.3:                                # %bb.scan
                                        #   in Loop: Header=BB16_1 Depth=1
    cmpl	$45, %ebp
    je	.LBB16_9
# %bb.4:                                # %next.1257
                                        #   in Loop: Header=BB16_1 Depth=1
    incq	%r12
    jmp	.LBB16_1
.LBB16_9:                               # %bb.displaced
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB16_6
# %bb.10:                               # %next.1283
    movb	$0, (%r12)
    movq	%rbx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB16_12
# %bb.11:                               # %next.1290
    movq	x86_rip_displaced@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movb	%bpl, (%r12)
    jmp	.LBB16_7
.LBB16_5:                               # %bb.direct
    movq	%rbx, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB16_6
# %bb.8:                                # %next.1264
    movq	x86_rip_address@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.LBB16_12:                              # %bb.bad_name
    .cfi_def_cfa_offset 48
    movb	%bpl, (%r12)
.LBB16_6:                               # %common.ret
    xorl	%eax, %eax
.LBB16_7:                               # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end16:
    .size	x86_rip_relative, .Lfunc_end16-x86_rip_relative
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_lea
.LCPI17_0:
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
    .globl	x86_lea
    .type	x86_lea,@function
x86_lea:                                # @x86_lea
    .cfi_startproc
# %bb.0:                                # %entry
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jae	.LBB17_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB17_2:                               # %next.1319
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
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rdi, %r12
    movq	%rsi, %rbx
    movq	(%rdx), %rbp
    movq	x86_lea_q@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %r14
    testq	%rax, %rax
    jne	.LBB17_4
# %bb.3:                                # %next.1329
    movq	x86_lea_l@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB17_14
.LBB17_4:                               # %bb.operands
    movq	8(%r13), %rdi
    movq	x86_fs_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB17_14
# %bb.6:                                # %next.1347
    leaq	8(%r13), %rbp
    movq	-24(%rbp,%r15,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB17_14
# %bb.7:                                # %next.1362
    xorl	%eax, %eax
    testq	%r14, %r14
    setne	%al
    movq	-8(%r13,%r15,8), %rdi
    leaq	52(,%rax,4), %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB17_14
# %bb.8:                                # %next.1376
    movq	%rax, %r13
    addq	$-3, %r15
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB17_14
# %bb.9:                                # %next.1389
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
    movapd	.LCPI17_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rbx, %rdx
    movq	%xmm0, 8(%rbx)
    movq	x86_lea_address@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%r14, %r14
    jne	.LBB17_15
# %bb.10:                               # %next.1403
    movq	x86_load_trunc@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB17_15
.LBB17_14:
    xorl	%eax, %eax
.LBB17_15:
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
.Lfunc_end17:
    .size	x86_lea, .Lfunc_end17-x86_lea
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_got
.LCPI18_0:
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
    .globl	x86_got
    .type	x86_got,@function
x86_got:                                # @x86_got
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$7, %rcx
    jne	.LBB18_1
# %bb.3:                                # %next.1422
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
    movq	%rdx, %r14
    movq	%rdi, %rbx
    movq	%rsi, %r12
    movq	(%rdx), %rdi
    movq	x86_move_q@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB18_18
# %bb.4:                                # %next.1432
    movq	24(%r14), %rdi
    movq	x86_rip_name@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB18_18
# %bb.5:                                # %next.1442
    movq	16(%r14), %rax
    cmpb	$40, (%rax)
    jne	.LBB18_18
# %bb.6:                                # %next.1450
    movq	32(%r14), %rax
    cmpb	$41, (%rax)
    jne	.LBB18_18
# %bb.7:                                # %next.1458
    movq	40(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB18_18
# %bb.8:                                # %next.1466
    movq	48(%r14), %rdi
    movl	$56, %esi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB18_18
# %bb.9:                                # %next.1474
    movq	8(%r14), %r15
    movq	%r15, %r14
    .p2align	4
.LBB18_10:                              # %bb.scan
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %ecx
    testl	%ecx, %ecx
    je	.LBB18_18
# %bb.11:                               # %bb.scan
                                        #   in Loop: Header=BB18_10 Depth=1
    cmpl	$64, %ecx
    je	.LBB18_13
# %bb.12:                               # %next.1485
                                        #   in Loop: Header=BB18_10 Depth=1
    incq	%r14
    jmp	.LBB18_10
.LBB18_1:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB18_13:                              # %bb.suffix
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rax, %r13
    movq	x86_got_suffix@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB18_15
# %bb.14:                               # %next.1495
    movq	x86_got_suffix_lower@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB18_18
.LBB18_15:                              # %bb.address
    movb	$0, (%r14)
    movq	%r15, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB18_17
# %bb.16:                               # %next.1510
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
    movapd	.LCPI18_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r12, %rdx
    movq	%xmm0, 8(%r12)
    movq	x86_got_address@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rcx
    movq	%rax, %rbx
    callq	asmx_render@PLT
    movq	%rbx, %rax
.LBB18_17:                              # %bb.restore
    movb	$64, (%r14)
    jmp	.LBB18_19
.LBB18_18:                              # %common.ret.loopexit
    xorl	%eax, %eax
.LBB18_19:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.Lfunc_end18:
    .size	x86_got, .Lfunc_end18-x86_got
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_memory
.LCPI19_0:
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
    .globl	asmx_x86_memory
    .type	asmx_x86_memory,@function
asmx_x86_memory:                        # @asmx_x86_memory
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
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jb	.LBB19_28
# %bb.2:                                # %next.1540
    movq	%rdx, %r12
    movq	%rdi, %r15
    movq	%rcx, %rbx
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	x86_memory_codes@GOTPCREL(%rip), %rbp
    addq	$16, %rbp
    movq	(%rdx), %r13
    xorl	%r14d, %r14d
    .p2align	4
.LBB19_3:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-16(%rbp), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB19_5
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB19_3 Depth=1
    cmpb	$0, 16(%rbp)
    leaq	32(%rbp), %rbp
    jne	.LBB19_3
    jmp	.LBB19_29
.LBB19_5:                               # %asmx_x86_find.exit
    cmpq	$16, %rbp
    je	.LBB19_28
# %bb.7:                                # %next.1551
    movzbl	8(%rbp), %r14d
    movq	8(%r12), %r13
    cmpb	$37, (%r13)
    jne	.LBB19_9
# %bb.8:                                # %next.1561
    movq	x86_fs_name@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB19_18
.LBB19_9:                               # %bb.load_instruction
    cmpb	$0, -8(%rbp)
    je	.LBB19_28
# %bb.10:                               # %next.1573
    leaq	8(%r12), %r13
    movq	-24(%r13,%rbx,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB19_28
# %bb.11:                               # %next.1588
    movq	-8(%r12,%rbx,8), %rdi
    movq	%r14, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB19_28
# %bb.12:                               # %next.1600
    movq	%rax, %r14
    addq	$-3, %rbx
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rbx, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB19_28
# %bb.13:                               # %next.1613
    cmpb	$116, 9(%rbp)
    leaq	-8(%rbp), %rbp
    setne	%r15b
    movq	x86_load@GOTPCREL(%rip), %rsi
.LBB19_14:                              # %bb.render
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
    movapd	.LCPI19_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movq	(%rsp), %rdx                    # 8-byte Reload
    movdqu	%xmm0, (%rdx)
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movl	$1, %r14d
    testb	%r15b, %r15b
    jne	.LBB19_29
# %bb.15:                               # %next.1673
    movq	x86_load_trunc@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	(%rsp), %rdx                    # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB19_29
.LBB19_18:                              # %bb.store_instruction
    cmpb	$0, (%rbp)
    je	.LBB19_28
# %bb.19:                               # %next.1624
    movq	%r13, %rdi
    movq	%r14, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB19_28
# %bb.20:                               # %next.1631
    movq	%rax, %r14
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB19_28
# %bb.21:                               # %next.1639
    addq	$-3, %rbx
    addq	$24, %r12
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB19_28
# %bb.22:
    movq	x86_store@GOTPCREL(%rip), %rsi
    movb	$1, %r15b
    jmp	.LBB19_14
.LBB19_28:
    xorl	%r14d, %r14d
.LBB19_29:                              # %common.ret
    movq	%r14, %rax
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
.Lfunc_end19:
    .size	asmx_x86_memory, .Lfunc_end19-asmx_x86_memory
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function x86_memory_alu
.LCPI20_0:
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
    .globl	x86_memory_alu
    .type	x86_memory_alu,@function
x86_memory_alu:                         # @x86_memory_alu
    .cfi_startproc
# %bb.0:                                # %entry
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jae	.LBB20_2
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB20_2:                               # %next.1695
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
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	x86_memory_alu_codes@GOTPCREL(%rip), %rbp
    leaq	17(%rbp), %r12
    movq	(%rdx), %r13
    xorl	%ebx, %ebx
    .p2align	4
.LBB20_3:                               # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-17(%r12), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB20_6
# %bb.4:                                # %next.13.i
                                        #   in Loop: Header=BB20_3 Depth=1
    addq	$-17, %rbx
    cmpb	$0, (%r12)
    leaq	17(%r12), %r12
    jne	.LBB20_3
    jmp	.LBB20_5
.LBB20_6:                               # %asmx_x86_find.exit
    cmpq	x86_memory_alu_codes@GOTPCREL(%rip), %rbx
    je	.LBB20_5
# %bb.7:                                # %next.1706
    movq	-16(%r15,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB20_5
# %bb.8:                                # %next.1723
    subq	%rbx, %rbp
    movzbl	16(%rbp), %ebx
    movzbl	%bl, %esi
    movq	-8(%r15,%r14,8), %rdi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB20_5
# %bb.9:                                # %next.1735
    movq	%rax, %r13
    addq	$-3, %r14
    addq	$8, %r15
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	(%rsp), %rcx                    # 8-byte Reload
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB20_5
# %bb.10:                               # %next.1748
    addq	$8, %rbp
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
    movapd	.LCPI20_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movq	(%rsp), %rcx                    # 8-byte Reload
    movdqu	%xmm0, (%rcx)
    cmpb	$56, %bl
    jne	.LBB20_16
# %bb.11:                               # %next.1748
    movq	x86_memory_alu_wide@GOTPCREL(%rip), %rsi
    jmp	.LBB20_17
.LBB20_5:
    xorl	%eax, %eax
.LBB20_18:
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
.LBB20_16:
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    movq	x86_memory_alu_word@GOTPCREL(%rip), %rsi
.LBB20_17:                              # %next.1748
    movq	%rax, %rdi
    movq	(%rsp), %rdx                    # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	8(%rsp), %rax                   # 8-byte Reload
    movb	$0, (%rax)
    movl	$1, %eax
    jmp	.LBB20_18
.Lfunc_end20:
    .size	x86_memory_alu, .Lfunc_end20-x86_memory_alu
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_full             # -- Begin function asmx_lower_x86_full
    .type	asmx_lower_x86_full,@function
asmx_lower_x86_full:                    # @asmx_lower_x86_full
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
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	asmx_x86_control@PLT
    testq	%rax, %rax
    je	.LBB21_2
.LBB21_1:
    movl	$1, %eax
    jmp	.LBB21_14
.LBB21_2:                               # %next.1794
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	x86_got@PLT
    testq	%rax, %rax
    je	.LBB21_3
.LBB21_14:                              # %bb.done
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
.LBB21_3:                               # %next.1805
    .cfi_def_cfa_offset 48
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_x86_memory@PLT
    testq	%rax, %rax
    jne	.LBB21_1
# %bb.5:                                # %next.1816
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	%rbx, %r8
    callq	x86_memory_alu@PLT
    testq	%rax, %rax
    jne	.LBB21_1
# %bb.7:                                # %next.1829
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	x86_lea@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB21_14
# %bb.8:                                # %next.1840
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_lower_x86@PLT
    testq	%rax, %rax
    je	.LBB21_13
# %bb.9:                                # %next.1851
    movq	(%r14), %rcx
    cmpb	$109, (%rcx)
    jne	.LBB21_12
# %bb.10:                               # %next.1859
    cmpb	$111, 1(%rcx)
    jne	.LBB21_12
# %bb.11:                               # %next.1865
    cmpb	$118, 2(%rcx)
    je	.LBB21_14
.LBB21_12:                              # %bb.clobber
    movb	$0, (%rbx)
    jmp	.LBB21_14
.LBB21_13:
    xorl	%eax, %eax
    jmp	.LBB21_14
.Lfunc_end21:
    .size	asmx_lower_x86_full, .Lfunc_end21-asmx_lower_x86_full
    .cfi_endproc
                                        # -- End function
    .type	x86_compare_codes,@object       # @x86_compare_codes
    .section	.rodata,"a",@progbits
    .globl	x86_compare_codes
x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_compare_codes, 100

    .type	x86_branch_codes,@object        # @x86_branch_codes
    .globl	x86_branch_codes
x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_branch_codes, 480

    .type	x86_memory_codes,@object        # @x86_memory_codes
    .globl	x86_memory_codes
x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	x86_memory_codes, 448

    .type	x86_compare_wide,@object        # @x86_compare_wide
    .globl	x86_compare_wide
x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"
    .size	x86_compare_wide, 48

    .type	x86_compare_word,@object        # @x86_compare_word
    .globl	x86_compare_word
x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"
    .size	x86_compare_word, 52

    .type	x86_test_wide,@object           # @x86_test_wide
    .globl	x86_test_wide
x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_wide, 51

    .type	x86_test_word,@object           # @x86_test_word
    .globl	x86_test_word
x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"
    .size	x86_test_word, 53

    .type	x86_condition,@object           # @x86_condition
    .globl	x86_condition
x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"
    .size	x86_condition, 44

    .type	x86_condition_sign,@object      # @x86_condition_sign
    .globl	x86_condition_sign
x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"
    .size	x86_condition_sign, 120

    .type	x86_branch,@object              # @x86_branch
    .globl	x86_branch
x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"
    .size	x86_branch, 31

    .type	x86_branch_jump,@object         # @x86_branch_jump
    .globl	x86_branch_jump
x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"
    .size	x86_branch_jump, 20

    .type	x86_jmp,@object                 # @x86_jmp
    .globl	x86_jmp
x86_jmp:
    .asciz	"jmp"
    .size	x86_jmp, 4

    .type	x86_jmpq,@object                # @x86_jmpq
    .globl	x86_jmpq
x86_jmpq:
    .asciz	"jmpq"
    .size	x86_jmpq, 5

    .type	x86_cmov,@object                # @x86_cmov
    .globl	x86_cmov
x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"
    .size	x86_cmov, 35

    .type	x86_set_value,@object           # @x86_set_value
    .globl	x86_set_value
x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"
    .size	x86_set_value, 24

    .type	x86_movzbl,@object              # @x86_movzbl
    .globl	x86_movzbl
x86_movzbl:
    .asciz	"movzbl"
    .size	x86_movzbl, 7

    .type	x86_movzbq,@object              # @x86_movzbq
    .globl	x86_movzbq
x86_movzbq:
    .asciz	"movzbq"
    .size	x86_movzbq, 7

    .type	x86_load,@object                # @x86_load
    .globl	x86_load
x86_load:
    .asciz	"    #a #b, #c, #d\n"
    .size	x86_load, 19

    .type	x86_store,@object               # @x86_store
    .globl	x86_store
x86_store:
    .asciz	"    #a #c, #d, #b\n"
    .size	x86_store, 19

    .type	x86_load_trunc,@object          # @x86_load_trunc
    .globl	x86_load_trunc
x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"
    .size	x86_load_trunc, 18

    .type	x86_zero_offset,@object         # @x86_zero_offset
    .globl	x86_zero_offset
x86_zero_offset:
    .asciz	"0"
    .size	x86_zero_offset, 2

    .type	x86_rip_name,@object            # @x86_rip_name
    .globl	x86_rip_name
x86_rip_name:
    .asciz	"%rip"
    .size	x86_rip_name, 5

    .type	x86_rip_slot,@object            # @x86_rip_slot
    .globl	x86_rip_slot
x86_rip_slot:
    .asciz	"__asmx_rip_address"
    .size	x86_rip_slot, 19

    .type	x86_index_slot,@object          # @x86_index_slot
    .globl	x86_index_slot
x86_index_slot:
    .asciz	"__asmx_x86_indexed"
    .size	x86_index_slot, 19

    .type	x86_index_address,@object       # @x86_index_address
    .globl	x86_index_address
x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"
    .size	x86_index_address, 87

    .type	x86_fs_name,@object             # @x86_fs_name
    .globl	x86_fs_name
x86_fs_name:
    .asciz	"%fs"
    .size	x86_fs_name, 4

    .type	x86_tls_slot,@object            # @x86_tls_slot
    .globl	x86_tls_slot
x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"
    .size	x86_tls_slot, 23

    .type	x86_tls_address,@object         # @x86_tls_address
    .globl	x86_tls_address
x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"
    .size	x86_tls_address, 27

    .type	x86_tls_displaced,@object       # @x86_tls_displaced
    .globl	x86_tls_displaced
x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"
    .size	x86_tls_displaced, 32

    .type	x86_tls_kill_base,@object       # @x86_tls_kill_base
    .globl	x86_tls_kill_base
x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"
    .size	x86_tls_kill_base, 19

    .type	x86_initial_tls_slot,@object    # @x86_initial_tls_slot
    .globl	x86_initial_tls_slot
x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"
    .size	x86_initial_tls_slot, 23

    .type	x86_initial_relocation,@object  # @x86_initial_relocation
    .globl	x86_initial_relocation
x86_initial_relocation:
    .asciz	"@GOTTPOFF"
    .size	x86_initial_relocation, 10

    .type	x86_initial_relocation_lower,@object # @x86_initial_relocation_lower
    .globl	x86_initial_relocation_lower
x86_initial_relocation_lower:
    .asciz	"@gottpoff"
    .size	x86_initial_relocation_lower, 10

    .type	x86_add_q,@object               # @x86_add_q
    .globl	x86_add_q
x86_add_q:
    .asciz	"addq"
    .size	x86_add_q, 5

    .type	x86_rip_address,@object         # @x86_rip_address
    .globl	x86_rip_address
x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"
    .size	x86_rip_address, 33

    .type	x86_rip_displaced,@object       # @x86_rip_displaced
    .globl	x86_rip_displaced
x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"
    .size	x86_rip_displaced, 38

    .type	x86_lea_address,@object         # @x86_lea_address
    .globl	x86_lea_address
x86_lea_address:
    .asciz	"    add #b, #c, #d\n"
    .size	x86_lea_address, 20

    .type	x86_lea_q,@object               # @x86_lea_q
    .globl	x86_lea_q
x86_lea_q:
    .asciz	"leaq"
    .size	x86_lea_q, 5

    .type	x86_lea_l,@object               # @x86_lea_l
    .globl	x86_lea_l
x86_lea_l:
    .asciz	"leal"
    .size	x86_lea_l, 5

    .type	x86_move_q,@object              # @x86_move_q
    .globl	x86_move_q
x86_move_q:
    .asciz	"movq"
    .size	x86_move_q, 5

    .type	x86_got_suffix,@object          # @x86_got_suffix
    .globl	x86_got_suffix
x86_got_suffix:
    .asciz	"@GOTPCREL"
    .size	x86_got_suffix, 10

    .type	x86_got_suffix_lower,@object    # @x86_got_suffix_lower
    .globl	x86_got_suffix_lower
x86_got_suffix_lower:
    .asciz	"@gotpcrel"
    .size	x86_got_suffix_lower, 10

    .type	x86_got_address,@object         # @x86_got_address
    .globl	x86_got_address
x86_got_address:
    .asciz	"    addr #b, #s\n"
    .size	x86_got_address, 17

    .type	x86_memory_alu_codes,@object    # @x86_memory_alu_codes
    .globl	x86_memory_alu_codes
x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"
    .size	x86_memory_alu_codes, 205

    .type	x86_memory_alu_wide,@object     # @x86_memory_alu_wide
    .globl	x86_memory_alu_wide
x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_wide, 71

    .type	x86_memory_alu_word,@object     # @x86_memory_alu_word
    .globl	x86_memory_alu_word
x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"
    .size	x86_memory_alu_word, 71

    .section	".note.GNU-stack","",@progbits
