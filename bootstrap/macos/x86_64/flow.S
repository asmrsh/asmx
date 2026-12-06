    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_graph_facts               ## -- Begin function asmx_graph_facts
    .p2align	4
_asmx_graph_facts:                      ## @asmx_graph_facts
## %bb.0:                               ## %entry
    testq	%rsi, %rsi
    je	LBB0_3
    .p2align	4
LBB0_1:                                 ## %next.3
                                        ## =>This Inner Loop Header: Depth=1
    movq	8(%rsi), %rcx
    movq	%rcx, %rax
    movl	$1, %edx
                                        ## kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rdx
    shrq	$6, %rax
    orq	%rdx, (%rdi,%rax,8)
    movq	(%rsi), %rsi
    testq	%rsi, %rsi
    jne	LBB0_1
LBB0_3:                                 ## %bb.done
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_graph_effects             ## -- Begin function asmx_graph_effects
    .p2align	4
_asmx_graph_effects:                    ## @asmx_graph_effects
## %bb.0:                               ## %entry
    jmp	LBB1_1
    .p2align	4
LBB1_4:                                 ## %bb.advance
                                        ##   in Loop: Header=BB1_1 Depth=1
    movq	(%rdx), %rdx
LBB1_1:                                 ## %entry
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	LBB1_5
## %bb.2:                               ## %next.31
                                        ##   in Loop: Header=BB1_1 Depth=1
    movq	8(%rdx), %rcx
    movq	%rcx, %r8
    shrq	$6, %r8
    movl	$1, %eax
    shlq	%cl, %rax
    movq	(%rdi,%r8,8), %r10
    movq	(%rsi,%r8,8), %r9
    movq	%r9, %r11
    orq	%r10, %r11
    btq	%rcx, %r11
    jb	LBB1_4
## %bb.3:                               ## %next.55
                                        ##   in Loop: Header=BB1_1 Depth=1
    leaq	(%rdi,%r8,8), %rcx
    leaq	(%rsi,%r8,8), %r8
    cmpq	$0, 16(%rdx)
    cmoveq	%r10, %r9
    cmoveq	%rcx, %r8
    orq	%r9, %rax
    movq	%rax, (%r8)
    jmp	LBB1_4
LBB1_5:                                 ## %bb.done
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_graph_validate            ## -- Begin function asmx_graph_validate
    .p2align	4
_asmx_graph_validate:                   ## @asmx_graph_validate
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    movq	%rcx, %r8
    movq	%rdi, -8(%rsp)                  ## 8-byte Spill
    leaq	(,%rdx,8), %r9
    movq	%rdx, -16(%rsp)                 ## 8-byte Spill
    movq	%rdx, %r10
    shlq	$5, %r10
    movq	%rsi, -24(%rsp)                 ## 8-byte Spill
    testq	%rsi, %rsi
    je	LBB2_11
## %bb.1:                               ## %next.87.lr.ph
    movabsq	$2305843009213693944, %rax      ## imm = 0x1FFFFFFFFFFFFFF8
    movq	-24(%rsp), %rdx                 ## 8-byte Reload
    jmp	LBB2_2
    .p2align	4
LBB2_10:                                ## %asmx_graph_facts.exit
                                        ##   in Loop: Header=BB2_2 Depth=1
    movq	(%rdx), %rdx
    testq	%rdx, %rdx
    je	LBB2_11
LBB2_2:                                 ## %next.87
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_4 Depth 2
                                        ##     Child Loop BB2_8 Depth 2
    movq	8(%rdx), %r15
    imulq	%r10, %r15
    addq	%r9, %r15
    addq	%r8, %r15
    leaq	(%r15,%r9), %r14
    movq	24(%rdx), %r12
    testq	%r12, %r12
    je	LBB2_7
## %bb.3:                               ## %next.31.i.preheader
                                        ##   in Loop: Header=BB2_2 Depth=1
    leaq	(%r14,%r9), %r13
    jmp	LBB2_4
    .p2align	4
LBB2_6:                                 ## %bb.advance.i
                                        ##   in Loop: Header=BB2_4 Depth=2
    movq	(%r12), %r12
    testq	%r12, %r12
    je	LBB2_7
LBB2_4:                                 ## %next.31.i
                                        ##   Parent Loop BB2_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	8(%r12), %rcx
    movq	%rcx, %rbp
    shrq	$3, %rbp
    andq	%rax, %rbp
    movl	$1, %r11d
    shlq	%cl, %r11
    movq	(%rbp,%r15), %rbx
    movq	(%r13,%rbp), %rsi
    movq	%rsi, %rdi
    orq	%rbx, %rdi
    btq	%rcx, %rdi
    jb	LBB2_6
