    .att_syntax
    .file	"<stdin>"
    .text
    .globl	emit_call_text                  # -- Begin function emit_call_text
    .type	emit_call_text,@function
emit_call_text:                         # @emit_call_text
# %bb.0:                                # %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rcx
    retq
.Lfunc_end0:
    .size	emit_call_text, .Lfunc_end0-emit_call_text
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_emit_call,@function
asmx_emit_call:                         # @asmx_emit_call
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
    movq	%rcx, %rbx
    movq	%rdx, %r14
    testq	%rdx, %rdx
    je	.LBB1_2
# %bb.1:
    movl	$2, %ebp
    movl	$8, %ecx
.LBB1_5:                                # %bb.signature
    movq	%rsi, %r12
    subq	%rbp, %r12
    setb	%dl
    movl	$1, %eax
    orb	%dl, %sil
    testb	$1, %sil
    jne	.LBB1_13
# %bb.6:                                # %next.42
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%rdi, %r13
    movq	(%rcx,%rdi), %r15
    leaq	112(%rbx), %rsi
    movq	%r15, %rdi
    callq	asmx_find_contract@PLT
    testq	%rax, %rax
    je	.LBB1_12
# %bb.7:                                # %next.58
    xorl	%ecx, %ecx
    cmpq	$6, (%rax)
    sete	%cl
    cmpq	%rcx, %r14
    jne	.LBB1_12
# %bb.8:                                # %next.67
    movq	8(%rax), %rsi
    shrq	%r12
    cmpq	%rsi, %r12
    jne	.LBB1_12
# %bb.9:                                # %next.79
    movq	%rax, %r12
    leaq	104(%rbx), %rcx
    leaq	120(%rbx), %r8
    movq	%r15, %rdi
                                        # kill: def $esi killed $esi killed $rsi
    xorl	%edx, %edx
    callq	asmx_reference_function@PLT
    testl	%eax, %eax
    movl	$1, %eax
    je	.LBB1_13
# %bb.10:                               # %next.91
    movq	112(%rsp), %r11
    movq	104(%rsp), %r10
    movq	96(%rsp), %rax
    leaq	(,%rbp,8), %rdi
    addq	%r13, %rdi
    testq	%r14, %r14
    je	.LBB1_15
# %bb.11:
    xorl	%ecx, %ecx
    jmp	.LBB1_16
.LBB1_2:                                # %next.21
    movl	$1, %eax
    cmpq	$4, %rsi
    jb	.LBB1_13
