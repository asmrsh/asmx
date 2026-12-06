    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function floating_record
.LCPI0_0:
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
    .globl	floating_record
    .type	floating_record,@function
floating_record:                        # @floating_record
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
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	%rdi, %r15
    movq	floating_operations@GOTPCREL(%rip), %rbx
    xorl	%r13d, %r13d
    movq	%rbx, %r14
    jmp	.LBB0_1
    .p2align	4
.LBB0_11:                               # %bb.advance
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	6(%r14), %rbx
    incq	%r13
    cmpb	$0, 6(%r14)
    movq	%rbx, %r14
    je	.LBB0_8
.LBB0_1:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    leaq	(%r14,%rax), %r12
    incq	%r12
    addq	%rax, %r14
    movq	%r12, %rdi
    callq	strlen@PLT
    addq	%rax, %r14
    incq	%r14
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB0_11
# %bb.2:                                # %next.31
                                        #   in Loop: Header=BB0_1 Depth=1
    addq	%r15, %rbp
    movq	%rbp, %rdi
    movq	floating_suffix32@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_3
# %bb.4:                                # %next.42
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rdi
    movq	floating_suffix64@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB0_11
# %bb.5:
    movl	$5, %eax
    jmp	.LBB0_6
.LBB0_3:
    movl	$4, %eax
.LBB0_6:                                # %bb.matched
    movzbl	5(%r14), %ecx
    testq	%rcx, %rcx
    je	.LBB0_10
# %bb.7:                                # %bb.matched
    cmpl	%ecx, %eax
    je	.LBB0_10
.LBB0_8:
    xorl	%r14d, %r14d
    jmp	.LBB0_9
.LBB0_10:                               # %bb.write
    incq	%r14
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
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%eax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movq	(%rsp), %rax                    # 8-byte Reload
    movdqu	%xmm1, (%rax)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rax)
.LBB0_9:                                # %common.ret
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
.Lfunc_end0:
    .size	floating_record, .Lfunc_end0-floating_record
    .cfi_endproc
                                        # -- End function
    .globl	floating_type                   # -- Begin function floating_type
    .type	floating_type,@function
floating_type:                          # @floating_type
# %bb.0:                                # %entry
    movq	%rsi, %rax
    testq	%rdi, %rdi
    cmovneq	%rdi, %rax
    retq
.Lfunc_end1:
    .size	floating_type, .Lfunc_end1-floating_type
                                        # -- End function
    .globl	floating_suffix                 # -- Begin function floating_suffix
    .type	floating_suffix,@function
floating_suffix:                        # @floating_suffix
# %bb.0:                                # %entry
    cmpq	$4, %rdi
    jne	.LBB2_1
# %bb.2:                                # %entry
    movq	floating_ir32@GOTPCREL(%rip), %rax
    retq
.LBB2_1:
    movq	floating_ir64@GOTPCREL(%rip), %rax
    retq
.Lfunc_end2:
    .size	floating_suffix, .Lfunc_end2-floating_suffix
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_float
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
    .globl	asmx_emit_float
    .type	asmx_emit_float,@function
asmx_emit_float:                        # @asmx_emit_float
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
    subq	$248, %rsp
    .cfi_def_cfa_offset 304
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r15
    movq	%r8, 112(%rsp)                  # 8-byte Spill
    movq	%rdx, %rbx
    movq	%rsi, %r12
    movq	%rdi, %r14
    movq	%rcx, 56(%rsp)                  # 8-byte Spill
    leaq	64(%rcx), %rsi
    movq	(%rdi), %rdi
    callq	floating_record@PLT
    testq	%rax, %rax
    je	.LBB3_10
# %bb.1:                                # %next.116
    movq	%r15, 152(%rsp)                 # 8-byte Spill
    movzbl	2(%rax), %r15d
    leaq	2(,%r15,2), %rdx
    movl	$1, %ecx
    cmpq	%rdx, %r12
    jne	.LBB3_34
