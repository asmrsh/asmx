    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_scan_line;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_scan_line                  # -- Begin function asmx_scan_line
    .p2align	4
asmx_scan_line:                         # @asmx_scan_line
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	$0, 32(%rsp)
    callq	asmx_scan_mode
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	asmx_scan_mode;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_scan_mode
.LCPI1_0:
    .short	10280                           # 0x2828
    .short	10280                           # 0x2828
    .short	23387                           # 0x5b5b
    .short	23387                           # 0x5b5b
    .short	23901                           # 0x5d5d
    .short	23901                           # 0x5d5d
    .short	10537                           # 0x2929
    .short	10537                           # 0x2929
    .text
    .globl	asmx_scan_mode
    .p2align	4
asmx_scan_mode:                         # @asmx_scan_mode
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rsi
    pushq	%rdi
    pushq	%rbp
    pushq	%rbx
    subq	$24, %rsp
    movq	$-1, %rax
    cmpq	$4000, %rdx                     # imm = 0xFA0
    ja	.LBB1_50
# %bb.1:                                # %bb.scan.preheader
    testq	%rdx, %rdx
    je	.LBB1_44
# %bb.2:                                # %next.29.lr.ph
    movq	%r9, %rdi
    movq	128(%rsp), %r9
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	%rdx, %r12
    negq	%r12
    movl	$1, %r11d
    movq	$0, (%rsp)                      # 8-byte Folded Spill
    movdqa	.LCPI1_0(%rip), %xmm0           # xmm0 = [10280,10280,23387,23387,23901,23901,10537,10537]
    xorl	%esi, %esi
    xorl	%r10d, %r10d
    xorl	%edx, %edx
    xorl	%eax, %eax
    xorl	%r14d, %r14d
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    jmp	.LBB1_5
.LBB1_3:                                # %bb.string_open
                                        #   in Loop: Header=BB1_5 Depth=1
    movb	%bpl, (%rbx,%r8)
    incq	%rbx
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movl	$1, %edx
    xorl	%r13d, %r13d
    movl	$1, %r10d
    .p2align	4
.LBB1_4:                                # %bb.advance
                                        #   in Loop: Header=BB1_5 Depth=1
    incq	%rcx
    leaq	(%r12,%r11), %rbx
    incq	%rbx
    incq	%r11
    cmpq	$1, %rbx
    je	.LBB1_46
.LBB1_5:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rcx), %ebp
    testb	%bpl, %bpl
    je	.LBB1_45
# %bb.6:                                # %next.34
                                        #   in Loop: Header=BB1_5 Depth=1
    testq	%rdx, %rdx
    je	.LBB1_10
# %bb.7:                                # %bb.string_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    movq	(%rsp), %rdx                    # 8-byte Reload
    movb	%bpl, (%rdx,%r8)
    leaq	1(%rdx), %rbx
    movl	$1, %edx
    testq	%rax, %rax
    je	.LBB1_20
.LBB1_8:                                #   in Loop: Header=BB1_5 Depth=1
    xorl	%eax, %eax
.LBB1_9:                                # %bb.advance
                                        #   in Loop: Header=BB1_5 Depth=1
    xorl	%r13d, %r13d
    movq	%rbx, (%rsp)                    # 8-byte Spill
    jmp	.LBB1_4
    .p2align	4
.LBB1_10:                               # %next.36
                                        #   in Loop: Header=BB1_5 Depth=1
    testq	%r9, %r9
    je	.LBB1_23
# %bb.11:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpq	$2, %r9
    sete	%dl
    cmpq	$3, %r9
    sete	%r13b
    cmpb	$33, %bpl
    sete	%r15b
    cmpb	$64, %bpl
    sete	%bl
    testb	%r15b, %r13b
    jne	.LBB1_52
# %bb.12:                               # %bb.slash_comment
                                        #   in Loop: Header=BB1_5 Depth=1
    andb	%bl, %dl
    movq	8(%rsp), %r8                    # 8-byte Reload
    jne	.LBB1_47
