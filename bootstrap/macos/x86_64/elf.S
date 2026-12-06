    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_elf_word                  ## -- Begin function asmx_elf_word
    .p2align	4
_asmx_elf_word:                         ## @asmx_elf_word
## %bb.0:                               ## %entry
    pushq	%rbx
    addq	%rsi, %rdi
    leaq	-1(%rdx), %r8
    xorl	%esi, %esi
    testq	%rcx, %rcx
    cmoveq	%r8, %rsi
    movzbl	(%rsi,%rdi), %eax
    cmpq	$2, %rdx
    jb	LBB0_7
## %bb.1:                               ## %next.27.preheader
    addq	%rsi, %rdi
    xorl	%esi, %esi
    cmpq	$1, %rcx
    setae	%sil
    leaq	-1(%rsi,%rsi), %rcx
    addq	$-2, %rdx
    movl	%r8d, %esi
    andl	$3, %esi
    cmpq	$3, %rdx
    jb	LBB0_5
## %bb.2:                               ## %next.27.preheader.new
    andq	$-4, %r8
    leaq	(%rcx,%rcx,2), %rdx
    leaq	(%rcx,%rcx), %r9
    .p2align	4
LBB0_3:                                 ## %next.27
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi,%rcx), %r10d
    movzbl	(%rdi,%rcx,2), %r11d
    shlq	$16, %rax
    shll	$8, %r10d
    orq	%rax, %r10
    movzbl	(%rdx,%rdi), %eax
    movzbl	(%rdi,%rcx,4), %ebx
    addq	%rcx, %rdi
    addq	%rcx, %rdi
    addq	%r9, %rdi
    orq	%r11, %r10
    shlq	$16, %r10
    shll	$8, %eax
    orq	%r10, %rax
    orq	%rbx, %rax
    addq	$-4, %r8
    jne	LBB0_3
## %bb.4:                               ## %bb.result.loopexit.unr-lcssa
    testq	%rsi, %rsi
    je	LBB0_7
LBB0_5:                                 ## %next.27.epil.preheader
    addq	%rcx, %rdi
    .p2align	4
LBB0_6:                                 ## %next.27.epil
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %edx
    shlq	$8, %rax
    orq	%rdx, %rax
    addq	%rcx, %rdi
    decq	%rsi
    jne	LBB0_6
LBB0_7:                                 ## %bb.result
    popq	%rbx
    retq
                                        ## -- End function
    .globl	_asmx_elf_header                ## -- Begin function asmx_elf_header
    .p2align	4
_asmx_elf_header:                       ## @asmx_elf_header
## %bb.0:                               ## %entry
    cmpq	$52, %rsi
    jae	LBB1_2
## %bb.1:
    xorl	%eax, %eax
    retq
LBB1_2:                                 ## %next.42
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1179403647, %eax               ## imm = 0x464C457F
    jne	LBB1_5
## %bb.3:                               ## %next.48
    movzbl	5(%rdi), %ecx
    leal	-3(%rcx), %eax
    cmpb	$-2, %al
    jb	LBB1_5
## %bb.7:                               ## %next.58
    cmpb	$1, 6(%rdi)
    jne	LBB1_5
## %bb.8:                               ## %next.66
    xorl	%ebx, %ebx
    cmpb	$2, %cl
    setne	%bl
    leaq	(%rdi,%rbx), %rax
    movzbl	16(%rdi,%rbx), %r8d
    movq	%rbx, %r9
    negq	%r9
    orq	$1, %r9
    shll	$8, %r8d
    movzbl	16(%r9,%rax), %r10d
    orl	%r8d, %r10d
    cmpl	$1, %r10d
    jne	LBB1_5
## %bb.9:                               ## %next.77
    movzbl	4(%rdi), %r8d
    movzbl	18(%rdi,%rbx), %r10d
    movzbl	18(%r9,%rax), %ebp
    movzbl	%r8b, %r11d
    cmpb	$2, %r11b
    je	LBB1_15
## %bb.10:                              ## %next.77
    cmpl	$1, %r11d
    jne	LBB1_5
## %bb.11:                              ## %next.92
    movzbl	46(%rdi,%rbx), %r8d
    shll	$8, %r8d
    movzbl	46(%r9,%rax), %eax
    orl	%r8d, %eax
    cmpl	$40, %eax
    jne	LBB1_5
## %bb.12:                              ## %next.117
    movb	%bpl, -10(%rsp)                 ## 1-byte Spill
    xorl	%eax, %eax
    cmpb	$2, %cl
    setne	%al
    leaq	(%rax,%rax,2), %rax
    movzbl	32(%rdi,%rax), %r8d
    shll	$16, %r8d
    leaq	(%rdi,%rax), %r14
    leaq	32(%r9,%r14), %r15
    movzbl	32(%r9,%r14), %ebp
    shll	$8, %ebp
    orl	%r8d, %ebp
    movzbl	(%r9,%r15), %r8d
    addq	%r9, %r15
    orl	%ebp, %r8d
    shll	$8, %r8d
    movzbl	(%r9,%r15), %r14d
    orq	%r8, %r14
    leaq	36(%rdi,%rax), %r13
    movl	$40, %eax
    movq	%rax, -8(%rsp)                  ## 8-byte Spill
    movl	$50, %eax
    movl	$48, %r15d
    jmp	LBB1_21
