    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_find_contract             ## -- Begin function asmx_find_contract
    .p2align	4
_asmx_find_contract:                    ## @asmx_find_contract
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB0_1
## %bb.3:                               ## %next.8
    movq	(%rax), %rax
    movq	-8(%rax), %rax
    popq	%rcx
    retq
LBB0_1:
    xorl	%eax, %eax
    popq	%rcx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_compiler_note_type             ## -- Begin function compiler_note_type
    .p2align	4
_compiler_note_type:                    ## @compiler_note_type
## %bb.0:                               ## %entry
    cmpq	$7, %rdi
    jb	LBB1_3
## %bb.1:                               ## %next.23
    movb	$1, (%rsi)
    cmpq	$13, %rdi
    jb	LBB1_3
## %bb.2:                               ## %next.29
    movb	$1, 1(%rsi)
LBB1_3:                                 ## %bb.done
    retq
                                        ## -- End function
    .globl	_compiler_remember_contract     ## -- Begin function compiler_remember_contract
    .p2align	4
_compiler_remember_contract:            ## @compiler_remember_contract
    .cfi_startproc
## %bb.0:                               ## %entry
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	16(%rdi), %r14
    movq	%r14, %rdi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB2_2
## %bb.1:                               ## %asmx_find_contract.exit
    movq	(%rax), %rcx
    movl	$1, %eax
    cmpq	$0, -8(%rcx)
    jne	LBB2_14
LBB2_2:                                 ## %next.43
    movq	%rbx, (%rsp)                    ## 8-byte Spill
    movq	(%r12), %rbx
    movq	%r14, %rdi
    callq	_strlen
    movq	%rax, %rbp
    leaq	25(%rax,%rbx,8), %rdi
    callq	_malloc
    movq	%rax, %r13
    movl	$1, %eax
    testq	%r13, %r13
    je	LBB2_14
## %bb.3:                               ## %next.62
    movq	8(%r12), %rax
    movq	%rax, (%r13)
    movq	%rbx, 8(%r13)
    cmpq	$7, %rax
    jb	LBB2_6
## %bb.4:                               ## %next.23.i
    movb	$1, (%r15)
    cmpq	$13, %rax
    jb	LBB2_6
## %bb.5:                               ## %next.29.i
    movb	$1, 1(%r15)
LBB2_6:                                 ## %compiler_note_type.exit
    incq	%rbp
    leaq	24(,%rbx,8), %rax
    testq	%rbx, %rbx
    je	LBB2_12
## %bb.7:                               ## %next.79.lr.ph
    addq	$32, %r12
    leaq	16(%r13), %rcx
    jmp	LBB2_8
    .p2align	4
LBB2_11:                                ## %compiler_note_type.exit44
                                        ##   in Loop: Header=BB2_8 Depth=1
    addq	$8, %rcx
    addq	$16, %r12
    decq	%rbx
    je	LBB2_12
LBB2_8:                                 ## %next.79
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r12), %rdx
    movq	%rdx, (%rcx)
    cmpq	$7, %rdx
    jb	LBB2_11
## %bb.9:                               ## %next.23.i38
                                        ##   in Loop: Header=BB2_8 Depth=1
    movb	$1, (%r15)
    cmpq	$13, %rdx
    jb	LBB2_11
## %bb.10:                              ## %next.29.i41
                                        ##   in Loop: Header=BB2_8 Depth=1
    movb	$1, 1(%r15)
    jmp	LBB2_11
LBB2_12:                                ## %bb.insert
    movq	%r13, %r15
    addq	%rax, %r15
    movq	%r13, -8(%rax,%r13)
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rbp, %rdx
    callq	_memcpy
    movq	%r15, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    callq	_asmx_symbols_insert
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    jne	LBB2_14
## %bb.13:                              ## %next.122
    movq	%r13, %rdi
    callq	_free
    movl	$1, %eax
LBB2_14:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_collect_contracts         ## -- Begin function asmx_collect_contracts
    .p2align	4
_asmx_collect_contracts:                ## @asmx_collect_contracts
    .cfi_startproc
## %bb.0:                               ## %entry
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    movq	%rcx, 8(%rsp)                   ## 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %rbp
    movq	%rdi, %r15
    movq	80(%rsp), %r14
    leaq	24(%rsi), %r12
    .p2align	4
LBB3_1:                                 ## %bb.next_line
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbp, %rsi
    xorl	%edx, %edx
    movq	%rbx, %rcx
    movq	%r14, %r8
    callq	_asmx_host_tokenize
    cmpq	$-1, %rax
    je	LBB3_6
## %bb.2:                               ## %bb.next_line
                                        ##   in Loop: Header=BB3_1 Depth=1
    testq	%rax, %rax
    je	LBB3_7
## %bb.3:                               ## %next.151
                                        ##   in Loop: Header=BB3_1 Depth=1
    movq	(%r12), %rdi
    callq	_asmx_directive_kind
    addq	$-3, %rax
    cmpq	$-2, %rax
    jb	LBB3_1
## %bb.4:                               ## %bb.parse
                                        ##   in Loop: Header=BB3_1 Depth=1
    movq	792(%rbp), %rsi
    movq	%r12, %rdi
    movq	%r13, %rdx
    callq	_asmx_signature
    testq	%rax, %rax
    je	LBB3_6
