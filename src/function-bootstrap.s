    .att_syntax
    .file	"<stdin>"
    .text
    .globl	function_write                  # -- Begin function function_write
    .type	function_write,@function
function_write:                         # @function_write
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
    .size	function_write, .Lfunc_end0-function_write
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_begin_function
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
.LCPI1_5:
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
    .globl	asmx_begin_function
    .type	asmx_begin_function,@function
asmx_begin_function:                    # @asmx_begin_function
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
    movq	%r9, %r15
    movq	%r8, %r13
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movq	%rsi, 72(%rsp)                  # 8-byte Spill
    movq	(%rdi), %rsi
    movq	8(%rdi), %rbp
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	16(%rdi), %r12
    leaq	104(%rdx), %rcx
    leaq	120(%rdx), %r8
    movq	%r12, %rdi
    movq	%rsi, 40(%rsp)                  # 8-byte Spill
                                        # kill: def $esi killed $esi killed $rsi
    movl	$1, %edx
    callq	asmx_reference_function@PLT
    testl	%eax, %eax
    je	.LBB1_45
# %bb.1:                                # %next.40
    movq	%rbx, 64(%rsp)                  # 8-byte Spill
    movq	(%rbx), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movzbl	(%r14), %eax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movzbl	3(%r14), %eax
    movb	%al, 15(%rsp)                   # 1-byte Spill
    testq	%r13, %r13
    je	.LBB1_4
# %bb.2:                                # %next.48
    movq	%r13, %rdi
    callq	asmx_target_class@PLT
    movl	%eax, %eax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    jmp	.LBB1_5
.LBB1_4:
    movq	$0, 48(%rsp)                    # 8-byte Folded Spill
.LBB1_5:                                # %bb.output
    leaq	8224(%r15), %rbx
    cmpq	$13, %rbp
    setae	%al
    cmpb	$0, 15(%rsp)                    # 1-byte Folded Reload
    setne	%cl
    andb	%al, %cl
    movzbl	%cl, %eax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    testb	%al, %al
    je	.LBB1_7
# %bb.6:
    movq	function_void@GOTPCREL(%rip), %rax
    movq	function_empty@GOTPCREL(%rip), %rcx
    jmp	.LBB1_8
.LBB1_7:                                # %next.66
    movq	%rbp, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%r13, %rcx
    movq	%rbx, %r8
    callq	asmx_llvm_contract@PLT
    movq	(%rbx), %rcx
.LBB1_8:                                # %bb.function_header_text
    leaq	8192(%r15), %rdx
    cmpq	$0, 72(%rsp)                    # 8-byte Folded Reload
    jne	.LBB1_10
# %bb.9:                                # %bb.function_header_text
    movq	function_define@GOTPCREL(%rip), %rsi
    jmp	.LBB1_11
.LBB1_10:
    movq	function_declare@GOTPCREL(%rip), %rsi
.LBB1_11:                               # %bb.function_header_text
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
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
    movq	%rcx, %xmm2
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
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rcx, %rsi
    shrq	$40, %rsi
    movdqa	.LCPI1_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm4
    movd	%esi, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm4, %xmm2
    movq	%rcx, %rsi
    shrq	$48, %rsi
    movdqa	.LCPI1_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm2
    movd	%esi, %xmm1
    psllq	$48, %xmm1
    pandn	%xmm1, %xmm3
    por	%xmm2, %xmm3
    pand	.LCPI1_4(%rip), %xmm3
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm3, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%r15)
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%r15)
    movq	function_header@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r12, %rcx
    callq	asmx_render@PLT
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    je	.LBB1_13
# %bb.12:                               # %next.108
    movq	%rax, %rbx
    movq	%rbp, %rdi
    callq	asmx_llvm_type@PLT
    movzbl	15(%rsp), %ecx                  # 1-byte Folded Reload
    movd	%ecx, %xmm0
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
    movapd	.LCPI1_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8192(%r15)
    movq	function_wide_result@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    leaq	8192(%r15), %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB1_13:                               # %bb.finish_header
    movq	%r15, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB1_45
# %bb.14:                               # %next.133
    movq	%r13, 88(%rsp)                  # 8-byte Spill
    movq	%r14, 56(%rsp)                  # 8-byte Spill
    movb	$0, 2(%r14)
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    leaq	8192(%r15), %rbx
    je	.LBB1_28
# %bb.15:                               # %next.142.lr.ph
    movzbl	15(%rsp), %eax                  # 1-byte Folded Reload
    movd	%eax, %xmm0
    movdqa	%xmm0, 96(%rsp)                 # 16-byte Spill
    movq	32(%rsp), %rax                  # 8-byte Reload
    leaq	24(%rax), %r14
    xorl	%r12d, %r12d
    jmp	.LBB1_19
    .p2align	4