LBB1_15:                                ## %bb.elf64
    cmpq	$64, %rsi
    jb	LBB1_5
## %bb.19:                              ## %next.135
    movzbl	58(%rdi,%rbx), %r8d
    shll	$8, %r8d
    movzbl	58(%r9,%rax), %eax
    orl	%r8d, %eax
    cmpl	$64, %eax
    jne	LBB1_5
## %bb.20:                              ## %next.160
    movb	%bpl, -10(%rsp)                 ## 1-byte Spill
    leaq	7(%rdi), %r8
    xorl	%eax, %eax
    cmpb	$2, %cl
    setne	%al
    cmoveq	%rdi, %r8
    movzbl	40(%r8), %ebp
    shll	$16, %ebp
    leaq	40(%r8,%r9), %r14
    movzbl	40(%r8,%r9), %r8d
    shll	$8, %r8d
    orl	%ebp, %r8d
    movzbl	(%r9,%r14), %r15d
    addq	%r9, %r14
    orl	%r8d, %r15d
    shlq	$16, %r15
    movzbl	(%r9,%r14), %r8d
    addq	%r9, %r14
    shll	$8, %r8d
    orq	%r15, %r8
    movzbl	(%r9,%r14), %r15d
    addq	%r9, %r14
    orq	%r8, %r15
    shlq	$16, %r15
    movzbl	(%r9,%r14), %r8d
    addq	%r9, %r14
    shll	$8, %r8d
    orq	%r15, %r8
    movzbl	(%r9,%r14), %r15d
    addq	%r9, %r14
    orq	%r8, %r15
    shlq	$8, %r15
    movzbl	(%r9,%r14), %r14d
    orq	%r15, %r14
    leaq	(%rax,%rax,2), %rax
    leaq	48(%rdi,%rax), %r13
    movl	$64, %eax
    movq	%rax, -8(%rsp)                  ## 8-byte Spill
    movl	$62, %eax
    movl	$60, %r15d
LBB1_21:                                ## %bb.validate
    addq	%rdi, %rax
    movzbl	(%rbx,%rax), %ebp
    addq	%rbx, %rax
    movl	%ebp, %r8d
    shll	$8, %r8d
    movzbl	(%r9,%rax), %r12d
    xorl	%eax, %eax
    orq	%r12, %r8
    je	LBB1_6
## %bb.22:                              ## %bb.validate
    movb	%r10b, -9(%rsp)                 ## 1-byte Spill
    addq	%r15, %rdi
    leaq	(%rdi,%rbx), %r10
    movzbl	(%rbx,%rdi), %edi
    movl	%edi, %r15d
    shll	$8, %r15d
    movzbl	(%r9,%r10), %ebx
    orq	%rbx, %r15
    cmpq	%r15, %r8
    jae	LBB1_6
## %bb.23:                              ## %bb.validate
    subq	%r14, %rsi
    jb	LBB1_6
## %bb.24:                              ## %next.186
    movq	-8(%rsp), %r10                  ## 8-byte Reload
    imulq	%r10, %r15
    cmpq	%rsi, %r15
    jbe	LBB1_27
LBB1_5:
    xorl	%eax, %eax
LBB1_6:
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_27:                                ## %next.197
    movzbl	(%r13), %eax
    movzbl	(%r13,%r9), %esi
    addq	%r9, %r13
    movzbl	(%r9,%r13), %r8d
    addq	%r9, %r13
    movzbl	(%r9,%r13), %r9d
    movq	%r11, (%rdx)
    movzbl	%cl, %ecx
    movq	%rcx, 8(%rdx)
    movq	$1, 16(%rdx)
    movzbl	-10(%rsp), %ecx                 ## 1-byte Folded Reload
    movd	%ecx, %xmm0
    pmovzxwq	%xmm0, %xmm0                    ## xmm0 = xmm0[0],zero,zero,zero,xmm0[1],zero,zero,zero
    movzbl	-9(%rsp), %ecx                  ## 1-byte Folded Reload
    pinsrb	$1, %ecx, %xmm0
    movq	%xmm0, 24(%rdx)
    movzbl	%r8b, %ecx
    movzbl	%r9b, %r8d
    movd	%r8d, %xmm0
    pinsrb	$1, %ecx, %xmm0
    movq	%r14, 32(%rdx)
    movzbl	%sil, %ecx
    pinsrb	$2, %ecx, %xmm0
    movzbl	%al, %eax
    pinsrb	$3, %eax, %xmm0
    movq	%xmm0, 40(%rdx)
    movq	%r10, 48(%rdx)
    movzbl	%bl, %eax
    movd	%eax, %xmm0
    pmovzxwq	%xmm0, %xmm0                    ## xmm0 = xmm0[0],zero,zero,zero,xmm0[1],zero,zero,zero
    movzbl	%dil, %eax
    pinsrb	$1, %eax, %xmm0
    movq	%xmm0, 56(%rdx)
    movzbl	%r12b, %eax
    movd	%eax, %xmm0
    pmovzxwq	%xmm0, %xmm0                    ## xmm0 = xmm0[0],zero,zero,zero,xmm0[1],zero,zero,zero
    movzbl	%bpl, %eax
    pinsrb	$1, %eax, %xmm0
    movq	%xmm0, 64(%rdx)
    movl	$1, %eax
    jmp	LBB1_6
                                        ## -- End function
    .globl	_asmx_elf_section               ## -- Begin function asmx_elf_section
    .p2align	4