## %bb.5:                               ## %next.173
                                        ##   in Loop: Header=BB3_1 Depth=1
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_compiler_remember_contract
    testl	%eax, %eax
    je	LBB3_1
LBB3_6:                                 ## %common.ret
    movl	$1, %eax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB3_7:                                 ## %bb.rewind
    movq	%r15, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_fseek                          ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_reference_label           ## -- Begin function asmx_reference_label
    .p2align	4
_asmx_reference_label:                  ## @asmx_reference_label
    .cfi_startproc
## %bb.0:                               ## %entry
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r12
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movl	%esi, %ebp
    movq	%rdi, %r15
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB4_9
## %bb.1:                               ## %next.200
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB4_2
## %bb.7:                               ## %bb.found
    movq	(%rax), %rcx
    movq	-8(%rcx), %rax
    testl	%ebp, %ebp
    je	LBB4_10
## %bb.8:                               ## %next.263
    cmpq	$0, -16(%rcx)
    jne	LBB4_9
## %bb.14:                              ## %next.267
    movq	$1, -16(%rcx)
    movq	$-1, %rcx
    addq	%rcx, (%rbx)
    jmp	LBB4_10
LBB4_2:                                 ## %next.207
    movq	%r12, %rdi
    callq	_asmx_host_graph_block
    testq	%rax, %rax
    je	LBB4_9
## %bb.3:                               ## %next.212
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	%r15, %rdi
    callq	_strlen
    movq	%rax, %r13
    leaq	17(%rax), %rdi
    callq	_malloc
    testq	%rax, %rax
    je	LBB4_9
## %bb.4:                               ## %next.224
    movq	%rax, %rbx
    incq	%r13
    movl	%ebp, %eax
    shrl	$8, %eax
    movl	%ebp, %ecx
    shrl	$16, %ecx
    movl	%ebp, %edx
    shrl	$24, %edx
    movzbl	%bpl, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %edx, %xmm0
    movq	%xmm0, (%rbx)
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	%rax, 8(%rbx)
    movq	%rbx, %r12
    addq	$16, %r12
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r13, %rdx
    callq	_memcpy
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB4_13
## %bb.5:                               ## %next.246
    testl	%ebp, %ebp
    je	LBB4_11
## %bb.6:
    movq	8(%rsp), %rax                   ## 8-byte Reload
    jmp	LBB4_10
LBB4_13:                                ## %bb.release
    movq	%rbx, %rdi
    callq	_free
LBB4_9:
    xorl	%eax, %eax
LBB4_10:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_11:
    movl	$1, %ecx
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	16(%rsp), %rbx                  ## 8-byte Reload
    addq	%rcx, (%rbx)
    jmp	LBB4_10
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_reference_function        ## -- Begin function asmx_reference_function
    .p2align	4
_asmx_reference_function:               ## @asmx_reference_function
    .cfi_startproc
## %bb.0:                               ## %entry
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %rbx
    movq	%rcx, %r15
    movl	%edx, %r14d
    movl	%esi, %r13d
    movq	%rdi, %r12
    cmpl	$-3, %esi
    jbe	LBB5_1
## %bb.2:                               ## %bb.data_symbol
    callq	_asmx_is_data_name
    jmp	LBB5_3
LBB5_1:                                 ## %next.290
    callq	_asmx_is_identifier
LBB5_3:                                 ## %bb.lookup
    xorl	%ebp, %ebp
    testq	%rax, %rax
    je	LBB5_14
## %bb.4:                               ## %next.298
    movq	%r12, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB5_5
## %bb.9:                               ## %bb.found
    movl	%r13d, %ecx
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	%edx, %ecx
    jne	LBB5_14
## %bb.10:                              ## %next.359
    testl	%r14d, %r14d
    je	LBB5_13
## %bb.11:                              ## %next.361
    movd	-4(%rax), %xmm0                 ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    testq	%rcx, %rcx
    jne	LBB5_14
## %bb.12:                              ## %next.365
    movl	$1, -4(%rax)
    decq	(%rbx)
LBB5_13:                                ## %common.ret
    movl	$1, %ebp
    jmp	LBB5_14
LBB5_5:                                 ## %next.305
    movl	%r14d, 12(%rsp)                 ## 4-byte Spill
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	%r12, %rdi
    callq	_strlen
    movq	%rax, %r14
    leaq	9(%rax), %rdi
    callq	_malloc
    testq	%rax, %rax
    je	LBB5_14
## %bb.6:                               ## %next.317
    movq	%rax, %rbx
    incq	%r14
    movl	%r13d, (%rax)
    movl	12(%rsp), %eax                  ## 4-byte Reload
    movl	%eax, 4(%rbx)
    movq	%rbx, %r13
    addq	$8, %r13
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    callq	_memcpy
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	_asmx_symbols_insert
    testq	%rax, %rax
    je	LBB5_15
## %bb.7:                               ## %next.339
    movl	$1, %ebp
    cmpl	$0, 12(%rsp)                    ## 4-byte Folded Reload
    jne	LBB5_14
## %bb.8:                               ## %next.341
    movq	16(%rsp), %rax                  ## 8-byte Reload
    incq	(%rax)
    jmp	LBB5_14
LBB5_15:                                ## %bb.release
    movq	%rbx, %rdi
    callq	_free
LBB5_14:                                ## %common.ret
    movl	%ebp, %eax
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
.subsections_via_symbols
