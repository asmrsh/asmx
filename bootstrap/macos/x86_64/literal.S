    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_literal                   ## -- Begin function asmx_literal
    .p2align	4
_asmx_literal:                          ## @asmx_literal
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%rbx
    movzbl	(%rdi), %ecx
    cmpb	$43, %cl
    sete	%al
    xorl	%r9d, %r9d
    cmpb	$45, %cl
    sete	%r9b
    movabsq	$922337203685477580, %r8        ## imm = 0xCCCCCCCCCCCCCCC
    movabsq	$1844674407370955161, %rdx      ## imm = 0x1999999999999999
    cmoveq	%r8, %rdx
    leaq	5(%r9,%r9,2), %r8
    orb	%al, %r9b
    movzbl	%r9b, %r9d
    leaq	(%rdi,%r9), %rax
    movl	$10, %r11d
    movb	$1, %r10b
    cmpb	$48, (%rdi,%r9)
    jne	LBB0_3
## %bb.1:                               ## %next.19
    movzbl	1(%r9,%rdi), %ebx
    andb	$-33, %bl
    cmpb	$88, %bl
    jne	LBB0_3
## %bb.2:                               ## %next.30
    leaq	2(%r9,%rdi), %rax
    addq	$2, %r9
    xorl	%r10d, %r10d
    cmpb	$45, %cl
    movl	$15, %r8d
    cmoveq	%r10, %r8
    movabsq	$576460752303423488, %r11       ## imm = 0x800000000000000
    movabsq	$1152921504606846975, %rdx      ## imm = 0xFFFFFFFFFFFFFFF
    cmoveq	%r11, %rdx
    movl	$16, %r11d
LBB0_3:                                 ## %bb.scan.preheader
    movzbl	(%rax), %ebp
    testb	%bpl, %bpl
    je	LBB0_13
## %bb.4:                               ## %next.39.preheader
    addq	%rdi, %r9
    xorl	%eax, %eax
    xorl	%edi, %edi
    xorl	%ebx, %ebx
    jmp	LBB0_6
    .p2align	4
LBB0_5:                                 ## %next.75
                                        ##   in Loop: Header=BB0_6 Depth=1
    imulq	%r11, %rdi
    addq	%r15, %rdi
    movzbl	1(%rbx,%r9), %ebp
    incq	%rbx
    testb	%bpl, %bpl
    je	LBB0_15
LBB0_6:                                 ## %next.39
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	%bpl, %r14d
    leaq	-48(%r14), %r15
    cmpq	$10, %r15
    jb	LBB0_10
## %bb.7:                               ## %next.45
                                        ##   in Loop: Header=BB0_6 Depth=1
    testb	%r10b, %r10b
    jne	LBB0_14
## %bb.8:                               ## %next.49
                                        ##   in Loop: Header=BB0_6 Depth=1
    orq	$32, %r14
    leal	-103(%r14), %ebp
    cmpl	$-6, %ebp
    jb	LBB0_14
## %bb.9:                               ## %next.57
                                        ##   in Loop: Header=BB0_6 Depth=1
    addq	$-87, %r14
    movq	%r14, %r15
LBB0_10:                                ## %bb.accumulate
                                        ##   in Loop: Header=BB0_6 Depth=1
    cmpq	%rdx, %rdi
    ja	LBB0_14
## %bb.11:                              ## %next.64
                                        ##   in Loop: Header=BB0_6 Depth=1
    jne	LBB0_5
## %bb.12:                              ## %next.64
                                        ##   in Loop: Header=BB0_6 Depth=1
    cmpl	%r8d, %r15d
    jbe	LBB0_5
    jmp	LBB0_14
LBB0_15:                                ## %bb.finish
    testq	%rbx, %rbx
    je	LBB0_13
## %bb.16:                              ## %next.87
    movq	%rdi, %rax
    negq	%rax
    cmpb	$45, %cl
    cmovneq	%rdi, %rax
    movb	%al, (%rsi)
    movb	%ah, 1(%rsi)
    movl	%eax, %ecx
    shrl	$16, %ecx
    movb	%cl, 2(%rsi)
    movl	%eax, %ecx
    shrl	$24, %ecx
    movb	%cl, 3(%rsi)
    movq	%rax, %rcx
    shrq	$32, %rcx
    movb	%cl, 4(%rsi)
    movq	%rax, %rcx
    shrq	$40, %rcx
    movb	%cl, 5(%rsi)
    movq	%rax, %rcx
    shrq	$48, %rcx
    movb	%cl, 6(%rsi)
    shrq	$56, %rax
    movb	%al, 7(%rsi)
    movl	$1, %eax
    jmp	LBB0_14
LBB0_13:
    xorl	%eax, %eax
LBB0_14:                                ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
.subsections_via_symbols