_asmx_elf_section:                      ## @asmx_elf_section
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    subq	$24, %rsp
    movq	%r8, (%rsp)                     ## 8-byte Spill
    cmpq	56(%rdx), %rcx
    jae	LBB2_38
## %bb.1:                               ## %next.238
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	32(%rdx), %rax
    imulq	48(%rdx), %rcx
    movq	%rdi, -16(%rsp)                 ## 8-byte Spill
    movq	%rax, -24(%rsp)                 ## 8-byte Spill
    leaq	(%rdi,%rax), %r14
    movq	%rcx, -8(%rsp)                  ## 8-byte Spill
    addq	%rcx, %r14
    movq	(%rdx), %rax
    xorl	%ebx, %ebx
    movq	%rax, -120(%rsp)                ## 8-byte Spill
    cmpq	$2, %rax
    sete	%bl
    shll	$2, %ebx
    leaq	3(%rbx), %rsi
    xorl	%r9d, %r9d
    xorl	%eax, %eax
    cmpq	$2, 8(%rdx)
    setne	%al
    leaq	(%rax,%rax,2), %rcx
    cmovneq	%rsi, %r9
    leaq	(%rcx,%r14), %rdx
    negq	%rax
    orq	$1, %rax
    leaq	(%rdx,%rax), %r10
    leaq	(%r10,%rax), %r11
    movzbl	4(%rcx,%r14), %esi
    movq	%rsi, -56(%rsp)                 ## 8-byte Spill
    movq	%rdx, -64(%rsp)                 ## 8-byte Spill
    leaq	4(%rax,%rdx), %rdi
    leaq	(%rdi,%rax), %r8
    leaq	4(%rbx), %rbp
    leaq	8(%r9,%r14), %rsi
    orq	$2, %rbx
    movq	%r9, -72(%rsp)                  ## 8-byte Spill
    movq	%r14, -112(%rsp)                ## 8-byte Spill
    movzbl	8(%r9,%r14), %edx
    movq	%rbx, -104(%rsp)                ## 8-byte Spill
    cmpq	$2, %rbx
    je	LBB2_4
## %bb.2:                               ## %next.238.new
    leaq	(%rax,%rax,2), %rbx
    leaq	-4(%rbp), %r14
    leaq	(%rax,%rax), %r15
    .p2align	4
LBB2_3:                                 ## %next.27.i99
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rsi,%rax), %r9d
    movzbl	(%rsi,%rax,2), %r12d
    shlq	$16, %rdx
    shll	$8, %r9d
    orq	%rdx, %r9
    movzbl	(%rbx,%rsi), %edx
    movzbl	(%rsi,%rax,4), %r13d
    addq	%rax, %rsi
    addq	%rax, %rsi
    addq	%r15, %rsi
    orq	%r12, %r9
    shlq	$16, %r9
    shll	$8, %edx
    orq	%r9, %rdx
    orq	%r13, %rdx
    addq	$-4, %r14
    jne	LBB2_3
LBB2_4:                                 ## %next.27.i99.epil.preheader
    movq	-112(%rsp), %rbx                ## 8-byte Reload
    movzbl	(%rcx,%rbx), %r9d
    movb	%r9b, -92(%rsp)                 ## 1-byte Spill
    leaq	(%rcx,%rbx), %r9
    movzbl	(%rax,%r9), %r14d
    movb	%r14b, -124(%rsp)               ## 1-byte Spill
    movzbl	4(%rax,%r9), %r9d
    movb	%r9b, -127(%rsp)                ## 1-byte Spill
    movzbl	(%rax,%r10), %r9d
    movb	%r9b, -125(%rsp)                ## 1-byte Spill
    movzbl	(%rax,%r11), %r9d
    movb	%r9b, -126(%rsp)                ## 1-byte Spill
    leaq	4(%rcx,%rbx), %rcx
    movq	%rcx, -48(%rsp)                 ## 8-byte Spill
    movzbl	(%rax,%rdi), %ecx
    movb	%cl, -80(%rsp)                  ## 1-byte Spill
    movzbl	(%rax,%r8), %ecx
    movb	%cl, -88(%rsp)                  ## 1-byte Spill
    addq	%rax, %rsi
    movl	$3, %ecx
    .p2align	4
LBB2_5:                                 ## %next.27.i99.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rdx, %rdi
    movzbl	(%rsi), %r8d
    movq	%rdx, %r13
    shlq	$8, %r13
    leaq	(%r13,%r8), %rdx
    addq	%rax, %rsi
    decq	%rcx
    jne	LBB2_5
