    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_trap_if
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
.LCPI0_1:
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
.LCPI0_2:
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .globl	asmx_emit_trap_if
    .type	asmx_emit_trap_if,@function
asmx_emit_trap_if:                      # @asmx_emit_trap_if
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movl	$1, %ebp
    cmpq	$2, %rsi
    jne	.LBB0_3
# %bb.1:                                # %next.8
    movq	%rcx, %rbx
    movq	%rdx, %r14
    leaq	8224(%rcx), %r15
    movq	8(%rdi), %rdi
    movq	%r15, %rsi
    movq	%r8, %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB0_3
# %bb.2:                                # %next.25
    leaq	8192(%rbx), %rdx
    movq	16(%r14), %rax
    movq	%rax, %xmm1
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rcx, %rsi
    shrq	$40, %rsi
    movdqa	.LCPI0_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%esi, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rcx, %rsi
    shrq	$48, %rsi
    movdqa	.LCPI0_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%esi, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rcx
    movdqa	.LCPI0_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r14)
    movq	$1, 168(%r14)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI0_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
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
    movdqu	%xmm1, 8192(%rbx)
    movq	ir_trap_branch@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	8(%r14), %rsi
    movq	%rbx, %rdi
    callq	fputs@PLT
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
.LBB0_3:                                # %common.ret
    movl	%ebp, %eax
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_emit_trap_if, .Lfunc_end0-asmx_emit_trap_if
    .cfi_endproc
                                        # -- End function
    .globl	control_target                  # -- Begin function control_target
    .type	control_target,@function
control_target:                         # @control_target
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
    leaq	48(%rsi), %rbx
    leaq	88(%rsi), %rdx
    leaq	96(%rsi), %rcx
    xorl	%r14d, %r14d
    xorl	%esi, %esi
    movq	%rbx, %r8
    callq	asmx_reference_label@PLT
    testq	%rax, %rax
    je	.LBB1_2
# %bb.1:                                # %next.81
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_host_graph_item@PLT
    movq	%rax, %r14
.LBB1_2:                                # %common.ret
    movq	%r14, %rax
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	control_target, .Lfunc_end1-control_target
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_control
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
.LCPI2_5:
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
    .globl	asmx_emit_control
    .type	asmx_emit_control,@function
asmx_emit_control:                      # @asmx_emit_control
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
    subq	$120, %rsp
    .cfi_def_cfa_offset 176
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 32(%rsp)                   # 8-byte Spill
    movq	%r8, %rbx
    movq	%rdx, %r15
    movq	%rsi, %rbp
    movq	%rdi, %r12
    movq	(%rdi), %r14
    movq	8(%rdx), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    leaq	8192(%rcx), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    leaq	48(%rdx), %r13
    cmpq	$2, %rsi
    jne	.LBB2_7
# %bb.1:                                # %next.110
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB2_8
# %bb.2:                                # %bb.label
    leaq	88(%r15), %rdx
    leaq	96(%r15), %rcx
    movq	%r14, %rdi
    movl	$1, %esi
    movq	%r13, %r8
    callq	asmx_reference_label@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.3:                                # %next.166
    movq	32(%rsp), %rbx                  # 8-byte Reload
    cmpb	$0, (%rbx)
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdi
    jne	.LBB2_6
# %bb.4:                                # %next.171
    movl	$16, %esi
    movq	%rax, %rbx
    movq	%rax, %rdi
    movq	%r13, %rdx
    callq	asmx_host_graph_item@PLT
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB2_22
# %bb.5:                                # %next.179
    movq	ir_jump@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%rbx, %rax
    movq	32(%rsp), %rbx                  # 8-byte Reload
.LBB2_6:                                # %bb.bind_label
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 80(%r15)
    movq	ir_label@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movb	$0, (%rbx)
    movq	%r15, %rdi
    callq	asmx_clear_defined@PLT
    jmp	.LBB2_12
.LBB2_7:                                # %bb.classify.thread
    movq	control_jump@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB2_22
    jmp	.LBB2_13
.LBB2_8:                                # %bb.classify
    movq	control_jump@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_13
# %bb.9:                                # %next.210
    movq	8(%r12), %rbx
    leaq	88(%r15), %rdx
    addq	$96, %r15
    movq	%rbx, %rdi
    xorl	%esi, %esi
    movq	%r15, %rcx
    movq	%r13, %r8
    callq	asmx_reference_label@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%rdi, %rdi
    je	.LBB2_22
# %bb.10:                               # %control_target.exit
    movl	$16, %esi
    movq	%r13, %rdx
    callq	asmx_host_graph_item@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB2_22
