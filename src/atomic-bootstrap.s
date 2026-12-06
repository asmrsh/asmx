    .att_syntax
    .file	"<stdin>"
    .text
    .globl	atomic_record                   # -- Begin function atomic_record
    .type	atomic_record,@function
atomic_record:                          # @atomic_record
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
    cmpb	$0, (%rdi)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %rbx
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r15)
    leaq	(%rbx,%r15), %rbx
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
    .size	atomic_record, .Lfunc_end0-atomic_record
    .cfi_endproc
                                        # -- End function
    .globl	atomic_type                     # -- Begin function atomic_type
    .type	atomic_type,@function
atomic_type:                            # @atomic_type
# %bb.0:                                # %entry
    leaq	(,%rdi,4), %rax
    addq	atomic_widths@GOTPCREL(%rip), %rax
    retq
.Lfunc_end1:
    .size	atomic_type, .Lfunc_end1-atomic_type
                                        # -- End function
    .globl	atomic_write                    # -- Begin function atomic_write
    .type	atomic_write,@function
atomic_write:                           # @atomic_write
# %bb.0:                                # %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rcx
    retq
.Lfunc_end2:
    .size	atomic_write, .Lfunc_end2-atomic_write
                                        # -- End function
    .globl	asmx_emit_fence                 # -- Begin function asmx_emit_fence
    .type	asmx_emit_fence,@function
asmx_emit_fence:                        # @asmx_emit_fence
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
    movl	$1, %ebx
    cmpq	$2, %rsi
    jne	.LBB3_7
# %bb.1:                                # %next.47
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	8(%rdi), %r12
    movq	atomic_orders@GOTPCREL(%rip), %r15
    .p2align	4
.LBB3_2:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_4
# %bb.3:                                # %next.13.i
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpb	$0, 21(%r15)
    leaq	21(%r15), %r15
    jne	.LBB3_2
    jmp	.LBB3_7
.LBB3_4:                                # %atomic_record.exit
    testq	%r15, %r15
    je	.LBB3_7
# %bb.5:                                # %next.58
    cmpb	$0, 20(%r15)
    je	.LBB3_7
# %bb.6:                                # %next.62
    leaq	8192(%r14), %rdx
    movq	atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rcx
    callq	asmx_render@PLT
    movq	8(%r13), %rsi
    movq	%r14, %rdi
    callq	fputs@PLT
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
.LBB3_7:                                # %common.ret
    movl	%ebx, %eax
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
.Lfunc_end3:
    .size	asmx_emit_fence, .Lfunc_end3-asmx_emit_fence
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_atomic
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
.LCPI4_1:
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
.LCPI4_2:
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
.LCPI4_3:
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
.LCPI4_4:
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
.LCPI4_5:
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
    .globl	asmx_emit_atomic
    .type	asmx_emit_atomic,@function
asmx_emit_atomic:                       # @asmx_emit_atomic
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
    movl	$1, %ebx
    movq	%rsi, %rax
    orq	$2, %rax
    cmpq	$14, %rax
    jne	.LBB4_73
# %bb.1:                                # %next.103.preheader
    leaq	16(%rdi), %rax
    movl	$2, %r9d
    .p2align	4
.LBB4_3:                                # %next.103
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rax), %r10
    cmpb	$44, (%r10)
    jne	.LBB4_73
# %bb.2:                                # %bb.separators
                                        #   in Loop: Header=BB4_3 Depth=1
    addq	$2, %r9
    addq	$16, %rax
    cmpq	%rsi, %r9
    jb	.LBB4_3
# %bb.4:                                # %bb.operation
    movq	%rsi, %r13
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movq	atomic_actions@GOTPCREL(%rip), %r12
    leaq	17(%r12), %r15
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	88(%rdi), %rbp
    xorl	%r14d, %r14d
    .p2align	4
.LBB4_5:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-17(%r15), %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_7
# %bb.6:                                # %next.13.i
                                        #   in Loop: Header=BB4_5 Depth=1
    addq	$-17, %r14
    cmpb	$0, (%r15)
    leaq	17(%r15), %r15
    jne	.LBB4_5
    jmp	.LBB4_73