## %bb.6:                               ## %asmx_elf_word.exit112.epilog-lcssa
    movzbl	%r8b, %ecx
    movq	-112(%rsp), %rdx                ## 8-byte Reload
    leaq	8(%rbp,%rdx), %r8
    movq	-72(%rsp), %r11                 ## 8-byte Reload
    movzbl	(%r11,%r8), %edx
    cmpl	$2, -104(%rsp)                  ## 4-byte Folded Reload
    jne	LBB2_8
## %bb.7:
    addq	%r11, %r8
    jmp	LBB2_11
LBB2_8:                                 ## %asmx_elf_word.exit112.new
    movq	-24(%rsp), %rsi                 ## 8-byte Reload
    leaq	(%r11,%rsi), %r9
    addq	-16(%rsp), %r9                  ## 8-byte Folded Reload
    addq	-8(%rsp), %r9                   ## 8-byte Folded Reload
    movq	$-8, %rsi
    subq	%r9, %rsi
    leaq	(,%rax,4), %r8
    leaq	8(%r9,%rax,4), %r10
    leaq	(%rax,%rax,2), %r11
    leaq	8(%r9,%r11), %r11
    leaq	8(%r9,%rax,2), %rbx
    leaq	8(%rax,%r9), %r14
    movl	$4, %r15d
    .p2align	4
LBB2_9:                                 ## %next.27.i123
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbp,%r14), %r9d
    movzbl	(%rbp,%rbx), %r12d
    shlq	$16, %rdx
    shll	$8, %r9d
    orq	%rdx, %r9
    orq	%r12, %r9
    movzbl	(%rbp,%r11), %edx
    movzbl	(%rbp,%r10), %r12d
    shlq	$16, %r9
    shll	$8, %edx
    orq	%r9, %rdx
    orq	%r12, %rdx
    subq	%r8, %rsi
    addq	%r8, %r10
    addq	%r8, %r11
    addq	%r8, %rbx
    addq	%r8, %r14
    addq	$4, %r15
    cmpq	%r15, %rbp
    jne	LBB2_9
## %bb.10:                              ## %next.27.i123.epil.preheader.loopexit
    movq	%rbp, %r8
    subq	%rsi, %r8
    movq	-72(%rsp), %r11                 ## 8-byte Reload
LBB2_11:                                ## %next.27.i123.epil.preheader
    movd	%ecx, %xmm0
    leaq	8(%rbp), %rcx
    addq	%rax, %r8
    movl	$3, %r10d
    .p2align	4
LBB2_12:                                ## %next.27.i123.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rdx, %r14
    movzbl	(%r8), %r9d
    movq	%rdx, %rsi
    shlq	$8, %rsi
    leaq	(%rsi,%r9), %rdx
    addq	%rax, %r8
    decq	%r10
    jne	LBB2_12
## %bb.13:                              ## %asmx_elf_word.exit136.epilog-lcssa
    movzbl	%r9b, %r8d
    addq	%rbp, %rcx
    movq	-112(%rsp), %rdx                ## 8-byte Reload
    addq	%rcx, %rdx
    movzbl	(%r11,%rdx), %ebx
    addq	%r11, %rdx
    cmpl	$2, -104(%rsp)                  ## 4-byte Folded Reload
    movq	%rbp, -40(%rsp)                 ## 8-byte Spill
    je	LBB2_16
## %bb.14:                              ## %asmx_elf_word.exit136.new
    leaq	(%rax,%rax,2), %r10
    leaq	-4(%rbp), %r11
    leaq	(%rax,%rax), %r15
    .p2align	4
LBB2_15:                                ## %next.27.i147
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdx,%rax), %r9d
    movzbl	(%rdx,%rax,2), %r12d
    shlq	$16, %rbx
    shll	$8, %r9d
    orq	%rbx, %r9
    movzbl	(%r10,%rdx), %ebx
    movzbl	(%rdx,%rax,4), %ebp
    addq	%rax, %rdx
    addq	%rax, %rdx
    addq	%r15, %rdx
    orq	%r12, %r9
    shlq	$16, %r9
    shll	$8, %ebx
    orq	%r9, %rbx
    orq	%rbp, %rbx
    addq	$-4, %r11
    jne	LBB2_15
LBB2_16:                                ## %next.27.i147.epil.preheader
    movq	%rdi, 16(%rsp)                  ## 8-byte Spill
    movd	%r8d, %xmm1
    addq	%rax, %rdx
    movl	$3, %r10d
    .p2align	4
LBB2_17:                                ## %next.27.i147.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %r8
    movzbl	(%rdx), %r9d
    movq	%rbx, %r11
    shlq	$8, %r11
    leaq	(%r11,%r9), %rbx
    addq	%rax, %rdx
    decq	%r10
    jne	LBB2_17
## %bb.18:                              ## %asmx_elf_word.exit160.epilog-lcssa
    movzbl	%r9b, %edx
    movl	%edx, -28(%rsp)                 ## 4-byte Spill
    movq	-40(%rsp), %r9                  ## 8-byte Reload
    movq	-112(%rsp), %rdx                ## 8-byte Reload
    addq	%r9, %rdx
    addq	%rdx, %rcx
    movq	-72(%rsp), %r10                 ## 8-byte Reload
    movzbl	(%r10,%rcx), %r12d
    addq	%r10, %rcx
    cmpl	$2, -104(%rsp)                  ## 4-byte Folded Reload
    je	LBB2_21