# %bb.2:                                # %next.139
    movq	%r14, 40(%rsp)                  # 8-byte Spill
    movq	%rbx, 8(%rsp)                   # 8-byte Spill
    movq	56(%rsp), %r12                  # 8-byte Reload
    leaq	96(%r12), %rbx
    movq	64(%r12), %rcx
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	72(%r12), %rdx
    movq	80(%r12), %rcx
    movq	%rcx, 128(%rsp)                 # 8-byte Spill
    movzbl	3(%rax), %ecx
    movb	%cl, 7(%rsp)                    # 1-byte Spill
    movzbl	(%rax), %edi
    testq	%rdi, %rdi
    cmoveq	%rdx, %rdi
    movzbl	1(%rax), %eax
    testq	%rax, %rax
    movq	%rdx, 136(%rsp)                 # 8-byte Spill
    cmoveq	%rdx, %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	%rdi, 80(%rsp)                  # 8-byte Spill
    callq	asmx_llvm_type@PLT
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    movq	%rbx, 144(%rsp)                 # 8-byte Spill
    movq	%rbx, %rdi
    movq	%r15, 48(%rsp)                  # 8-byte Spill
    testq	%r15, %r15
    je	.LBB3_7
# %bb.3:                                # %next.158.preheader
    leaq	32(%r12), %rbx
    movq	40(%rsp), %rax                  # 8-byte Reload
    leaq	16(%rax), %r14
    movq	48(%rsp), %r15                  # 8-byte Reload
    leaq	96(%r12), %rdi
    .p2align	4
.LBB3_4:                                # %next.158
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_13
# %bb.5:                                # %next.171
                                        #   in Loop: Header=BB3_4 Depth=1
    movq	%rdi, %r13
    movq	8(%r14), %rdi
    movq	%r12, %rsi
    movq	%r12, %rbp
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdx
    movq	112(%rsp), %rcx                 # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB3_13
# %bb.6:                                # %next.184
                                        #   in Loop: Header=BB3_4 Depth=1
    movq	16(%r12), %r8
    movq	%r8, %xmm0
    leaq	1(%r8), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm4, %xmm1                    # xmm1 = xmm4[0],xmm1[1]
    movdqa	.LCPI3_1(%rip), %xmm6           # xmm6 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm6, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$24, %xmm2
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	.LCPI3_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm3
    andpd	%xmm5, %xmm1
    packuswb	%xmm3, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm4, %xmm1
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI3_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm1
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm3
    por	%xmm1, %xmm3
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%ecx, %xmm1
    psllq	$48, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    shrq	$56, %rax
    movdqa	.LCPI3_4(%rip), %xmm7           # xmm7 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm7, %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%r12)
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
    andpd	%xmm5, %xmm4
    andpd	%xmm5, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm6, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movdqa	.LCPI3_5(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm3, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%r8, %rax
    shrq	$56, %rax
    pand	%xmm7, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rbx)
    movl	$1, %r9d
    movq	%r13, %rdi
    leaq	64(%rbp), %rsi
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%rbp, %rcx
    callq	asmx_render_cast@PLT
    movq	%rax, %rdi
    addq	$8, %rbx
    addq	$16, %r14
    decq	%r15
    movq	%rbp, %r12
    jne	.LBB3_4