.LBB4_7:                                # %atomic_record.exit
    cmpq	atomic_actions@GOTPCREL(%rip), %r14
    je	.LBB4_73
# %bb.8:                                # %next.127
    cmpq	$14, %r13
    sete	%al
    subq	%r14, %r12
    movzbl	16(%r12), %r13d
    cmpb	$5, %r13b
    sete	%cl
    xorb	%al, %cl
    jne	.LBB4_73
# %bb.9:                                # %next.138
    addq	$8, %r12
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	72(%rax), %r14
    movq	atomic_orders@GOTPCREL(%rip), %rbp
    .p2align	4
.LBB4_10:                               # %next.6.i180
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_12
# %bb.11:                               # %next.13.i185
                                        #   in Loop: Header=BB4_10 Depth=1
    cmpb	$0, 21(%rbp)
    leaq	21(%rbp), %rbp
    jne	.LBB4_10
    jmp	.LBB4_73
.LBB4_12:                               # %atomic_record.exit191
    testq	%rbp, %rbp
    je	.LBB4_73
# %bb.13:                               # %next.153
    movl	%r13d, %eax
    xorb	$7, %al
    movl	%r13d, %ecx
    xorb	$6, %cl
    movzbl	20(%rbp), %edx
    movl	%edx, %esi
    andb	$-2, %sil
    xorb	$2, %sil
    andb	$-3, %dl
    xorb	$1, %dl
    orb	%al, %dl
    sete	%al
    orb	%cl, %sil
    je	.LBB4_73
# %bb.14:                               # %next.153
    testb	%al, %al
    jne	.LBB4_73
# %bb.15:                               # %next.180
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	8192(%rax), %r15
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	56(%rax), %rdi
    movq	%r15, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB4_73
# %bb.16:                               # %next.191
    movb	%r13b, 15(%rsp)                 # 1-byte Spill
    movq	(%r15), %r13
    leaq	-1(%r13), %r14
    movq	%r13, %rax
    xorq	%r14, %rax
    cmpq	%r14, %rax
    jbe	.LBB4_73
# %bb.17:                               # %next.191.split
    rep		bsfq	%r13, %rax
    cmpq	$3, %rax
    ja	.LBB4_73