## %bb.19:                              ## %asmx_elf_word.exit160.new
    leaq	-4(%r9), %rbp
    .p2align	4
LBB2_20:                                ## %next.27.i171
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rcx,%rax), %r9d
    movzbl	(%rcx,%rax,2), %r15d
    shlq	$16, %r12
    shll	$8, %r9d
    orq	%r12, %r9
    leaq	(%rax,%rax,2), %r10
    movzbl	(%r10,%rcx), %r12d
    movzbl	(%rcx,%rax,4), %r10d
    addq	%rax, %rcx
    addq	%rax, %rcx
    addq	%rax, %rcx
    addq	%rax, %rcx
    orq	%r15, %r9
    shlq	$16, %r9
    shll	$8, %r12d
    orq	%r9, %r12
    orq	%r10, %r12
    addq	$-4, %rbp
    jne	LBB2_20
LBB2_21:                                ## %next.27.i171.epil.preheader
    movd	-28(%rsp), %xmm2                ## 4-byte Folded Reload
                                        ## xmm2 = mem[0],zero,zero,zero
    addq	%rax, %rcx
    movl	$3, %r9d
    .p2align	4
LBB2_22:                                ## %next.27.i171.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, %rbp
    movzbl	(%rcx), %r10d
    movq	%r12, %r15
    shlq	$8, %r15
    leaq	(%r15,%r10), %r12
    addq	%rax, %rcx
    decq	%r9
    jne	LBB2_22
## %bb.23:                              ## %asmx_elf_word.exit184.epilog-lcssa
    movzbl	-126(%rsp), %ecx                ## 1-byte Folded Reload
    movd	%ecx, %xmm3
    movzbl	-125(%rsp), %ecx                ## 1-byte Folded Reload
    pinsrb	$1, %ecx, %xmm3
    xorl	%r9d, %r9d
    cmpq	$2, -120(%rsp)                  ## 8-byte Folded Reload
    movzbl	-124(%rsp), %ecx                ## 1-byte Folded Reload
    pinsrb	$2, %ecx, %xmm3
    movzbl	-92(%rsp), %ecx                 ## 1-byte Folded Reload
    pinsrb	$3, %ecx, %xmm3
    sete	%r9b
    movq	%r9, -120(%rsp)                 ## 8-byte Spill
    movq	-56(%rsp), %rdi                 ## 8-byte Reload
    movl	%edi, %ecx
    shll	$24, %ecx
    movl	%ecx, -124(%rsp)                ## 4-byte Spill
    movzbl	-88(%rsp), %ecx                 ## 1-byte Folded Reload
    movl	%ecx, -92(%rsp)                 ## 4-byte Spill
    movd	%ecx, %xmm4
    movzbl	-80(%rsp), %ecx                 ## 1-byte Folded Reload
    pinsrb	$1, %ecx, %xmm4
    movl	%ecx, %r9d
    shll	$8, %r9d
    movzbl	-127(%rsp), %ecx                ## 1-byte Folded Reload
    pinsrb	$2, %ecx, %xmm4
    addl	-124(%rsp), %r9d                ## 4-byte Folded Reload
    pinsrb	$3, %edi, %xmm4
    movzbl	16(%rsp), %edi                  ## 1-byte Folded Reload
    pinsrb	$1, %edi, %xmm0
    movl	%r13d, %edi
    shrl	$16, %edi
    pinsrb	$2, %edi, %xmm0
    movl	%r13d, %edi
    shrl	$24, %edi
    pinsrb	$3, %edi, %xmm0
    movq	%r13, %rdi
    shrq	$32, %rdi
    pinsrb	$4, %edi, %xmm0
    movq	%r13, %rdi
    shrq	$40, %rdi
    pinsrb	$5, %edi, %xmm0
    movq	%r13, %rdi
    shrq	$48, %rdi
    pinsrb	$6, %edi, %xmm0
    shll	$16, %ecx
    orl	%ecx, %r9d
    movq	%r9, -56(%rsp)                  ## 8-byte Spill
    shrq	$56, %r13
    pinsrb	$7, %r13d, %xmm0
    movzbl	%r14b, %ecx
    pinsrb	$1, %ecx, %xmm1
    movl	%esi, %ecx
    shrl	$16, %ecx
    pinsrb	$2, %ecx, %xmm1
    movl	%esi, %ecx
    shrl	$24, %ecx
    pinsrb	$3, %ecx, %xmm1
    movq	%rsi, %rcx
    shrq	$32, %rcx
    pinsrb	$4, %ecx, %xmm1
    movq	%rsi, %rcx
    shrq	$40, %rcx
    pinsrb	$5, %ecx, %xmm1
    movq	%rsi, %rcx
    shrq	$48, %rcx
    pinsrb	$6, %ecx, %xmm1
    movq	(%rsp), %r14                    ## 8-byte Reload
    movq	%xmm3, (%r14)
    movq	-120(%rsp), %r13                ## 8-byte Reload
    shll	$4, %r13d
    shrq	$56, %rsi
    pinsrb	$7, %esi, %xmm1
    movq	%xmm4, 8(%r14)
    movzbl	%r8b, %ecx
    pinsrb	$1, %ecx, %xmm2
    movl	%r11d, %ecx
    shrl	$16, %ecx
    pinsrb	$2, %ecx, %xmm2
    movl	%r11d, %ecx
    shrl	$24, %ecx
    pinsrb	$3, %ecx, %xmm2
    movq	%r11, %rcx
    shrq	$32, %rcx
    pinsrb	$4, %ecx, %xmm2
    movq	%r11, %rcx
    shrq	$40, %rcx
    pinsrb	$5, %ecx, %xmm2
    movq	%r11, %rcx
    shrq	$48, %rcx
    pinsrb	$6, %ecx, %xmm2
    movq	%xmm0, 16(%r14)
    shrq	$56, %r11
    pinsrb	$7, %r11d, %xmm2
    movq	%xmm1, 24(%r14)
    movl	%r15d, %ecx
    shrl	$16, %ecx
    movl	%r15d, %esi
    shrl	$24, %esi
    movq	%r15, %rdi
    shrq	$32, %rdi
    movzbl	%r10b, %r8d
    movd	%r8d, %xmm0
    movq	%r15, %r8
    pinsrb	$1, %ebp, %xmm0
    shrq	$40, %r8
    movq	%r15, %r9
    shrq	$48, %r9
    shrq	$56, %r15
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %esi, %xmm0
    pinsrb	$4, %edi, %xmm0
    pinsrb	$5, %r8d, %xmm0
    pinsrb	$6, %r9d, %xmm0
    pinsrb	$7, %r15d, %xmm0
    movq	%xmm2, 32(%r14)
    movq	%xmm0, 40(%r14)
    movq	-64(%rsp), %rcx                 ## 8-byte Reload
    leaq	24(%rcx,%r13), %rsi
    leaq	(%rsi,%rax), %rdi
    leaq	(%rdi,%rax), %rcx
    movq	%rcx, -80(%rsp)                 ## 8-byte Spill
    movq	-48(%rsp), %rcx                 ## 8-byte Reload
    leaq	24(%rcx,%r13), %r14
    leaq	(%r14,%rax), %rbp
    leaq	(%rbp,%rax), %rcx
    movq	%rcx, -88(%rsp)                 ## 8-byte Spill
    movq	-112(%rsp), %rcx                ## 8-byte Reload
    movq	%r13, -120(%rsp)                ## 8-byte Spill
    leaq	32(%r13,%rcx), %r10
    movq	-72(%rsp), %rcx                 ## 8-byte Reload
    movzbl	(%rcx,%r10), %r8d
    addq	%rcx, %r10
    cmpl	$2, -104(%rsp)                  ## 4-byte Folded Reload
    je	LBB2_26