.LBB1_16:                               # %bb.direct
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	%r13, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %rcx                  # 8-byte Reload
    leaq	8224(%r15), %r8
    callq	asmx_llvm_contract@PLT
    movq	8232(%r15), %rcx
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqa	.LCPI1_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    psrlq	$40, %xmm1
    psrlq	$48, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	.LCPI1_5(%rip), %xmm4           # xmm4 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    shufps	$232, %xmm2, %xmm2              # xmm2 = xmm2[0,2,2,3]
    pshuflw	$232, %xmm2, %xmm1              # xmm1 = xmm2[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    movdqa	%xmm4, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    pand	.LCPI1_4(%rip), %xmm2
    shrq	$56, %rcx
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%r15)
    movq	function_parameter@GOTPCREL(%rip), %rsi
    leaq	8192(%r15), %r13
.LBB1_17:                               # %bb.parameter_text
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	%rbx, %rdi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movq	%r15, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    movq	%r13, %rbx
    je	.LBB1_45
.LBB1_18:                               # %bb.advance
                                        #   in Loop: Header=BB1_19 Depth=1
    incq	%r12
    addq	$16, %r14
    cmpq	%r12, 40(%rsp)                  # 8-byte Folded Reload
    je	.LBB1_28
.LBB1_19:                               # %next.142
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %rbp
    movq	8(%r14), %r13
    cmpb	$3, 24(%rsp)                    # 1-byte Folded Reload
    jne	.LBB1_23
# %bb.20:                               # %next.155
                                        #   in Loop: Header=BB1_19 Depth=1
    cmpq	$6, %r13
    jbe	.LBB1_22
# %bb.21:                               # %bb.n64_parameter
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	56(%rsp), %rcx                  # 8-byte Reload
    movq	176(%rsp), %r8
    callq	asmx_n64_parameter@PLT
    testl	%eax, %eax
    je	.LBB1_18
    jmp	.LBB1_45
    .p2align	4
.LBB1_22:                               # %next.159
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	56(%rsp), %rax                  # 8-byte Reload
    incb	2(%rax)
.LBB1_23:                               # %bb.ordinary
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	%r12, %rax
    orq	80(%rsp), %rax                  # 8-byte Folded Reload
    je	.LBB1_25
# %bb.24:                               # %next.172
                                        #   in Loop: Header=BB1_19 Depth=1
    movq	%r15, %rdi
    movq	function_comma@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rbx
    cmpq	$13, %r13
    jae	.LBB1_26
    jmp	.LBB1_16
    .p2align	4
.LBB1_25:                               #   in Loop: Header=BB1_19 Depth=1
    movq	%r15, %rbx
    cmpq	$13, %r13
    jb	.LBB1_16
.LBB1_26:                               # %bb.parameter_type
                                        #   in Loop: Header=BB1_19 Depth=1
    cmpb	$0, 15(%rsp)                    # 1-byte Folded Reload
    je	.LBB1_16
# %bb.27:                               # %next.187
                                        #   in Loop: Header=BB1_19 Depth=1
    leaq	8192(%r15), %r13
    movdqa	96(%rsp), %xmm0                 # 16-byte Reload
    movq	%xmm0, (%r13)
    movq	function_wide_parameter@GOTPCREL(%rip), %rsi
    jmp	.LBB1_17
.LBB1_28:                               # %bb.finish_parameters
    cmpq	$0, 72(%rsp)                    # 8-byte Folded Reload
    je	.LBB1_31
# %bb.29:                               # %bb.finish_declaration
    movq	function_declaration_end@GOTPCREL(%rip), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    sete	%al
    jmp	.LBB1_46
.LBB1_31:                               # %next.244
    callq	tmpfile@PLT
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB1_45
# %bb.32:                               # %next.247
    movq	24(%rsp), %rax                  # 8-byte Reload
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	64(%rsp), %rbx                  # 8-byte Reload
    movq	%xmm0, 8(%rbx)
    leaq	48(%rbx), %rdi
    callq	asmx_host_graph_block@PLT
    testq	%rax, %rax
    je	.LBB1_45
# %bb.33:                               # %next.257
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    pshufd	$68, %xmm0, %xmm0               # xmm0 = xmm0[0,1,0,1]
    movdqu	%xmm0, 72(%rbx)
    movq	function_entry@GOTPCREL(%rip), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    sete	%al
    je	.LBB1_46
# %bb.34:                               # %next.257
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    movq	32(%rsp), %rcx                  # 8-byte Reload
    je	.LBB1_46
# %bb.35:                               # %next.276.lr.ph
    leaq	8240(%r15), %rbp
    addq	$24, %rcx
    movq	function_argument@GOTPCREL(%rip), %r12
    jmp	.LBB1_38