# %bb.11:                               # %next.219
    movq	ir_jump@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	32(%rsp), %rax                  # 8-byte Reload
    movb	$1, (%rax)
.LBB2_12:                               # %bb.write
    movq	%r12, %rdi
    movq	72(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB2_22
.LBB2_13:                               # %next.126
    movq	8(%rsp), %rax                   # 8-byte Reload
    addq	$8224, %rax                     # imm = 0x2020
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	control_branch@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_15
# %bb.14:                               # %next.134
    movq	control_branch_zero@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB2_23
.LBB2_15:                               # %bb.branch
    movl	$1, %eax
    cmpq	$4, %rbp
    jne	.LBB2_22
# %bb.16:                               # %next.235
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_22
# %bb.17:                               # %next.243
    movq	24(%r12), %rbp
    leaq	88(%r15), %rdx
    leaq	96(%r15), %rcx
    movq	%rbp, %rdi
    xorl	%esi, %esi
    movq	%r13, %r8
    callq	asmx_reference_label@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.18:                               # %control_target.exit172
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%r13, %rdx
    callq	asmx_host_graph_item@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.19:                               # %next.252
    movq	8(%r12), %rdi
    movq	24(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB2_21
# %bb.32:                               # %next.265
    movq	16(%r15), %rbx
    leaq	1(%rbx), %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI2_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movq	%rbx, %xmm1
    movdqa	%xmm1, 32(%rsp)                 # 16-byte Spill
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI2_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%r15)
    movq	control_branch_zero@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_34
# %bb.33:                               # %next.265
    movq	ir_branch_nonzero@GOTPCREL(%rip), %rax
    jmp	.LBB2_35
.LBB2_23:                               # %next.142
    movq	control_switch@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testb	$3, %bpl
    jne	.LBB2_22
# %bb.24:                               # %next.142
    cmpq	$4, %rbp
    jb	.LBB2_22
# %bb.25:                               # %next.142
    testq	%rcx, %rcx
    je	.LBB2_22
# %bb.26:                               # %next.331
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_22
# %bb.27:                               # %next.339
    movq	24(%r12), %r14
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	control_target@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.28:                               # %next.348
    movq	8(%r12), %rdi
    movq	24(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB2_21
# %bb.40:                               # %next.361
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
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movq	%xmm0, 8200(%rbx)
    movq	ir_switch_header@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    cmpq	$5, %rbp
    jb	.LBB2_51
# %bb.41:                               # %next.381.lr.ph
    addq	$8256, %rbx                     # imm = 0x2040
    movl	$4, %r14d
    xorl	%r13d, %r13d
    jmp	.LBB2_43
.LBB2_34:
    movq	ir_branch_zero@GOTPCREL(%rip), %rax
.LBB2_35:                               # %next.265
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movdqa	32(%rsp), %xmm4                 # 16-byte Reload
    movdqa	%xmm4, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm4, %xmm0               # xmm0 = xmm4[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	%xmm4, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm2
    packuswb	%xmm3, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    movdqa	.LCPI2_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm4, %xmm3
    por	%xmm2, %xmm3
    psrlq	$40, %xmm4
    psrlq	$48, %xmm0
    movsd	%xmm4, %xmm0                    # xmm0 = xmm4[0],xmm0[1]
    movdqa	.LCPI2_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm3, %xmm1
    shrq	$56, %rbx
    pand	.LCPI2_4(%rip), %xmm1
    movd	%ebx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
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
    movdqu	%xmm0, 8192(%rdi)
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rbp, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 96(%rsp)
    movzwl	%bp, %eax
    movzbl	96(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	104(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm3            # xmm3 = xmm3[0],xmm5[0],xmm3[1],xmm5[1]
    punpcklqdq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0]
    movdqu	%xmm0, 8208(%rdi)
    movq	ir_branch@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r13, %rdi
    callq	asmx_host_graph_block@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.36:                               # %next.310
    movq	%rax, %rbx
    movl	$16, %esi
    movq	%rax, %rdi
    movq	%r13, %rdx
    callq	asmx_host_graph_item@PLT
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB2_22
# %bb.37:                               # %next.318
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 80(%r15)
    movq	%r15, %rdi
    callq	asmx_clear_defined@PLT
    jmp	.LBB2_52
.LBB2_42:                               # %bb.new_case
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%cx, %eax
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%xmm2, (%rdx)
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movq	ir_switch_case@GOTPCREL(%rip), %rsi
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %rdi
    addq	$8, %r13
    addq	$4, %r14
    cmpq	%rbp, %r14
    jae	.LBB2_51
.LBB2_43:                               # %next.381
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_49 Depth 2
    movq	(%r12,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_21
# %bb.44:                               # %next.394
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	%rdi, 64(%rsp)                  # 8-byte Spill
    movq	16(%r12,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_21
# %bb.45:                               # %next.402
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	24(%r12,%r14,8), %rdi
    movq	%rdi, 56(%rsp)                  # 8-byte Spill
    movq	%r15, %rsi
    callq	control_target@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.46:                               # %next.411
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	%r14, 24(%rsp)                  # 8-byte Spill
    movq	8(%r12,%r14,8), %rdi
    movq	%rbx, %r14
    addq	%r13, %rbx
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB2_21
# %bb.47:                               # %next.423
                                        #   in Loop: Header=BB2_43 Depth=1
    movq	(%rbx), %rcx
    testq	%r13, %r13
    movl	$1, %eax
    movq	%r14, %rbx
    movq	24(%rsp), %r14                  # 8-byte Reload
    je	.LBB2_42
# %bb.48:                               # %next.430.preheader
                                        #   in Loop: Header=BB2_43 Depth=1
    xorl	%edx, %edx
.LBB2_49:                               # %next.430
                                        #   Parent Loop BB2_43 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    cmpq	%rcx, (%rbx,%rdx)
    je	.LBB2_22
# %bb.50:                               # %bb.duplicate
                                        #   in Loop: Header=BB2_49 Depth=2
    addq	$8, %rdx
    cmpq	%r13, %rdx
    jb	.LBB2_49
    jmp	.LBB2_42
.LBB2_21:
    movl	$1, %eax
.LBB2_22:                               # %common.ret
    addq	$120, %rsp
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
.LBB2_51:                               # %bb.close_switch
    .cfi_def_cfa_offset 176
    movq	ir_switch_end@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	32(%rsp), %rax                  # 8-byte Reload
    movb	$1, (%rax)
.LBB2_52:                               # %bb.write
    movq	8(%rsp), %r12                   # 8-byte Reload
    jmp	.LBB2_12
.Lfunc_end2:
    .size	asmx_emit_control, .Lfunc_end2-asmx_emit_control
    .cfi_endproc
                                        # -- End function
    .type	control_jump,@object            # @control_jump
    .section	.rodata,"a",@progbits
    .globl	control_jump
control_jump:
    .asciz	"jmp"
    .size	control_jump, 4

    .type	control_branch,@object          # @control_branch
    .globl	control_branch
control_branch:
    .asciz	"br"
    .size	control_branch, 3

    .type	control_branch_zero,@object     # @control_branch_zero
    .globl	control_branch_zero
control_branch_zero:
    .asciz	"brz"
    .size	control_branch_zero, 4

    .type	control_switch,@object          # @control_switch
    .globl	control_switch
control_switch:
    .asciz	"switch"
    .size	control_switch, 7

    .type	ir_jump,@object                 # @ir_jump
    .globl	ir_jump
ir_jump:
    .asciz	"  br label %bb.#s\n"
    .size	ir_jump, 19

    .type	ir_label,@object                # @ir_label
    .globl	ir_label
ir_label:
    .asciz	"bb.#s:\n"
    .size	ir_label, 8

    .type	ir_branch,@object               # @ir_branch
    .globl	ir_branch
ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"
    .size	ir_branch, 88

    .type	ir_branch_zero,@object          # @ir_branch_zero
    .globl	ir_branch_zero
ir_branch_zero:
    .asciz	"eq"
    .size	ir_branch_zero, 3

    .type	ir_branch_nonzero,@object       # @ir_branch_nonzero
    .globl	ir_branch_nonzero
ir_branch_nonzero:
    .asciz	"ne"
    .size	ir_branch_nonzero, 3

    .type	ir_switch_header,@object        # @ir_switch_header
    .globl	ir_switch_header
ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"
    .size	ir_switch_header, 33

    .type	ir_switch_case,@object          # @ir_switch_case
    .globl	ir_switch_case
ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"
    .size	ir_switch_case, 26

    .type	ir_switch_end,@object           # @ir_switch_end
    .globl	ir_switch_end
ir_switch_end:
    .asciz	"  ]\n"
    .size	ir_switch_end, 5

    .type	ir_trap_branch,@object          # @ir_trap_branch
    .globl	ir_trap_branch
ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"
    .size	ir_trap_branch, 158

    .section	".note.GNU-stack","",@progbits
