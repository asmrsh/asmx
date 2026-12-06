    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_host_graph_block          ## -- Begin function asmx_host_graph_block
    .p2align	4
_asmx_host_graph_block:                 ## @asmx_host_graph_block
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movl	$1, %edi
    movl	$56, %esi
    callq	_calloc
    testq	%rax, %rax
    je	LBB0_2
## %bb.1:                               ## %next.5
    movq	8(%rbx), %rcx
    movq	16(%rbx), %rdx
    movq	%rdx, (%rax)
    movq	%rcx, 8(%rax)
    incq	%rcx
    movq	%rcx, 8(%rbx)
    movq	%rax, 16(%rbx)
LBB0_2:                                 ## %bb.done
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_graph_item           ## -- Begin function asmx_host_graph_item
    .p2align	4
_asmx_host_graph_item:                  ## @asmx_host_graph_item
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$16, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB1_2
## %bb.1:                               ## %next.32
    movq	32(%r15), %rcx
    movq	(%rcx,%rbx), %rdx
    movq	%rdx, (%rax)
    movq	%r14, 8(%rax)
    movq	%rax, (%rcx,%rbx)
LBB1_2:                                 ## %bb.done
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_graph_read           ## -- Begin function asmx_host_graph_read
    .p2align	4
_asmx_host_graph_read:                  ## @asmx_host_graph_read
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$24, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB2_2
## %bb.1:                               ## %next.56
    movq	32(%r15), %rcx
    movq	32(%rcx), %rdx
    movq	%rdx, (%rax)
    movq	%r14, 8(%rax)
    movq	%rbx, 16(%rax)
    movq	%rax, 32(%rcx)
LBB2_2:                                 ## %bb.done
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_graph_effect         ## -- Begin function asmx_host_graph_effect
    .p2align	4
_asmx_host_graph_effect:                ## @asmx_host_graph_effect
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movl	$24, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB3_2
## %bb.1:                               ## %next.81
    movq	32(%r15), %rcx
    movq	24(%rcx), %rdx
    movq	%rdx, (%rax)
    movq	%r14, 8(%rax)
    movq	%rbx, 16(%rax)
    movq	%rax, 24(%rcx)
LBB3_2:                                 ## %bb.done
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_graph_validate       ## -- Begin function asmx_host_graph_validate
    .p2align	4
_asmx_host_graph_validate:              ## @asmx_host_graph_validate
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq	%rdi, %r14
    movq	(%rdi), %rbx
    movq	8(%rdi), %rdi
    addq	$63, %rbx
    shrq	$6, %rbx
    cmpq	$1, %rbx
    adcq	$0, %rbx
    movq	%rbx, %rsi
    shlq	$5, %rsi
    callq	_calloc
    testq	%rax, %rax
    je	LBB4_1
## %bb.3:                               ## %next.122
    movq	16(%r14), %rsi
    movq	24(%r14), %rdi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    movq	%rax, %rbx
    callq	_asmx_graph_validate
    movq	%rax, %r14
    movq	%rbx, %rdi
    callq	_free
    movq	%r14, %rax
    jmp	LBB4_2
LBB4_1:                                 ## %common.ret
    xorl	%eax, %eax
LBB4_2:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_host_graph_free_list      ## -- Begin function asmx_host_graph_free_list
    .p2align	4
_asmx_host_graph_free_list:             ## @asmx_host_graph_free_list
## %bb.0:                               ## %entry
    testq	%rdi, %rdi
    je	LBB5_4
## %bb.1:                               ## %next.143.preheader
    pushq	%rbx
    .p2align	4
LBB5_2:                                 ## %next.143
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rdi), %rbx
    callq	_free
    movq	%rbx, %rdi
    testq	%rbx, %rbx
    jne	LBB5_2
## %bb.3:
    popq	%rbx
LBB5_4:                                 ## %bb.done
    retq
                                        ## -- End function
    .globl	_asmx_host_graph_discard        ## -- Begin function asmx_host_graph_discard
    .p2align	4
_asmx_host_graph_discard:               ## @asmx_host_graph_discard
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    movq	16(%rdi), %r14
    testq	%r14, %r14
    jne	LBB6_1
LBB6_10:                                ## %bb.done
    movq	$0, (%rbx)
    movq	$0, 8(%rbx)
    movq	$0, 16(%rbx)
    movq	$0, 24(%rbx)
    movq	$0, 32(%rbx)
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .p2align	4
LBB6_9:                                 ## %asmx_host_graph_free_list.exit36
                                        ##   in Loop: Header=BB6_1 Depth=1
    movq	%r14, %rdi
    callq	_free
    movq	%r15, %r14
    testq	%r15, %r15
    je	LBB6_10
LBB6_1:                                 ## %next.153
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB6_2 Depth 2
                                        ##     Child Loop BB6_5 Depth 2
                                        ##     Child Loop BB6_8 Depth 2
    movq	(%r14), %r15
    movq	16(%r14), %rdi
    movq	24(%r14), %r13
    movq	32(%r14), %r12
    testq	%rdi, %rdi
    je	LBB6_3
    .p2align	4
LBB6_2:                                 ## %next.143.i
                                        ##   Parent Loop BB6_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %rbp
    callq	_free
    movq	%rbp, %rdi
    testq	%rbp, %rbp
    jne	LBB6_2
LBB6_3:                                 ## %asmx_host_graph_free_list.exit
                                        ##   in Loop: Header=BB6_1 Depth=1
    testq	%r13, %r13
    je	LBB6_6
## %bb.4:                               ## %next.143.i23.preheader
                                        ##   in Loop: Header=BB6_1 Depth=1
    movq	%r13, %rdi
    .p2align	4
LBB6_5:                                 ## %next.143.i23
                                        ##   Parent Loop BB6_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %r13
    callq	_free
    movq	%r13, %rdi
    testq	%r13, %r13
    jne	LBB6_5
LBB6_6:                                 ## %asmx_host_graph_free_list.exit28
                                        ##   in Loop: Header=BB6_1 Depth=1
    testq	%r12, %r12
    je	LBB6_9
## %bb.7:                               ## %next.143.i31.preheader
                                        ##   in Loop: Header=BB6_1 Depth=1
    movq	%r12, %rdi
    .p2align	4
LBB6_8:                                 ## %next.143.i31
                                        ##   Parent Loop BB6_1 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%rdi), %r12
    callq	_free
    movq	%r12, %rdi
    testq	%r12, %r12
    jne	LBB6_8
    jmp	LBB6_9
                                        ## -- End function
.subsections_via_symbols