.LBB1_36:                               # %bb.save_vector
                                        #   in Loop: Header=BB1_38 Depth=1
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movl	$1, %r8d
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    pushq	192(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	192(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	80(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_receive_vector@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    testl	%eax, %eax
    jne	.LBB1_45
.LBB1_37:                               # %bb.advance_save
                                        #   in Loop: Header=BB1_38 Depth=1
    movq	32(%rsp), %rcx                  # 8-byte Reload
    addq	$16, %rcx
    xorl	%eax, %eax
    decq	40(%rsp)                        # 8-byte Folded Spill
    je	.LBB1_46
.LBB1_38:                               # %next.276
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rcx), %r14
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    movq	8(%rcx), %r13
    movq	%rbp, %rdi
    movq	%r12, %rsi
    leaq	8192(%r15), %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	64(%rsp), %r9                   # 8-byte Reload
    movq	16(%r9), %rbx
    leaq	1(%rbx), %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI1_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI1_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rax, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI1_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%edx, %xmm0
    psllq	$48, %xmm0
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    pand	.LCPI1_4(%rip), %xmm1
    shrq	$56, %rax
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%r9)
    cmpq	$6, %r13
    ja	.LBB1_36
# %bb.39:                               # %next.308
                                        #   in Loop: Header=BB1_38 Depth=1
    movq	%r14, %rdi
    movq	%r9, %rsi
    movq	184(%rsp), %rdx
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    je	.LBB1_45
# %bb.40:                               # %next.317
                                        #   in Loop: Header=BB1_38 Depth=1
    movq	%r15, %rdi
    movq	%r14, 16(%rsp)                  # 8-byte Spill
    leaq	8192(%r15), %r14
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	%rbp, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render_cast@PLT
    movq	%rax, %rdi
    movq	function_argument_store@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    movq	24(%rsp), %rbx                  # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    jne	.LBB1_37
.LBB1_45:
    movb	$1, %al
.LBB1_46:                               # %common.ret
    movzbl	%al, %eax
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
.Lfunc_end1:
    .size	asmx_begin_function, .Lfunc_end1-asmx_begin_function
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_emit_vector_return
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
    .globl	asmx_emit_vector_return
    .type	asmx_emit_vector_return,@function
asmx_emit_vector_return:                # @asmx_emit_vector_return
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
    movq	%r9, %rbx
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	%rdi, %rsi
    movq	16(%rdx), %r15
    leaq	1(%r15), %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm0               # xmm0 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm2, %xmm1
    psrlq	$8, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movq	96(%rsp), %r9
    movq	104(%rsp), %rcx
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
    movq	%xmm0, 16(%r13)
    movq	%rcx, (%rsp)
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    callq	asmx_send_vector@PLT
    movl	%eax, %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    jne	.LBB2_7
# %bb.1:                                # %next.410
    movq	8(%r13), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movzbl	(%rbp), %r13d
    movzbl	3(%rbp), %ebp
    testq	%r12, %r12
    je	.LBB2_2
# %bb.3:                                # %next.418
    movq	%r12, %rdi
    callq	asmx_target_class@PLT
    movl	%eax, %edx
    jmp	.LBB2_4
.LBB2_2:
    xorl	%edx, %edx
.LBB2_4:                                # %bb.render
    leaq	8224(%rbx), %r8
    movq	%r14, %rdi
    movq	%r13, %rsi
    movq	%r12, %rcx
    callq	asmx_llvm_contract@PLT
    movq	%r15, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 16(%rsp)
    movzwl	%r15w, %ecx
    movzbl	16(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	24(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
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
    movdqu	%xmm0, 8192(%rbx)
    movzbl	%bpl, %ecx
    movq	%rcx, 8208(%rbx)
    movq	function_vector_return@GOTPCREL(%rip), %rsi
    movq	%rsi, %rax
    testb	%cl, %cl
    je	.LBB2_6
# %bb.5:                                # %bb.render
    movq	function_vector_indirect@GOTPCREL(%rip), %rax
.LBB2_6:                                # %bb.render
    cmpq	$13, %r14
    cmovaeq	%rax, %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
.LBB2_7:                                # %common.ret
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
.Lfunc_end2:
    .size	asmx_emit_vector_return, .Lfunc_end2-asmx_emit_vector_return
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_finish_function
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
    .globl	asmx_finish_function
    .type	asmx_finish_function,@function
asmx_finish_function:                   # @asmx_finish_function
    .cfi_startproc
# %bb.0:                                # %entry
    movl	$1, %eax
    testq	%rsi, %rsi
    je	.LBB3_11
# %bb.1:                                # %next.479
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$0, 96(%rdi)
    jne	.LBB3_10
# %bb.2:                                # %next.483
    movq	%rdx, %r14
    movq	%rdi, %r12
    leaq	48(%rdi), %rbx
    movq	%rbx, %rdi
    callq	asmx_host_graph_validate@PLT
    cmpq	$1, %rax
    jne	.LBB3_8
# %bb.3:                                # %next.492
    movq	8(%r12), %r15
    movq	function_end@GOTPCREL(%rip), %rdi
    movq	%r15, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB3_9
# %bb.4:                                # %next.502
    movq	%r15, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	fseek@PLT
    testl	%eax, %eax
    jne	.LBB3_9
# %bb.5:                                # %next.509
    movq	(%r12), %rsi
    movl	$8192, %ecx                     # imm = 0x2000
    movq	%r15, %rdi
    movq	%r14, %rdx
    callq	asmx_host_copy_stream@PLT
    testl	%eax, %eax
    jne	.LBB3_9
# %bb.6:                                # %next.521
    movq	%r15, %rdi
    callq	fclose@PLT
    testl	%eax, %eax
    movl	$1, %eax
    jne	.LBB3_10
# %bb.7:                                # %next.526
    movq	%r12, %r14
    movq	$0, 8(%r12)
    movq	%r12, %rdi
    callq	asmx_clear_defined@PLT
    leaq	24(%r12), %rdi
    movl	$8, %esi
    callq	asmx_symbols_discard@PLT
    addq	$88, %r14
    movl	$16, %esi
    movq	%r14, %rdi
    callq	asmx_symbols_discard@PLT
    movq	%rbx, %rdi
    callq	asmx_host_graph_discard@PLT
    xorl	%eax, %eax
    jmp	.LBB3_10
.LBB3_8:                                # %bb.graph_error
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
    movq	%xmm0, 128(%r12)
.LBB3_9:
    movl	$1, %eax
.LBB3_10:
    addq	$8, %rsp
    .cfi_def_cfa_offset 40
    popq	%rbx
    .cfi_def_cfa_offset 32
    popq	%r12
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r14
    .cfi_restore %r15
.LBB3_11:                               # %common.ret
    retq
.Lfunc_end3:
    .size	asmx_finish_function, .Lfunc_end3-asmx_finish_function
    .cfi_endproc
                                        # -- End function
    .type	function_define,@object         # @function_define
    .section	.rodata,"a",@progbits
    .globl	function_define
function_define:
    .asciz	"define"
    .size	function_define, 7

    .type	function_declare,@object        # @function_declare
    .globl	function_declare
function_declare:
    .asciz	"declare"
    .size	function_declare, 8

    .type	function_void,@object           # @function_void
    .globl	function_void
function_void:
    .asciz	"void"
    .size	function_void, 5

    .type	function_empty,@object          # @function_empty
    .globl	function_empty
function_empty:
    .zero	1
    .size	function_empty, 1

    .type	function_header,@object         # @function_header
    .globl	function_header
function_header:
    .asciz	"#b #c#d @#s("
    .size	function_header, 13

    .type	function_parameter,@object      # @function_parameter
    .globl	function_parameter
function_parameter:
    .asciz	"#b#c %a.#s"
    .size	function_parameter, 11

    .type	function_wide_parameter,@object # @function_wide_parameter
    .globl	function_wide_parameter
function_wide_parameter:
    .asciz	"ptr align #0 %a.#s"
    .size	function_wide_parameter, 19

    .type	function_wide_result,@object    # @function_wide_result
    .globl	function_wide_result
function_wide_result:
    .asciz	"ptr sret(#b) align #0 %wide_result"
    .size	function_wide_result, 35

    .type	function_comma,@object          # @function_comma
    .globl	function_comma
function_comma:
    .asciz	", "
    .size	function_comma, 3

    .type	function_declaration_end,@object # @function_declaration_end
    .globl	function_declaration_end
function_declaration_end:
    .asciz	")\n"
    .size	function_declaration_end, 3

    .type	function_entry,@object          # @function_entry
    .globl	function_entry
function_entry:
    .asciz	") {\nentry:\n"
    .size	function_entry, 12

    .type	function_end,@object            # @function_end
    .globl	function_end
function_end:
    .asciz	"}\n"
    .size	function_end, 3

    .type	function_argument,@object       # @function_argument
    .globl	function_argument
function_argument:
    .asciz	"%a.#s"
    .size	function_argument, 6

    .type	function_argument_store,@object # @function_argument_store
    .globl	function_argument_store
function_argument_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"
    .size	function_argument_store, 30

    .type	function_vector_return,@object  # @function_vector_return
    .globl	function_vector_return
function_vector_return:
    .asciz	"  ret #b %out.#0\n"
    .size	function_vector_return, 18

    .type	function_vector_indirect,@object # @function_vector_indirect
    .globl	function_vector_indirect
function_vector_indirect:
    .asciz	"  store #b %out.#0, ptr %wide_result, align #2\n  ret void\n"
    .size	function_vector_indirect, 59

    .section	".note.GNU-stack","",@progbits