## %bb.5:                               ## %next.55.i
                                        ##   in Loop: Header=BB2_4 Depth=2
    leaq	(%r13,%rbp), %rcx
    addq	%r15, %rbp
    cmpq	$0, 16(%r12)
    cmoveq	%rbx, %rsi
    cmovneq	%rcx, %rbp
    orq	%r11, %rsi
    movq	%rsi, (%rbp)
    jmp	LBB2_6
    .p2align	4
LBB2_7:                                 ## %asmx_graph_effects.exit
                                        ##   in Loop: Header=BB2_2 Depth=1
    movq	32(%rdx), %r15
    testq	%r15, %r15
    je	LBB2_10
    .p2align	4
LBB2_8:                                 ## %next.3.i
                                        ##   Parent Loop BB2_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	8(%r15), %rcx
    movq	%rcx, %rsi
    shrq	$3, %rsi
    movl	$1, %edi
                                        ## kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rdi
    andq	%rax, %rsi
    orq	%rdi, (%rsi,%r14)
    movq	(%r15), %r15
    testq	%r15, %r15
    jne	LBB2_8
    jmp	LBB2_10
LBB2_11:                                ## %bb.entry_prepare
    movq	-8(%rsp), %rax                  ## 8-byte Reload
    movq	$1, 40(%rax)
    testq	%r9, %r9
    movq	-24(%rsp), %rbp                 ## 8-byte Reload
    je	LBB2_17
## %bb.12:                              ## %next.137.preheader
    movq	8(%rax), %rcx
    imulq	%r10, %rcx
    leaq	-8(%r9), %rdx
    movq	%rdx, %r11
    shrq	$3, %r11
    incq	%r11
    movl	%r11d, %eax
    andl	$7, %eax
    cmpq	$56, %rdx
    jae	LBB2_22
## %bb.13:
    xorl	%edi, %edi
    jmp	LBB2_15
LBB2_22:                                ## %next.137.preheader.new
    andq	$-8, %r11
    leaq	(%r8,%rcx), %rbx
    xorl	%edi, %edi
    .p2align	4
LBB2_23:                                ## %next.137
                                        ## =>This Inner Loop Header: Depth=1
    movq	$-1, (%rbx,%rdi)
    movq	$-1, 8(%rbx,%rdi)
    movq	$-1, 16(%rbx,%rdi)
    movq	$-1, 24(%rbx,%rdi)
    movq	$-1, 32(%rbx,%rdi)
    movq	$-1, 40(%rbx,%rdi)
    movq	$-1, 48(%rbx,%rdi)
    movq	$-1, 56(%rbx,%rdi)
    addq	$64, %rdi
    addq	$-8, %r11
    jne	LBB2_23
## %bb.14:                              ## %bb.step.preheader.loopexit.unr-lcssa
    testq	%rax, %rax
    je	LBB2_17
LBB2_15:                                ## %next.137.epil.preheader
    addq	%r8, %rdi
    addq	%rcx, %rdi
    shll	$3, %eax
    .p2align	4
LBB2_16:                                ## %next.137.epil
                                        ## =>This Inner Loop Header: Depth=1
    movq	$-1, (%rdi)
    addq	$8, %rdi
    addq	$-8, %rax
    jne	LBB2_16
    jmp	LBB2_17
    .p2align	4
LBB2_29:                                ## %bb.next_step
                                        ##   in Loop: Header=BB2_17 Depth=1
    testq	%rax, %rax
    je	LBB2_30
LBB2_17:                                ## %bb.step
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_19 Depth 2
                                        ##       Child Loop BB2_25 Depth 3
                                        ##         Child Loop BB2_27 Depth 4
    testq	%rbp, %rbp
    je	LBB2_37
## %bb.18:                              ## %next.145.preheader
                                        ##   in Loop: Header=BB2_17 Depth=1
    xorl	%eax, %eax
    movq	%rbp, %rcx
    jmp	LBB2_19
    .p2align	4
LBB2_28:                                ## %bb.advance
                                        ##   in Loop: Header=BB2_19 Depth=2
    movq	(%rcx), %rcx
    testq	%rcx, %rcx
    je	LBB2_29
LBB2_19:                                ## %next.145
                                        ##   Parent Loop BB2_17 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB2_25 Depth 3
                                        ##         Child Loop BB2_27 Depth 4
    cmpq	$0, 40(%rcx)
    je	LBB2_28
## %bb.20:                              ## %next.149
                                        ##   in Loop: Header=BB2_19 Depth=2
    movq	16(%rcx), %rdi
    testq	%rdi, %rdi
    je	LBB2_28
## %bb.21:                              ## %next.169.preheader
                                        ##   in Loop: Header=BB2_19 Depth=2
    movq	8(%rcx), %r11
    movq	%r11, %rbx
    imulq	%r10, %rbx
    addq	%r8, %rbx
    leaq	(%rbx,%r9), %r14
    shlq	$5, %r11
    orq	$24, %r11
    imulq	-16(%rsp), %r11                 ## 8-byte Folded Reload
    addq	%r8, %r11
    jmp	LBB2_25
    .p2align	4