## %bb.24:                              ## %asmx_elf_word.exit184.new
    leaq	(%rax,%rax,2), %r13
    movq	-40(%rsp), %rcx                 ## 8-byte Reload
    leaq	-4(%rcx), %r11
    .p2align	4
LBB2_25:                                ## %next.27.i241
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r10,%rax), %ecx
    movzbl	(%r10,%rax,2), %r9d
    shlq	$16, %r8
    shll	$8, %ecx
    orq	%r8, %rcx
    movzbl	(%r13,%r10), %r8d
    movzbl	(%r10,%rax,4), %r15d
    addq	%rax, %r10
    addq	%rax, %r10
    orq	%r9, %rcx
    addq	%rax, %r10
    addq	%rax, %r10
    shlq	$16, %rcx
    shll	$8, %r8d
    orq	%rcx, %r8
    orq	%r15, %r8
    addq	$-4, %r11
    jne	LBB2_25
LBB2_26:                                ## %next.27.i241.epil.preheader
    movq	-120(%rsp), %r9                 ## 8-byte Reload
    leaq	24(%r9), %r11
    movq	-64(%rsp), %rcx                 ## 8-byte Reload
    movzbl	24(%rcx,%r9), %r15d
    movb	%r15b, -112(%rsp)               ## 1-byte Spill
    movzbl	28(%rcx,%r9), %r15d
    movzbl	(%rax,%rsi), %ecx
    movb	%cl, -48(%rsp)                  ## 1-byte Spill
    movzbl	(%rax,%rdi), %ecx
    movb	%cl, -127(%rsp)                 ## 1-byte Spill
    movq	-80(%rsp), %rcx                 ## 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    movb	%cl, -80(%rsp)                  ## 1-byte Spill
    movzbl	(%rax,%r14), %r13d
    movzbl	(%rax,%rbp), %ebp
    movq	-88(%rsp), %rcx                 ## 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    movb	%cl, -64(%rsp)                  ## 1-byte Spill
    orq	$32, %r9
    addq	%rax, %r10
    movl	$3, %ecx
    .p2align	4
LBB2_27:                                ## %next.27.i241.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r8, %r14
    movzbl	(%r10), %edi
    movq	%r8, %rsi
    shlq	$8, %rsi
    leaq	(%rsi,%rdi), %r8
    addq	%rax, %r10
    decq	%rcx
    jne	LBB2_27
