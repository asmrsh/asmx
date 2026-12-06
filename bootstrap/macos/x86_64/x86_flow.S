    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_x86_find                  ## -- Begin function asmx_x86_find
    .p2align	4
_asmx_x86_find:                         ## @asmx_x86_find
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
    cmpb	$0, (%rsi)
    je	LBB0_4
## %bb.1:                               ## %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r15
    .p2align	4
LBB0_2:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.13
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r14)
    leaq	(%rbx,%r14), %rbx
    jne	LBB0_2
LBB0_4:
    xorl	%ebx, %ebx
LBB0_5:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_operand               ## -- Begin function asmx_x86_operand
    .p2align	4
_asmx_x86_operand:                      ## @asmx_x86_operand
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$36, (%rdi)
    jne	LBB1_2
## %bb.1:                               ## %bb.constant
    incq	%rdi
    movq	%rdi, %rbx
    movq	%rdx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    cmovneq	%rbx, %rax
    popq	%rbx
    retq
LBB1_2:                                 ## %next.28
    popq	%rbx
    jmp	_asmx_x86_register              ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_control               ## -- Begin function asmx_x86_control
    .p2align	4
_asmx_x86_control:                      ## @asmx_x86_control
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
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %rbp
    movq	%rsi, %rbx
    movq	%rdi, %r15
    movq	(%rdx), %r13
    leaq	_x86_compare_codes(%rip), %r12
    .p2align	4
LBB2_1:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_3
## %bb.2:                               ## %next.13.i
                                        ##   in Loop: Header=BB2_1 Depth=1
    cmpb	$0, 20(%r12)
    leaq	20(%r12), %r12
    jne	LBB2_1
    jmp	LBB2_10
LBB2_3:                                 ## %asmx_x86_find.exit
    testq	%r12, %r12
    je	LBB2_10
## %bb.4:                               ## %next.63
    cmpq	$4, %r14
    jne	LBB2_28
## %bb.5:                               ## %next.67
    movq	16(%rbp), %rax
    cmpb	$44, (%rax)
    jne	LBB2_28
## %bb.6:                               ## %next.77
    movzbl	16(%r12), %eax
    movb	%al, 15(%rsp)                   ## 1-byte Spill
    movzbl	%al, %r13d
    movq	24(%rbp), %rdi
    movq	%r13, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB2_28
## %bb.7:                               ## %next.86
    movq	%rax, %r14
    movq	8(%rbp), %rbp
    cmpb	$36, (%rbp)
    jne	LBB2_24
## %bb.8:                               ## %bb.constant.i
    incq	%rbp
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    jne	LBB2_25
    jmp	LBB2_28
LBB2_10:                                ## %bb.branch
    cmpq	$2, %r14
    jne	LBB2_17
## %bb.11:                              ## %next.126
    movq	8(%rbp), %rdi
    callq	_asmx_native_label
    testq	%rax, %rax
    je	LBB2_28