.LBB3_7:                                # %bb.instruction
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	16(%r14), %rsi
    movq	%rsi, %xmm2
    leaq	1(%rsi), %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm7, %xmm4
    pandn	%xmm1, %xmm4
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm1, %xmm5                    # xmm5 = xmm1[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm8           # xmm8 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm8, %xmm0
    andpd	%xmm8, %xmm5
    packuswb	%xmm0, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI3_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm4
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm0, %xmm3
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI3_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%ecx, %xmm4
    psllq	$48, %xmm4
    movdqa	%xmm1, %xmm5
    pandn	%xmm4, %xmm5
    por	%xmm3, %xmm5
    shrq	$56, %rax
    movdqa	.LCPI3_4(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm9, %xmm5
    movd	%eax, %xmm3
    psllq	$56, %xmm3
    por	%xmm5, %xmm3
    movq	%xmm3, 16(%r14)
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm4, %xmm6                    # xmm6 = xmm4[0],xmm6[1]
    movapd	%xmm6, 208(%rsp)
    movapd	%xmm5, 224(%rsp)
    andpd	%xmm8, %xmm5
    andpd	%xmm8, %xmm6
    packuswb	%xmm5, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    movzbl	216(%rsp), %eax
    movzbl	208(%rsp), %ecx
    movzbl	232(%rsp), %edx
    psllq	$8, %xmm6
    movdqa	%xmm7, %xmm4
    pandn	%xmm2, %xmm4
    por	%xmm6, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 192(%rsp)
    movzbl	200(%rsp), %r9d
    movdqa	.LCPI3_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm4
    shufps	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
    pshuflw	$232, %xmm3, %xmm2              # xmm2 = xmm3[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm2, %xmm2            # xmm2 = xmm2[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm2, %xmm3              # xmm3 = xmm2[0,1,0,2,4,5,6,7]
    movdqa	%xmm5, %xmm2
    pandn	%xmm3, %xmm2
    por	%xmm4, %xmm2
    movq	%rsi, %r8
    shrq	$56, %r8
    movl	192(%rsp), %r13d
    shll	$8, %r13d
    orl	%edx, %r13d
    movzbl	%sil, %edx
    shll	$8, %ecx
    orl	%edx, %ecx
    shll	$16, %eax
    orl	%ecx, %eax
    movl	224(%rsp), %ecx
    shll	$24, %ecx
    orl	%eax, %ecx
    movd	%ecx, %xmm5
    pand	%xmm9, %xmm2
    movd	%r8d, %xmm3
    shll	$8, %r8d
    psllq	$56, %xmm3
    por	%xmm2, %xmm3
    leaq	64(%r12), %r15
    movq	%xmm3, (%r15)
    movzbl	7(%rsp), %ebx                   # 1-byte Folded Reload
    cmpb	$2, %bl
    movq	%rsi, 120(%rsp)                 # 8-byte Spill
    jne	.LBB3_11
# %bb.8:                                # %bb.call_intrinsic
    movl	%r9d, 80(%rsp)                  # 4-byte Spill
    movq	%r8, 24(%rsp)                   # 8-byte Spill
    movdqa	%xmm5, 64(%rsp)                 # 16-byte Spill
    movq	%rdi, %rbp
    movq	136(%rsp), %r14                 # 8-byte Reload
    movq	128(%rsp), %rax                 # 8-byte Reload
    leal	(%r14,%rax,2), %ecx
    addb	$60, %cl
    movq	152(%rsp), %rdx                 # 8-byte Reload
    movq	(%rdx), %rax
    btsq	%rcx, %rax
    movq	%rax, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$8, %xmm5
    movdqa	%xmm4, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm5, %xmm2                    # xmm2 = xmm5[0],xmm2[1]
    movdqa	%xmm7, %xmm5
    pandn	%xmm3, %xmm5
    psrlq	$24, %xmm3
    psrlq	$32, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm8, %xmm4
    andpd	%xmm8, %xmm2
    packuswb	%xmm4, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    por	%xmm5, %xmm2
    movq	%rax, %rcx
    shrq	$40, %rcx
    pand	%xmm0, %xmm2
    movd	%ecx, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm0
    por	%xmm2, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI3_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rdx)
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_llvm_type@PLT
    cmpq	$4, %r14
    jne	.LBB3_14
# %bb.9:                                # %bb.call_intrinsic
    movq	floating_ir32@GOTPCREL(%rip), %rcx
    jmp	.LBB3_15
.LBB3_10:
    movl	$2, %ecx
    jmp	.LBB3_34
.LBB3_13:
    movl	$1, %ecx
    jmp	.LBB3_34