## %bb.28:                              ## %asmx_elf_word.exit254.epilog-lcssa
    movzbl	%dil, %r8d
    addq	%r9, %rdx
    movq	-72(%rsp), %rdi                 ## 8-byte Reload
    movzbl	(%rdi,%rdx), %ecx
    cmpl	$2, -104(%rsp)                  ## 4-byte Folded Reload
    jne	LBB2_30
## %bb.29:
    addq	%rdi, %rdx
    jmp	LBB2_33
LBB2_30:                                ## %asmx_elf_word.exit254.new
    movl	%r8d, -124(%rsp)                ## 4-byte Spill
    movb	%bpl, -88(%rsp)                 ## 1-byte Spill
    movb	%r13b, -120(%rsp)               ## 1-byte Spill
    movb	%r15b, -104(%rsp)               ## 1-byte Spill
    addq	%r11, %rdi
    addq	-24(%rsp), %rdi                 ## 8-byte Folded Reload
    addq	-16(%rsp), %rdi                 ## 8-byte Folded Reload
    addq	-8(%rsp), %rdi                  ## 8-byte Folded Reload
    movq	$-8, %rdx
    subq	%rdi, %rdx
    movq	%rdi, %r8
    leaq	8(%rdi,%rax,4), %r15
    leaq	(%rax,%rax,2), %rdi
    leaq	8(%r8,%rdi), %r11
    leaq	8(%r8,%rax,2), %rbp
    leaq	8(%rax,%r8), %r13
    movl	$4, %edi
    movq	-40(%rsp), %r10                 ## 8-byte Reload
    .p2align	4
LBB2_31:                                ## %next.27.i265
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r10,%r13), %r9d
    movzbl	(%r10,%rbp), %r8d
    shlq	$16, %rcx
    shll	$8, %r9d
    orq	%rcx, %r9
    orq	%r8, %r9
    movzbl	(%r10,%r11), %ecx
    movzbl	(%r10,%r15), %r8d
    shlq	$16, %r9
    shll	$8, %ecx
    orq	%r9, %rcx
    orq	%r8, %rcx
    leaq	(,%rax,4), %r8
    subq	%r8, %rdx
    addq	%r8, %r15
    addq	%r8, %r11
    addq	%r8, %rbp
    addq	%r8, %r13
    addq	$4, %rdi
    cmpq	%rdi, %r10
    jne	LBB2_31
## %bb.32:                              ## %next.27.i265.epil.preheader.loopexit
    subq	%rdx, %r10
    movq	%r10, %rdx
    movzbl	-104(%rsp), %r15d               ## 1-byte Folded Reload
    movzbl	-120(%rsp), %r13d               ## 1-byte Folded Reload
    movzbl	-88(%rsp), %ebp                 ## 1-byte Folded Reload
    movl	-124(%rsp), %r8d                ## 4-byte Reload
LBB2_33:                                ## %next.27.i265.epil.preheader
    movd	%r8d, %xmm0
    addq	%rax, %rdx
    movl	$3, %edi
    .p2align	4
LBB2_34:                                ## %next.27.i265.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rcx, %r8
    movzbl	(%rdx), %r10d
    movq	%rcx, %r9
    shlq	$8, %r9
    leaq	(%r9,%r10), %rcx
    addq	%rax, %rdx
    decq	%rdi
    jne	LBB2_34
## %bb.35:                              ## %asmx_elf_word.exit278.epilog-lcssa
    movzbl	-80(%rsp), %eax                 ## 1-byte Folded Reload
    movd	%eax, %xmm2
    movzbl	-127(%rsp), %eax                ## 1-byte Folded Reload
    pinsrb	$1, %eax, %xmm2
    movzbl	-48(%rsp), %eax                 ## 1-byte Folded Reload
    pinsrb	$2, %eax, %xmm2
    movzbl	-112(%rsp), %eax                ## 1-byte Folded Reload
    pinsrb	$3, %eax, %xmm2
    movzbl	-64(%rsp), %eax                 ## 1-byte Folded Reload
    movd	%eax, %xmm1
    movzbl	%bpl, %eax
    pinsrb	$1, %eax, %xmm1
    movzbl	%r13b, %eax
    pinsrb	$2, %eax, %xmm1
    movzbl	%r15b, %eax
    pinsrb	$3, %eax, %xmm1
    movq	(%rsp), %r11                    ## 8-byte Reload
    movq	%xmm2, 48(%r11)
    movzbl	%r14b, %eax
    pinsrb	$1, %eax, %xmm0
    movl	%esi, %eax
    shrl	$16, %eax
    pinsrb	$2, %eax, %xmm0
    movl	%esi, %eax
    shrl	$24, %eax
    pinsrb	$3, %eax, %xmm0
    movq	%rsi, %rax
    shrq	$32, %rax
    pinsrb	$4, %eax, %xmm0
    movq	%rsi, %rax
    shrq	$40, %rax
    pinsrb	$5, %eax, %xmm0
    movq	%rsi, %rax
    shrq	$48, %rax
    pinsrb	$6, %eax, %xmm0
    movq	-56(%rsp), %r14                 ## 8-byte Reload
    addl	-92(%rsp), %r14d                ## 4-byte Folded Reload
    shrq	$56, %rsi
    pinsrb	$7, %esi, %xmm0
    movq	%xmm1, 56(%r11)
    movl	%r9d, %eax
    shrl	$16, %eax
    movl	%r9d, %ecx
    shrl	$24, %ecx
    movq	%r9, %rdx
    shrq	$32, %rdx
    movq	%r9, %rsi
    shrq	$40, %rsi
    movq	%r9, %rdi
    shrq	$48, %rdi
    shrq	$56, %r9
    movzbl	%r10b, %r10d
    movd	%r10d, %xmm1
    pinsrb	$1, %r8d, %xmm1
    pinsrb	$2, %eax, %xmm1
    pinsrb	$3, %ecx, %xmm1
    pinsrb	$4, %edx, %xmm1
    pinsrb	$5, %esi, %xmm1
    pinsrb	$6, %edi, %xmm1
    pinsrb	$7, %r9d, %xmm1
    movq	%xmm0, 64(%r11)
    movq	%xmm1, 72(%r11)
    movl	$1, %eax
    cmpl	$8, %r14d
    je	LBB2_39