## %bb.12:                              ## %next.133
    movq	%rax, %r12
    leaq	_x86_jmp(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_14
## %bb.13:                              ## %next.141
    leaq	_x86_jmpq(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_21
LBB2_14:                                ## %bb.unconditional
    movq	%r12, 8(%rbx)
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movb	$0, (%rax)
    leaq	_x86_branch_jump(%rip), %rsi
LBB2_15:                                ## %bb.emit
    movq	%r15, %rdi
LBB2_16:                                ## %bb.emit
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB2_29
LBB2_17:                                ## %bb.conditional_move
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    movq	16(%rsp), %r8                   ## 8-byte Reload
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_x86_lift_cmov                  ## TAILCALL
LBB2_21:                                ## %next.149
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_x86_read_condition
    testq	%rax, %rax
    je	LBB2_28
## %bb.22:                              ## %next.160
    movq	%rax, %rdi
    movq	%r12, 8(%rbx)
    leaq	_x86_branch(%rip), %rsi
    jmp	LBB2_16
LBB2_24:                                ## %next.28.i
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_x86_register
    movq	%rax, %rbp
LBB2_25:                                ## %asmx_x86_operand.exit
    testq	%rbp, %rbp
    je	LBB2_28
## %bb.26:                              ## %next.97
    movq	%r14, (%rbx)
    cmpl	$52, %r13d
    leaq	_x86_compare_word(%rip), %rax
    leaq	_x86_compare_wide(%rip), %rcx
    cmoveq	%rax, %rcx
    movq	%rbp, 8(%rbx)
    cmpq	$52, %r13
    leaq	_x86_test_word(%rip), %rax
    leaq	_x86_test_wide(%rip), %rsi
    cmoveq	%rax, %rsi
    cmpb	$116, 8(%r12)
    cmovneq	%rcx, %rsi
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movzbl	15(%rsp), %ecx                  ## 1-byte Folded Reload
    movb	%cl, (%rax)
    jmp	LBB2_15
LBB2_28:
    xorl	%eax, %eax
LBB2_29:                                ## %common.ret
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
    .globl	_x86_read_condition             ## -- Begin function x86_read_condition
    .p2align	4
_x86_read_condition:                    ## @x86_read_condition
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movzbl	(%rcx), %eax
    testq	%rax, %rax
    je	LBB3_8
## %bb.1:                               ## %entry
    movq	%rdx, %rbx
    cmpl	$1, %eax
    jne	LBB3_2
## %bb.9:                               ## %bb.float
    movq	%rbx, %rdx
    callq	_asmx_x86_float_condition
    jmp	LBB3_8
LBB3_2:                                 ## %next.6.i.preheader
    movq	%rdi, %r15
    movq	%rsi, %r12
    movq	%rax, %r13
    leaq	_x86_branch_codes+16(%rip), %r14
    .p2align	4
LBB3_3:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-16(%r14), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_5
## %bb.4:                               ## %next.13.i
                                        ##   in Loop: Header=BB3_3 Depth=1
    cmpb	$0, 4(%r14)
    leaq	20(%r14), %r14
    jne	LBB3_3
    jmp	LBB3_7
LBB3_5:                                 ## %asmx_x86_find.exit
    cmpq	$16, %r14
    je	LBB3_7
## %bb.6:                               ## %next.214
    cmpb	$106, -8(%r14)
    jne	LBB3_10
LBB3_7:
    xorl	%eax, %eax
LBB3_8:                                 ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB3_10:                                ## %next.222
    movq	%r13, %rax
    movq	%r12, %rdx
    movq	%r15, %rdi
    leaq	-8(%r14), %rcx
    leal	-8(%r14), %esi
    movl	%ecx, %r8d
    shrl	$8, %r8d
    movl	%ecx, %r9d
    shrl	$16, %r9d
    movl	%ecx, %r10d
    shrl	$24, %r10d
    movq	%rcx, %r11
    shrq	$32, %r11
    movq	%rcx, %rbx
    shrq	$40, %rbx
    movq	%rcx, %r15
    shrq	$48, %r15
    movzbl	%sil, %esi
    movd	%esi, %xmm0
    pinsrb	$1, %r8d, %xmm0
    pinsrb	$2, %r9d, %xmm0
    pinsrb	$3, %r10d, %xmm0
    pinsrb	$4, %r11d, %xmm0
    pinsrb	$5, %ebx, %xmm0
    pinsrb	$6, %r15d, %xmm0
    shrq	$56, %rcx
    pinsrb	$7, %ecx, %xmm0
    movq	%xmm0, (%r12)
    movzbl	(%r14), %ecx
    xorb	$115, %cl
    xorb	$52, %al
    leaq	_x86_condition(%rip), %r8
    leaq	_x86_condition_sign(%rip), %rsi
    orb	%cl, %al
    cmovneq	%r8, %rsi
    xorl	%ecx, %ecx
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_condition_name             ## -- Begin function x86_condition_name
    .p2align	4
_x86_condition_name:                    ## @x86_condition_name
## %bb.0:                               ## %entry
    movb	$106, (%rsi)
    movzbl	(%rdi), %eax
    testb	%al, %al
    je	LBB4_10
## %bb.1:                               ## %next.266.preheader
    movb	%al, 1(%rsi)
    movzbl	1(%rdi), %eax
    testb	%al, %al
    je	LBB4_2
## %bb.4:                               ## %next.266.1
    movb	%al, 2(%rsi)
    movzbl	2(%rdi), %eax
    testb	%al, %al
    je	LBB4_5
## %bb.6:                               ## %next.266.2
    movb	%al, 3(%rsi)
    movzbl	3(%rdi), %eax
    testb	%al, %al
    je	LBB4_7
## %bb.8:                               ## %next.266.3
    movb	%al, 4(%rsi)
    cmpb	$0, 4(%rdi)
    je	LBB4_9
LBB4_10:
    xorl	%eax, %eax
    retq
LBB4_2:
    movl	$2, %eax
    movb	$0, (%rax,%rsi)
    retq
LBB4_5:
    movl	$3, %eax
    movb	$0, (%rax,%rsi)
    retq
LBB4_7:
    movl	$4, %eax
    movb	$0, (%rax,%rsi)
    retq
LBB4_9:
    movl	$5, %eax
    movb	$0, (%rax,%rsi)
    retq
                                        ## -- End function
    .globl	_x86_lift_cmov                  ## -- Begin function x86_lift_cmov
    .p2align	4
_x86_lift_cmov:                         ## @x86_lift_cmov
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
    cmpq	$4, %rcx
    jne	LBB5_50
## %bb.1:                               ## %next.297
    movq	(%rdx), %rax
    movd	(%rax), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1987013987, %ecx               ## imm = 0x766F6D63
    jne	LBB5_50
## %bb.2:                               ## %next.305
    movb	$106, 80(%rsi)
    movzbl	4(%rax), %ecx
    testb	%cl, %cl
    je	LBB5_50
## %bb.3:                               ## %next.266.preheader.i
    movb	%cl, 81(%rsi)
    movzbl	5(%rax), %ecx
    testb	%cl, %cl
    je	LBB5_11
## %bb.4:                               ## %next.266.1.i
    movb	%cl, 82(%rsi)
    movzbl	6(%rax), %ecx
    testb	%cl, %cl
    je	LBB5_12
## %bb.5:                               ## %next.266.2.i
    movb	%cl, 83(%rsi)
    movzbl	7(%rax), %ecx
    testb	%cl, %cl
    je	LBB5_13
## %bb.6:                               ## %next.266.3.i
    movb	%cl, 84(%rsi)
    cmpb	$0, 8(%rax)
    jne	LBB5_50
## %bb.7:
    movq	%rdi, %r14
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movl	$5, %r13d
    jmp	LBB5_14
LBB5_11:
    movq	%rdi, %r14
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movl	$2, %r13d
    jmp	LBB5_14
LBB5_12:
    movq	%rdi, %r14
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movl	$3, %r13d
    jmp	LBB5_14
LBB5_13:
    movq	%rdi, %r14
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movl	$4, %r13d
LBB5_14:                                ## %next.316
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    leaq	80(%rsi), %r15
    movb	$0, (%r13,%r15)
    movq	%r8, %rbp
    movzbl	(%r8), %r12d
    testl	%r12d, %r12d
    je	LBB5_24
## %bb.15:                              ## %next.316
    cmpl	$1, %r12d
    jne	LBB5_18
## %bb.16:                              ## %bb.float.i
    movq	%r14, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%r15, %rdx
    callq	_asmx_x86_float_condition
    testq	%rax, %rax
    je	LBB5_24
LBB5_17:
    xorl	%r14d, %r14d
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB5_31
LBB5_18:                                ## %next.6.i.i.preheader
    leaq	_x86_branch_codes+16(%rip), %rbx
    .p2align	4
LBB5_19:                                ## %next.6.i.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-16(%rbx), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_21
## %bb.20:                              ## %next.13.i.i
                                        ##   in Loop: Header=BB5_19 Depth=1
    cmpb	$0, 4(%rbx)
    leaq	20(%rbx), %rbx
    jne	LBB5_19
    jmp	LBB5_24
LBB5_21:                                ## %asmx_x86_find.exit.i
    cmpq	$16, %rbx
    je	LBB5_24
## %bb.22:                              ## %next.214.i
    cmpb	$106, -8(%rbx)
    je	LBB5_24
## %bb.23:                              ## %next.222.i
    leaq	-8(%rbx), %rax
    leal	-8(%rbx), %ecx
    movl	%eax, %edx
    shrl	$8, %edx
    movl	%eax, %esi
    shrl	$16, %esi
    movl	%eax, %edi
    shrl	$24, %edi
    movq	%rax, %r8
    shrq	$32, %r8
    movq	%rax, %r9
    shrq	$40, %r9
    movq	%rax, %r10
    shrq	$48, %r10
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%xmm0, (%rdx)
    movzbl	(%rbx), %eax
    xorb	$115, %al
    xorb	$52, %r12b
    leaq	_x86_condition(%rip), %rcx
    leaq	_x86_condition_sign(%rip), %rsi
    orb	%al, %r12b
    cmovneq	%rcx, %rsi
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    testq	%rax, %rax
    jne	LBB5_17
LBB5_24:                                ## %next.327
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movzbl	79(%rsi,%r13), %eax
    cmpl	$113, %eax
    je	LBB5_26
## %bb.25:                              ## %next.327
    cmpl	$108, %eax
    jne	LBB5_50
LBB5_26:                                ## %next.341
    xorl	%r12d, %r12d
    cmpb	$108, %al
    setne	%bl
    movb	$0, 79(%rsi,%r13)
    movzbl	(%rbp), %r13d
    testq	%r13, %r13
    je	LBB5_41
## %bb.27:                              ## %next.341
    cmpl	$1, %r13d
    jne	LBB5_42
## %bb.28:                              ## %bb.float.i49
    movq	%r14, %rdi
    movq	%r15, %rdx
    callq	_asmx_x86_float_condition
LBB5_29:                                ## %x86_read_condition.exit105
    testq	%rax, %rax
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    je	LBB5_50
## %bb.30:
    movb	%bl, %r12b
    leaq	52(,%r12,4), %r14
LBB5_31:                                ## %bb.operands
    movq	16(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	LBB5_50
## %bb.32:                              ## %next.365
    movq	%rax, %r15
    movq	%rcx, %rbx
    movq	24(%rcx), %rdi
    testq	%r14, %r14
    jne	LBB5_34
## %bb.33:                              ## %next.369
    movl	$52, %esi
    movq	%rdi, %r14
    callq	_asmx_x86_register
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    testq	%rax, %rax
    sete	%cl
    leaq	52(,%rcx,4), %r14
LBB5_34:                                ## %bb.explicit
    movq	%r14, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB5_50
## %bb.35:                              ## %next.382
    movq	%rax, %r12
    movq	8(%rbx), %rdi
    movq	%r14, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB5_50
## %bb.36:                              ## %next.391
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%r12, 8(%rdx)
    movq	%rax, 16(%rdx)
    leaq	_x86_cmov(%rip), %rsi
    movq	%r15, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$52, %r14d
    jne	LBB5_51
## %bb.37:                              ## %next.410
    leaq	_x86_load_trunc(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB5_51
LBB5_41:
    movq	%r13, %rax
    jmp	LBB5_51
LBB5_42:                                ## %next.6.i.i53.preheader
    movl	%ebx, %ebp
    leaq	_x86_branch_codes+16(%rip), %rbx
    .p2align	4
LBB5_43:                                ## %next.6.i.i53
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-16(%rbx), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_45
## %bb.44:                              ## %next.13.i.i99
                                        ##   in Loop: Header=BB5_43 Depth=1
    cmpb	$0, 4(%rbx)
    leaq	20(%rbx), %rbx
    movl	$0, %eax
    jne	LBB5_43
    jmp	LBB5_51
LBB5_45:                                ## %asmx_x86_find.exit.i57
    cmpq	$16, %rbx
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    je	LBB5_50
## %bb.48:                              ## %next.214.i59
    cmpb	$106, -8(%rbx)
    jne	LBB5_52
LBB5_50:
    xorl	%eax, %eax
LBB5_51:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_52:                                ## %next.222.i65
    movq	%r14, %rdi
    leaq	-8(%rbx), %rax
    leal	-8(%rbx), %ecx
    movl	%eax, %esi
    shrl	$8, %esi
    movl	%eax, %r8d
    shrl	$16, %r8d
    movl	%eax, %r9d
    shrl	$24, %r9d
    movq	%rax, %r10
    shrq	$32, %r10
    movq	%rax, %r11
    shrq	$40, %r11
    movq	%rax, %r14
    shrq	$48, %r14
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %esi, %xmm0
    pinsrb	$2, %r8d, %xmm0
    pinsrb	$3, %r9d, %xmm0
    pinsrb	$4, %r10d, %xmm0
    pinsrb	$5, %r11d, %xmm0
    pinsrb	$6, %r14d, %xmm0
    shrq	$56, %rax
    pinsrb	$7, %eax, %xmm0
    movq	%xmm0, (%rdx)
    movzbl	(%rbx), %eax
    xorb	$115, %al
    xorb	$52, %r13b
    leaq	_x86_condition(%rip), %rcx
    leaq	_x86_condition_sign(%rip), %rsi
    orb	%al, %r13b
    cmovneq	%rcx, %rsi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	%ebp, %ebx
    jmp	LBB5_29
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_setcc           ## -- Begin function asmx_lower_x86_setcc
    .p2align	4
_asmx_lower_x86_setcc:                  ## @asmx_lower_x86_setcc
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
    movq	%rdx, %rbx
    movq	168(%r9), %r14
    movq	(%rdx), %r12
    testq	%r14, %r14
    je	LBB6_8
## %bb.1:                               ## %bb.extend
    movq	$-1, %rax
    cmpq	$4, %rcx
    jne	LBB6_32
## %bb.2:                               ## %next.487
    movq	%rdi, %r13
    movq	%rsi, %r15
    movq	%r9, (%rsp)                     ## 8-byte Spill
    leaq	_x86_movzbl(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movl	$52, %ebp
    testq	%rax, %rax
    jne	LBB6_4
## %bb.3:                               ## %next.495
    leaq	_x86_movzbq(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movl	$56, %ebp
    testq	%rax, %rax
    je	LBB6_22
LBB6_4:                                 ## %bb.decode
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	LBB6_22
## %bb.5:                               ## %next.513
    movq	8(%rbx), %rdi
    movl	$49, %esi
    callq	_asmx_x86_register
    cmpq	%r14, %rax
    jne	LBB6_22
## %bb.6:                               ## %next.524
    movq	24(%rbx), %rdi
    movq	%rbp, %rsi
    callq	_asmx_x86_register
    cmpq	%r14, %rax
    movq	$-1, %rax
    jne	LBB6_32
## %bb.7:                               ## %next.536
    leaq	_x86_set_value(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    pxor	%xmm0, %xmm0
    jmp	LBB6_31
LBB6_8:                                 ## %next.433
    cmpq	$2, %rcx
    jne	LBB6_17
## %bb.9:                               ## %next.437
    movzwl	(%r12), %eax
    cmpl	$25971, %eax                    ## imm = 0x6573
    jne	LBB6_17
## %bb.10:                              ## %next.443
    cmpb	$116, 2(%r12)
    jne	LBB6_17
## %bb.11:                              ## %next.449
    movb	$106, 80(%rsi)
    movzbl	3(%r12), %eax
    testb	%al, %al
    je	LBB6_17
## %bb.12:                              ## %next.266.preheader.i
    movb	%al, 81(%rsi)
    movzbl	4(%r12), %eax
    testb	%al, %al
    je	LBB6_24
## %bb.13:                              ## %next.266.1.i
    movb	%al, 82(%rsi)
    movzbl	5(%r12), %eax
    testb	%al, %al
    je	LBB6_25
## %bb.14:                              ## %next.266.2.i
    movb	%al, 83(%rsi)
    movzbl	6(%r12), %eax
    testb	%al, %al
    je	LBB6_26
## %bb.15:                              ## %next.266.3.i
    movb	%al, 84(%rsi)
    cmpb	$0, 7(%r12)
    jne	LBB6_17
## %bb.27:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     ## 8-byte Spill
    movl	$5, %eax
    jmp	LBB6_28
LBB6_22:
    movq	$-1, %rax
    jmp	LBB6_32
LBB6_24:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     ## 8-byte Spill
    movl	$2, %eax
    jmp	LBB6_28
LBB6_25:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     ## 8-byte Spill
    movl	$3, %eax
    jmp	LBB6_28
LBB6_26:
    movq	%r8, %r14
    movq	%rdi, %r15
    movq	%r9, (%rsp)                     ## 8-byte Spill
    movl	$4, %eax
LBB6_28:                                ## %next.460
    movq	%rsi, %r12
    leaq	80(%rsi), %r13
    movb	$0, (%rax,%r13)
    movq	8(%rbx), %rdi
    movl	$49, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB6_17
## %bb.29:                              ## %next.468
    movq	%rax, %rbx
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    callq	_x86_read_condition
    testq	%rax, %rax
    je	LBB6_17
## %bb.30:                              ## %next.479
    movl	%ebx, %eax
    shrl	$8, %eax
    movl	%ebx, %ecx
    shrl	$16, %ecx
    movq	%rbx, %rdx
    shrq	$32, %rdx
    movq	%rbx, %rsi
    shrq	$40, %rsi
    movq	%rbx, %rdi
    shrq	$48, %rdi
    movq	%rbx, %r8
    shrq	$56, %r8
    movd	%ebx, %xmm0
    shrl	$24, %ebx
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %ebx, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
LBB6_31:                                ## %common.ret.sink.split
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%xmm0, 168(%rax)
    movl	$1, %eax
    jmp	LBB6_32
LBB6_17:
    xorl	%eax, %eax
LBB6_32:                                ## %common.ret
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
    .globl	_asmx_x86_mark_initial_tls      ## -- Begin function asmx_x86_mark_initial_tls
    .p2align	4
_asmx_x86_mark_initial_tls:             ## @asmx_x86_mark_initial_tls
## %bb.0:                               ## %entry
    leaq	_x86_fs_name(%rip), %rax
    movq	%rax, (%rsi,%rdi)
    retq
                                        ## -- End function
    .globl	_asmx_x86_initial_symbol        ## -- Begin function asmx_x86_initial_symbol
    .p2align	4
_asmx_x86_initial_symbol:               ## @asmx_x86_initial_symbol
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    .p2align	4
LBB8_1:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    testl	%eax, %eax
    je	LBB8_6
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB8_1 Depth=1
    cmpl	$64, %eax
    je	LBB8_4
## %bb.3:                               ## %next.568
                                        ##   in Loop: Header=BB8_1 Depth=1
    incq	%rbx
    jmp	LBB8_1
LBB8_4:                                 ## %bb.model
    leaq	_x86_initial_relocation(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_7
## %bb.5:                               ## %next.578
    leaq	_x86_initial_relocation_lower(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_7
LBB8_6:                                 ## %bb.invalid
    xorl	%ebx, %ebx
LBB8_7:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_module_symbol         ## -- Begin function asmx_x86_module_symbol
    .p2align	4
_asmx_x86_module_symbol:                ## @asmx_x86_module_symbol
## %bb.0:                               ## %entry
    movq	%rdi, %rax
    .p2align	4
LBB9_1:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rax), %ecx
    testl	%ecx, %ecx
    je	LBB9_6
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB9_1 Depth=1
    cmpl	$64, %ecx
    je	LBB9_4
## %bb.3:                               ## %next.599
                                        ##   in Loop: Header=BB9_1 Depth=1
    incq	%rax
    jmp	LBB9_1
LBB9_4:                                 ## %bb.model
    movd	1(%rax), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    andl	$-538976289, %ecx               ## imm = 0xDFDFDFDF
    cmpl	$1330664516, %ecx               ## imm = 0x4F505444
    jne	LBB9_6
## %bb.5:                               ## %next.609
    movzwl	5(%rax), %ecx
    andl	$57311, %ecx                    ## imm = 0xDFDF
    cmpl	$17990, %ecx                    ## imm = 0x4646
    je	LBB9_7
LBB9_6:                                 ## %bb.invalid
    xorl	%eax, %eax
LBB9_7:                                 ## %common.ret
    retq
                                        ## -- End function
    .globl	_asmx_x86_initial_tls           ## -- Begin function asmx_x86_initial_tls
    .p2align	4
_asmx_x86_initial_tls:                  ## @asmx_x86_initial_tls
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rcx, %r12
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdx, %rbx
    .p2align	4
LBB10_1:                                ## %bb.scan.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %eax
    testl	%eax, %eax
    je	LBB10_8
## %bb.2:                               ## %bb.scan.i
                                        ##   in Loop: Header=BB10_1 Depth=1
    cmpl	$64, %eax
    je	LBB10_4
## %bb.3:                               ## %next.568.i
                                        ##   in Loop: Header=BB10_1 Depth=1
    incq	%rbx
    jmp	LBB10_1
LBB10_4:                                ## %bb.model.i
    movq	%rdi, %r13
    leaq	_x86_initial_relocation(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB10_6
## %bb.5:                               ## %next.578.i
    leaq	_x86_initial_relocation_lower(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_8
LBB10_6:                                ## %next.629
    movb	$0, (%rbx)
    movq	%r14, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB10_9
## %bb.7:                               ## %next.636
    movq	%r12, 8(%r15)
    leaq	_x86_tls_address(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    jmp	LBB10_10
LBB10_8:                                ## %common.ret.loopexit
    xorl	%eax, %eax
    jmp	LBB10_11
LBB10_9:
    xorl	%eax, %eax
LBB10_10:                               ## %common.ret
    movb	$64, (%rbx)
LBB10_11:                               ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_address               ## -- Begin function asmx_x86_address
    .p2align	4
_asmx_x86_address:                      ## @asmx_x86_address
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
    movq	%rdi, %rax
    movq	(%rsi), %r14
    cmpq	%r14, 32(%rcx)
    jne	LBB11_5
## %bb.1:
    movq	%r14, %r13
    .p2align	4
LBB11_2:                                ## %bb.scan.i.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r13), %edx
    testl	%edx, %edx
    je	LBB11_52
## %bb.3:                               ## %bb.scan.i.i
                                        ##   in Loop: Header=BB11_2 Depth=1
    cmpl	$64, %edx
    je	LBB11_42
## %bb.4:                               ## %next.599.i.i
                                        ##   in Loop: Header=BB11_2 Depth=1
    incq	%r13
    jmp	LBB11_2
LBB11_5:                                ## %next.670
    leaq	_x86_fs_name(%rip), %rdi
    cmpq	%rdi, %r14
    jne	LBB11_6
## %bb.55:                              ## %bb.initial_pointer
    leaq	_x86_initial_tls_slot(%rip), %r12
    cmpq	$5, %rdx
    je	LBB11_56
## %bb.57:                              ## %bb.initial_pointer
    cmpq	$6, %rdx
    jne	LBB11_52
## %bb.58:                              ## %next.809
    movq	16(%rsi), %r14
    jmp	LBB11_59
LBB11_42:                               ## %bb.model.i.i
    movd	1(%r13), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    andl	$-538976289, %edx               ## imm = 0xDFDFDFDF
    cmpl	$1330664516, %edx               ## imm = 0x4F505444
    jne	LBB11_52
## %bb.43:                              ## %next.609.i.i
    movzwl	5(%r13), %edx
    andl	$57311, %edx                    ## imm = 0xDFDF
    cmpl	$17990, %edx                    ## imm = 0x4646
    jne	LBB11_52
## %bb.44:                              ## %next.996.i
    movzbl	7(%r13), %edx
    testl	%edx, %edx
    je	LBB11_45
## %bb.46:                              ## %next.996.i
    cmpl	$45, %edx
    je	LBB11_48
## %bb.47:                              ## %next.996.i
    cmpl	$43, %edx
    jne	LBB11_52
LBB11_48:                               ## %next.1012.i
    movq	%rax, %rbx
    leaq	7(%r13), %rdi
    movq	%rcx, %rbp
    movq	%rcx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB11_52
## %bb.49:
    leaq	_x86_tls_displaced(%rip), %r15
    jmp	LBB11_50
LBB11_6:                                ## %next.676
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rcx, %rbx
    movq	%rax, %r15
    leaq	_x86_fs_name(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB11_7
## %bb.23:                              ## %bb.thread_pointer
    cmpq	$3, %r13
    jne	LBB11_52
## %bb.24:                              ## %next.931.i
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	LBB11_52
## %bb.25:                              ## %next.939.i
    movq	16(%r12), %r14
    movq	%r14, %rbp
    movq	%rbx, %rsi
    .p2align	4
LBB11_26:                               ## %bb.modifier.i.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rbp), %eax
    testl	%eax, %eax
    je	LBB11_52
## %bb.27:                              ## %bb.modifier.i.i
                                        ##   in Loop: Header=BB11_26 Depth=1
    cmpl	$64, %eax
    je	LBB11_29
## %bb.28:                              ## %next.971.i.i
                                        ##   in Loop: Header=BB11_26 Depth=1
    incq	%rbp
    jmp	LBB11_26
LBB11_7:                                ## %next.683
    cmpb	$40, (%r14)
    movq	%rbx, %rsi
    movq	%r13, %rcx
    jne	LBB11_9
## %bb.8:
    movq	%r12, %rdx
    leaq	_x86_zero_offset(%rip), %r14
    xorl	%r12d, %r12d
    jmp	LBB11_11
LBB11_56:
    leaq	_x86_zero_offset(%rip), %r14
LBB11_59:                               ## %bb.ready
    movq	%r12, 16(%rcx)
    movq	%r14, 24(%rcx)
    jmp	LBB11_53
LBB11_9:                                ## %next.689
    cmpq	$4, %rcx
    jb	LBB11_52
## %bb.10:                              ## %next.693
    movq	%r14, %rdi
    callq	_asmx_literal
    movq	%r13, %rcx
    movq	%r12, %rdx
    movq	%rbx, %rsi
    xorl	%r12d, %r12d
    testq	%rax, %rax
    cmoveq	%r14, %r12
    addq	$8, %rdx
    decq	%rcx
LBB11_11:                               ## %bb.base
    movq	(%rdx), %rax
    cmpb	$40, (%rax)
    jne	LBB11_52
## %bb.12:                              ## %next.715
    cmpq	$3, %rcx
    jne	LBB11_17
## %bb.13:                              ## %next.719
    movq	16(%rdx), %rax
    cmpb	$41, (%rax)
    jne	LBB11_52
## %bb.14:                              ## %next.727
    movq	8(%rdx), %r13
    leaq	_x86_rip_name(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB11_15
## %bb.20:                              ## %bb.pc_relative
    testq	%r12, %r12
    je	LBB11_52
## %bb.21:                              ## %next.761
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_x86_rip_relative
    testq	%rax, %rax
    je	LBB11_52
## %bb.22:
    leaq	_x86_rip_slot(%rip), %r12
    jmp	LBB11_41
LBB11_29:                               ## %bb.suffix.i.i
    movd	1(%rbp), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               ## imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               ## imm = 0x464F5054
    jne	LBB11_52
## %bb.30:                              ## %next.981.i.i
    movzbl	5(%rbp), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	LBB11_52
## %bb.31:                              ## %bb.address.i.i
    movzbl	6(%rbp), %eax
    testl	%eax, %eax
    je	LBB11_32
## %bb.33:                              ## %bb.address.i.i
    cmpl	$45, %eax
    je	LBB11_35
## %bb.34:                              ## %bb.address.i.i
    cmpl	$43, %eax
    jne	LBB11_52
LBB11_35:                               ## %next.1012.i.i
    leaq	6(%rbp), %rdi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB11_52
## %bb.36:
    leaq	_x86_tls_displaced(%rip), %r13
    jmp	LBB11_37
LBB11_17:                               ## %bb.indexed
    testq	%r12, %r12
    jne	LBB11_52
## %bb.18:                              ## %next.747
    movq	%r15, %rdi
    callq	_x86_indexed_address
    testq	%rax, %rax
    je	LBB11_52
## %bb.19:
    leaq	_x86_index_slot(%rip), %r12
    movq	%rbx, %rcx
    jmp	LBB11_59
LBB11_45:
    movq	%rcx, %rbp
    movq	%rax, %rbx
    leaq	_x86_tls_address(%rip), %r15
LBB11_50:                               ## %bb.named.i
    movb	$0, (%r13)
    movq	%r14, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB11_51
## %bb.54:                              ## %x86_tls_symbol.exit
    leaq	_x86_tls_slot(%rip), %r12
    movq	%rbp, %rdx
    movq	%r12, 8(%rbp)
    movq	%rbx, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rbx
    movq	%r14, %rcx
    callq	_asmx_render
    movb	$64, (%r13)
    testq	%rax, %rax
    je	LBB11_52
LBB11_41:
    leaq	_x86_zero_offset(%rip), %r14
    movq	%rbx, %rcx
    jmp	LBB11_59
LBB11_51:                               ## %x86_tls_symbol.exit.thread66
    movb	$64, (%r13)
LBB11_52:                               ## %common.ret.loopexit98
    xorl	%eax, %eax
LBB11_53:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB11_15:                               ## %next.737
    testq	%r12, %r12
    jne	LBB11_52
## %bb.16:                              ## %next.739
    movl	$56, %esi
    movq	%r13, %rdi
    callq	_asmx_x86_register
    movq	%rax, %r12
    testq	%rax, %rax
    movq	%r15, %rax
    movq	%rbx, %rcx
    jne	LBB11_59
    jmp	LBB11_52
LBB11_32:
    leaq	_x86_tls_address(%rip), %r13
LBB11_37:                               ## %bb.named.i.i
    movb	$0, (%rbp)
    movq	%r14, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB11_38
## %bb.39:                              ## %x86_fs_address.exit
    leaq	_x86_tls_slot(%rip), %r12
    movq	%rbx, %rdx
    movq	%r12, 8(%rbx)
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%r14, %rcx
    callq	_asmx_render
    movb	$64, (%rbp)
    testq	%rax, %rax
    jne	LBB11_41
    jmp	LBB11_52
LBB11_38:                               ## %x86_fs_address.exit.thread61
    movb	$64, (%rbp)
    jmp	LBB11_52
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_indexed_address            ## -- Begin function x86_indexed_address
    .p2align	4
_x86_indexed_address:                   ## @x86_indexed_address
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$4, %rcx
    jb	LBB12_16
## %bb.1:                               ## %next.828
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	8(%rdx), %rdi
    cmpb	$44, (%rdi)
    jne	LBB12_3
## %bb.2:
    leaq	_x86_zero_offset(%rip), %r15
    jmp	LBB12_5
LBB12_3:                                ## %next.836
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB12_16
## %bb.4:                               ## %next.842
    movq	%rax, %r15
    addq	$8, %r12
    decq	%r13
LBB12_5:                                ## %bb.punctuation
    movq	%r13, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB12_16
## %bb.6:                               ## %next.856
    movq	8(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB12_16
## %bb.7:                               ## %next.864
    movq	16(%r12), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB12_16
## %bb.8:                               ## %next.872
    movq	24(%r12), %rdx
    cmpq	$4, %r13
    jne	LBB12_10
## %bb.9:
    xorl	%ecx, %ecx
    cmpb	$41, (%rdx)
    jne	LBB12_16
LBB12_17:                               ## %next.902
    movzbl	%cl, %ecx
    movq	%rcx, (%rbx)
    movq	%r15, 8(%rbx)
    movq	%rax, 16(%rbx)
    leaq	_x86_index_address(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
LBB12_10:                               ## %next.876
    cmpb	$44, (%rdx)
    jne	LBB12_16
## %bb.11:                              ## %next.882
    movq	32(%r12), %rdi
    movq	%rbx, %rsi
    movq	%rax, %r13
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB12_16
## %bb.12:                              ## %next.891
    movq	(%rbx), %rcx
    leaq	-1(%rcx), %rdx
    movq	%rcx, %rsi
    xorq	%rdx, %rsi
    cmpq	%rdx, %rsi
    jbe	LBB12_16
## %bb.13:                              ## %next.891.split
    rep		bsfq	%rcx, %rcx
    cmpq	$3, %rcx
    ja	LBB12_16
## %bb.14:                              ## %bb.end_scale
    movq	%r13, %rax
    movq	40(%r12), %rdx
    cmpb	$41, (%rdx)
    je	LBB12_17
LBB12_16:                               ## %common.ret
    xorl	%eax, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_fs_address                 ## -- Begin function x86_fs_address
    .p2align	4
_x86_fs_address:                        ## @x86_fs_address
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$3, %rcx
    jne	LBB13_2
## %bb.1:                               ## %next.931
    movq	8(%rdx), %rax
    cmpb	$58, (%rax)
    jne	LBB13_2
## %bb.4:                               ## %next.939
    movq	16(%rdx), %rbx
    movq	%rbx, %r12
    .p2align	4
LBB13_5:                                ## %bb.modifier.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	LBB13_2
## %bb.6:                               ## %bb.modifier.i
                                        ##   in Loop: Header=BB13_5 Depth=1
    cmpl	$64, %eax
    je	LBB13_8
## %bb.7:                               ## %next.971.i
                                        ##   in Loop: Header=BB13_5 Depth=1
    incq	%r12
    jmp	LBB13_5
LBB13_8:                                ## %bb.suffix.i
    movd	1(%r12), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               ## imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               ## imm = 0x464F5054
    jne	LBB13_2
## %bb.9:                               ## %next.981.i
    movzbl	5(%r12), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	LBB13_2
## %bb.10:                              ## %bb.address.i
    movzbl	6(%r12), %eax
    testl	%eax, %eax
    je	LBB13_11
## %bb.12:                              ## %bb.address.i
    cmpl	$45, %eax
    je	LBB13_14
## %bb.13:                              ## %bb.address.i
    cmpl	$43, %eax
    jne	LBB13_2
LBB13_14:                               ## %next.1012.i
    movq	%rdi, %r14
    leaq	6(%r12), %rdi
    movq	%rsi, %r13
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB13_2
## %bb.15:
    leaq	_x86_tls_displaced(%rip), %r15
    jmp	LBB13_16
LBB13_2:                                ## %common.ret.loopexit
    xorl	%eax, %eax
LBB13_3:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB13_11:
    movq	%rdi, %r14
    movq	%rsi, %r13
    leaq	_x86_tls_address(%rip), %r15
LBB13_16:                               ## %bb.named.i
    movb	$0, (%r12)
    movq	%rbx, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB13_17
## %bb.18:                              ## %next.1027.i
    leaq	_x86_tls_slot(%rip), %rax
    movq	%r13, %rdx
    movq	%rax, 8(%r13)
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rcx
    callq	_asmx_render
    movb	$64, (%r12)
    jmp	LBB13_3
LBB13_17:
    xorl	%eax, %eax
    movb	$64, (%r12)
    jmp	LBB13_3
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_tls_symbol                 ## -- Begin function x86_tls_symbol
    .p2align	4
_x86_tls_symbol:                        ## @x86_tls_symbol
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
    movq	%rdx, %r12
    testq	%r8, %r8
    je	LBB14_4
    .p2align	4
LBB14_1:                                ## %bb.scan.i
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	LBB14_21
## %bb.2:                               ## %bb.scan.i
                                        ##   in Loop: Header=BB14_1 Depth=1
    cmpl	$64, %eax
    je	LBB14_10
## %bb.3:                               ## %next.599.i
                                        ##   in Loop: Header=BB14_1 Depth=1
    incq	%r12
    jmp	LBB14_1
    .p2align	4
LBB14_6:                                ## %next.971
                                        ##   in Loop: Header=BB14_4 Depth=1
    incq	%r12
LBB14_4:                                ## %bb.modifier
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %eax
    testl	%eax, %eax
    je	LBB14_21
## %bb.5:                               ## %bb.modifier
                                        ##   in Loop: Header=BB14_4 Depth=1
    cmpl	$64, %eax
    jne	LBB14_6
## %bb.7:                               ## %bb.suffix
    movd	1(%r12), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               ## imm = 0xDFDFDFDF
    cmpl	$1179603028, %eax               ## imm = 0x464F5054
    jne	LBB14_21
## %bb.8:                               ## %next.981
    movzbl	5(%r12), %eax
    andb	$-33, %al
    cmpb	$70, %al
    jne	LBB14_21
## %bb.9:                               ## %bb.address
    movq	%r12, %rax
    addq	$6, %rax
    jmp	LBB14_13
LBB14_10:                               ## %bb.model.i
    movd	1(%r12), %xmm0                  ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    andl	$-538976289, %eax               ## imm = 0xDFDFDFDF
    cmpl	$1330664516, %eax               ## imm = 0x4F505444
    jne	LBB14_21
## %bb.11:                              ## %next.609.i
    movzwl	5(%r12), %eax
    andl	$57311, %eax                    ## imm = 0xDFDF
    cmpl	$17990, %eax                    ## imm = 0x4646
    jne	LBB14_21
## %bb.12:                              ## %next.996
    movq	%r12, %rax
    addq	$7, %rax
LBB14_13:                               ## %bb.addend
    movzbl	(%rax), %r8d
    testl	%r8d, %r8d
    je	LBB14_14
## %bb.15:                              ## %bb.addend
    cmpl	$45, %r8d
    je	LBB14_17
## %bb.16:                              ## %bb.addend
    cmpl	$43, %r8d
    jne	LBB14_21
LBB14_17:                               ## %next.1012
    movq	%rdi, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r15
    movq	%rax, %rdi
    movq	%rsi, %rbp
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_21
## %bb.18:
    leaq	_x86_tls_displaced(%rip), %r14
    movq	%r15, %rdx
    jmp	LBB14_19
LBB14_21:                               ## %common.ret.loopexit57
    xorl	%eax, %eax
LBB14_22:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB14_14:
    movq	%rdi, %rbx
    movq	%rcx, %r13
    movq	%rsi, %rbp
    leaq	_x86_tls_address(%rip), %r14
LBB14_19:                               ## %bb.named
    movb	$0, (%r12)
    movq	%rdx, %r15
    movq	%rdx, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB14_20
## %bb.23:                              ## %next.1027
    movq	%rbp, %rdx
    movq	%r13, 8(%rbp)
    movq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%r15, %rcx
    callq	_asmx_render
    movb	$64, (%r12)
    jmp	LBB14_22
LBB14_20:
    xorl	%eax, %eax
    movb	$64, (%r12)
    jmp	LBB14_22
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_tls_pointer     ## -- Begin function asmx_lower_x86_tls_pointer
    .p2align	4
_asmx_lower_x86_tls_pointer:            ## @asmx_lower_x86_tls_pointer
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
    movq	%rdx, %rbx
    movq	160(%r8), %r14
    movq	(%rdx), %r13
    testq	%r14, %r14
    je	LBB15_6
## %bb.1:                               ## %bb.complete_pointer
    movq	$-1, %rax
    cmpq	$7, %rcx
    jne	LBB15_37
## %bb.2:                               ## %next.1132
    movq	%rdi, %r12
    movq	%rsi, %r15
    movq	%r8, (%rsp)                     ## 8-byte Spill
    leaq	_x86_lea_q(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_15
## %bb.3:                               ## %bb.complete_address.thread
    movq	16(%rbx), %rcx
    cmpb	$40, (%rcx)
    jne	LBB15_26
## %bb.4:                               ## %next.1162
    movq	%rax, %rbp
    movq	24(%rbx), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    cmpq	%r14, %rax
    je	LBB15_18
    jmp	LBB15_26
LBB15_6:                                ## %next.1058
    cmpq	$6, %rcx
    jne	LBB15_14
## %bb.7:                               ## %next.1062
    movq	%rdi, %r15
    movq	%rsi, %r14
    movq	%r8, %r12
    leaq	_x86_move_q(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_14
## %bb.8:                               ## %next.1070
    movq	8(%rbx), %rdi
    leaq	_x86_fs_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_14
## %bb.9:                               ## %next.1080
    movq	16(%rbx), %rax
    cmpb	$58, (%rax)
    jne	LBB15_14
## %bb.10:                              ## %next.1088
    movq	24(%rbx), %rdi
    leaq	_x86_zero_offset(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_14
## %bb.11:                              ## %next.1098
    movq	32(%rbx), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	LBB15_37
## %bb.12:                              ## %next.1106
    movq	40(%rbx), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB15_37
## %bb.13:                              ## %next.1114
    movq	%rcx, 160(%r12)
    leaq	_x86_tls_kill_base(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    callq	_asmx_render
    jmp	LBB15_36
LBB15_14:
    xorl	%eax, %eax
    jmp	LBB15_37
LBB15_15:                               ## %next.1140
    movq	%rax, %rbp
    leaq	_x86_add_q(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_26
## %bb.16:                              ## %bb.complete_address
    movq	16(%rbx), %rax
    cmpb	$40, (%rax)
    jne	LBB15_26
## %bb.17:                              ## %bb.initial_rip
    movq	24(%rbx), %rdi
    leaq	_x86_rip_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB15_26
LBB15_18:                               ## %bb.closing_paren
    movq	32(%rbx), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	LBB15_37
## %bb.19:                              ## %next.1187
    movq	40(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	LBB15_37
## %bb.20:                              ## %next.1195
    movq	48(%rbx), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB15_26
## %bb.21:                              ## %next.1203
    movq	8(%rbx), %rdx
    testq	%rbp, %rbp
    je	LBB15_32
## %bb.22:                              ## %next.1207
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rax, %rcx
    xorl	%r8d, %r8d
    callq	_x86_tls_symbol
    movq	(%rsp), %rcx                    ## 8-byte Reload
    jmp	LBB15_34
LBB15_32:                               ## %bb.initial_tls
    cmpq	%r14, %rax
    jne	LBB15_26
## %bb.33:                              ## %next.1222
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rcx
    callq	_asmx_x86_initial_tls
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	$0, 40(%rcx)
LBB15_34:                               ## %bb.validated
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB15_37
## %bb.35:                              ## %next.1235
    movq	$0, 160(%rcx)
LBB15_36:                               ## %common.ret
    movl	$1, %eax
    jmp	LBB15_37
LBB15_26:
    movq	$-1, %rax
LBB15_37:                               ## %common.ret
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
    .globl	_x86_rip_relative               ## -- Begin function x86_rip_relative
    .p2align	4
_x86_rip_relative:                      ## @x86_rip_relative
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	%rdx, %r12
    .p2align	4
LBB16_1:                                ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r12), %ebp
    testl	%ebp, %ebp
    je	LBB16_5
## %bb.2:                               ## %bb.scan
                                        ##   in Loop: Header=BB16_1 Depth=1
    cmpl	$43, %ebp
    je	LBB16_9
## %bb.3:                               ## %bb.scan
                                        ##   in Loop: Header=BB16_1 Depth=1
    cmpl	$45, %ebp
    je	LBB16_9
## %bb.4:                               ## %next.1257
                                        ##   in Loop: Header=BB16_1 Depth=1
    incq	%r12
    jmp	LBB16_1
LBB16_9:                                ## %bb.displaced
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB16_6
## %bb.10:                              ## %next.1283
    movb	$0, (%r12)
    movq	%rbx, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB16_12
## %bb.11:                              ## %next.1290
    leaq	_x86_rip_displaced(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movb	%bpl, (%r12)
    jmp	LBB16_7
LBB16_5:                                ## %bb.direct
    movq	%rbx, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB16_6
## %bb.8:                               ## %next.1264
    leaq	_x86_rip_address(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_asmx_render                    ## TAILCALL
LBB16_12:                               ## %bb.bad_name
    movb	%bpl, (%r12)
LBB16_6:                                ## %common.ret
    xorl	%eax, %eax
LBB16_7:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_lea                        ## -- Begin function x86_lea
    .p2align	4
_x86_lea:                               ## @x86_lea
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
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jb	LBB17_14
## %bb.2:                               ## %next.1319
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rdi, %r12
    movq	%rsi, %rbx
    movq	(%rdx), %rbp
    leaq	_x86_lea_q(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movq	%rax, %r14
    testq	%rax, %rax
    jne	LBB17_4
## %bb.3:                               ## %next.1329
    leaq	_x86_lea_l(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB17_14
LBB17_4:                                ## %bb.operands
    movq	8(%r13), %rdi
    leaq	_x86_fs_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB17_14
## %bb.6:                               ## %next.1347
    leaq	8(%r13), %rbp
    movq	-24(%rbp,%r15,8), %rax
    cmpb	$44, (%rax)
    jne	LBB17_14
## %bb.7:                               ## %next.1362
    xorl	%eax, %eax
    testq	%r14, %r14
    setne	%al
    movq	-8(%r13,%r15,8), %rdi
    leaq	52(,%rax,4), %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB17_14
## %bb.8:                               ## %next.1376
    movq	%rax, %r13
    addq	$-3, %r15
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB17_14
## %bb.9:                               ## %next.1389
    movq	%rbx, %rdx
    movq	%r13, 8(%rbx)
    leaq	_x86_lea_address(%rip), %rsi
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%r14, %r14
    jne	LBB17_15
## %bb.10:                              ## %next.1403
    leaq	_x86_load_trunc(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB17_15
LBB17_14:
    xorl	%eax, %eax
LBB17_15:                               ## %common.ret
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
    .globl	_x86_got                        ## -- Begin function x86_got
    .p2align	4
_x86_got:                               ## @x86_got
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    cmpq	$7, %rcx
    jne	LBB18_16
## %bb.1:                               ## %next.1422
    movq	%rdx, %r14
    movq	%rdi, %rbx
    movq	%rsi, %r12
    movq	(%rdx), %rdi
    leaq	_x86_move_q(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB18_16
## %bb.2:                               ## %next.1432
    movq	24(%r14), %rdi
    leaq	_x86_rip_name(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB18_16
## %bb.3:                               ## %next.1442
    movq	16(%r14), %rax
    cmpb	$40, (%rax)
    jne	LBB18_16
## %bb.4:                               ## %next.1450
    movq	32(%r14), %rax
    cmpb	$41, (%rax)
    jne	LBB18_16
## %bb.5:                               ## %next.1458
    movq	40(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB18_16
## %bb.6:                               ## %next.1466
    movq	48(%r14), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB18_16
## %bb.7:                               ## %next.1474
    movq	8(%r14), %r15
    movq	%r15, %r14
    .p2align	4
LBB18_8:                                ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %ecx
    testl	%ecx, %ecx
    je	LBB18_16
## %bb.9:                               ## %bb.scan
                                        ##   in Loop: Header=BB18_8 Depth=1
    cmpl	$64, %ecx
    je	LBB18_11
## %bb.10:                              ## %next.1485
                                        ##   in Loop: Header=BB18_8 Depth=1
    incq	%r14
    jmp	LBB18_8
LBB18_11:                               ## %bb.suffix
    movq	%rax, %r13
    leaq	_x86_got_suffix(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB18_13
## %bb.12:                              ## %next.1495
    leaq	_x86_got_suffix_lower(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB18_16
LBB18_13:                               ## %bb.address
    movb	$0, (%r14)
    movq	%r15, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB18_15
## %bb.14:                              ## %next.1510
    movq	%r12, %rdx
    movq	%r13, 8(%r12)
    leaq	_x86_got_address(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r15, %rcx
    movq	%rax, %rbx
    callq	_asmx_render
    movq	%rbx, %rax
LBB18_15:                               ## %bb.restore
    movb	$64, (%r14)
    jmp	LBB18_17
LBB18_16:                               ## %common.ret.loopexit
    xorl	%eax, %eax
LBB18_17:                               ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_x86_memory                ## -- Begin function asmx_x86_memory
    .p2align	4
_asmx_x86_memory:                       ## @asmx_x86_memory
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
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jb	LBB19_28
## %bb.2:                               ## %next.1540
    movq	%rdx, %r12
    movq	%rdi, %r14
    movq	%rcx, %rbx
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    movq	(%rdx), %r13
    leaq	_x86_memory_codes+16(%rip), %rbp
    xorl	%r15d, %r15d
    .p2align	4
LBB19_3:                                ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-16(%rbp), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB19_5
## %bb.4:                               ## %next.13.i
                                        ##   in Loop: Header=BB19_3 Depth=1
    cmpb	$0, 16(%rbp)
    leaq	32(%rbp), %rbp
    jne	LBB19_3
    jmp	LBB19_29
LBB19_5:                                ## %asmx_x86_find.exit
    cmpq	$16, %rbp
    je	LBB19_28
## %bb.7:                               ## %next.1551
    movzbl	8(%rbp), %r15d
    movq	8(%r12), %r13
    cmpb	$37, (%r13)
    jne	LBB19_9
## %bb.8:                               ## %next.1561
    leaq	_x86_fs_name(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB19_18
LBB19_9:                                ## %bb.load_instruction
    cmpb	$0, -8(%rbp)
    je	LBB19_28
## %bb.10:                              ## %next.1573
    leaq	8(%r12), %r13
    movq	-24(%r13,%rbx,8), %rcx
    cmpb	$44, (%rcx)
    jne	LBB19_28
## %bb.11:                              ## %next.1588
    movq	-8(%r12,%rbx,8), %rdi
    movq	%r15, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB19_28
## %bb.12:                              ## %next.1600
    movq	%rax, %r15
    addq	$-3, %rbx
    movq	%r14, %rdi
    movq	%r13, %rsi
    movq	%rbx, %rdx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB19_28
## %bb.13:                              ## %next.1613
    cmpb	$116, 9(%rbp)
    leaq	-8(%rbp), %rbp
    setne	%bl
    leaq	_x86_load(%rip), %rsi
LBB19_14:                               ## %bb.render
    movq	(%rsp), %rdx                    ## 8-byte Reload
    movq	%rbp, (%rdx)
    movq	%r15, 8(%rdx)
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movl	$1, %r15d
    testb	%bl, %bl
    jne	LBB19_29
## %bb.15:                              ## %next.1673
    leaq	_x86_load_trunc(%rip), %rsi
    movq	%rax, %rdi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB19_29
LBB19_18:                               ## %bb.store_instruction
    cmpb	$0, (%rbp)
    je	LBB19_28
## %bb.19:                              ## %next.1624
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB19_28
## %bb.20:                              ## %next.1631
    movq	%rax, %r15
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB19_28
## %bb.21:                              ## %next.1639
    addq	$-3, %rbx
    addq	$24, %r12
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB19_28
## %bb.22:
    leaq	_x86_store(%rip), %rsi
    movb	$1, %bl
    jmp	LBB19_14
LBB19_28:
    xorl	%r15d, %r15d
LBB19_29:                               ## %common.ret
    movq	%r15, %rax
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
    .globl	_x86_memory_alu                 ## -- Begin function x86_memory_alu
    .p2align	4
_x86_memory_alu:                        ## @x86_memory_alu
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
    leaq	-12(%rcx), %rax
    cmpq	$-6, %rax
    jb	LBB20_8
## %bb.1:                               ## %next.1695
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	%rdi, %r12
    movq	%rsi, %rbx
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    movq	(%rdx), %r13
    leaq	_x86_memory_alu_codes+8(%rip), %rbp
    .p2align	4
LBB20_2:                                ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-8(%rbp), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB20_4
## %bb.3:                               ## %next.13.i
                                        ##   in Loop: Header=BB20_2 Depth=1
    cmpb	$0, 9(%rbp)
    leaq	17(%rbp), %rbp
    jne	LBB20_2
    jmp	LBB20_8
LBB20_4:                                ## %asmx_x86_find.exit
    cmpq	$8, %rbp
    je	LBB20_8
## %bb.5:                               ## %next.1706
    movq	-16(%r15,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	LBB20_8
## %bb.6:                               ## %next.1723
    movzbl	8(%rbp), %eax
    movb	%al, 15(%rsp)                   ## 1-byte Spill
    movzbl	%al, %esi
    movq	-8(%r15,%r14,8), %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB20_8
## %bb.7:                               ## %next.1735
    movq	%rax, %r13
    addq	$-3, %r14
    addq	$8, %r15
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_x86_address
    testq	%rax, %rax
    je	LBB20_8
## %bb.10:                              ## %next.1748
    movq	%rbp, (%rbx)
    movq	%r13, 8(%rbx)
    cmpb	$56, 15(%rsp)                   ## 1-byte Folded Reload
    leaq	_x86_memory_alu_wide(%rip), %rcx
    leaq	_x86_memory_alu_word(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movb	$0, (%rax)
    movl	$1, %eax
    jmp	LBB20_9
LBB20_8:
    xorl	%eax, %eax
LBB20_9:                                ## %common.ret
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
    .globl	_asmx_lower_x86_full            ## -- Begin function asmx_lower_x86_full
    .p2align	4
_asmx_lower_x86_full:                   ## @asmx_lower_x86_full
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%r8, %rbx
    movq	%rcx, %r15
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r13
    callq	_asmx_x86_control
    testq	%rax, %rax
    je	LBB21_2
LBB21_1:
    movl	$1, %eax
    jmp	LBB21_14
LBB21_2:                                ## %next.1794
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	_x86_got
    testq	%rax, %rax
    je	LBB21_3
LBB21_14:                               ## %bb.done
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB21_3:                                ## %next.1805
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	_asmx_x86_memory
    testq	%rax, %rax
    jne	LBB21_1
## %bb.5:                               ## %next.1816
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	%rbx, %r8
    callq	_x86_memory_alu
    testq	%rax, %rax
    jne	LBB21_1
## %bb.7:                               ## %next.1829
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	_x86_lea
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB21_14
## %bb.8:                               ## %next.1840
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	_asmx_lower_x86
    testq	%rax, %rax
    je	LBB21_13
## %bb.9:                               ## %next.1851
    movq	(%r14), %rcx
    cmpb	$109, (%rcx)
    jne	LBB21_12
## %bb.10:                              ## %next.1859
    cmpb	$111, 1(%rcx)
    jne	LBB21_12
## %bb.11:                              ## %next.1865
    cmpb	$118, 2(%rcx)
    je	LBB21_14
LBB21_12:                               ## %bb.clobber
    movb	$0, (%rbx)
    jmp	LBB21_14
LBB21_13:
    xorl	%eax, %eax
    jmp	LBB21_14
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_x86_compare_codes              ## @x86_compare_codes
_x86_compare_codes:
    .asciz	"cmpq\000\000\000\000m\000\000\000\000\000\000\0008\000\000\000cmpl\000\000\000\000m\000\000\000\000\000\000\0004\000\000\000testq\000\000\000t\000\000\000\000\000\000\0008\000\000\000testl\000\000\000t\000\000\000\000\000\000\0004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_branch_codes               ## @x86_branch_codes
_x86_branch_codes:
    .asciz	"je\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jz\000\000\000\000\000\000eq\000\000\000\000\000\000u\000\000\000jne\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jnz\000\000\000\000\000ne\000\000\000\000\000\000u\000\000\000jl\000\000\000\000\000\000slt\000\000\000\000\000s\000\000\000jnge\000\000\000\000slt\000\000\000\000\000s\000\000\000jle\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jng\000\000\000\000\000sle\000\000\000\000\000s\000\000\000jg\000\000\000\000\000\000sgt\000\000\000\000\000s\000\000\000jnle\000\000\000\000sgt\000\000\000\000\000s\000\000\000jge\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jnl\000\000\000\000\000sge\000\000\000\000\000s\000\000\000jb\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jnae\000\000\000\000ult\000\000\000\000\000u\000\000\000jc\000\000\000\000\000\000ult\000\000\000\000\000u\000\000\000jbe\000\000\000\000\000ule\000\000\000\000\000u\000\000\000jna\000\000\000\000\000ule\000\000\000\000\000u\000\000\000ja\000\000\000\000\000\000ugt\000\000\000\000\000u\000\000\000jnbe\000\000\000\000ugt\000\000\000\000\000u\000\000\000jae\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnb\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jnc\000\000\000\000\000uge\000\000\000\000\000u\000\000\000jmp\000\000\000\000\000jmp\000\000\000\000\000u\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_memory_codes               ## @x86_memory_codes
_x86_memory_codes:
    .asciz	"movq\000\000\000\000load64\000\000store64\0008\000\000\000n\000\000\000movl\000\000\000\000load32\000\000store32\0004\000\000\000n\000\000\000movw\000\000\000\000\000\000\000\000\000\000\000\000store16\0002\000\000\000n\000\000\000movb\000\000\000\000\000\000\000\000\000\000\000\000store8\000\0001\000\000\000n\000\000\000movzbl\000\000load8\000\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzbq\000\000load8\000\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movzwl\000\000load16\000\000\000\000\000\000\000\000\000\0004\000\000\000n\000\000\000movzwq\000\000load16\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movsbl\000\000load8s\000\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movsbq\000\000load8s\000\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movswl\000\000load16s\000\000\000\000\000\000\000\000\0004\000\000\000t\000\000\000movswq\000\000load16s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000movslq\000\000load32s\000\000\000\000\000\000\000\000\0008\000\000\000n\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_x86_compare_wide               ## @x86_compare_wide
_x86_compare_wide:
    .asciz	"    mov _asmx_left, #a\n    mov _asmx_right, #b\n"

    .globl	_x86_compare_word               ## @x86_compare_word
_x86_compare_word:
    .asciz	"    mov32 _asmx_left, #a\n    mov32 _asmx_right, #b\n"

    .globl	_x86_test_wide                  ## @x86_test_wide
_x86_test_wide:
    .asciz	"    and _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	_x86_test_word                  ## @x86_test_word
_x86_test_word:
    .asciz	"    and32 _asmx_left, #a, #b\n    mov _asmx_right, 0\n"

    .globl	_x86_condition                  ## @x86_condition
_x86_condition:
    .asciz	"    #a _asmx_cond, _asmx_left, _asmx_right\n"

    .globl	_x86_condition_sign             ## @x86_condition_sign
_x86_condition_sign:
    .asciz	"    mov32s _asmx_sign_l, _asmx_left\n    mov32s _asmx_sign_r, _asmx_right\n    #a _asmx_cond, _asmx_sign_l, _asmx_sign_r\n"

    .globl	_x86_branch                     ## @x86_branch
_x86_branch:
    .asciz	"    br _asmx_cond, asmx_bb_#b\n"

    .globl	_x86_branch_jump                ## @x86_branch_jump
_x86_branch_jump:
    .asciz	"    jmp asmx_bb_#b\n"

    .globl	_x86_jmp                        ## @x86_jmp
_x86_jmp:
    .asciz	"jmp"

    .globl	_x86_jmpq                       ## @x86_jmpq
_x86_jmpq:
    .asciz	"jmpq"

    .globl	_x86_cmov                       ## @x86_cmov
_x86_cmov:
    .asciz	"    select #b, _asmx_cond, #c, #b\n"

    .globl	_x86_set_value                  ## @x86_set_value
_x86_set_value:
    .asciz	"    mov #s, _asmx_cond\n"

    .globl	_x86_movzbl                     ## @x86_movzbl
_x86_movzbl:
    .asciz	"movzbl"

    .globl	_x86_movzbq                     ## @x86_movzbq
_x86_movzbq:
    .asciz	"movzbq"

    .globl	_x86_load                       ## @x86_load
_x86_load:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_x86_store                      ## @x86_store
_x86_store:
    .asciz	"    #a #c, #d, #b\n"

    .globl	_x86_load_trunc                 ## @x86_load_trunc
_x86_load_trunc:
    .asciz	"    mov32 #b, #b\n"

    .globl	_x86_zero_offset                ## @x86_zero_offset
_x86_zero_offset:
    .asciz	"0"

    .globl	_x86_rip_name                   ## @x86_rip_name
_x86_rip_name:
    .asciz	"%rip"

    .globl	_x86_rip_slot                   ## @x86_rip_slot
_x86_rip_slot:
    .asciz	"__asmx_rip_address"

    .globl	_x86_index_slot                 ## @x86_index_slot
_x86_index_slot:
    .asciz	"__asmx_x86_indexed"

    .globl	_x86_index_address              ## @x86_index_address
_x86_index_address:
    .asciz	"    shl __asmx_x86_indexed, #c, #0\n    add __asmx_x86_indexed, #b, __asmx_x86_indexed\n"

    .globl	_x86_fs_name                    ## @x86_fs_name
_x86_fs_name:
    .asciz	"%fs"

    .globl	_x86_tls_slot                   ## @x86_tls_slot
_x86_tls_slot:
    .asciz	"__asmx_x86_tls_address"

    .globl	_x86_tls_address                ## @x86_tls_address
_x86_tls_address:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	_x86_tls_displaced              ## @x86_tls_displaced
_x86_tls_displaced:
    .asciz	"    .asmx_tls_addr #b, #s + #0\n"

    .globl	_x86_tls_kill_base              ## @x86_tls_kill_base
_x86_tls_kill_base:
    .asciz	"    .asmx_kill #s\n"

    .globl	_x86_initial_tls_slot           ## @x86_initial_tls_slot
_x86_initial_tls_slot:
    .asciz	"__asmx_x86_initial_tls"

    .globl	_x86_initial_relocation         ## @x86_initial_relocation
_x86_initial_relocation:
    .asciz	"@GOTTPOFF"

    .globl	_x86_initial_relocation_lower   ## @x86_initial_relocation_lower
_x86_initial_relocation_lower:
    .asciz	"@gottpoff"

    .globl	_x86_add_q                      ## @x86_add_q
_x86_add_q:
    .asciz	"addq"

    .globl	_x86_rip_address                ## @x86_rip_address
_x86_rip_address:
    .asciz	"    addr __asmx_rip_address, #s\n"

    .globl	_x86_rip_displaced              ## @x86_rip_displaced
_x86_rip_displaced:
    .asciz	"    addr __asmx_rip_address, #s + #0\n"

    .globl	_x86_lea_address                ## @x86_lea_address
_x86_lea_address:
    .asciz	"    add #b, #c, #d\n"

    .globl	_x86_lea_q                      ## @x86_lea_q
_x86_lea_q:
    .asciz	"leaq"

    .globl	_x86_lea_l                      ## @x86_lea_l
_x86_lea_l:
    .asciz	"leal"

    .globl	_x86_move_q                     ## @x86_move_q
_x86_move_q:
    .asciz	"movq"

    .globl	_x86_got_suffix                 ## @x86_got_suffix
_x86_got_suffix:
    .asciz	"@GOTPCREL"

    .globl	_x86_got_suffix_lower           ## @x86_got_suffix_lower
_x86_got_suffix_lower:
    .asciz	"@gotpcrel"

    .globl	_x86_got_address                ## @x86_got_address
_x86_got_address:
    .asciz	"    addr #b, #s\n"

    .globl	_x86_memory_alu_codes           ## @x86_memory_alu_codes
_x86_memory_alu_codes:
    .asciz	"addq\000\000\000\000add\000\000\000\000\0008addl\000\000\000\000add32\000\000\0004subq\000\000\000\000sub\000\000\000\000\0008subl\000\000\000\000sub32\000\000\0004andq\000\000\000\000and\000\000\000\000\0008andl\000\000\000\000and32\000\000\0004orq\000\000\000\000\000or\000\000\000\000\000\0008orl\000\000\000\000\000or32\000\000\000\0004xorq\000\000\000\000xor\000\000\000\000\0008xorl\000\000\000\000xor32\000\000\0004imulq\000\000\000mul\000\000\000\000\0008imull\000\000\000mul32\000\000\0004"

    .globl	_x86_memory_alu_wide            ## @x86_memory_alu_wide
_x86_memory_alu_wide:
    .asciz	"    load64 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

    .globl	_x86_memory_alu_word            ## @x86_memory_alu_word
_x86_memory_alu_word:
    .asciz	"    load32 __asmx_x86_memory, #c, #d\n    #a #b, #b, __asmx_x86_memory\n"

.subsections_via_symbols