# %bb.13:                               # %next.60
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpb	$34, %bpl
    je	.LBB1_29
# %bb.14:                               # %next.60
                                        #   in Loop: Header=BB1_5 Depth=1
    movzbl	%bpl, %edx
    cmpl	$47, %edx
    jne	.LBB1_25
# %bb.15:                               # %next.64
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpq	16(%rsp), %r11                  # 8-byte Folded Reload
    jae	.LBB1_17
# %bb.16:                               # %next.71
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpb	$47, 1(%rcx)
    je	.LBB1_47
.LBB1_17:                               #   in Loop: Header=BB1_5 Depth=1
    xorl	%ebx, %ebx
.LBB1_18:                               # %next.125
                                        #   in Loop: Header=BB1_5 Depth=1
    movzbl	%bl, %r14d
    testq	%r10, %r10
    je	.LBB1_42
# %bb.19:                               #   in Loop: Header=BB1_5 Depth=1
    movq	(%rsp), %rdx                    # 8-byte Reload
    movq	8(%rsp), %r8                    # 8-byte Reload
    jmp	.LBB1_38
    .p2align	4
.LBB1_20:                               # %next.178
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpb	$92, %bpl
    je	.LBB1_30
# %bb.21:                               # %next.178
                                        #   in Loop: Header=BB1_5 Depth=1
    movzbl	%bpl, %eax
    cmpl	$34, %eax
    jne	.LBB1_8
# %bb.22:                               # %next.186
                                        #   in Loop: Header=BB1_5 Depth=1
    movq	(%rsp), %rax                    # 8-byte Reload
    movb	$0, 1(%rax,%r8)
    addq	$2, %rax
    movq	%rax, (%rsp)                    # 8-byte Spill
    movb	$1, %r13b
    xorl	%eax, %eax
    jmp	.LBB1_40
.LBB1_23:                               # %next.38
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpb	$34, %bpl
    je	.LBB1_29
# %bb.24:                               # %next.38
                                        #   in Loop: Header=BB1_5 Depth=1
    movzbl	%bpl, %edx
    cmpl	$35, %edx
    je	.LBB1_47
.LBB1_25:                               # %next.84
                                        #   in Loop: Header=BB1_5 Depth=1
    movzbl	%bpl, %edx
    movd	%edx, %xmm1
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$0, %xmm1, %xmm1                # xmm1 = xmm1[0,0,0,0,4,5,6,7]
    cmpb	$44, %bpl
    sete	%r15b
    cmpb	$58, %bpl
    sete	%bl
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    punpcklwd	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3]
    pcmpeqb	%xmm0, %xmm1
    movmskps	%xmm1, %r13d
    testl	%r13d, %r13d
    setne	%r13b
    orb	%r15b, %bl
    orb	%r13b, %bl
    leal	-9(%rdx), %r13d
    cmpl	$84, %r13d
    ja	.LBB1_18
# %bb.26:                               # %next.84
                                        #   in Loop: Header=BB1_5 Depth=1
    leaq	.LJTI1_0(%rip), %r14
    movslq	(%r14,%r13,4), %r15
    addq	%r14, %r15
    jmpq	*%r15
.LBB1_27:                               # %bb.delimiter
                                        #   in Loop: Header=BB1_5 Depth=1
    testq	%r10, %r10
    je	.LBB1_31
# %bb.28:                               # %next.193
                                        #   in Loop: Header=BB1_5 Depth=1
    movq	(%rsp), %r10                    # 8-byte Reload
    movq	8(%rsp), %r8                    # 8-byte Reload
    movb	$0, (%r10,%r8)
    incq	%r10
    movq	%r10, (%rsp)                    # 8-byte Spill
    jmp	.LBB1_32
.LBB1_29:                               # %bb.string_start
                                        #   in Loop: Header=BB1_5 Depth=1
    movb	$1, %dl
    testq	%r10, %r10
    jne	.LBB1_45
