    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_native_atomic_punct            ## -- Begin function native_atomic_punct
    .p2align	4
_native_atomic_punct:                   ## @native_atomic_punct
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
                                        ## -- End function
    .globl	_native_atomic_order            ## -- Begin function native_atomic_order
    .p2align	4
_native_atomic_order:                   ## @native_atomic_order
## %bb.0:                               ## %entry
    leaq	-1(%rdi), %rax
    cmpq	$3, %rax
    ja	LBB1_1
## %bb.2:                               ## %switch.lookup
    leaq	l_switch.table.asmx_native_atomic_emit(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
LBB1_1:
    leaq	_native_atomic_relaxed(%rip), %rax
    retq
                                        ## -- End function
    .globl	_asmx_native_atomic_emit        ## -- Begin function asmx_native_atomic_emit
    .p2align	4
_asmx_native_atomic_emit:               ## @asmx_native_atomic_emit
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
    movq	%rsi, %rbx
    movq	48(%rsp), %r14
    movq	40(%rsp), %r15
    movq	32(%rsp), %rsi
    leaq	_native_atomic_sizes(%rip), %rax
    leaq	(%rax,%r9,2), %rax
    leaq	-1(%rsi), %r9
    cmpq	$3, %r9
    ja	LBB2_1
## %bb.2:                               ## %switch.lookup
    leaq	l_switch.table.asmx_native_atomic_emit(%rip), %r9
    movq	-8(%r9,%rsi,8), %rsi
    jmp	LBB2_3
LBB2_1:
    leaq	_native_atomic_relaxed(%rip), %rsi
LBB2_3:                                 ## %native_atomic_order.exit
    cmpb	$48, (%rdx)
    leaq	_native_atomic_ignored(%rip), %r9
    cmovneq	%rdx, %r9
    movq	%rsi, (%rbx)
    movq	%r9, 8(%rbx)
    movq	%rcx, 16(%rbx)
    movq	%r8, 24(%rbx)
    leaq	_native_atomic_head(%rip), %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    leaq	_native_atomic_argument(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    testq	%r14, %r14
    je	LBB2_5
## %bb.4:                               ## %next.92
    leaq	_native_atomic_argument(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
LBB2_5:                                 ## %bb.finish
    leaq	_native_atomic_newline(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_native_atomic_rv_order         ## -- Begin function native_atomic_rv_order
    .p2align	4
_native_atomic_rv_order:                ## @native_atomic_rv_order
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$0, (%rdi)
    je	LBB3_1
## %bb.2:                               ## %next.117
    movq	%rdi, %rbx
    leaq	_native_atomic_rv_aq(%rip), %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB3_3
LBB3_5:                                 ## %common.ret
    popq	%rbx
    retq
LBB3_1:
    xorl	%eax, %eax
    popq	%rbx
    retq
LBB3_3:                                 ## %next.125
    leaq	_native_atomic_rv_rl(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB3_5
## %bb.4:                               ## %next.133
    leaq	_native_atomic_rv_aqrl(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    setae	%cl
    leaq	-1(,%rcx,4), %rax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_atomic_fence_operand    ## -- Begin function native_atomic_fence_operand
    .p2align	4
_native_atomic_fence_operand:           ## @native_atomic_fence_operand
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
    movq	%rdi, %r14
    movl	$1, %ebx
    leaq	_native_atomic_fence_rv(%rip), %r15
    .p2align	4
LBB4_1:                                 ## %next.152
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_4
## %bb.2:                               ## %next.159
                                        ##   in Loop: Header=BB4_1 Depth=1
    incq	%rbx
    cmpb	$0, 5(%r15)
    leaq	5(%r15), %r15
    jne	LBB4_1
## %bb.3:
    xorl	%ebx, %ebx
LBB4_4:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_atomic_fence_riscv      ## -- Begin function native_atomic_fence_riscv
    .p2align	4
_native_atomic_fence_riscv:             ## @native_atomic_fence_riscv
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
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    leaq	_native_atomic_rv_tso(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_1
## %bb.16:                              ## %bb.ordering_tso
    cmpq	$1, %r15
    jne	LBB5_18
## %bb.17:
    leaq	_native_atomic_acqrel(%rip), %rcx
    jmp	LBB5_22
LBB5_1:                                 ## %next.180
    leaq	_native_atomic_fence(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_18
## %bb.2:                               ## %next.188
    cmpq	$1, %r15
    je	LBB5_21
## %bb.3:                               ## %next.188
    cmpq	$4, %r15
    jne	LBB5_18
## %bb.4:                               ## %next.196
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB5_18
## %bb.5:                               ## %next.203
    movq	%rbx, (%rsp)                    ## 8-byte Spill
    movq	8(%r12), %r13
    leaq	_native_atomic_fence_rv(%rip), %rbp
    xorl	%r15d, %r15d
    xorl	%ebx, %ebx
    .p2align	4
LBB5_6:                                 ## %next.152.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_8
## %bb.7:                               ## %next.159.i
                                        ##   in Loop: Header=BB5_6 Depth=1
    decq	%rbx
    cmpb	$0, 5(%rbp)
    leaq	5(%rbp), %rbp
    jne	LBB5_6
    jmp	LBB5_19
LBB5_8:                                 ## %native_atomic_fence_operand.exit
    cmpq	$1, %rbx
    je	LBB5_18
## %bb.9:                               ## %next.210
    movq	24(%r12), %r12
    leaq	_native_atomic_fence_rv(%rip), %r13
    movl	$3, %ebp
    xorl	%r15d, %r15d
LBB5_10:                                ## %next.152.i26
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_12
## %bb.11:                              ## %next.159.i32
                                        ##   in Loop: Header=BB5_10 Depth=1
    decq	%rbp
    cmpb	$0, 5(%r13)
    leaq	5(%r13), %r13
    jne	LBB5_10
    jmp	LBB5_19
LBB5_12:                                ## %native_atomic_fence_operand.exit39
    cmpq	$4, %rbp
    je	LBB5_18
## %bb.13:                              ## %next.217
    cmpq	$-3, %rbx
    sete	%al
    testq	%rbp, %rbp
    setne	%cl
    cmpb	%cl, %al
    je	LBB5_18
## %bb.14:                              ## %next.226
    movq	%rbp, %rax
    xorq	$1, %rax
    orq	%rbx, %rax
    sete	%al
    xorq	$-2, %rbx
    xorq	$2, %rbp
    orq	%rbx, %rbp
    leaq	_native_atomic_release(%rip), %rdx
    leaq	_native_atomic_acquire(%rip), %rcx
    cmoveq	%rdx, %rcx
    je	LBB5_15
## %bb.20:                              ## %next.226
    testb	%al, %al
    movq	(%rsp), %rbx                    ## 8-byte Reload
    jne	LBB5_22
LBB5_21:                                ## %bb.sequential.i
    leaq	_native_atomic_seq(%rip), %rcx
LBB5_22:                                ## %native_atomic_order.exit
    leaq	_native_atomic_fence_ir(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %r15d
    jmp	LBB5_19
LBB5_18:
    xorl	%r15d, %r15d
LBB5_19:                                ## %common.ret
    movq	%r15, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_15:
    movq	(%rsp), %rbx                    ## 8-byte Reload
    jmp	LBB5_22
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_rv_atomic           ## -- Begin function asmx_lower_rv_atomic
    .p2align	4
_asmx_lower_rv_atomic:                  ## @asmx_lower_rv_atomic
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	(%rdx), %r13
    movzwl	(%r13), %eax
    cmpl	$28001, %eax                    ## imm = 0x6D61
    jne	LBB6_4
## %bb.1:                               ## %bb.operation
    leaq	-8(%rcx), %rbx
    cmpq	$1, %rbx
    jbe	LBB6_5
LBB6_2:
    xorl	%r12d, %r12d
LBB6_3:                                 ## %common.ret
    movq	%r12, %rax
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB6_4:                                 ## %next.277
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_native_atomic_fence_riscv      ## TAILCALL
LBB6_5:                                 ## %next.299.preheader
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	%rdi, 64(%rsp)                  ## 8-byte Spill
    movq	%r8, 56(%rsp)                   ## 8-byte Spill
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    leaq	_native_atomic_rv(%rip), %r15
    leaq	_native_atomic_rv+8(%rip), %r14
    xorl	%r12d, %r12d
    jmp	LBB6_7
    .p2align	4
LBB6_6:                                 ## %bb.advance
                                        ##   in Loop: Header=BB6_7 Depth=1
    leaq	9(%r14), %r15
    cmpb	$0, 9(%r14)
    leaq	17(%r14), %r14
    je	LBB6_3
LBB6_7:                                 ## %next.299
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	_strlen
    movq	%rax, %rbp
    movq	%r13, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB6_6
## %bb.8:                               ## %next.311
                                        ##   in Loop: Header=BB6_7 Depth=1
    cmpb	$46, (%r13,%rbp)
    jne	LBB6_6
## %bb.9:                               ## %bb.size
    addq	%rbp, %r13
    movzbl	1(%r13), %eax
    xorl	%r15d, %r15d
    addl	$-98, %eax
    cmpl	$21, %eax
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    ja	LBB6_2
## %bb.10:                              ## %bb.size
    leaq	LJTI6_0(%rip), %rdx
    movslq	(%rdx,%rax,4), %rax
    addq	%rdx, %rax
    jmpq	*%rax
LBB6_11:                                ## %bb.double
    cmpq	$11, %rcx
    je	LBB6_2
## %bb.33:
    movl	$3, %r15d
    movb	$1, %bpl
    jmp	LBB6_16
LBB6_13:                                ## %bb.half
    movl	$1, %r15d
    jmp	LBB6_15
LBB6_14:                                ## %bb.word
    movl	$2, %r15d
LBB6_15:
    xorl	%ebp, %ebp
LBB6_16:                                ## %bb.syntax
    addq	$2, %r13
    cmpb	$0, (%r13)
    je	LBB6_21
## %bb.17:                              ## %next.117.i
    leaq	_native_atomic_rv_aq(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$1, %r12d
    testq	%rax, %rax
    jne	LBB6_22
## %bb.18:                              ## %next.125.i
    leaq	_native_atomic_rv_rl(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$2, %r12d
    testq	%rax, %rax
    jne	LBB6_22
## %bb.19:                              ## %next.133.i
    leaq	_native_atomic_rv_aqrl(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$3, %r12d
    testq	%rax, %rax
    jne	LBB6_22
    jmp	LBB6_2
LBB6_21:
    xorl	%r12d, %r12d
LBB6_22:                                ## %next.339
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	16(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	LBB6_2
## %bb.23:                              ## %next.346
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	LBB6_2
## %bb.24:                              ## %next.353
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	-24(%rax,%rcx,8), %rdx
    cmpb	$40, (%rdx)
    jne	LBB6_2
## %bb.25:                              ## %next.363
    movq	-8(%rax,%rcx,8), %rcx
    cmpb	$41, (%rcx)
    jne	LBB6_2
## %bb.26:                              ## %next.373
    testq	%rbx, %rbx
    je	LBB6_37
## %bb.27:                              ## %next.375
    movq	40(%rax), %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_2
## %bb.28:                              ## %next.384
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpq	$0, (%rax)
    movq	40(%rsp), %rax                  ## 8-byte Reload
    jne	LBB6_2
LBB6_37:                                ## %bb.operands
    movq	8(%rax), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_2
## %bb.38:                              ## %next.395
    movq	%rax, %r13
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rax), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_2
## %bb.39:                              ## %next.402
    movq	%rax, %rbx
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    movq	-16(%rcx,%rax,8), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_2
## %bb.40:                              ## %next.414
    xorl	%ecx, %ecx
    cmpb	$2, 8(%r14)
    cmoveq	%r13, %rcx
    movq	%rcx, 16(%rsp)
    movq	%r14, 8(%rsp)
    movq	%r12, (%rsp)
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    movq	%r15, %r9
    callq	_asmx_native_atomic_emit
    cmpb	$48, (%r13)
    sete	%cl
    orb	%cl, %bpl
    movl	$1, %r12d
    jne	LBB6_3
## %bb.41:                              ## %next.452
    movq	$-8, %rdx
    movl	%r15d, %ecx
    shlq	%cl, %rdx
    addb	$64, %dl
    movzbl	%dl, %ecx
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	%rcx, (%rdx)
    movq	%r13, 8(%rdx)
    leaq	_native_atomic_extend(%rip), %rsi
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$11, 56(%rsp)                   ## 8-byte Folded Reload
    jne	LBB6_3
## %bb.42:                              ## %next.475
    leaq	_native_atomic_32(%rip), %rsi
    movq	%rax, %rdi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB6_3
    .cfi_endproc
    .p2align	2
    .data_region jt32
L6_0_set_15 = LBB6_15-LJTI6_0
L6_0_set_2 = LBB6_2-LJTI6_0
L6_0_set_11 = LBB6_11-LJTI6_0
L6_0_set_13 = LBB6_13-LJTI6_0
L6_0_set_14 = LBB6_14-LJTI6_0
LJTI6_0:
    .long	L6_0_set_15
    .long	L6_0_set_2
    .long	L6_0_set_11
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_13
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_2
    .long	L6_0_set_14
    .end_data_region
                                        ## -- End function
    .globl	_native_atomic_fence_a64        ## -- Begin function native_atomic_fence_a64
    .p2align	4
_native_atomic_fence_a64:               ## @native_atomic_fence_a64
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
    cmpq	$2, %rcx
    jne	LBB7_9
## %bb.1:                               ## %next.494
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	8(%rdx), %r15
    leaq	_native_atomic_fence_arm(%rip), %r12
    leaq	_native_atomic_fence_arm+4(%rip), %rbp
    .p2align	4
LBB7_2:                                 ## %next.501
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    callq	_strlen
    movq	%rax, %r13
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB7_3
## %bb.13:                              ## %bb.scope
                                        ##   in Loop: Header=BB7_2 Depth=1
    movq	%rbp, %r12
    cmpb	$0, (%rbp)
    leaq	4(%rbp), %rbp
    jne	LBB7_2
## %bb.4:                               ## %bb.suffix
    cmpb	$0, (%r15)
    je	LBB7_5
LBB7_6:                                 ## %next.522
    movzwl	(%r15), %eax
    cmpq	$29811, %rax                    ## imm = 0x7473
    je	LBB7_8
## %bb.7:                               ## %next.522
    cmpl	$25708, %eax                    ## imm = 0x646C
    jne	LBB7_9
LBB7_8:                                 ## %next.533
    cmpb	$0, 2(%r15)
    je	LBB7_11
LBB7_9:
    xorl	%eax, %eax
    jmp	LBB7_10
LBB7_3:                                 ## %bb.scoped
    addq	%r13, %r15
    cmpb	$0, (%r15)
    jne	LBB7_6
LBB7_5:
    leaq	_native_atomic_seq(%rip), %rcx
    jmp	LBB7_12
LBB7_11:                                ## %next.537
    cmpl	$25708, %eax                    ## imm = 0x646C
    leaq	_native_atomic_acquire(%rip), %rax
    leaq	_native_atomic_release(%rip), %rcx
    cmoveq	%rax, %rcx
LBB7_12:                                ## %native_atomic_order.exit
    leaq	_native_atomic_fence_ir(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
LBB7_10:                                ## %common.ret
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
    .globl	_asmx_lower_arm_atomic          ## -- Begin function asmx_lower_arm_atomic
    .p2align	4
_asmx_lower_arm_atomic:                 ## @asmx_lower_arm_atomic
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	%rdi, %rbx
    movq	(%rdx), %rbp
    leaq	_native_atomic_dmb(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_5
## %bb.1:                               ## %bb.fence
    cmpq	$2, %r12
    jne	LBB8_22
## %bb.2:                               ## %next.494.i
    movq	%rbx, %rbp
    movq	8(%r15), %r15
    leaq	_native_atomic_fence_arm(%rip), %rbx
    leaq	_native_atomic_fence_arm+4(%rip), %r14
    .p2align	4
LBB8_3:                                 ## %next.501.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    callq	_strlen
    movq	%rax, %r12
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB8_12
## %bb.4:                               ## %bb.scope.i
                                        ##   in Loop: Header=BB8_3 Depth=1
    movq	%r14, %rbx
    cmpb	$0, (%r14)
    leaq	4(%r14), %r14
    jne	LBB8_3
    jmp	LBB8_13
LBB8_5:                                 ## %next.568
    cmpq	$8, %r12
    je	LBB8_7
## %bb.6:                               ## %next.568
    cmpq	$6, %r12
    jne	LBB8_22
LBB8_7:                                 ## %next.577
    movq	%rbx, 64(%rsp)                  ## 8-byte Spill
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    leaq	_native_atomic_arm(%rip), %rbx
    leaq	_native_atomic_arm+8(%rip), %r14
    .p2align	4
LBB8_8:                                 ## %next.582
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    callq	_strlen
    movq	%rax, %r13
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    je	LBB8_18
## %bb.9:                               ## %next.594
                                        ##   in Loop: Header=BB8_8 Depth=1
    leaq	9(%r14), %rbx
    cmpb	$0, 9(%r14)
    leaq	17(%r14), %r14
    jne	LBB8_8
    jmp	LBB8_22
LBB8_12:                                ## %bb.scoped.i
    addq	%r12, %r15
LBB8_13:                                ## %bb.suffix.i
    cmpb	$0, (%r15)
    movq	%rbp, %rdi
    je	LBB8_23
## %bb.14:                              ## %next.522.i
    movzwl	(%r15), %eax
    cmpq	$29811, %rax                    ## imm = 0x7473
    je	LBB8_16
## %bb.15:                              ## %next.522.i
    cmpl	$25708, %eax                    ## imm = 0x646C
    jne	LBB8_22
LBB8_16:                                ## %next.533.i
    cmpb	$0, 2(%r15)
    jne	LBB8_22
## %bb.26:                              ## %next.537.i
    cmpl	$25708, %eax                    ## imm = 0x646C
    leaq	_native_atomic_acquire(%rip), %rax
    leaq	_native_atomic_release(%rip), %rcx
    cmoveq	%rax, %rcx
    jmp	LBB8_27
LBB8_18:                                ## %bb.suffix
    cmpq	$6, %r12
    sete	%al
    movzbl	8(%r14), %ebx
    cmpb	$2, %bl
    sbbb	$0, %al
    je	LBB8_22
## %bb.19:                              ## %next.608
    movq	%r13, %rax
    addq	%rbp, %r13
    movzbl	(%rbp,%rax), %esi
    xorl	%ecx, %ecx
    cmpb	$97, %sil
    sete	%cl
    movzbl	(%rcx,%r13), %edi
    xorl	%eax, %eax
    cmpb	$108, %dil
    sete	%dl
    cmpb	$2, %bl
    jne	LBB8_30
## %bb.20:                              ## %next.608
    cmpb	$97, %sil
    je	LBB8_22
LBB8_30:                                ## %next.634
    cmpb	$108, %dil
    sete	%dil
    cmpb	$97, %sil
    sete	%sil
    cmpb	$3, %bl
    jb	LBB8_33
## %bb.31:                              ## %next.634
    orb	%dil, %sil
    jne	LBB8_22
LBB8_33:                                ## %next.643
    movb	%dl, %al
    leaq	(%rcx,%rax,2), %rdx
    cmpb	$3, %bl
    movl	$1, %esi
    cmovneq	%rdx, %rsi
    cmpb	$4, %bl
    movl	$2, %edi
    cmovneq	%rsi, %rdi
    movq	8(%r15), %rsi
    movzbl	(%rsi), %ebp
    leal	-121(%rbp), %edx
    cmpb	$-2, %dl
    jb	LBB8_22
## %bb.35:                              ## %next.666
    addq	%rcx, %r13
    movzbl	(%r13,%rax), %ecx
    testb	%cl, %cl
    je	LBB8_38
## %bb.36:                              ## %next.670
    cmpl	$120, %ebp
    je	LBB8_22
## %bb.47:                              ## %next.672
    cmpb	$0, 1(%r13,%rax)
    jne	LBB8_22
## %bb.50:                              ## %next.676
    cmpb	$104, %cl
    je	LBB8_52
## %bb.51:                              ## %next.676
    movzbl	%cl, %eax
    cmpl	$98, %eax
    jne	LBB8_22
LBB8_52:                                ## %next.685
    xorl	%edx, %edx
    cmpb	$98, %cl
    setne	%dl
    jmp	LBB8_39
LBB8_23:
    leaq	_native_atomic_seq(%rip), %rcx
LBB8_27:                                ## %native_atomic_order.exit.i
    leaq	_native_atomic_fence_ir(%rip), %rsi
    movq	%r13, %rdx
    callq	_asmx_render
LBB8_28:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB8_29
LBB8_38:                                ## %bb.natural
    xorl	%edx, %edx
    cmpl	$119, %ebp
    sete	%dl
    xorq	$3, %rdx
LBB8_39:                                ## %bb.shape
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    movq	32(%rsp), %r13                  ## 8-byte Reload
    jne	LBB8_22
## %bb.40:                              ## %next.696
    xorl	%eax, %eax
    cmpq	$6, %r12
    setne	%al
    shll	$4, %eax
    movq	24(%rax,%r15), %rcx
    cmpb	$91, (%rcx)
    jne	LBB8_22
## %bb.41:                              ## %next.706
    addq	$24, %rax
    movq	16(%r15,%rax), %rcx
    cmpb	$93, (%rcx)
    jne	LBB8_22
## %bb.42:                              ## %next.716
    movq	%rsi, 56(%rsp)                  ## 8-byte Spill
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    movq	8(%r15,%rax), %rdi
    movl	$120, %esi
    movq	%r13, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB8_22
## %bb.43:                              ## %next.731
    movq	%r13, %rdx
    movq	%rax, %r13
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbp, %rsi
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB8_22
## %bb.44:                              ## %next.740
    movq	%rax, %r8
    cmpq	$6, %r12
    jne	LBB8_58
## %bb.45:                              ## %bb.short_form
    cmpb	$3, %bl
    jne	LBB8_61
## %bb.46:                              ## %next.777
    movq	%r8, %rdx
    leaq	_native_atomic_zero(%rip), %r8
    jmp	LBB8_62
LBB8_58:                                ## %next.744
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB8_22
## %bb.59:                              ## %next.751
    movq	%r8, %r12
    movq	24(%r15), %rdi
    movq	%rbp, %rsi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB8_22
## %bb.60:                              ## %next.762
    movq	%rax, %rdx
    xorl	%eax, %eax
    cmpb	$1, %bl
    movq	%r12, %rcx
    cmoveq	%rdx, %rcx
    cmoveq	%r12, %rdx
    cmoveq	%r12, %rax
    movq	%rcx, %r8
    jmp	LBB8_63
LBB8_22:
    xorl	%eax, %eax
LBB8_29:                                ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB8_61:
    leaq	_native_atomic_zero(%rip), %rdx
LBB8_62:                                ## %bb.emit
    xorl	%eax, %eax
LBB8_63:                                ## %bb.emit
    movq	%rax, 16(%rsp)
    movq	%r14, 8(%rsp)
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%r13, %rcx
    movq	40(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_native_atomic_emit
    jmp	LBB8_28
    .cfi_endproc
                                        ## -- End function
    .globl	_native_atomic_fence_x64        ## -- Begin function native_atomic_fence_x64
    .p2align	4
_native_atomic_fence_x64:               ## @native_atomic_fence_x64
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
    cmpq	$1, %rcx
    jne	LBB9_8
## %bb.1:                               ## %next.821
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	_native_atomic_mfence(%rip), %rsi
    movq	%rdx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_4
## %bb.2:
    leaq	_native_atomic_seq(%rip), %rcx
    jmp	LBB9_3
LBB9_4:                                 ## %next.829
    leaq	_native_atomic_lfence(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_6
## %bb.5:
    leaq	_native_atomic_acquire(%rip), %rcx
    jmp	LBB9_3
LBB9_6:                                 ## %next.837
    leaq	_native_atomic_sfence(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_8
## %bb.7:
    leaq	_native_atomic_release(%rip), %rcx
LBB9_3:                                 ## %bb.emit
    leaq	_native_atomic_fence_ir(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB9_9
LBB9_8:
    xorl	%eax, %eax
LBB9_9:                                 ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_atomic          ## -- Begin function asmx_lower_x86_atomic
    .p2align	4
_asmx_lower_x86_atomic:                 ## @asmx_lower_x86_atomic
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r13
    movq	%rcx, %rbp
    movq	%rdx, %r12
    movq	%rsi, %r14
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    movq	(%rdx), %rbx
    leaq	_native_atomic_lock(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %r15
    testq	%rax, %rax
    je	LBB10_3
## %bb.1:                               ## %next.875
    cmpq	$2, %rbp
    jb	LBB10_2
## %bb.6:                               ## %next.879
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    movq	%r14, 40(%rsp)                  ## 8-byte Spill
    decq	%rbp
    movq	8(%r12), %rbx
    addq	$8, %r12
    jmp	LBB10_8
LBB10_3:                                ## %bb.unprefixed
    cmpq	$1, %rbp
    jne	LBB10_7
## %bb.4:                               ## %next.821.i
    leaq	_native_atomic_mfence(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_18
## %bb.5:
    leaq	_native_atomic_seq(%rip), %rcx
    jmp	LBB10_26
LBB10_7:
    movq	%r13, 32(%rsp)                  ## 8-byte Spill
    movq	%r14, 40(%rsp)                  ## 8-byte Spill
LBB10_8:                                ## %bb.opcode
    leaq	_native_atomic_x86(%rip), %r13
    xorl	%r14d, %r14d
    .p2align	4
LBB10_9:                                ## %next.906
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB10_11
## %bb.10:                              ## %next.913
                                        ##   in Loop: Header=BB10_9 Depth=1
    cmpb	$0, 19(%r13)
    leaq	19(%r13), %r13
    jne	LBB10_9
    jmp	LBB10_28
LBB10_11:                               ## %bb.decoded
    movzbl	17(%r13), %ebx
    xorl	%eax, %eax
    cmpb	$2, %bl
    sete	%al
    orq	%rax, %r15
    je	LBB10_2
## %bb.12:                              ## %next.924
    movzbl	18(%r13), %r15d
    cmpb	$4, %bl
    jne	LBB10_16
## %bb.13:                              ## %bb.unary_operands
    leaq	-10(%rbp), %rax
    cmpq	$-6, %rax
    movq	40(%rsp), %r14                  ## 8-byte Reload
    jb	LBB10_2
## %bb.20:
    leaq	_native_atomic_one(%rip), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movq	$-1, %rax
    movl	$8, %ecx
    jmp	LBB10_33
LBB10_16:                               ## %next.934
    leaq	-12(%rbp), %rax
    cmpq	$-6, %rax
    movq	40(%rsp), %r14                  ## 8-byte Reload
    jb	LBB10_2
## %bb.21:                              ## %next.940
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB10_2
## %bb.22:                              ## %next.947
    leaq	_native_atomic_x86_widths(%rip), %rax
    movzbl	(%r15,%rax), %esi
    movq	8(%r12), %rdi
    testb	%bl, %bl
    je	LBB10_30
## %bb.23:                              ## %next.953
    callq	_asmx_x86_register
    jmp	LBB10_31
LBB10_18:                               ## %next.829.i
    leaq	_native_atomic_lfence(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_24
## %bb.19:
    leaq	_native_atomic_acquire(%rip), %rcx
    jmp	LBB10_26
LBB10_24:                               ## %next.837.i
    leaq	_native_atomic_sfence(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_2
## %bb.25:
    leaq	_native_atomic_release(%rip), %rcx
LBB10_26:                               ## %bb.emit.i
    leaq	_native_atomic_fence_ir(%rip), %rsi
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %rdx
    callq	_asmx_render
LBB10_27:                               ## %common.ret
    movl	$1, %r14d
    jmp	LBB10_28
LBB10_30:                               ## %bb.literal
    movq	%r14, %rdx
    callq	_asmx_x86_operand
LBB10_31:                               ## %bb.memory
    testq	%rax, %rax
    je	LBB10_2
## %bb.32:
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movq	$-3, %rax
    movl	$24, %ecx
LBB10_33:                               ## %bb.render
    addq	%rcx, %r12
    addq	%rax, %rbp
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	%r12, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB10_2
## %bb.34:                              ## %next.993
    leaq	_native_atomic_x86_base(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    addq	$9, %r13
    cmpb	$3, %bl
    jne	LBB10_37
## %bb.35:                              ## %bb.compare
    leaq	_native_atomic_x86_cmp_before(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_native_atomic_rax(%rip), %rdx
    movq	%rdx, 16(%rsp)
    movq	%r13, 8(%rsp)
    movq	$3, (%rsp)
    leaq	_native_atomic_x86_address(%rip), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	24(%rsp), %r8                   ## 8-byte Reload
    movq	%r15, %r9
    callq	_asmx_native_atomic_emit
    leaq	_native_atomic_x86_cmp_after(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movb	$56, (%rax)
    jmp	LBB10_27
LBB10_2:
    xorl	%r14d, %r14d
LBB10_28:                               ## %common.ret
    movq	%r14, %rax
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB10_37:                               ## %next.1060
    leal	-1(%rbx), %ecx
    movl	%r15d, %ebp
    orb	%cl, %bpl
    cmpb	$2, %cl
    leaq	_native_atomic_zero(%rip), %rcx
    movq	24(%rsp), %r8                   ## 8-byte Reload
    cmovbq	%r8, %rcx
    cmpb	$2, %bpl
    leaq	_native_atomic_x86_old(%rip), %rdx
    cmovaeq	%rcx, %rdx
    movq	%r13, 8(%rsp)
    movq	$0, 16(%rsp)
    movq	$3, (%rsp)
    leaq	_native_atomic_x86_address(%rip), %rcx
    movq	%rax, %rdi
    movq	%r15, %r9
    movq	%r14, %r15
    movq	%r14, %rsi
    movq	%r9, %r12
    callq	_asmx_native_atomic_emit
    cmpb	$2, %bl
    je	LBB10_39
## %bb.38:                              ## %next.1062
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movb	$0, (%rcx)
LBB10_39:                               ## %bb.preserve
    movl	$1, %r14d
    cmpb	$1, %bpl
    ja	LBB10_28
## %bb.40:                              ## %next.1066
    testq	%r12, %r12
    leaq	_native_atomic_keep_byte(%rip), %rdx
    leaq	_native_atomic_keep_word(%rip), %rcx
    cmoveq	%rdx, %rcx
    movq	%r15, %rdx
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	%rsi, 8(%r15)
    leaq	_native_atomic_x86_low(%rip), %rsi
    movq	%rax, %rdi
    callq	_asmx_render
    jmp	LBB10_28
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_native_atomic_rv               ## @native_atomic_rv
_native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"

    .globl	_native_atomic_arm              ## @native_atomic_arm
_native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"

    .globl	_native_atomic_sizes            ## @native_atomic_sizes
_native_atomic_sizes:
    .asciz	"1\0002\0004\0008"

    .globl	_native_atomic_relaxed          ## @native_atomic_relaxed
_native_atomic_relaxed:
    .asciz	"monotonic"

    .globl	_native_atomic_acquire          ## @native_atomic_acquire
_native_atomic_acquire:
    .asciz	"acquire"

    .globl	_native_atomic_release          ## @native_atomic_release
_native_atomic_release:
    .asciz	"release"

    .globl	_native_atomic_seq              ## @native_atomic_seq
_native_atomic_seq:
    .asciz	"seq_cst"

    .globl	_native_atomic_acqrel           ## @native_atomic_acqrel
_native_atomic_acqrel:
    .asciz	"acq_rel"

    .globl	_native_atomic_ignored          ## @native_atomic_ignored
_native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"

    .globl	_native_atomic_zero             ## @native_atomic_zero
_native_atomic_zero:
    .asciz	"0"

    .globl	_native_atomic_rv_aq            ## @native_atomic_rv_aq
_native_atomic_rv_aq:
    .asciz	".aq"

    .globl	_native_atomic_rv_rl            ## @native_atomic_rv_rl
_native_atomic_rv_rl:
    .asciz	".rl"

    .globl	_native_atomic_rv_aqrl          ## @native_atomic_rv_aqrl
_native_atomic_rv_aqrl:
    .asciz	".aqrl"

    .globl	_native_atomic_rv_tso           ## @native_atomic_rv_tso
_native_atomic_rv_tso:
    .asciz	"fence.tso"

    .globl	_native_atomic_fence            ## @native_atomic_fence
_native_atomic_fence:
    .asciz	"fence"

    .globl	_native_atomic_dmb              ## @native_atomic_dmb
_native_atomic_dmb:
    .asciz	"dmb"

    .globl	_native_atomic_x86              ## @native_atomic_x86
_native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"

    .globl	_native_atomic_lock             ## @native_atomic_lock
_native_atomic_lock:
    .asciz	"lock"

    .globl	_native_atomic_mfence           ## @native_atomic_mfence
_native_atomic_mfence:
    .asciz	"mfence"

    .globl	_native_atomic_lfence           ## @native_atomic_lfence
_native_atomic_lfence:
    .asciz	"lfence"

    .globl	_native_atomic_sfence           ## @native_atomic_sfence
_native_atomic_sfence:
    .asciz	"sfence"

    .globl	_native_atomic_x86_widths       ## @native_atomic_x86_widths
_native_atomic_x86_widths:
    .ascii	"1248"

    .globl	_native_atomic_one              ## @native_atomic_one
_native_atomic_one:
    .asciz	"1"

    .globl	_native_atomic_rax              ## @native_atomic_rax
_native_atomic_rax:
    .asciz	"rax"

    .globl	_native_atomic_x86_address      ## @native_atomic_x86_address
_native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"

    .globl	_native_atomic_x86_old          ## @native_atomic_x86_old
_native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"

    .globl	_native_atomic_x86_base         ## @native_atomic_x86_base
_native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"

    .globl	_native_atomic_x86_cmp_before   ## @native_atomic_x86_cmp_before
_native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"

    .globl	_native_atomic_x86_cmp_after    ## @native_atomic_x86_cmp_after
_native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"

    .globl	_native_atomic_x86_low          ## @native_atomic_x86_low
_native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"

    .globl	_native_atomic_keep_byte        ## @native_atomic_keep_byte
_native_atomic_keep_byte:
    .asciz	"-256"

    .globl	_native_atomic_keep_word        ## @native_atomic_keep_word
_native_atomic_keep_word:
    .asciz	"-65536"

    .globl	_native_atomic_fence_rv         ## @native_atomic_fence_rv
_native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"

    .globl	_native_atomic_fence_arm        ## @native_atomic_fence_arm
_native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"

    .globl	_native_atomic_head             ## @native_atomic_head
_native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"

    .globl	_native_atomic_argument         ## @native_atomic_argument
_native_atomic_argument:
    .asciz	", #s"

    .globl	_native_atomic_newline          ## @native_atomic_newline
_native_atomic_newline:
    .asciz	"\n"

    .globl	_native_atomic_extend           ## @native_atomic_extend
_native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"

    .globl	_native_atomic_32               ## @native_atomic_32
_native_atomic_32:
    .asciz	"    mov32 #b, #b\n"

    .globl	_native_atomic_fence_ir         ## @native_atomic_fence_ir
_native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"

    .section	__DATA,__const
    .p2align	3, 0x0                          ## @switch.table.asmx_native_atomic_emit
l_switch.table.asmx_native_atomic_emit:
    .quad	_native_atomic_acquire
    .quad	_native_atomic_release
    .quad	_native_atomic_seq
    .quad	_native_atomic_acqrel

.subsections_via_symbols