## %bb.36:                              ## %next.393
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    subq	%rbx, %rcx
    jb	LBB2_38
## %bb.37:                              ## %next.393
    cmpq	%rcx, %r12
    jbe	LBB2_39
LBB2_38:                                ## %bb.invalid
    xorl	%eax, %eax
LBB2_39:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
    .globl	_asmx_elf_string                ## -- Begin function asmx_elf_string
    .p2align	4
_asmx_elf_string:                       ## @asmx_elf_string
## %bb.0:                               ## %entry
    subq	%rdx, %rsi
    jbe	LBB3_1
## %bb.4:                               ## %next.417.preheader
    leaq	(%rdx,%rdi), %rcx
    xorl	%eax, %eax
    .p2align	4
LBB3_5:                                 ## %next.417
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	$0, (%rcx)
    je	LBB3_6
## %bb.3:                               ## %bb.scan
                                        ##   in Loop: Header=BB3_5 Depth=1
    incq	%rcx
    decq	%rsi
    jne	LBB3_5
## %bb.2:                               ## %common.ret
    retq
LBB3_1:
    xorl	%eax, %eax
    retq
LBB3_6:                                 ## %bb.valid
    addq	%rdi, %rdx
    movq	%rdx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_validate_native_elf       ## -- Begin function asmx_validate_native_elf
    .p2align	4
_asmx_validate_native_elf:              ## @asmx_validate_native_elf
## %bb.0:                               ## %entry
    leaq	-1(%rdx), %rax
    cmpq	$15, %rax
    jbe	LBB4_2
## %bb.1:
    xorl	%eax, %eax
    retq
LBB4_2:                                 ## %next.441
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, %rbx
    movq	%rdi, %r12
    movq	%rsi, %r15
    movq	%rcx, %rdx
    callq	_asmx_elf_header
    testq	%rax, %rax
    je	LBB4_16
## %bb.3:                               ## %next.450
    leaq	_native_elf_machine(%rip), %rax
    movzwl	-2(%rax,%r13,2), %eax
    cmpq	%rax, 24(%r14)
    jne	LBB4_16
## %bb.4:                               ## %next.463
    leaq	_native_elf_layout(%rip), %rax
    movzbl	-4(%rax,%r13,4), %ecx
    cmpq	%rcx, (%r14)
    jne	LBB4_16
## %bb.5:                               ## %next.478
    movzbl	-3(%rax,%r13,4), %ecx
    cmpq	%rcx, 8(%r14)
    jne	LBB4_16
## %bb.6:                               ## %next.487
    movzbl	-2(%rax,%r13,4), %ecx
    movzbl	-1(%rax,%r13,4), %edx
    movq	40(%r14), %rax
    andl	%eax, %ecx
    cmpl	%edx, %ecx
    jne	LBB4_16
## %bb.7:                               ## %next.501
    andl	$30, %r13d
    cmpl	$14, %r13d
    sete	%cl
    andl	$61440, %eax                    ## imm = 0xF000
    cmpl	$4096, %eax                     ## imm = 0x1000
    setne	%al
    testb	%al, %cl
    jne	LBB4_16
## %bb.8:                               ## %bb.section_names
    movq	64(%r14), %rcx
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbx, %r8
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB4_16
## %bb.9:                               ## %next.530
    xorl	%eax, %eax
    cmpq	$3, 8(%rbx)
    sete	%al
    jmp	LBB4_17
LBB4_16:
    xorl	%eax, %eax
LBB4_17:
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_native_elf_machine             ## @native_elf_machine
_native_elf_machine:
    .asciz	">\000\267\000\363\000(\000(\000\025\000\025\000\026\000\002\001\003\000\363\000\b\000\b\000\b\000\b\000+"

    .globl	_native_elf_layout              ## @native_elf_layout
_native_elf_layout:
    .asciz	"\002\001\000\000\002\001\000\000\002\001\000\000\001\001\000\000\001\001\000\000\002\001\003\002\002\002\003\002\002\002\000\000\002\001\007\003\001\001\000\000\001\001\016\004\002\002\000\000\002\001\000\000\001\002\000\000\001\001\000\000\002\002\000"

.subsections_via_symbols
