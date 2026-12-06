    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_literal;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_literal                    # -- Begin function asmx_literal
    .p2align	4
asmx_literal:                           # @asmx_literal
# %bb.0:                                # %entry
    pushq	%r15
    pushq	%r14
    pushq	%rsi
    pushq	%rdi
    pushq	%rbp
    pushq	%rbx
    movzbl	(%rcx), %r8d
    cmpb	$43, %r8b
    sete	%al
    xorl	%r11d, %r11d
    cmpb	$45, %r8b
    sete	%r11b
    movabsq	$922337203685477580, %r10       # imm = 0xCCCCCCCCCCCCCCC
    movabsq	$1844674407370955161, %r9       # imm = 0x1999999999999999
    cmoveq	%r10, %r9
    leaq	(%r11,%r11,2), %r10
    addq	$5, %r10
    orb	%al, %r11b
    movzbl	%r11b, %r11d
    leaq	(%rcx,%r11), %rax
    movl	$10, %edi
    movb	$1, %sil
    cmpb	$48, (%rcx,%r11)
    jne	.LBB0_3
# %bb.1:                                # %next.19
    movzbl	1(%r11,%rcx), %ebx
    andb	$-33, %bl
    cmpb	$88, %bl
    jne	.LBB0_3
# %bb.2:                                # %next.30
    leaq	(%r11,%rcx), %rax
    addq	$2, %rax
    addq	$2, %r11
    xorl	%esi, %esi
    cmpb	$45, %r8b
    movl	$15, %r10d
    cmoveq	%rsi, %r10
    movabsq	$576460752303423488, %rdi       # imm = 0x800000000000000
    movabsq	$1152921504606846975, %r9       # imm = 0xFFFFFFFFFFFFFFF
    cmoveq	%rdi, %r9
    movl	$16, %edi
.LBB0_3:                                # %bb.scan.preheader
    movzbl	(%rax), %ebp
    testb	%bpl, %bpl
    je	.LBB0_13
# %bb.4:                                # %next.39.preheader
    addq	%rcx, %r11
    xorl	%eax, %eax
    xorl	%ecx, %ecx
    xorl	%ebx, %ebx
    jmp	.LBB0_6
    .p2align	4
.LBB0_5:                                # %next.75
                                        #   in Loop: Header=BB0_6 Depth=1
    imulq	%rdi, %rcx
    addq	%r15, %rcx
    movzbl	1(%rbx,%r11), %ebp
    incq	%rbx
    testb	%bpl, %bpl
    je	.LBB0_15
.LBB0_6:                                # %next.39
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%bpl, %r14d
    leaq	-48(%r14), %r15
    cmpq	$10, %r15
    jb	.LBB0_10
# %bb.7:                                # %next.45
                                        #   in Loop: Header=BB0_6 Depth=1
    testb	%sil, %sil
    jne	.LBB0_14
# %bb.8:                                # %next.49
                                        #   in Loop: Header=BB0_6 Depth=1
    orq	$32, %r14
    leal	-103(%r14), %ebp
    cmpl	$-6, %ebp
    jb	.LBB0_14
# %bb.9:                                # %next.57
                                        #   in Loop: Header=BB0_6 Depth=1
    addq	$-87, %r14
    movq	%r14, %r15
.LBB0_10:                               # %bb.accumulate
                                        #   in Loop: Header=BB0_6 Depth=1
    cmpq	%r9, %rcx
    ja	.LBB0_14
# %bb.11:                               # %next.64
                                        #   in Loop: Header=BB0_6 Depth=1
    jne	.LBB0_5
# %bb.12:                               # %next.64
                                        #   in Loop: Header=BB0_6 Depth=1
    cmpl	%r10d, %r15d
    jbe	.LBB0_5
    jmp	.LBB0_14
.LBB0_15:                               # %bb.finish
    testq	%rbx, %rbx
    je	.LBB0_13
# %bb.16:                               # %next.87
    movq	%rcx, %rax
    negq	%rax
    cmpb	$45, %r8b
    cmovneq	%rcx, %rax
    movb	%al, (%rdx)
    movb	%ah, 1(%rdx)
    movl	%eax, %ecx
    shrl	$16, %ecx
    movb	%cl, 2(%rdx)
    movl	%eax, %ecx
    shrl	$24, %ecx
    movb	%cl, 3(%rdx)
    movq	%rax, %rcx
    shrq	$32, %rcx
    movb	%cl, 4(%rdx)
    movq	%rax, %rcx
    shrq	$40, %rcx
    movb	%cl, 5(%rdx)
    movq	%rax, %rcx
    shrq	$48, %rcx
    movb	%cl, 6(%rdx)
    shrq	$56, %rax
    movb	%al, 7(%rdx)
    movl	$1, %eax
    jmp	.LBB0_14
.LBB0_13:
    xorl	%eax, %eax
.LBB0_14:                               # %common.ret
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    retq
                                        # -- End function