LBB2_24:                                ## %bb.visit_edge.loopexit
                                        ##   in Loop: Header=BB2_25 Depth=3
    movq	(%rdi), %rdi
    testq	%rdi, %rdi
    je	LBB2_28
LBB2_25:                                ## %next.169
                                        ##   Parent Loop BB2_17 Depth=1
                                        ##     Parent Loop BB2_19 Depth=2
                                        ## =>    This Loop Header: Depth=3
                                        ##         Child Loop BB2_27 Depth 4
    movq	%rax, %rdx
    movq	8(%rdi), %rsi
    xorl	%eax, %eax
    cmpq	$1, 40(%rsi)
    setne	%al
    orq	%rdx, %rax
    movq	8(%rsi), %r15
    imulq	%r10, %r15
    movq	$1, 40(%rsi)
    testq	%r9, %r9
    je	LBB2_24
## %bb.26:                              ## %next.193.preheader
                                        ##   in Loop: Header=BB2_25 Depth=3
    addq	%r8, %r15
    xorl	%r12d, %r12d
    .p2align	4
LBB2_27:                                ## %next.193
                                        ##   Parent Loop BB2_17 Depth=1
                                        ##     Parent Loop BB2_19 Depth=2
                                        ##       Parent Loop BB2_25 Depth=3
                                        ## =>      This Inner Loop Header: Depth=4
    movq	(%r14,%r12), %rdx
    notq	%rdx
    andq	(%rbx,%r12), %rdx
    orq	(%r11,%r12), %rdx
    movq	(%r15,%r12), %rsi
    orq	%rsi, %rdx
    xorl	%r13d, %r13d
    cmpq	%rdx, %rsi
    setne	%r13b
    orq	%r13, %rax
    movq	%rdx, (%r15,%r12)
    addq	$8, %r12
    cmpq	%r9, %r12
    jb	LBB2_27
    jmp	LBB2_24
    .p2align	4
LBB2_36:                                ## %bb.check_next
                                        ##   in Loop: Header=BB2_30 Depth=1
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	LBB2_37
LBB2_30:                                ## %next.237
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB2_34 Depth 2
    cmpq	$0, 40(%rbp)
    je	LBB2_36
## %bb.31:                              ## %next.241
                                        ##   in Loop: Header=BB2_30 Depth=1
    movq	48(%rbp), %rax
    testq	%rax, %rax
    jne	LBB2_38
## %bb.32:                              ## %next.245
                                        ##   in Loop: Header=BB2_30 Depth=1
    testq	%r9, %r9
    je	LBB2_36
## %bb.33:                              ## %next.264.preheader
                                        ##   in Loop: Header=BB2_30 Depth=1
    movq	8(%rbp), %rax
    movq	%rax, %r11
    imulq	%r10, %r11
    addq	%r8, %r11
    shlq	$5, %rax
    orq	$16, %rax
    imulq	-16(%rsp), %rax                 ## 8-byte Folded Reload
    addq	%r8, %rax
    xorl	%ecx, %ecx
    .p2align	4
LBB2_34:                                ## %next.264
                                        ##   Parent Loop BB2_30 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%rax,%rcx), %rdi
    andq	(%r11,%rcx), %rdi
    jne	LBB2_39
## %bb.35:                              ## %next.275
                                        ##   in Loop: Header=BB2_34 Depth=2
    addq	$8, %rcx
    cmpq	%r9, %rcx
    jb	LBB2_34
    jmp	LBB2_36
LBB2_37:
    movl	$1, %eax
    jmp	LBB2_38
LBB2_39:                                ## %bb.find_requirement
    movq	32(%rbp), %rdx
    testq	%rdx, %rdx
    je	LBB2_40
## %bb.41:                              ## %next.286.preheader
    movabsq	$2305843009213693944, %rsi      ## imm = 0x1FFFFFFFFFFFFFF8
    xorl	%eax, %eax
    jmp	LBB2_42
    .p2align	4
LBB2_44:                                ## %bb.next_requirement
                                        ##   in Loop: Header=BB2_42 Depth=1
    movq	(%rdx), %rdx
    testq	%rdx, %rdx
    je	LBB2_38
LBB2_42:                                ## %next.286
                                        ## =>This Inner Loop Header: Depth=1
    movq	8(%rdx), %r8
    movq	%r8, %r9
    shrq	$3, %r9
    andq	%rsi, %r9
    cmpq	%rcx, %r9
    jne	LBB2_44
## %bb.43:                              ## %next.297
                                        ##   in Loop: Header=BB2_42 Depth=1
    btq	%r8, %rdi
    jae	LBB2_44
## %bb.45:                              ## %bb.register_name
    movq	16(%rdx), %rax
    jmp	LBB2_38
LBB2_40:
    xorl	%eax, %eax
LBB2_38:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
.subsections_via_symbols
