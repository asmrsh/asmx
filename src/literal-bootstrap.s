    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_literal                    # -- Begin function asmx_literal
    .p2align 4
    .type	asmx_literal,@function
asmx_literal:                           # @asmx_literal
# %bb.0:                                # %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%rbx
    movzbl	(%rdi), %ecx
    cmpb	$43, %cl
    sete	%al
    xorl	%r8d, %r8d
    cmpb	$45, %cl
    sete	%r8b
    leaq	5(%r8,%r8,2), %rdx
    movabsq	$922337203685477580, %r9        # imm = 0xCCCCCCCCCCCCCCC
    movabsq	$1844674407370955161, %r10      # imm = 0x1999999999999999
    cmoveq	%r9, %r10
    orb	%al, %r8b
    movzbl	%r8b, %r9d
    movzbl	(%rdi,%r9), %ebp
    cmpb	$48, %bpl
    jne	.LBB0_3
# %bb.1:                                # %next.17
    movzbl	1(%r9,%rdi), %eax
    andb	$-33, %al
    cmpb	$88, %al
    setne	%r8b
    je	.LBB0_13
# %bb.2:
    leaq	(%rdi,%r9), %rax
    movl	$10, %r11d
    jmp	.LBB0_14
.LBB0_3:
    movl	$10, %r11d
    movb	$1, %r8b
    testb	%bpl, %bpl
    jne	.LBB0_4
    jmp	.LBB0_15
.LBB0_13:                               # %next.28
    leaq	(%r9,%rdi), %rax
    addq	$2, %rax
    addq	$2, %r9
    xorl	%r10d, %r10d
    cmpb	$45, %cl
    movl	$15, %edx
    cmoveq	%r10, %rdx
    movabsq	$576460752303423488, %r11       # imm = 0x800000000000000
    movabsq	$1152921504606846975, %r10      # imm = 0xFFFFFFFFFFFFFFF
    cmoveq	%r11, %r10
    movl	$16, %r11d
.LBB0_14:                               # %bb.scan.preheaderthread-pre-split
    movzbl	(%rax), %ebp
    testb	%bpl, %bpl
    je	.LBB0_15
.LBB0_4:                                # %next.37.preheader
    addq	%rdi, %r9
    xorl	%eax, %eax
    xorl	%edi, %edi
    xorl	%ebx, %ebx
    jmp	.LBB0_6
    .p2align	4
.LBB0_5:                                # %next.73
                                        #   in Loop: Header=BB0_6 Depth=1
    imulq	%r11, %rdi
    addq	%r15, %rdi
    movzbl	1(%rbx,%r9), %ebp
    incq	%rbx
    testb	%bpl, %bpl
    je	.LBB0_17
.LBB0_6:                                # %next.37
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%bpl, %r14d
    leaq	-48(%r14), %r15
    cmpq	$10, %r15
    jb	.LBB0_10
# %bb.7:                                # %next.43
                                        #   in Loop: Header=BB0_6 Depth=1
    testb	%r8b, %r8b
    jne	.LBB0_16
# %bb.8:                                # %next.47
                                        #   in Loop: Header=BB0_6 Depth=1
    orq	$32, %r14
    leal	-103(%r14), %ebp
    cmpl	$-6, %ebp
    jb	.LBB0_16
# %bb.9:                                # %next.55
                                        #   in Loop: Header=BB0_6 Depth=1
    addq	$-87, %r14
    movq	%r14, %r15
.LBB0_10:                               # %bb.accumulate
                                        #   in Loop: Header=BB0_6 Depth=1
    cmpq	%r10, %rdi
    ja	.LBB0_16
# %bb.11:                               # %next.62
                                        #   in Loop: Header=BB0_6 Depth=1
    jne	.LBB0_5
# %bb.12:                               # %next.62
                                        #   in Loop: Header=BB0_6 Depth=1
    cmpl	%edx, %r15d
    jbe	.LBB0_5
    jmp	.LBB0_16
.LBB0_17:                               # %bb.finish
    testq	%rbx, %rbx
    je	.LBB0_15
# %bb.18:                               # %next.85
    movq	%rdi, %rax
    negq	%rax
    cmpb	$45, %cl
    cmovneq	%rdi, %rax
    movq	%rax, (%rsi)
    movl	$1, %eax
    jmp	.LBB0_16
.LBB0_15:
    xorl	%eax, %eax
.LBB0_16:                               # %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
.Lfunc_end0:
    .size	asmx_literal, .Lfunc_end0-asmx_literal
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