# %bb.18:                               # %bb.operands
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	24(%rax), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_73
# %bb.19:                               # %next.215
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	32(%rax), %rcx
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    addq	$64, %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    cmpb	$6, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_20
.LBB4_23:                               # %bb.setup
    movq	48(%rsp), %rcx                  # 8-byte Reload
    leal	(,%rcx,4), %eax
    addq	atomic_widths@GOTPCREL(%rip), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	16(%rdx), %rax
    movq	160(%rdx), %rsi
    movq	%rax, %xmm0
    leaq	1(%rax), %r8
    movq	%r8, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    movdqa	.LCPI4_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm3, %xmm5
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm3, %xmm6                    # xmm6 = xmm3[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm2
    movsd	%xmm4, %xmm2                    # xmm2 = xmm4[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm9           # xmm9 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm9, %xmm2
    andpd	%xmm9, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%r8, %rdi
    shrq	$40, %rdi
    movdqa	.LCPI4_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm5
    movd	%edi, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm5, %xmm2
    movq	%r8, %rdi
    shrq	$48, %rdi
    movdqa	.LCPI4_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    movd	%edi, %xmm4
    psllq	$48, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm2, %xmm3
    shrq	$56, %r8
    movdqa	.LCPI4_4(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm3
    movd	%r8d, %xmm4
    psllq	$56, %xmm4
    por	%xmm3, %xmm4
    movq	%xmm4, 16(%rdx)
    movl	$1, %edi
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rdi
    orl	%esi, %edi
    movd	%edi, %xmm5
    movq	%rsi, %xmm3
    movdqa	%xmm3, %xmm6
    psrlq	$8, %xmm6
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm4, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movdqa	%xmm3, %xmm6
    psrlq	$24, %xmm6
    movdqa	%xmm4, %xmm8
    psrlq	$32, %xmm8
    movsd	%xmm6, %xmm8                    # xmm8 = xmm6[0],xmm8[1]
    andpd	%xmm9, %xmm8
    andpd	%xmm9, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    movdqa	%xmm1, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    psrlq	$40, %xmm3
    psrlq	$48, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	.LCPI4_5(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm6
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm4, %xmm4            # xmm4 = xmm4[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm4, %xmm4              # xmm4 = xmm4[0,1,0,2,4,5,6,7]
    movdqa	%xmm3, %xmm5
    pandn	%xmm4, %xmm5
    por	%xmm6, %xmm5
    shrq	$56, %rsi
    pand	%xmm2, %xmm5
    movd	%esi, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    movq	%xmm4, 160(%rdx)
    movq	16(%rsp), %rcx                  # 8-byte Reload
    leaq	128(%rcx), %rdi
    movdqa	%xmm0, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm0, %xmm4               # xmm4 = xmm0[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm0, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm9, %xmm7
    andpd	%xmm9, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm0, %xmm1
    por	%xmm6, %xmm1
    psrlq	$40, %xmm0
    psrlq	$48, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    pand	%xmm3, %xmm1
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm0              # xmm0 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm3
    por	%xmm1, %xmm3
    shrq	$56, %rax
    pand	%xmm2, %xmm3
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm3, %xmm0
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
    andpd	%xmm9, %xmm3
    andpd	%xmm9, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8192(%rcx)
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
    andpd	%xmm9, %xmm2
    andpd	%xmm9, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%rcx, %r14
    movq	%xmm0, 8208(%rcx)
    movq	atomic_address@GOTPCREL(%rip), %rsi
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r13, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%r13w, %edx
    movzbl	80(%rsp), %esi
    shll	$16, %esi
    orl	%edx, %esi
    movl	88(%rsp), %edi
    shll	$24, %edi
    orl	%esi, %edi
    movq	%r13, %rdx
    movd	%edi, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movd	%esi, %xmm1
    movq	%rsi, %xmm2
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
    movdqu	%xmm0, 8200(%r14)
    decq	%rdx
    jne	.LBB4_25
# %bb.24:
    movq	%r14, %rcx
    jmp	.LBB4_26
.LBB4_20:                               # %next.217
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	40(%rax), %rdi
    movq	64(%rsp), %rsi                  # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_73
# %bb.21:                               # %next.230
    cmpb	$5, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_23
# %bb.22:                               # %next.232
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	104(%rax), %rdi
    movq	56(%rsp), %rsi                  # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB4_73
    jmp	.LBB4_23
.LBB4_25:                               # %next.296
    movq	atomic_endian@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	16(%rsp), %rcx                  # 8-byte Reload
.LBB4_26:                               # %bb.lower
    cmpb	$6, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_27
# %bb.62:                               # %bb.load_value
    movq	atomic_load@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    jmp	.LBB4_63
.LBB4_27:                               # %next.307
    cmpq	$8, %r13
    jne	.LBB4_28
# %bb.29:                               # %next.307
    movq	atomic_value_long@GOTPCREL(%rip), %rsi
    jmp	.LBB4_30
.LBB4_28:
    movq	atomic_value_short@GOTPCREL(%rip), %rsi
.LBB4_30:                               # %next.307
    movq	64(%rsp), %rdx                  # 8-byte Reload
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%rcx)
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpb	$5, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_31
# %bb.45:                               # %bb.compare_exchange
    movq	%r13, %r14
    cmpq	$8, %r13
    jne	.LBB4_46
# %bb.47:                               # %bb.compare_exchange
    movq	atomic_cmp_long@GOTPCREL(%rip), %rsi
    jmp	.LBB4_48
.LBB4_31:                               # %next.326
    movq	%r13, %r14
    cmpb	$7, 15(%rsp)                    # 1-byte Folded Reload
    je	.LBB4_52
# %bb.32:                               # %next.328
    movq	atomic_start@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$1, %r14
    jne	.LBB4_33
# %bb.34:                               # %next.328
    movq	atomic_byte_decode@GOTPCREL(%rip), %rsi
    jmp	.LBB4_35
.LBB4_46:
    movq	atomic_cmp_short@GOTPCREL(%rip), %rsi
.LBB4_48:                               # %bb.compare_exchange
    movq	56(%rsp), %rcx                  # 8-byte Reload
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	%xmm0, 8216(%rcx)
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$1, %r14
    jne	.LBB4_49
# %bb.50:                               # %bb.compare_exchange
    movq	atomic_byte_expected@GOTPCREL(%rip), %rsi
    jmp	.LBB4_51
.LBB4_49:
    movq	atomic_encode_expected@GOTPCREL(%rip), %rsi
.LBB4_51:                               # %bb.compare_exchange
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB4_52:                               # %bb.encode
    movq	atomic_exchange@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$1, %r14
    jne	.LBB4_53
# %bb.54:                               # %bb.encode
    movq	atomic_byte_update@GOTPCREL(%rip), %rsi
    jmp	.LBB4_55
.LBB4_53:
    movq	atomic_encode_update@GOTPCREL(%rip), %rsi
.LBB4_55:                               # %bb.encode
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpb	$7, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_56
# %bb.71:                               # %bb.commit_store
    movq	atomic_store@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    jmp	.LBB4_72
.LBB4_33:
    movq	atomic_decode@GOTPCREL(%rip), %rsi
.LBB4_35:                               # %next.328
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movzbl	15(%rsp), %ecx                  # 1-byte Folded Reload
    decl	%ecx
    cmpl	$3, %ecx
    ja	.LBB4_73
# %bb.36:                               # %next.328
    leaq	.LJTI4_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB4_37:
    movq	atomic_update@GOTPCREL(%rip), %rsi
    jmp	.LBB4_41
.LBB4_39:                               # %bb.clear
    movq	atomic_clear@GOTPCREL(%rip), %rsi
    jmp	.LBB4_41
.LBB4_40:                               # %bb.minimum_maximum
    movq	atomic_minmax@GOTPCREL(%rip), %rsi
    jmp	.LBB4_41
.LBB4_38:                               # %bb.exchange
    movq	atomic_exchange@GOTPCREL(%rip), %rsi
.LBB4_41:                               # %bb.encode.thread
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    cmpq	$1, %r14
    jne	.LBB4_42
# %bb.43:                               # %bb.encode.thread
    movq	atomic_byte_update@GOTPCREL(%rip), %rsi
    jmp	.LBB4_44
.LBB4_42:
    movq	atomic_encode_update@GOTPCREL(%rip), %rsi
.LBB4_44:                               # %bb.encode.thread
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB4_56:                               # %next.421
    leaq	10(%rbp), %rcx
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%xmm0, 8216(%rdx)
    cmpb	$5, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_57
# %bb.58:                               # %next.421
    movq	atomic_strong_exchange@GOTPCREL(%rip), %rsi
    jmp	.LBB4_59
.LBB4_57:
    movq	atomic_weak_exchange@GOTPCREL(%rip), %rsi
.LBB4_59:                               # %next.421
    movq	%rax, %rdi
    movq	%r15, %rdx
    callq	asmx_render@PLT
    cmpb	$5, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB4_60
# %bb.61:                               # %bb.cas_read
    movq	atomic_cas_read@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %r13
.LBB4_63:                               # %bb.decode_read
    movq	%r13, %r14
    cmpq	$1, %r13
    jne	.LBB4_64
# %bb.65:                               # %bb.decode_read
    movq	atomic_byte_read@GOTPCREL(%rip), %rsi
    jmp	.LBB4_66
.LBB4_64:
    movq	atomic_decode_read@GOTPCREL(%rip), %rsi
    jmp	.LBB4_66
.LBB4_60:                               # %next.441
    movq	atomic_retry@GOTPCREL(%rip), %rsi
.LBB4_66:                               # %bb.decode_read
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r13
    movq	32(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %r12
    movq	%r12, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    je	.LBB4_73
# %bb.67:                               # %next.494
    cmpq	$8, %r14
    jne	.LBB4_68
# %bb.69:                               # %next.494
    movq	atomic_result_long@GOTPCREL(%rip), %rsi
    jmp	.LBB4_70
.LBB4_68:
    movq	atomic_result_short@GOTPCREL(%rip), %rsi
.LBB4_70:                               # %next.494
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	atomic_assign@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%r12, %rcx
.LBB4_72:                               # %bb.write
    callq	asmx_render@PLT
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rsi
    movq	48(%rsp), %rdi                  # 8-byte Reload
    callq	fputs@PLT
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
.LBB4_73:                               # %common.ret
    movl	%ebx, %eax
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
.Lfunc_end4:
    .size	asmx_emit_atomic, .Lfunc_end4-asmx_emit_atomic
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI4_0:
    .long	.LBB4_37-.LJTI4_0
    .long	.LBB4_38-.LJTI4_0
    .long	.LBB4_39-.LJTI4_0
    .long	.LBB4_40-.LJTI4_0
                                        # -- End function
    .text
    .globl	asmx_declare_atomics            # -- Begin function asmx_declare_atomics
    .type	asmx_declare_atomics,@function
asmx_declare_atomics:                   # @asmx_declare_atomics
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
    xorl	%ebx, %ebx
    testq	%rsi, %rsi
    je	.LBB5_9
# %bb.1:                                # %next.543
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r15
    movq	atomic_declarations@GOTPCREL(%rip), %rdi
    movq	%r15, %rsi
    callq	fputs@PLT
    movl	$1, %ebx
    cmpl	$-1, %eax
    je	.LBB5_9
# %bb.2:                                # %next.551
    leaq	8192(%r14), %r13
    testb	$2, %r12b
    je	.LBB5_4
# %bb.3:                                # %next.564
    movq	atomic_widths@GOTPCREL(%rip), %rcx
    addq	$4, %rcx
    movq	atomic_bswap_decl@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_4:                                # %bb.advance
    testb	$4, %r12b
    je	.LBB5_6
# %bb.5:                                # %next.564.1
    movq	atomic_widths@GOTPCREL(%rip), %rcx
    addq	$8, %rcx
    movq	atomic_bswap_decl@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_6:                                # %bb.advance.1
    testb	$8, %r12b
    je	.LBB5_8
# %bb.7:                                # %next.564.2
    movq	atomic_widths@GOTPCREL(%rip), %rcx
    addq	$12, %rcx
    movq	atomic_bswap_decl@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_9
.LBB5_8:                                # %bb.advance.2
    xorl	%ebx, %ebx
.LBB5_9:                                # %common.ret
    movl	%ebx, %eax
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
.Lfunc_end5:
    .size	asmx_declare_atomics, .Lfunc_end5-asmx_declare_atomics
    .cfi_endproc
                                        # -- End function
    .type	atomic_orders,@object           # @atomic_orders
    .section	.rodata,"a",@progbits
    .globl	atomic_orders
atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"
    .size	atomic_orders, 106

    .type	atomic_actions,@object          # @atomic_actions
    .globl	atomic_actions
atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"
    .size	atomic_actions, 239

    .type	atomic_widths,@object           # @atomic_widths
    .globl	atomic_widths
atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"
    .size	atomic_widths, 16

    .type	atomic_address,@object          # @atomic_address
    .globl	atomic_address
atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"
    .size	atomic_address, 258

    .type	atomic_endian,@object           # @atomic_endian
    .globl	atomic_endian
atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"
    .size	atomic_endian, 104

    .type	atomic_value_short,@object      # @atomic_value_short
    .globl	atomic_value_short
atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"
    .size	atomic_value_short, 39

    .type	atomic_value_long,@object       # @atomic_value_long
    .globl	atomic_value_long
atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"
    .size	atomic_value_long, 34

    .type	atomic_cmp_short,@object        # @atomic_cmp_short
    .globl	atomic_cmp_short
atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"
    .size	atomic_cmp_short, 41

    .type	atomic_cmp_long,@object         # @atomic_cmp_long
    .globl	atomic_cmp_long
atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"
    .size	atomic_cmp_long, 36

    .type	atomic_start,@object            # @atomic_start
    .globl	atomic_start
atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"
    .size	atomic_start, 217

    .type	atomic_decode,@object           # @atomic_decode
    .globl	atomic_decode
atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"
    .size	atomic_decode, 157

    .type	atomic_byte_decode,@object      # @atomic_byte_decode
    .globl	atomic_byte_decode
atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"
    .size	atomic_byte_decode, 48

    .type	atomic_update,@object           # @atomic_update
    .globl	atomic_update
atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"
    .size	atomic_update, 56

    .type	atomic_exchange,@object         # @atomic_exchange
    .globl	atomic_exchange
atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"
    .size	atomic_exchange, 44

    .type	atomic_clear,@object            # @atomic_clear
    .globl	atomic_clear
atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"
    .size	atomic_clear, 98

    .type	atomic_minmax,@object           # @atomic_minmax
    .globl	atomic_minmax
atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"
    .size	atomic_minmax, 141

    .type	atomic_encode_update,@object    # @atomic_encode_update
    .globl	atomic_encode_update
atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"
    .size	atomic_encode_update, 152

    .type	atomic_byte_update,@object      # @atomic_byte_update
    .globl	atomic_byte_update
atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"
    .size	atomic_byte_update, 45

    .type	atomic_encode_expected,@object  # @atomic_encode_expected
    .globl	atomic_encode_expected
atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"
    .size	atomic_encode_expected, 158

    .type	atomic_byte_expected,@object    # @atomic_byte_expected
    .globl	atomic_byte_expected
atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"
    .size	atomic_byte_expected, 50

    .type	atomic_weak_exchange,@object    # @atomic_weak_exchange
    .globl	atomic_weak_exchange
atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_weak_exchange, 110

    .type	atomic_strong_exchange,@object  # @atomic_strong_exchange
    .globl	atomic_strong_exchange
atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"
    .size	atomic_strong_exchange, 105

    .type	atomic_retry,@object            # @atomic_retry
    .globl	atomic_retry
atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"
    .size	atomic_retry, 214

    .type	atomic_cas_read,@object         # @atomic_cas_read
    .globl	atomic_cas_read
atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"
    .size	atomic_cas_read, 71

    .type	atomic_load,@object             # @atomic_load
    .globl	atomic_load
atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_load, 73

    .type	atomic_store,@object            # @atomic_store
    .globl	atomic_store
atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"
    .size	atomic_store, 66

    .type	atomic_decode_read,@object      # @atomic_decode_read
    .globl	atomic_decode_read
atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"
    .size	atomic_decode_read, 165

    .type	atomic_byte_read,@object        # @atomic_byte_read
    .globl	atomic_byte_read
atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"
    .size	atomic_byte_read, 52

    .type	atomic_result_short,@object     # @atomic_result_short
    .globl	atomic_result_short
atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"
    .size	atomic_result_short, 51

    .type	atomic_result_long,@object      # @atomic_result_long
    .globl	atomic_result_long
atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"
    .size	atomic_result_long, 47

    .type	atomic_assign,@object           # @atomic_assign
    .globl	atomic_assign
atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"
    .size	atomic_assign, 40

    .type	atomic_fence_ir,@object         # @atomic_fence_ir
    .globl	atomic_fence_ir
atomic_fence_ir:
    .asciz	"  fence #s\n"
    .size	atomic_fence_ir, 12

    .type	atomic_declarations,@object     # @atomic_declarations
    .globl	atomic_declarations
atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"
    .size	atomic_declarations, 87

    .type	atomic_bswap_decl,@object       # @atomic_bswap_decl
    .globl	atomic_bswap_decl
atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"
    .size	atomic_bswap_decl, 31

    .section	".note.GNU-stack","",@progbits