.LBB3_11:                               # %next.225
    leaq	80(%r12), %rax
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 176(%rsp)
    movzwl	%cx, %ecx
    movzbl	176(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	184(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm8, %xmm0
    andpd	%xmm8, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 72(%r12)
    movq	floating_ir_plain@GOTPCREL(%rip), %rsi
    movq	104(%rsp), %r12                 # 8-byte Reload
    movq	%r12, %rcx
    jmp	.LBB3_16
.LBB3_14:
    movq	floating_ir64@GOTPCREL(%rip), %rcx
.LBB3_15:                               # %bb.call_intrinsic
    movq	%rbp, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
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
    movapd	.LCPI3_0(%rip), %xmm8           # xmm8 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm8, %xmm2
    andpd	%xmm8, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rdx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 160(%rsp)
    movzwl	%dx, %eax
    movzbl	160(%rsp), %edx
    shll	$16, %edx
    orl	%eax, %edx
    movl	168(%rsp), %eax
    shll	$24, %eax
    orl	%edx, %eax
    movd	%eax, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm8, %xmm1
    andpd	%xmm8, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm3            # xmm3 = xmm3[0],xmm5[0],xmm3[1],xmm5[1]
    punpcklqdq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0]
    movdqu	%xmm0, 72(%r12)
    leaq	88(%r12), %rax
    movq	floating_ir_call@GOTPCREL(%rip), %rsi
    movq	104(%rsp), %r12                 # 8-byte Reload
    movdqa	64(%rsp), %xmm5                 # 16-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    movl	80(%rsp), %r9d                  # 4-byte Reload
.LBB3_16:                               # %bb.parameters
    pinsrw	$2, %r13d, %xmm5
    movdqa	%xmm5, 64(%rsp)                 # 16-byte Spill
    orl	%r9d, %r8d
    movq	%r8, 24(%rsp)                   # 8-byte Spill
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
    andpd	%xmm8, %xmm2
    andpd	%xmm8, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rax)
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$0, 48(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_23
# %bb.17:                               # %next.286.lr.ph
    movd	%r12d, %xmm7
    movq	%r12, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm7            # xmm7 = xmm7[0],xmm3[0],xmm7[1],xmm3[1]
    cmpb	$2, %bl
    movdqa	.LCPI3_1(%rip), %xmm5           # xmm5 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    jne	.LBB3_19
# %bb.18:                               # %next.286.lr.ph
    movq	floating_ir_parameter@GOTPCREL(%rip), %r12
    jmp	.LBB3_20
.LBB3_19:
    movq	floating_ir_operand@GOTPCREL(%rip), %r12
.LBB3_20:                               # %next.286.lr.ph
    movq	56(%rsp), %rbp                  # 8-byte Reload
    movq	32(%rbp), %rcx
    movq	%rcx, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm5, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movdqa	.LCPI3_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	.LCPI3_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movdqa	%xmm7, 80(%rsp)                 # 16-byte Spill
    punpcklqdq	%xmm7, %xmm0            # xmm0 = xmm0[0],xmm7[0]
    movdqu	%xmm0, 64(%rbp)
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	48(%rsp), %r14                  # 8-byte Reload
    cmpl	$1, %r14d
    je	.LBB3_23
# %bb.21:                               # %next.286.preheader
    leaq	40(%rbp), %rbx
    decq	%r14
    movq	floating_ir_comma@GOTPCREL(%rip), %r13
    .p2align	4
.LBB3_22:                               # %next.286
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    movq	%r13, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	(%rbx), %rcx
    movq	%rcx, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movapd	.LCPI3_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm4
    andpd	%xmm2, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movdqa	.LCPI3_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	.LCPI3_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    punpcklqdq	80(%rsp), %xmm0         # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 64(%rbp)
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    addq	$8, %rbx
    decq	%r14
    jne	.LBB3_22
.LBB3_23:                               # %bb.close
    movdqa	64(%rsp), %xmm0                 # 16-byte Reload
    pinsrw	$3, 24(%rsp), %xmm0             # 4-byte Folded Reload
    movzbl	7(%rsp), %ecx                   # 1-byte Folded Reload
    cmpb	$1, %cl
    movdqa	%xmm0, 64(%rsp)                 # 16-byte Spill
    jne	.LBB3_25
# %bb.24:                               # %next.334
    movq	32(%rsp), %rbp                  # 8-byte Reload
    movq	%rbp, %rdi
    movq	%rax, %r12
    callq	asmx_llvm_type@PLT
    movq	floating_ir_conversion@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r12
    movq	40(%rsp), %rbx                  # 8-byte Reload
    movq	8(%rsp), %r14                   # 8-byte Reload
    jmp	.LBB3_29
.LBB3_25:                               # %bb.complete
    cmpb	$2, %cl
    movq	40(%rsp), %rbx                  # 8-byte Reload
    movq	32(%rsp), %rbp                  # 8-byte Reload
    movq	8(%rsp), %r14                   # 8-byte Reload
    jne	.LBB3_27
# %bb.26:                               # %bb.complete
    movq	floating_ir_close@GOTPCREL(%rip), %rsi
    jmp	.LBB3_28
.LBB3_27:
    movq	floating_ir_nl@GOTPCREL(%rip), %rsi
.LBB3_28:                               # %bb.complete
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r12
.LBB3_29:                               # %bb.result_value
    movdqa	64(%rsp), %xmm0                 # 16-byte Reload
    movq	%xmm0, (%r15)
    cmpq	$7, %rbp
    jne	.LBB3_31
# %bb.30:                               # %bb.comparison
    movq	floating_ir_boolean@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB3_32
.LBB3_31:                               # %next.362
    movq	floating_ir_result@GOTPCREL(%rip), %rsi
    movq	56(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    movq	120(%rsp), %r8                  # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render_cast@PLT
.LBB3_32:                               # %bb.assign
    movq	%rax, %r12
    movq	8(%rbx), %r13
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	112(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    movl	$1, %ecx
    je	.LBB3_34
# %bb.33:                               # %next.403
    movq	floating_ir_store@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	8(%r14), %rsi
    movq	144(%rsp), %rdi                 # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
.LBB3_34:                               # %common.ret
    movl	%ecx, %eax
    addq	$248, %rsp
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
.Lfunc_end3:
    .size	asmx_emit_float, .Lfunc_end3-asmx_emit_float
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_declare_float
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
    .globl	asmx_declare_float
    .type	asmx_declare_float,@function
asmx_declare_float:                     # @asmx_declare_float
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbx
    movq	%rsi, 40(%rsp)                  # 8-byte Spill
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	floating_operations@GOTPCREL(%rip), %r12
    movl	$2, 12(%rsp)                    # 4-byte Folded Spill
    xorl	%r13d, %r13d
    jmp	.LBB4_1
    .p2align	4
.LBB4_12:                               # %next.559
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	6(%rax), %r12
    movq	24(%rsp), %r13                  # 8-byte Reload
    incq	%r13
    addl	$2, 12(%rsp)                    # 4-byte Folded Spill
    cmpb	$0, 6(%rax)
    je	.LBB4_13
.LBB4_1:                                # %next.437
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_2 Depth 2
                                        #       Child Loop BB4_8 Depth 3
    movq	%r12, %rdi
    callq	strlen@PLT
    leaq	(%r12,%rax), %r14
    movq	%r13, 24(%rsp)                  # 8-byte Spill
    leaq	(,%r13,2), %rbp
    leaq	(%r12,%rax), %r15
    incq	%r15
    movq	%r15, %rdi
    callq	strlen@PLT
    addq	%r14, %rax
    incq	%rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movd	%r15d, %xmm4
    movq	%r15, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 48(%rsp)                 # 16-byte Spill
    movl	$4, %eax
    movb	$1, %r15b
    jmp	.LBB4_2
    .p2align	4
.LBB4_9:                                # %bb.close
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rdi
    movq	floating_ir_close@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    leaq	96(%rbx), %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB4_10
.LBB4_11:                               # %bb.next_precision
                                        #   in Loop: Header=BB4_2 Depth=2
    incq	%rbp
    movl	$5, %eax
    xorl	%r15d, %r15d
    cmpl	%ebp, 12(%rsp)                  # 4-byte Folded Reload
    je	.LBB4_12
.LBB4_2:                                # %bb.precision_entry
                                        #   Parent Loop BB4_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_8 Depth 3
    movq	40(%rsp), %rcx                  # 8-byte Reload
    btq	%rbp, %rcx
    jae	.LBB4_11
# %bb.3:                                # %next.462
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movzbl	1(%rcx), %edi
    testq	%rdi, %rdi
    movzbl	2(%rcx), %r14d
    cmoveq	%rax, %rdi
    testq	%r14, %r14
    movzbl	3(%rcx), %r13d
    cmoveq	%rax, %r14
    callq	asmx_llvm_type@PLT
    movq	%rax, %r12
    movq	%r14, %rdi
    callq	asmx_llvm_type@PLT
    movq	floating_ir64@GOTPCREL(%rip), %rcx
    testb	$1, %r15b
    je	.LBB4_5
# %bb.4:                                # %next.462
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	floating_ir32@GOTPCREL(%rip), %rcx
.LBB4_5:                                # %next.462
                                        #   in Loop: Header=BB4_2 Depth=2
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
    movapd	.LCPI4_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    punpcklqdq	48(%rsp), %xmm0         # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 8(%rbx)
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
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 24(%rbx)
    leaq	96(%rbx), %rdi
    movq	floating_ir_declaration@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    testq	%r13, %r13
    movq	floating_ir_text@GOTPCREL(%rip), %r14
    movq	floating_ir_comma@GOTPCREL(%rip), %r15
    je	.LBB4_9
# %bb.6:                                # %bb.parameter_type.peel
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    cmpl	$1, %r13d
    je	.LBB4_9
# %bb.7:                                # %bb.parameter_type.preheader
                                        #   in Loop: Header=BB4_2 Depth=2
    decq	%r13
    .p2align	4
.LBB4_8:                                # %bb.parameter_type
                                        #   Parent Loop BB4_1 Depth=1
                                        #     Parent Loop BB4_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    decq	%r13
    jne	.LBB4_8
    jmp	.LBB4_9
.LBB4_10:
    movl	$1, %r15d
.LBB4_13:                               # %common.ret
    movl	%r15d, %eax
    addq	$72, %rsp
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
.Lfunc_end4:
    .size	asmx_declare_float, .Lfunc_end4-asmx_declare_float
    .cfi_endproc
                                        # -- End function
    .type	floating_operations,@object     # @floating_operations
    .section	.rodata,"a",@progbits
    .globl	floating_operations
floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"
    .size	floating_operations, 434

    .type	floating_suffix32,@object       # @floating_suffix32
    .globl	floating_suffix32
floating_suffix32:
    .asciz	".f32"
    .size	floating_suffix32, 5

    .type	floating_suffix64,@object       # @floating_suffix64
    .globl	floating_suffix64
floating_suffix64:
    .asciz	".f64"
    .size	floating_suffix64, 5

    .type	floating_ir32,@object           # @floating_ir32
    .globl	floating_ir32
floating_ir32:
    .asciz	"f32"
    .size	floating_ir32, 4

    .type	floating_ir64,@object           # @floating_ir64
    .globl	floating_ir64
floating_ir64:
    .asciz	"f64"
    .size	floating_ir64, 4

    .type	floating_ir_plain,@object       # @floating_ir_plain
    .globl	floating_ir_plain
floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "
    .size	floating_ir_plain, 18

    .type	floating_ir_call,@object        # @floating_ir_call
    .globl	floating_ir_call
floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("
    .size	floating_ir_call, 26

    .type	floating_ir_declaration,@object # @floating_ir_declaration
    .globl	floating_ir_declaration
floating_ir_declaration:
    .asciz	"declare #b @#c#d("
    .size	floating_ir_declaration, 18

    .type	floating_ir_parameter,@object   # @floating_ir_parameter
    .globl	floating_ir_parameter
floating_ir_parameter:
    .asciz	"#b %out.#0"
    .size	floating_ir_parameter, 11

    .type	floating_ir_operand,@object     # @floating_ir_operand
    .globl	floating_ir_operand
floating_ir_operand:
    .asciz	"%out.#0"
    .size	floating_ir_operand, 8

    .type	floating_ir_text,@object        # @floating_ir_text
    .globl	floating_ir_text
floating_ir_text:
    .asciz	"#s"
    .size	floating_ir_text, 3

    .type	floating_ir_nl,@object          # @floating_ir_nl
    .globl	floating_ir_nl
floating_ir_nl:
    .asciz	"\n"
    .size	floating_ir_nl, 2

    .type	floating_ir_close,@object       # @floating_ir_close
    .globl	floating_ir_close
floating_ir_close:
    .asciz	")\n"
    .size	floating_ir_close, 3

    .type	floating_ir_comma,@object       # @floating_ir_comma
    .globl	floating_ir_comma
floating_ir_comma:
    .asciz	", "
    .size	floating_ir_comma, 3

    .type	floating_ir_conversion,@object  # @floating_ir_conversion
    .globl	floating_ir_conversion
floating_ir_conversion:
    .asciz	" to #s\n"
    .size	floating_ir_conversion, 8

    .type	floating_ir_result,@object      # @floating_ir_result
    .globl	floating_ir_result
floating_ir_result:
    .asciz	"%fp.#0"
    .size	floating_ir_result, 7

    .type	floating_ir_boolean,@object     # @floating_ir_boolean
    .globl	floating_ir_boolean
floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"
    .size	floating_ir_boolean, 33

    .type	floating_ir_store,@object       # @floating_ir_store
    .globl	floating_ir_store
floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	floating_ir_store, 30

    .section	".note.GNU-stack","",@progbits