# %bb.3:                                # %next.25
    movq	16(%rdi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB1_13
# %bb.4:
    movl	$4, %ebp
    movl	$24, %ecx
    jmp	.LBB1_5
.LBB1_12:                               # %bb.invalid_signature
    movq	%r15, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 16(%rsp)
    movzwl	%r15w, %eax
    movzbl	16(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	24(%rsp), %eax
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
    movq	%xmm2, 128(%rbx)
    movl	$2, %eax
.LBB1_13:                               # %common.ret
    addq	$40, %rsp
    .cfi_def_cfa_offset 56
.LBB1_14:                               # %common.ret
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
.LBB1_15:                               # %next.98
    .cfi_def_cfa_offset 96
    movq	8(%r13), %rcx
.LBB1_16:                               # %bb.emit
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	%rbx, %r8
    movq	(%rsp), %r9                     # 8-byte Reload
    pushq	%r11
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	32(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_bound_call@PLT
    addq	$72, %rsp
    .cfi_adjust_cfa_offset -72
    jmp	.LBB1_14
.Lfunc_end1:
    .size	asmx_emit_call, .Lfunc_end1-asmx_emit_call
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_emit_indirect_call,@function
asmx_emit_indirect_call:                # @asmx_emit_indirect_call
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
    xorl	%eax, %eax
    testq	%rdx, %rdx
    sete	%al
    leaq	4(,%rax,2), %rbx
    movq	%rsi, %r13
    subq	%rbx, %r13
    setb	%al
    orb	%al, %sil
    testb	$1, %sil
    jne	.LBB2_11
# %bb.1:                                # %next.148
    testq	%rdx, %rdx
    je	.LBB2_3
# %bb.2:
    movq	$0, 8(%rsp)                     # 8-byte Folded Spill
    jmp	.LBB2_5
.LBB2_3:                                # %next.150
    movq	16(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_11
# %bb.4:
    movq	8(%rdi), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
.LBB2_5:                                # %bb.fetch
    shll	$3, %ebx
    movq	-16(%rdi,%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_11
# %bb.6:                                # %next.178
    movq	-24(%rdi,%rbx), %rax
    movq	-8(%rdi,%rbx), %rbp
    leaq	112(%rcx), %rsi
    movq	%rdi, 40(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    movq	%r9, %r12
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    movq	%rcx, %r15
    movq	%rdx, %r14
    callq	asmx_find_contract@PLT
    testq	%rax, %rax
    je	.LBB2_11
# %bb.7:                                # %next.192
    shrq	%r13
    cmpq	8(%rax), %r13
    jne	.LBB2_11
# %bb.8:                                # %next.204
    xorl	%edi, %edi
    cmpq	$6, (%rax)
    sete	%dil
    cmpq	%rdi, %r14
    jne	.LBB2_11
# %bb.9:                                # %next.213
    movq	%r15, %rdx
    movq	136(%rsp), %rcx
    leaq	8624(%r12), %r13
    movq	%rbp, %rdi
    movq	%r13, %rsi
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    je	.LBB2_10
.LBB2_11:                               # %common.ret
    movl	$1, %eax
    addq	$72, %rsp
    .cfi_def_cfa_offset 56
.LBB2_12:                               # %common.ret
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
.LBB2_10:                               # %next.226
    .cfi_def_cfa_offset 128
    movq	16(%r15), %rbp
    leaq	1(%rbp), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm0               # xmm0 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm1
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movq	%r13, %rcx
    leaq	8576(%r12), %r13
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm0
    andpd	%xmm2, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm1
    movq	%rax, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    movq	%rax, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI2_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%r15)
    movl	$3, %edx
    movl	$1, %r9d
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rbp, %r8
    callq	asmx_render_cast@PLT
    movq	8(%r15), %rsi
    movq	%r12, %rdi
    callq	fputs@PLT
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	24(%rsp), %r9                   # 8-byte Reload
    cmpl	$-1, %eax
    je	.LBB2_11
# %bb.13:                               # %next.255
    movq	%r15, %rcx
    leaq	8704(%r12), %r15
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 48(%rsp)
    movzwl	%bp, %eax
    movzbl	48(%rsp), %esi
    shll	$16, %esi
    orl	%eax, %esi
    movl	56(%rsp), %eax
    shll	$24, %eax
    orl	%esi, %eax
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
    movq	%xmm2, 8576(%r12)
    movq	call_pointer@GOTPCREL(%rip), %rsi
    movq	%rdx, %r14
    movq	%r15, %rdi
    movq	%r13, %rdx
    movq	%rcx, %r13
    xorl	%ecx, %ecx
    movq	%r12, 16(%rsp)                  # 8-byte Spill
    movq	%r8, %rbp
    movq	%r9, %r12
    callq	asmx_render@PLT
    addq	%r14, %rbx
    movq	%rbx, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	%r13, %r8
    movq	%rbp, %r9
    pushq	144(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	144(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	144(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_bound_call@PLT
    addq	$104, %rsp
    .cfi_adjust_cfa_offset -104
    jmp	.LBB2_12
.Lfunc_end2:
    .size	asmx_emit_indirect_call, .Lfunc_end2-asmx_emit_indirect_call
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_emit_bound_call,@function
asmx_emit_bound_call:                   # @asmx_emit_bound_call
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
    subq	$280, %rsp                      # imm = 0x118
    .cfi_def_cfa_offset 336
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 72(%rsp)                   # 8-byte Spill
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movq	%rdi, %r12
    movq	360(%rsp), %rdi
    movq	336(%rsp), %r14
    movq	(%rsi), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	%rsi, 136(%rsp)                 # 8-byte Spill
    movq	8(%rsi), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	(%r8), %rax
    movq	%rax, 144(%rsp)                 # 8-byte Spill
    movq	8(%r8), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movzbl	(%r9), %eax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movq	%r9, 64(%rsp)                   # 8-byte Spill
    movzbl	3(%r9), %eax
    movb	%al, 10(%rsp)                   # 1-byte Spill
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    movzbl	(%rdx), %eax
    testq	%rdi, %rdi
    movb	%al, 11(%rsp)                   # 1-byte Spill
    je	.LBB3_1
# %bb.2:                                # %next.328
    callq	asmx_target_class@PLT
    movl	%eax, %eax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    jmp	.LBB3_3
.LBB3_1:
    movq	$0, 104(%rsp)                   # 8-byte Folded Spill
.LBB3_3:                                # %bb.workspace
    leaq	8192(%r14), %rbx
    leaq	8576(%r14), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    leaq	8624(%r14), %r15
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    movq	%r15, 152(%rsp)                 # 8-byte Spill
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    je	.LBB3_15
# %bb.4:                                # %next.344.lr.ph
    movzbl	10(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 256(%rsp)                # 16-byte Spill
    movq	136(%rsp), %rax                 # 8-byte Reload
    leaq	16(%rax), %r13
    movq	%rbx, %r8
    movq	80(%rsp), %rbp                  # 8-byte Reload
    jmp	.LBB3_5
    .p2align	4
.LBB3_14:                               # %bb.advance
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	176(%rsp), %r13                 # 8-byte Reload
    addq	$8, %r13
    movq	88(%rsp), %r8                   # 8-byte Reload
    addq	$8, %r8
    movq	120(%rsp), %r12                 # 8-byte Reload
    addq	$16, %r12
    decq	%rax
    movq	336(%rsp), %r14
    movq	152(%rsp), %r15                 # 8-byte Reload
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rax, %rbp
    je	.LBB3_15
.LBB3_5:                                # %next.344
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r12), %rax
    movl	$1, 12(%rsp)                    # 4-byte Folded Spill
    cmpb	$44, (%rax)
    jne	.LBB3_51
# %bb.6:                                # %next.357
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	8(%r12), %rsi
    movq	(%r13), %rdi
    cmpq	$6, %rdi
    movq	%r12, 120(%rsp)                 # 8-byte Spill
    movq	%r13, 176(%rsp)                 # 8-byte Spill
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    jbe	.LBB3_7
# %bb.9:                                # %bb.vector_argument
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%rbp, 48(%rsp)                  # 8-byte Spill
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	16(%rcx), %rdx
    movq	%rdx, %xmm0
    leaq	1(%rdx), %rax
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
    movq	%rax, %r9
    shrq	$40, %r9
    movdqa	.LCPI3_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm1
    movd	%r9d, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm3
    por	%xmm1, %xmm3
    movq	%rax, %r9
    shrq	$48, %r9
    movdqa	.LCPI3_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%r9d, %xmm1
    psllq	$48, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    shrq	$56, %rax
    movdqa	.LCPI3_4(%rip), %xmm7           # xmm7 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm7, %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%rcx)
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
    movapd	%xmm4, 224(%rsp)
    movapd	%xmm3, 240(%rsp)
    andpd	%xmm5, %xmm3
    andpd	%xmm5, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    movzbl	232(%rsp), %eax
    movl	%eax, 160(%rsp)                 # 4-byte Spill
    movzbl	224(%rsp), %ebx
    movzbl	248(%rsp), %eax
    movl	%eax, 128(%rsp)                 # 4-byte Spill
    psllq	$8, %xmm4
    movdqa	%xmm6, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm4, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	%xmm1, 208(%rsp)
    movzbl	216(%rsp), %eax
    movl	%eax, 132(%rsp)                 # 4-byte Spill
    movdqa	.LCPI3_5(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm3, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rdx, %r14
    shrq	$56, %r14
    movl	208(%rsp), %r12d
    movl	240(%rsp), %ebp
    pand	%xmm7, %xmm1
    movd	%r14d, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%r8)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	%rdx, %r15
    movq	%rdi, %r13
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	352(%rsp), %r9
    pushq	360(%rsp)
    .cfi_adjust_cfa_offset 8
    callq	asmx_send_vector@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testl	%eax, %eax
    jne	.LBB3_51
# %bb.10:                               # %next.439
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpq	$13, %r13
    movq	48(%rsp), %rax                  # 8-byte Reload
    jb	.LBB3_14
# %bb.11:                               # %next.439
                                        #   in Loop: Header=BB3_5 Depth=1
    cmpb	$0, 10(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_14
# %bb.12:                               # %next.445
                                        #   in Loop: Header=BB3_5 Depth=1
    shll	$8, %r12d
    addl	128(%rsp), %r12d                # 4-byte Folded Reload
    movzbl	%r15b, %eax
    shll	$8, %ebx
    orl	%eax, %ebx
    movl	160(%rsp), %eax                 # 4-byte Reload
    shll	$16, %eax
    orl	%ebx, %eax
    shll	$24, %ebp
    orl	%eax, %ebp
    movd	%ebp, %xmm0
    pinsrw	$2, %r12d, %xmm0
    shll	$8, %r14d
    addl	132(%rsp), %r14d                # 4-byte Folded Reload
    pinsrw	$3, %r14d, %xmm0
    movdqa	%xmm0, 160(%rsp)                # 16-byte Spill
    movq	%r13, %rdi
    callq	asmx_llvm_type@PLT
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	160(%rsp), %xmm1                # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	336(%rsp), %rbx
    movdqu	%xmm1, 8576(%rbx)
    movdqa	256(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, 8592(%rbx)
    movq	%rbx, %rdi
    movq	call_alloc_argument@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	144(%rsp), %rsi                 # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB3_51
# %bb.13:                               # %next.473
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%rbx, %rdi
    movq	call_store_argument@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    movq	48(%rsp), %rax                  # 8-byte Reload
    jne	.LBB3_14
    jmp	.LBB3_51
    .p2align	4
.LBB3_7:                                # %next.370
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    movq	%r15, %rsi
    movq	72(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    movq	352(%rsp), %rcx
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB3_51
# %bb.8:                                # %next.381
                                        #   in Loop: Header=BB3_5 Depth=1
    movq	16(%rbx), %r8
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
    movq	%xmm1, 16(%rbx)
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
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	%xmm0, (%rax)
    movl	$1, %r9d
    movq	%r14, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %rcx
    callq	asmx_render_cast@PLT
    movq	%r14, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    movq	%rbp, %rax
    jne	.LBB3_14
    jmp	.LBB3_51
.LBB3_15:                               # %bb.header
    leaq	8608(%r14), %rax
    movq	%rax, 120(%rsp)                 # 8-byte Spill
    movq	56(%rsp), %rdx                  # 8-byte Reload
    cmpq	$13, %rdx
    setae	%al
    cmpb	$0, 10(%rsp)                    # 1-byte Folded Reload
    setne	%cl
    andb	%al, %cl
    movzbl	%cl, %r12d
    cmpq	$6, %rdx
    jne	.LBB3_16
# %bb.23:                               # %bb.untyped_call
    cmpb	$37, 11(%rsp)                   # 1-byte Folded Reload
    jne	.LBB3_24
# %bb.25:                               # %bb.untyped_call
    movq	call_indirect_void@GOTPCREL(%rip), %rsi
    jmp	.LBB3_26
.LBB3_16:                               # %next.500
    movq	72(%rsp), %rdx                  # 8-byte Reload
    movq	16(%rdx), %r15
    movq	%r15, %xmm0
    leaq	1(%r15), %rax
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
    movdqa	.LCPI3_5(%rip), %xmm4           # xmm4 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm0              # xmm0 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm4, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    movq	%r15, %rax
    shrq	$56, %rax
    pand	%xmm1, %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%xmm0, (%rbx)
    testq	%r12, %r12
    je	.LBB3_17
# %bb.21:                               # %bb.hidden_result
    movq	56(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_llvm_type@PLT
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movzbl	10(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8584(%r14)
    movq	call_alloc_result@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	144(%rsp), %rsi                 # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB3_22
# %bb.27:                               # %next.588
    cmpb	$37, 11(%rsp)                   # 1-byte Folded Reload
    jne	.LBB3_28
# %bb.29:                               # %next.588
    movq	call_indirect_void@GOTPCREL(%rip), %rsi
    jmp	.LBB3_30
.LBB3_24:
    movq	call_void@GOTPCREL(%rip), %rsi
.LBB3_26:                               # %bb.untyped_call
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_render@PLT
    xorl	%r15d, %r15d
    jmp	.LBB3_31
.LBB3_17:                               # %next.512
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	112(%rsp), %rsi                 # 8-byte Reload
    movq	104(%rsp), %rdx                 # 8-byte Reload
    movq	360(%rsp), %rcx
    leaq	8608(%r14), %r8
    callq	asmx_llvm_contract@PLT
    movq	8608(%r14), %rcx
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
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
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
    pand	.LCPI3_4(%rip), %xmm1
    shrq	$56, %rcx
    movd	%ecx, %xmm0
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
    movdqu	%xmm0, 8584(%r14)
    cmpb	$37, 11(%rsp)                   # 1-byte Folded Reload
    jne	.LBB3_18
# %bb.19:                               # %next.512
    movq	call_indirect_result@GOTPCREL(%rip), %rsi
    jmp	.LBB3_20
.LBB3_18:
    movq	call_result@GOTPCREL(%rip), %rsi
.LBB3_20:                               # %next.512
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_render@PLT
    jmp	.LBB3_31
.LBB3_22:
    movl	$1, 12(%rsp)                    # 4-byte Folded Spill
    jmp	.LBB3_51
.LBB3_28:
    movq	call_void@GOTPCREL(%rip), %rsi
.LBB3_30:                               # %next.588
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %rdi
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	call_hidden_result@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	32(%rsp), %rbx                  # 8-byte Reload
.LBB3_31:                               # %bb.parameters
    movq	%r14, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    movl	$1, 12(%rsp)                    # 4-byte Folded Spill
    cmpl	$-1, %eax
    je	.LBB3_51
# %bb.32:                               # %next.604
    movq	%r12, 88(%rsp)                  # 8-byte Spill
    movq	%r15, 48(%rsp)                  # 8-byte Spill
    movq	64(%rsp), %rax                  # 8-byte Reload
    movb	$0, 2(%rax)
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_47
# %bb.33:                               # %next.613.lr.ph
    movzbl	10(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 176(%rsp)                # 16-byte Spill
    movq	136(%rsp), %rax                 # 8-byte Reload
    addq	$16, %rax
    xorl	%r15d, %r15d
    jmp	.LBB3_34
    .p2align	4
.LBB3_43:                               # %bb.native_parameter
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	%r13, %rdi
    movq	112(%rsp), %rsi                 # 8-byte Reload
    movq	104(%rsp), %rdx                 # 8-byte Reload
    movq	360(%rsp), %rcx
    movq	120(%rsp), %r8                  # 8-byte Reload
    callq	asmx_llvm_contract@PLT
    movq	336(%rsp), %r12
    movq	8616(%r12), %rcx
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
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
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
    andpd	%xmm6, %xmm5
    andpd	%xmm6, %xmm4
    packuswb	%xmm5, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI3_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    psrlq	$40, %xmm1
    psrlq	$48, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	.LCPI3_5(%rip), %xmm4           # xmm4 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm1              # xmm1 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm4, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    pand	.LCPI3_4(%rip), %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8584(%r12)
    movq	call_scalar_operand@GOTPCREL(%rip), %rsi
.LBB3_44:                               # %bb.render_parameter
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%r14, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    movq	%r12, %r14
    je	.LBB3_51
.LBB3_46:                               # %bb.next_parameter
                                        #   in Loop: Header=BB3_34 Depth=1
    incq	%r15
    movq	%rbp, %rax
    addq	$8, %rax
    addq	$8, %rbx
    cmpq	%r15, 80(%rsp)                  # 8-byte Folded Reload
    je	.LBB3_47
.LBB3_34:                               # %next.613
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbx), %r12
    movq	%rax, %rbp
    movq	(%rax), %r13
    cmpb	$3, 112(%rsp)                   # 1-byte Folded Reload
    jne	.LBB3_37
# %bb.35:                               # %next.625
                                        #   in Loop: Header=BB3_34 Depth=1
    cmpq	$6, %r13
    jbe	.LBB3_36
# %bb.45:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	64(%rsp), %rcx                  # 8-byte Reload
    movq	344(%rsp), %r8
    callq	asmx_n64_argument@PLT
    testl	%eax, %eax
    je	.LBB3_46
    jmp	.LBB3_51
    .p2align	4
.LBB3_36:                               # %next.629
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	64(%rsp), %rax                  # 8-byte Reload
    incb	2(%rax)
.LBB3_37:                               # %bb.ordinary
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    movq	%r15, %rax
    orq	88(%rsp), %rax                  # 8-byte Folded Reload
    je	.LBB3_38
# %bb.39:                               # %next.642
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	%r14, %rdi
    movq	call_comma@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r14
    jmp	.LBB3_40
    .p2align	4
.LBB3_38:                               #   in Loop: Header=BB3_34 Depth=1
    movq	16(%rsp), %rbx                  # 8-byte Reload
.LBB3_40:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	%r12, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 192(%rsp)
    movzwl	%r12w, %eax
    movzbl	192(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	200(%rsp), %eax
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, (%rbx)
    cmpq	$13, %r13
    jb	.LBB3_43
# %bb.41:                               # %bb.parameter_type
                                        #   in Loop: Header=BB3_34 Depth=1
    cmpb	$0, 10(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_43
# %bb.42:                               # %next.660
                                        #   in Loop: Header=BB3_34 Depth=1
    movq	336(%rsp), %r12
    movdqa	176(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, 8584(%r12)
    movq	call_wide_operand@GOTPCREL(%rip), %rsi
    jmp	.LBB3_44
.LBB3_47:                               # %bb.close
    movq	call_close@GOTPCREL(%rip), %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 12(%rsp)                  # 4-byte Spill
    je	.LBB3_51
# %bb.48:                               # %bb.close
    cmpq	$6, 56(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_51
# %bb.49:                               # %next.724
    movq	48(%rsp), %r15                  # 8-byte Reload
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
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%xmm0, (%rbx)
    movq	call_temporary@GOTPCREL(%rip), %rsi
    movq	152(%rsp), %r14                 # 8-byte Reload
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	56(%rsp), %rdx                  # 8-byte Reload
    cmpq	$6, %rdx
    jbe	.LBB3_50
# %bb.54:                               # %bb.receive_vector
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	%rdx, %rdi
    movq	104(%rsp), %rsi                 # 8-byte Reload
    movq	%r14, %rdx
    movq	%r15, %rcx
    xorl	%r8d, %r8d
    movq	80(%rsp), %r9                   # 8-byte Reload
    pushq	360(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	360(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	88(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_receive_vector@PLT
    addq	$312, %rsp                      # imm = 0x138
    .cfi_adjust_cfa_offset -312
    jmp	.LBB3_52
.LBB3_50:                               # %next.740
    .cfi_def_cfa_offset 336
    movq	336(%rsp), %rdi
    movq	%rbx, %rsi
    movq	%r14, %rcx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_render_cast@PLT
    movq	%rax, %r14
    movq	96(%rsp), %rdi                  # 8-byte Reload
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	352(%rsp), %rdx
    callq	asmx_write_register@PLT
    movl	$1, 12(%rsp)                    # 4-byte Folded Spill
    testq	%rax, %rax
    je	.LBB3_51
# %bb.53:                               # %next.761
    movq	call_assign_result@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	96(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	336(%rsp), %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, 12(%rsp)                  # 4-byte Spill
.LBB3_51:                               # %common.ret
    movl	12(%rsp), %eax                  # 4-byte Reload
    addq	$280, %rsp                      # imm = 0x118
    .cfi_def_cfa_offset 56
.LBB3_52:                               # %common.ret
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
    .size	asmx_emit_bound_call, .Lfunc_end3-asmx_emit_bound_call
    .cfi_endproc
                                        # -- End function
    .type	call_result,@object             # @call_result
    .section	.rodata,"a",@progbits
    .globl	call_result
call_result:
    .asciz	"  %call.#0 = call #b#c @#s("
    .size	call_result, 28

    .type	call_void,@object               # @call_void
    .globl	call_void
call_void:
    .asciz	"  call void @#s("
    .size	call_void, 17

    .type	call_indirect_result,@object    # @call_indirect_result
    .globl	call_indirect_result
call_indirect_result:
    .asciz	"  %call.#0 = call #b#c #s("
    .size	call_indirect_result, 27

    .type	call_indirect_void,@object      # @call_indirect_void
    .globl	call_indirect_void
call_indirect_void:
    .asciz	"  call void #s("
    .size	call_indirect_void, 16

    .type	call_pointer,@object            # @call_pointer
    .globl	call_pointer
call_pointer:
    .asciz	"%out.#0"
    .size	call_pointer, 8

    .type	call_temporary,@object          # @call_temporary
    .globl	call_temporary
call_temporary:
    .asciz	"%call.#0"
    .size	call_temporary, 9

    .type	call_scalar_operand,@object     # @call_scalar_operand
    .globl	call_scalar_operand
call_scalar_operand:
    .asciz	"#b#c %out.#0"
    .size	call_scalar_operand, 13

    .type	call_wide_operand,@object       # @call_wide_operand
    .globl	call_wide_operand
call_wide_operand:
    .asciz	"ptr align #1 %widearg.#0"
    .size	call_wide_operand, 25

    .type	call_alloc_argument,@object     # @call_alloc_argument
    .globl	call_alloc_argument
call_alloc_argument:
    .asciz	"  %widearg.#0 = alloca #b, align #2\n"
    .size	call_alloc_argument, 37

    .type	call_alloc_result,@object       # @call_alloc_result
    .globl	call_alloc_result
call_alloc_result:
    .asciz	"  %call.#0 = alloca #b, align #2\n"
    .size	call_alloc_result, 34

    .type	call_store_argument,@object     # @call_store_argument
    .globl	call_store_argument
call_store_argument:
    .asciz	"  store #b %out.#0, ptr %widearg.#0, align #2\n"
    .size	call_store_argument, 47

    .type	call_hidden_result,@object      # @call_hidden_result
    .globl	call_hidden_result
call_hidden_result:
    .asciz	"ptr sret(#b) align #2 %call.#0"
    .size	call_hidden_result, 31

    .type	call_assign_result,@object      # @call_assign_result
    .globl	call_assign_result
call_assign_result:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	call_assign_result, 30

    .type	call_comma,@object              # @call_comma
    .globl	call_comma
call_comma:
    .asciz	", "
    .size	call_comma, 3

    .type	call_close,@object              # @call_close
    .globl	call_close
call_close:
    .asciz	")\n"
    .size	call_close, 3

    .section	".note.GNU-stack","",@progbits