# %bb.35:                               # %bb.start_token
                                        #   in Loop: Header=BB1_5 Depth=1
    cmpq	$95, %rsi
    jbe	.LBB1_36
    jmp	.LBB1_45
.LBB1_30:                               # %bb.string_escape
                                        #   in Loop: Header=BB1_5 Depth=1
    movl	$1, %eax
    jmp	.LBB1_9
.LBB1_31:                               #   in Loop: Header=BB1_5 Depth=1
    movq	8(%rsp), %r8                    # 8-byte Reload
.LBB1_32:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_5 Depth=1
    movb	$1, %r13b
    xorl	%r14d, %r14d
    addl	$-40, %edx
    cmpl	$53, %edx
    ja	.LBB1_40
# %bb.33:                               # %bb.delimiter_ready
                                        #   in Loop: Header=BB1_5 Depth=1
    movabsq	$11258999068688403, %rbx        # imm = 0x28000000040013
    btq	%rdx, %rbx
    jae	.LBB1_40
# %bb.34:                               #   in Loop: Header=BB1_5 Depth=1
    movl	$1, %r14d
    xorl	%edx, %edx
    cmpq	$95, %rsi
    jbe	.LBB1_36
    jmp	.LBB1_45
.LBB1_42:                               #   in Loop: Header=BB1_5 Depth=1
    xorl	%edx, %edx
    movq	8(%rsp), %r8                    # 8-byte Reload
    cmpq	$95, %rsi
    ja	.LBB1_45
    .p2align	4
.LBB1_36:                               # %next.131
                                        #   in Loop: Header=BB1_5 Depth=1
    movq	(%rsp), %rbx                    # 8-byte Reload
    movb	%bl, (%rdi,%rsi,2)
    movb	%bh, 1(%rdi,%rsi,2)
    incq	%rsi
    testb	%dl, %dl
    jne	.LBB1_3
# %bb.37:                               #   in Loop: Header=BB1_5 Depth=1
    movq	%rbx, %rdx
.LBB1_38:                               # %bb.word_byte
                                        #   in Loop: Header=BB1_5 Depth=1
    movb	%bpl, (%rdx,%r8)
    movb	$1, %r13b
    testq	%r14, %r14
    je	.LBB1_41
# %bb.39:                               # %next.157
                                        #   in Loop: Header=BB1_5 Depth=1
    movb	$0, 1(%rdx,%r8)
    addq	$2, %rdx
    movq	%rdx, (%rsp)                    # 8-byte Spill
    movl	$1, %r14d
.LBB1_40:                               #   in Loop: Header=BB1_5 Depth=1
    xorl	%edx, %edx
    xorl	%r10d, %r10d
    jmp	.LBB1_4
.LBB1_41:                               #   in Loop: Header=BB1_5 Depth=1
    incq	%rdx
    movq	%rdx, (%rsp)                    # 8-byte Spill
    movl	$1, %r10d
    xorl	%r14d, %r14d
    xorl	%edx, %edx
    jmp	.LBB1_4
.LBB1_44:
    xorl	%eax, %eax
    jmp	.LBB1_50
.LBB1_45:
    movq	$-1, %rax
    jmp	.LBB1_50
.LBB1_46:                               # %bb.finish
    testb	%r13b, %r13b
    movq	$-1, %rax
    je	.LBB1_50
.LBB1_47:                               # %next.204
    testq	%r10, %r10
    je	.LBB1_49
.LBB1_48:                               # %next.206
    movq	(%rsp), %rax                    # 8-byte Reload
    movb	$0, (%rax,%r8)
.LBB1_49:                               # %common.ret
    movq	%rsi, %rax
.LBB1_50:                               # %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
.LBB1_52:
    movq	8(%rsp), %r8                    # 8-byte Reload
    testq	%r10, %r10
    jne	.LBB1_48
    jmp	.LBB1_49
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI1_0:
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
    .long	.LBB1_18-.LJTI1_0
    .long	.LBB1_27-.LJTI1_0
                                        # -- End function
