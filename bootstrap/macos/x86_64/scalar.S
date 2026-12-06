    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_scalar_instruction             ## -- Begin function scalar_instruction
    .p2align	4
_scalar_instruction:                    ## @scalar_instruction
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
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    movq	%rdi, %r15
    leaq	_scalar_operations(%rip), %rbp
    xorl	%r13d, %r13d
    leaq	_scalar_narrow(%rip), %r12
    movq	%rbp, %r14
    jmp	LBB0_2
    .p2align	4
LBB0_1:                                 ## %bb.next
                                        ##   in Loop: Header=BB0_2 Depth=1
    leaq	8(%r14), %rbp
    incq	%r13
    cmpb	$0, 8(%r14)
    movq	%rbp, %r14
    je	LBB0_12
LBB0_2:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_8
## %bb.3:                               ## %next.13
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpq	$8, %r13
    ja	LBB0_1
## %bb.4:                               ## %next.17
                                        ##   in Loop: Header=BB0_2 Depth=1
    movq	%rbp, %rdi
    callq	_strlen
    movq	%rax, %rbx
    movq	%r15, %rdi
    movq	%rbp, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB0_1
## %bb.5:                               ## %next.29
                                        ##   in Loop: Header=BB0_2 Depth=1
    addq	%r15, %rbx
    movq	%rbx, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_20
## %bb.6:                               ## %next.40
                                        ##   in Loop: Header=BB0_2 Depth=1
    movq	%rbx, %rdi
    leaq	_scalar_narrow_signed(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_1
## %bb.7:                               ## %bb.narrow_signed
    cmpq	$6, %r13
    movl	$768, %ebx                      ## imm = 0x300
    jmp	LBB0_9
LBB0_8:                                 ## %bb.plain
    xorl	%ebx, %ebx
    cmpq	$6, %r13
    setae	%bl
    cmpq	$9, %r13
LBB0_9:                                 ## %bb.found
    sbbq	$-1, %rbx
LBB0_10:                                ## %bb.found
    movq	(%rsp), %rax                    ## 8-byte Reload
    movq	%r14, (%rax)
    movq	%rbx, 8(%rax)
    movl	$1, %eax
LBB0_11:                                ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB0_12:                                ## %next.72.preheader
    movl	$3, %ebx
    leaq	_scalar_wide_arithmetic(%rip), %r14
    .p2align	4
LBB0_13:                                ## %next.72
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_10
## %bb.14:                              ## %next.79
                                        ##   in Loop: Header=BB0_13 Depth=1
    incq	%rbx
    cmpb	$0, 8(%r14)
    leaq	8(%r14), %r14
    jne	LBB0_13
## %bb.15:                              ## %next.88.preheader
    leaq	_scalar_memory_operations(%rip), %r14
    .p2align	4
LBB0_16:                                ## %next.88
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_19
## %bb.17:                              ## %next.95
                                        ##   in Loop: Header=BB0_16 Depth=1
    cmpb	$0, 9(%r14)
    leaq	9(%r14), %r14
    jne	LBB0_16
## %bb.18:
    xorl	%eax, %eax
    jmp	LBB0_11
LBB0_19:                                ## %bb.memory_found
    movzbl	8(%r14), %ebx
    jmp	LBB0_10
LBB0_20:                                ## %bb.narrow_unsigned
    cmpq	$6, %r13
    movl	$256, %ebx                      ## imm = 0x100
    jmp	LBB0_9
    .cfi_endproc
                                        ## -- End function
    .globl	_scalar_has_wide_words          ## -- Begin function scalar_has_wide_words
    .p2align	4
_scalar_has_wide_words:                 ## @scalar_has_wide_words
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
    testq	%rdi, %rdi
    je	LBB1_1
## %bb.2:                               ## %bb.next.preheader
    movq	%rdi, %r14
    leaq	_scalar_wide_targets(%rip), %r15
    xorl	%ebx, %ebx
    movq	%r15, %r13
    jmp	LBB1_3
    .p2align	4
LBB1_6:                                 ## %bb.advance
                                        ##   in Loop: Header=BB1_3 Depth=1
    leaq	1(%r13,%r12), %r15
    cmpb	$0, 1(%r13,%r12)
    movq	%r15, %r13
    je	LBB1_7
LBB1_3:                                 ## %next.115
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	_strlen
    movq	%rax, %r12
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB1_6
## %bb.4:                               ## %next.127
                                        ##   in Loop: Header=BB1_3 Depth=1
    cmpb	$45, (%r14,%r12)
    jne	LBB1_6
## %bb.5:
    movl	$1, %ebx
    jmp	LBB1_7
LBB1_1:
    xorl	%ebx, %ebx
LBB1_7:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_scalar_soft_divide             ## -- Begin function scalar_soft_divide
    .p2align	4
_scalar_soft_divide:                    ## @scalar_soft_divide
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    testb	$1, %r14b
    leaq	_ir_div_signed_inputs(%rip), %rax
    leaq	_ir_div_unsigned_inputs(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_ir_div_software(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_ir_div_soft_magnitude(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$5, %r14
    leaq	_ir_div_soft_remainder(%rip), %rcx
    leaq	_ir_div_soft_quotient(%rip), %rsi
    cmovaeq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    testb	$1, %r14b
    jne	LBB2_1
## %bb.3:                               ## %bb.apply_sign
    cmpq	$5, %r14
    leaq	_ir_div_soft_rem_sign(%rip), %rcx
    leaq	_ir_div_soft_quot_sign(%rip), %rsi
    cmovaeq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_ir_div_soft_sign_result(%rip), %rsi
    jmp	LBB2_2
LBB2_1:                                 ## %next.196
    leaq	_ir_div_soft_result(%rip), %rsi
LBB2_2:                                 ## %next.196
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_scalar_soft_mulhi              ## -- Begin function scalar_soft_mulhi
    .p2align	4
_scalar_soft_mulhi:                     ## @scalar_soft_mulhi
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
    movq	%rdx, %r14
    movq	%rsi, %rbx
    leaq	_ir_mulhi_software(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$7, %r14
    leaq	_ir_mulhi_lzero(%rip), %rcx
    leaq	_ir_mulhi_lsign(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$8, %r14
    leaq	_ir_mulhi_rsign(%rip), %rcx
    leaq	_ir_mulhi_rzero(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_ir_mulhi_result(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_scalar               ## -- Begin function asmx_emit_scalar
    .p2align	4
_asmx_emit_scalar:                      ## @asmx_emit_scalar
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
    movl	$1, %eax
    cmpq	$4, %rsi
    jb	LBB4_46
## %bb.1:                               ## %next.297
    movq	%r9, %r14
    movq	16(%rdi), %r9
    cmpb	$44, (%r9)
    jne	LBB4_46
## %bb.2:                               ## %next.305
    leaq	96(%rcx), %r10
    leaq	128(%rcx), %rbx
    movq	8(%rdx), %r9
    cmpq	$4, %rsi
    je	LBB4_14
## %bb.3:                               ## %next.305
    leaq	32(%rcx), %rbp
    cmpq	$8, %rsi
    je	LBB4_9
## %bb.4:                               ## %next.305
    cmpq	$6, %rsi
    jne	LBB4_46
## %bb.5:                               ## %bb.binary
    movq	32(%rdi), %rsi
    cmpb	$44, (%rsi)
    jne	LBB4_46
## %bb.6:                               ## %next.323
    movq	%r9, 40(%rsp)                   ## 8-byte Spill
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	%rcx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rdi, %r15
    movq	(%rdi), %rdi
    movq	%r10, (%rsp)                    ## 8-byte Spill
    movq	%r10, %rsi
    callq	_scalar_instruction
    testq	%rax, %rax
    je	LBB4_24
## %bb.7:                               ## %next.332
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	96(%rsi), %r12
    movq	104(%rsi), %rbx
    xorl	%eax, %eax
    testb	$64, %bl
    sete	%al
    shll	$4, %eax
    movq	8(%r15,%rax), %rdi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.31:                              ## %next.354
    movq	%r12, 24(%rsp)                  ## 8-byte Spill
    xorl	%eax, %eax
    testb	$64, %bl
    sete	%al
    shll	$4, %eax
    movq	24(%rax,%r15), %rdi
    movq	%rbp, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.36:                              ## %next.368
    movq	16(%r13), %rdx
    leaq	1(%rdx), %rcx
    movq	%rcx, 16(%r13)
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	%rdx, 96(%rax)
    movq	%rax, 104(%rax)
    movq	%rbp, 112(%rax)
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 120(%rax)
    testb	$80, %bl
    movq	%rbx, %rax
    je	LBB4_41
## %bb.37:                              ## %bb.address
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    leaq	_ir_scalar_address(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	(%rsp), %rbp                    ## 8-byte Reload
    movq	%rbp, %rdx
    movq	%rax, %rbx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rcx
    movl	%ecx, %r14d
    andl	$15, %r14d
    testb	$64, %cl
    jne	LBB4_45
## %bb.38:                              ## %next.602
    andl	$32, %ecx
    movq	%rax, %rdi
    movq	%rbp, %rsi
    movq	%r14, %rdx
    movq	24(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_render_load
    jmp	LBB4_27
LBB4_9:                                 ## %bb.selection
    movq	%r10, (%rsp)                    ## 8-byte Spill
    movq	%r9, 40(%rsp)                   ## 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rdi, %r15
    movq	(%rdi), %rdi
    leaq	_scalar_select(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_24
## %bb.10:                              ## %next.756
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    movl	$1, %eax
    jne	LBB4_46
## %bb.11:                              ## %next.764
    movq	%r15, %rcx
    movq	48(%r15), %rsi
    cmpb	$44, (%rsi)
    jne	LBB4_46
## %bb.12:                              ## %next.772
    movq	%r13, %rdx
    movq	24(%rcx), %rdi
    movq	%r14, %rsi
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.33:                              ## %next.785
    movq	40(%r15), %rdi
    movq	%rbp, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.39:                              ## %next.798
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    leaq	64(%r14), %rbx
    movq	56(%r15), %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.47:                              ## %next.813
    movq	16(%r13), %rcx
    leaq	1(%rcx), %rdx
    movq	%rdx, 16(%r13)
    movq	%rcx, 96(%r14)
    movq	%r14, 104(%r14)
    movq	%rbp, 112(%r14)
    movq	%rbx, 120(%r14)
    leaq	_ir_scalar_select(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	(%rsp), %rdx                    ## 8-byte Reload
LBB4_48:                                ## %bb.assign
    xorl	%ecx, %ecx
    jmp	LBB4_26
LBB4_14:                                ## %bb.move
    movq	%r10, (%rsp)                    ## 8-byte Spill
    movq	%r9, 40(%rsp)                   ## 8-byte Spill
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	%r8, 8(%rsp)                    ## 8-byte Spill
    movq	%rdi, %r15
    movq	(%rdi), %rbx
    leaq	_scalar_move(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_18
## %bb.15:                              ## %bb.direct_move
    movq	24(%r15), %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_24
## %bb.22:                              ## %next.722
    movq	8(%r15), %rbx
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB4_46
## %bb.23:                              ## %next.733
    movq	%r14, 104(%r14)
    leaq	_ir_scalar_move(%rip), %rsi
    movq	16(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rdi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_render
    jmp	LBB4_30
LBB4_18:                                ## %next.651
    leaq	_scalar_move32(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rbp
    testq	%rax, %rax
    jne	LBB4_20
## %bb.19:                              ## %next.659
    leaq	_scalar_move32s(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_24
LBB4_20:                                ## %bb.narrow_move
    movq	24(%r15), %rdi
    movq	%r14, %rsi
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    je	LBB4_25
LBB4_24:
    movl	$1, %eax
LBB4_46:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_25:                                ## %next.680
    movq	16(%r13), %rcx
    leaq	1(%rcx), %rdx
    testq	%rbp, %rbp
    movq	%rdx, 16(%r13)
    movq	%rcx, 96(%r14)
    movq	%r14, 104(%r14)
    leaq	_ir_sign_extend(%rip), %rax
    leaq	_ir_zero_extend(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	_ir_narrow_move(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	(%rsp), %rdx                    ## 8-byte Reload
LBB4_26:                                ## %bb.assign
    callq	_asmx_render
LBB4_27:                                ## %bb.assign
    movq	%rax, %r14
    movq	8(%r15), %rbx
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB4_46
## %bb.28:                              ## %next.852
    leaq	_ir_scalar_assign(%rip), %rsi
    movq	%r14, %rdi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_render
LBB4_29:                                ## %bb.write
    movq	16(%rsp), %r14                  ## 8-byte Reload
LBB4_30:                                ## %bb.write
    movq	%r14, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	LBB4_46
LBB4_41:                                ## %next.391
    testl	$256, %eax                      ## imm = 0x100
    movq	(%rsp), %rdx                    ## 8-byte Reload
    jne	LBB4_49
## %bb.42:                              ## %next.395
    cmpq	$6, %rax
    movq	16(%rsp), %rbx                  ## 8-byte Reload
    jbe	LBB4_51
## %bb.43:                              ## %bb.mulhi
    movq	%rax, %rbp
    movq	%r14, %rdi
    callq	_scalar_has_wide_words
    testq	%rax, %rax
    je	LBB4_57
## %bb.44:                              ## %next.505
    movq	%rbp, %r14
    cmpq	$7, %rbp
    movq	%rbx, %rdi
    leaq	_ir_zero_extend(%rip), %rbx
    leaq	_ir_sign_extend(%rip), %r12
    movq	%r12, %rcx
    cmoveq	%rbx, %rcx
    leaq	_ir_mulhi_left(%rip), %rsi
    movq	(%rsp), %rbp                    ## 8-byte Reload
    movq	%rbp, %rdx
    callq	_asmx_render
    cmpq	$8, %r14
    cmoveq	%r12, %rbx
    leaq	_ir_mulhi_right(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    jmp	LBB4_26
LBB4_45:                                ## %bb.write_memory
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    addq	$64, %rsi
    movq	40(%r15), %rdi
    movq	%rsi, %rbp
    movq	%r13, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    movl	$1, %eax
    jne	LBB4_46
## %bb.50:                              ## %next.630
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	(%rsp), %rsi                    ## 8-byte Reload
    movq	%r14, %rdx
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    movq	%rbp, %r8
    callq	_asmx_render_store
    jmp	LBB4_29
LBB4_49:                                ## %bb.narrow_alu
    leaq	_ir_narrow_inputs(%rip), %rsi
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%rax, %r14
    xorl	%ecx, %ecx
    movq	%rdx, %rbx
    callq	_asmx_render
    testb	$1, %r14b
    leaq	_ir_narrow_plain(%rip), %rcx
    leaq	_ir_narrow_shift(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    testl	$512, %r14d                     ## imm = 0x200
    leaq	_ir_zero_extend(%rip), %rdx
    leaq	_ir_sign_extend(%rip), %rcx
    cmoveq	%rdx, %rcx
    leaq	_ir_narrow_extend(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    jmp	LBB4_26
LBB4_51:                                ## %next.399
    cmpq	$2, %rax
    jbe	LBB4_54
## %bb.52:                              ## %bb.divide
    movq	%rax, %rbp
    leaq	_ir_div_zero(%rip), %rsi
    movq	%rbx, %rdi
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rbx
    movq	%r14, %rdi
    callq	_scalar_has_wide_words
    testq	%rax, %rax
    je	LBB4_58
## %bb.53:                              ## %next.429
    testb	$1, %bpl
    leaq	_ir_div_signed(%rip), %rax
    leaq	_ir_div_unsigned(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_ir_div_operation(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$4, %rbp
    leaq	_ir_div_negate(%rip), %rcx
    leaq	_ir_div_word(%rip), %rdx
    cmoveq	%rcx, %rdx
    leaq	_ir_div_remainder(%rip), %rsi
    cmovbeq	%rdx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    jmp	LBB4_48
LBB4_54:                                ## %next.403
    testq	%rax, %rax
    je	LBB4_59
## %bb.55:                              ## %next.403
    cmpq	$2, %rax
    jne	LBB4_60
## %bb.56:                              ## %bb.compare
    leaq	_ir_compare(%rip), %rsi
    movq	%rbx, %rdi
    jmp	LBB4_48
LBB4_57:                                ## %bb.soft_mulhi
    movq	%rbx, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    movq	%rbp, %rdx
    callq	_scalar_soft_mulhi
    jmp	LBB4_27
LBB4_58:                                ## %bb.soft_divide
    movq	%rbx, %rdi
    movq	(%rsp), %r14                    ## 8-byte Reload
    movq	%r14, %rsi
    movq	%rbp, %rdx
    callq	_scalar_soft_divide
    cmpq	$5, %rbp
    leaq	_ir_div_remainder(%rip), %rcx
    leaq	_ir_div_word(%rip), %rsi
    cmovaeq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    jmp	LBB4_48
LBB4_59:
    leaq	_ir_scalar(%rip), %rsi
    movq	%rbx, %rdi
    jmp	LBB4_48
LBB4_60:                                ## %next.403
    leaq	_ir_shift(%rip), %rsi
    movq	%rbx, %rdi
    jmp	LBB4_48
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_address              ## -- Begin function asmx_emit_address
    .p2align	4
_asmx_emit_address:                     ## @asmx_emit_address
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
    movl	$1, %ebx
    movq	%rsi, %rax
    orq	$2, %rax
    cmpq	$6, %rax
    jne	LBB5_16
## %bb.1:                               ## %next.887
    movq	16(%rdi), %rax
    cmpb	$44, (%rax)
    jne	LBB5_16
## %bb.2:                               ## %next.895
    movq	%r9, %r12
    movq	%rdx, %r14
    movq	%rsi, %rbp
    movq	%rcx, %r15
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    leaq	104(%rdx), %rsi
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    movq	24(%rdi), %r13
    movq	%r13, %rdi
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB5_3
## %bb.6:                               ## %bb.known
    movl	$4294967294, %ecx               ## imm = 0xFFFFFFFE
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    xorl	%edx, %edx
    cmpq	%rcx, %rax
    sete	%dl
    cmpq	%rdx, %r12
    jne	LBB5_16
## %bb.7:                               ## %next.932
    cmpq	$6, %rbp
    jne	LBB5_5
## %bb.8:                               ## %next.934
    cmpl	%ecx, %eax
    movq	8(%rsp), %rax                   ## 8-byte Reload
    jb	LBB5_16
## %bb.9:                               ## %next.938
    movq	%r15, %rsi
    movq	32(%rax), %rcx
    movzbl	(%rcx), %ebp
    cmpl	$45, %ebp
    je	LBB5_11
## %bb.10:                              ## %next.938
    cmpl	$43, %ebp
    jne	LBB5_16
LBB5_11:                                ## %next.951
    cmpb	$0, 1(%rcx)
    jne	LBB5_16
## %bb.12:                              ## %next.955
    movq	40(%rax), %rdi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_16
## %bb.13:                              ## %next.964
    movq	%r15, %rcx
    movq	(%r15), %rdx
    movq	%rdx, %rax
    negq	%rax
    cmpb	$45, %bpl
    cmovneq	%rdx, %rax
    jmp	LBB5_14
LBB5_3:                                 ## %next.906
    cmpq	$6, %rbp
    sete	%al
    testq	%r12, %r12
    setne	%cl
    orb	%al, %cl
    jne	LBB5_16
## %bb.4:                               ## %next.910
    leaq	112(%r14), %rsi
    movq	%r13, %rdi
    callq	_asmx_find_contract
    testq	%rax, %rax
    je	LBB5_16
LBB5_5:
    xorl	%eax, %eax
    movq	%r15, %rcx
LBB5_14:                                ## %bb.emit
    leaq	96(%rcx), %r15
    leaq	128(%rcx), %rbp
    movq	16(%r14), %rdx
    leaq	1(%rdx), %rsi
    movq	%rsi, 16(%r14)
    movq	%rdx, 96(%rcx)
    movq	%rax, 104(%rcx)
    testq	%r12, %r12
    leaq	_ir_symbol_address(%rip), %rax
    leaq	_ir_tls_address(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rbp, %rdi
    movq	%r15, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movq	%rax, %r13
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	8(%rax), %r12
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    je	LBB5_16
## %bb.15:                              ## %next.1015
    leaq	_ir_scalar_assign(%rip), %rsi
    movq	%r13, %rdi
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	8(%r14), %rsi
    movq	%rbp, %rdi
    callq	_fputs
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
LBB5_16:                                ## %common.ret
    movl	%ebx, %eax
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
    .globl	_asmx_emit_scalar_return        ## -- Begin function asmx_emit_scalar_return
    .p2align	4
_asmx_emit_scalar_return:               ## @asmx_emit_scalar_return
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
    movq	8(%rcx), %rbx
    movl	$1, %eax
    cmpq	$6, %rdx
    jne	LBB6_1
## %bb.6:                               ## %bb.void_value
    cmpq	$1, %rsi
    jne	LBB6_9
## %bb.7:
    leaq	_ir_return_void(%rip), %rdi
LBB6_8:                                 ## %bb.write_return
    movq	%rbx, %rsi
    callq	_fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	LBB6_9
LBB6_1:                                 ## %next.1049
    cmpq	$2, %rsi
    jne	LBB6_9
## %bb.2:                               ## %next.1053
    movq	%rdx, %r14
    movq	8(%rdi), %rdi
    movq	%r8, %r15
    movq	%r8, %rsi
    movq	%rcx, %r12
    movq	%rcx, %rdx
    movq	%r9, %rcx
    callq	_asmx_read_operand
    testl	%eax, %eax
    je	LBB6_4
## %bb.3:
    movl	$1, %eax
LBB6_9:                                 ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB6_4:                                 ## %next.1066
    movq	16(%r12), %r8
    leaq	1(%r8), %rax
    movq	%rax, 16(%r12)
    movq	%r15, %rcx
    addq	$96, %r15
    leaq	128(%rcx), %rdi
    movl	$1, %r9d
    movq	%rdi, %r13
    movq	%r15, %rsi
    movq	%r14, %rdx
    callq	_asmx_render_cast
    movq	%rax, %r12
    testq	%rax, %rax
    movl	$1, %eax
    je	LBB6_9
## %bb.5:                               ## %next.1091
    movq	%r14, %rdi
    callq	_asmx_llvm_type
    leaq	_ir_return_value(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%r13, %rdi
    jmp	LBB6_8
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_scalar_operations              ## @scalar_operations
_scalar_operations:
    .asciz	"add\000\000\000\000\000sub\000\000\000\000\000mul\000\000\000\000\000and\000\000\000\000\000or\000\000\000\000\000\000xor\000\000\000\000\000shl\000\000\000\000\000lshr\000\000\000\000ashr\000\000\000\000eq\000\000\000\000\000\000ne\000\000\000\000\000\000slt\000\000\000\000\000sle\000\000\000\000\000sgt\000\000\000\000\000sge\000\000\000\000\000ult\000\000\000\000\000ule\000\000\000\000\000ugt\000\000\000\000\000uge\000\000\000\000\000"

    .globl	_scalar_memory_operations       ## @scalar_memory_operations
_scalar_memory_operations:
    .asciz	"load8\000\000\000\021load8s\000\0001load16\000\000\022load16s\0002load32\000\000\024load32s\0004load64\000\000\030store8\000\000Astore16\000Bstore32\000Dstore64\000H"

    .globl	_scalar_narrow                  ## @scalar_narrow
_scalar_narrow:
    .asciz	"32"

    .globl	_scalar_narrow_signed           ## @scalar_narrow_signed
_scalar_narrow_signed:
    .asciz	"32s"

    .globl	_scalar_wide_arithmetic         ## @scalar_wide_arithmetic
_scalar_wide_arithmetic:
    .asciz	"udiv\000\000\000\000sdiv\000\000\000\000urem\000\000\000\000srem\000\000\000\000umulhi\000\000smulhi\000\000sumulhi\000"

    .globl	_scalar_wide_targets            ## @scalar_wide_targets
_scalar_wide_targets:
    .asciz	"x86_64\000aarch64\000aarch64_be\000arm64\000riscv64\000powerpc64\000powerpc64le\000loongarch64\000mips64\000mips64el\000s390x\000"

    .globl	_ir_zero_extend                 ## @ir_zero_extend
_ir_zero_extend:
    .asciz	"zext"

    .globl	_ir_sign_extend                 ## @ir_sign_extend
_ir_sign_extend:
    .asciz	"sext"

    .globl	_ir_scalar                      ## @ir_scalar
_ir_scalar:
    .asciz	"  %r.#0 = #d i64 #b, #c\n"

    .globl	_ir_shift                       ## @ir_shift
_ir_shift:
    .asciz	"  %s.#0 = and i64 #c, 63\n  %r.#0 = #d i64 #b, %s.#0\n"

    .globl	_ir_compare                     ## @ir_compare
_ir_compare:
    .asciz	"  %c.#0 = icmp #d i64 #b, #c\n  %r.#0 = zext i1 %c.#0 to i64\n"

    .globl	_ir_narrow_inputs               ## @ir_narrow_inputs
_ir_narrow_inputs:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %right.#0 = trunc i64 #c to i32\n"

    .globl	_ir_narrow_plain                ## @ir_narrow_plain
_ir_narrow_plain:
    .asciz	"  %narrow.#0 = #d i32 %left.#0, %right.#0\n"

    .globl	_ir_narrow_shift                ## @ir_narrow_shift
_ir_narrow_shift:
    .asciz	"  %amount.#0 = and i32 %right.#0, 31\n  %narrow.#0 = #d i32 %left.#0, %amount.#0\n"

    .globl	_ir_narrow_extend               ## @ir_narrow_extend
_ir_narrow_extend:
    .asciz	"  %r.#0 = #s i32 %narrow.#0 to i64\n"

    .globl	_ir_scalar_address              ## @ir_scalar_address
_ir_scalar_address:
    .asciz	"  %addr.#0 = add i64 #b, #c\n  %ptr.#0 = inttoptr i64 %addr.#0 to ptr\n"

    .globl	_ir_scalar_assign               ## @ir_scalar_assign
_ir_scalar_assign:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

    .globl	_ir_div_zero                    ## @ir_div_zero
_ir_div_zero:
    .asciz	"  %divzero.#0 = icmp eq i64 #c, 0\n"

    .globl	_ir_div_signed                  ## @ir_div_signed
_ir_div_signed:
    .asciz	"  %divneg.#0 = icmp eq i64 #c, -1\n  %divunsafe.#0 = or i1 %divzero.#0, %divneg.#0\n  %divisor.#0 = select i1 %divunsafe.#0, i64 1, i64 #c\n"

    .globl	_ir_div_unsigned                ## @ir_div_unsigned
_ir_div_unsigned:
    .asciz	"  %divisor.#0 = select i1 %divzero.#0, i64 1, i64 #c\n"

    .globl	_ir_div_operation               ## @ir_div_operation
_ir_div_operation:
    .asciz	"  %divval.#0 = #d i64 #b, %divisor.#0\n"

    .globl	_ir_div_negate                  ## @ir_div_negate
_ir_div_negate:
    .asciz	"  %divminus.#0 = sub i64 0, %divval.#0\n  %divresult.#0 = select i1 %divneg.#0, i64 %divminus.#0, i64 %divval.#0\n  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divresult.#0\n"

    .globl	_ir_div_word                    ## @ir_div_word
_ir_div_word:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 -1, i64 %divval.#0\n"

    .globl	_ir_div_remainder               ## @ir_div_remainder
_ir_div_remainder:
    .asciz	"  %r.#0 = select i1 %divzero.#0, i64 #b, i64 %divval.#0\n"

    .globl	_ir_mulhi_left                  ## @ir_mulhi_left
_ir_mulhi_left:
    .asciz	"  %mulleft.#0 = #s i64 #b to i128\n"

    .globl	_ir_mulhi_right                 ## @ir_mulhi_right
_ir_mulhi_right:
    .asciz	"  %mulright.#0 = #s i64 #c to i128\n  %product.#0 = mul i128 %mulleft.#0, %mulright.#0\n  %upper.#0 = lshr i128 %product.#0, 64\n  %r.#0 = trunc i128 %upper.#0 to i64\n"

    .globl	_ir_div_unsigned_inputs         ## @ir_div_unsigned_inputs
_ir_div_unsigned_inputs:
    .asciz	"  %dividend.#0 = add i64 #b, 0\n  %divisor.#0 = add i64 #c, 0\n"

    .globl	_ir_div_signed_inputs           ## @ir_div_signed_inputs
_ir_div_signed_inputs:
    .asciz	"  %lsign.#0 = ashr i64 #b, 63\n  %rsign.#0 = ashr i64 #c, 63\n  %lflip.#0 = xor i64 #b, %lsign.#0\n  %rflip.#0 = xor i64 #c, %rsign.#0\n  %dividend.#0 = sub i64 %lflip.#0, %lsign.#0\n  %divisor.#0 = sub i64 %rflip.#0, %rsign.#0\n"

    .globl	_ir_div_software                ## @ir_div_software
_ir_div_software:
    .asciz	"  br label %div_entry.#0\ndiv_entry.#0:\n  br label %div_loop.#0\ndiv_loop.#0:\n  %index.#0 = phi i64 [ 64, %div_entry.#0 ], [ %step.#0, %div_loop.#0 ]\n  %quot.#0 = phi i64 [ 0, %div_entry.#0 ], [ %quot_out.#0, %div_loop.#0 ]\n  %rem.#0 = phi i64 [ 0, %div_entry.#0 ], [ %rem_out.#0, %div_loop.#0 ]\n  %step.#0 = add i64 %index.#0, -1\n  %shifted.#0 = lshr i64 %dividend.#0, %step.#0\n  %digit.#0 = and i64 %shifted.#0, 1\n  %r_high.#0 = icmp slt i64 %rem.#0, 0\n  %r_shift.#0 = shl i64 %rem.#0, 1\n  %partial.#0 = or i64 %r_shift.#0, %digit.#0\n  %r_ge.#0 = icmp uge i64 %partial.#0, %divisor.#0\n  %take.#0 = or i1 %r_ge.#0, %r_high.#0\n  %diff.#0 = sub i64 %partial.#0, %divisor.#0\n  %rem_out.#0 = select i1 %take.#0, i64 %diff.#0, i64 %partial.#0\n  %q_digit.#0 = zext i1 %take.#0 to i64\n  %q_shift.#0 = shl i64 %quot.#0, 1\n  %quot_out.#0 = or i64 %q_shift.#0, %q_digit.#0\n  %last.#0 = icmp eq i64 %step.#0, 0\n  br i1 %last.#0, label %div_end.#0, label %div_loop.#0\ndiv_end.#0:\n"

    .globl	_ir_div_soft_quot_sign          ## @ir_div_soft_quot_sign
_ir_div_soft_quot_sign:
    .asciz	"\n  %result_sign.#0 = xor i64 %lsign.#0, %rsign.#0\n"

    .globl	_ir_div_soft_rem_sign           ## @ir_div_soft_rem_sign
_ir_div_soft_rem_sign:
    .asciz	"\n  %result_sign.#0 = add i64 %lsign.#0, 0\n"

    .globl	_ir_div_soft_quotient           ## @ir_div_soft_quotient
_ir_div_soft_quotient:
    .asciz	"%quot_out.#0"

    .globl	_ir_div_soft_remainder          ## @ir_div_soft_remainder
_ir_div_soft_remainder:
    .asciz	"%rem_out.#0"

    .globl	_ir_div_soft_sign_result        ## @ir_div_soft_sign_result
_ir_div_soft_sign_result:
    .asciz	"  %sign_flip.#0 = xor i64 %div_unsigned.#0, %result_sign.#0\n  %divval.#0 = sub i64 %sign_flip.#0, %result_sign.#0\n"

    .globl	_ir_div_soft_result             ## @ir_div_soft_result
_ir_div_soft_result:
    .asciz	"\n  %divval.#0 = add i64 %div_unsigned.#0, 0\n"

    .globl	_ir_div_soft_magnitude          ## @ir_div_soft_magnitude
_ir_div_soft_magnitude:
    .asciz	"  %div_unsigned.#0 = add i64 0, "

    .globl	_ir_mulhi_software              ## @ir_mulhi_software
_ir_mulhi_software:
    .asciz	"  %alow.#0 = and i64 #b, 4294967295\n  %ahigh.#0 = lshr i64 #b, 32\n  %blow.#0 = and i64 #c, 4294967295\n  %bhigh.#0 = lshr i64 #c, 32\n  %p_low.#0 = mul i64 %alow.#0, %blow.#0\n  %p_carry.#0 = lshr i64 %p_low.#0, 32\n  %p_mid.#0 = mul i64 %ahigh.#0, %blow.#0\n  %middle.#0 = add i64 %p_mid.#0, %p_carry.#0\n  %mid_lo.#0 = and i64 %middle.#0, 4294967295\n  %mid_hi.#0 = lshr i64 %middle.#0, 32\n  %p_cross.#0 = mul i64 %alow.#0, %bhigh.#0\n  %cross.#0 = add i64 %p_cross.#0, %mid_lo.#0\n  %cross_hi.#0 = lshr i64 %cross.#0, 32\n  %p_hi.#0 = mul i64 %ahigh.#0, %bhigh.#0\n  %p_upper.#0 = add i64 %p_hi.#0, %mid_hi.#0\n  %mul_unsigned.#0 = add i64 %p_upper.#0, %cross_hi.#0\n"

    .globl	_ir_mulhi_lsign                 ## @ir_mulhi_lsign
_ir_mulhi_lsign:
    .asciz	"  %mul_lmask.#0 = ashr i64 #b, 63\n  %mul_lcorrect.#0 = and i64 %mul_lmask.#0, #c\n"

    .globl	_ir_mulhi_lzero                 ## @ir_mulhi_lzero
_ir_mulhi_lzero:
    .asciz	"  %mul_lcorrect.#0 = add i64 0, 0\n"

    .globl	_ir_mulhi_rsign                 ## @ir_mulhi_rsign
_ir_mulhi_rsign:
    .asciz	"  %mul_rmask.#0 = ashr i64 #c, 63\n  %mul_rcorrect.#0 = and i64 %mul_rmask.#0, #b\n"

    .globl	_ir_mulhi_rzero                 ## @ir_mulhi_rzero
_ir_mulhi_rzero:
    .asciz	"  %mul_rcorrect.#0 = add i64 0, 0\n"

    .globl	_ir_mulhi_result                ## @ir_mulhi_result
_ir_mulhi_result:
    .asciz	"  %mul_partial.#0 = sub i64 %mul_unsigned.#0, %mul_lcorrect.#0\n  %r.#0 = sub i64 %mul_partial.#0, %mul_rcorrect.#0\n"

    .globl	_scalar_move                    ## @scalar_move
_scalar_move:
    .asciz	"mov"

    .globl	_scalar_move32                  ## @scalar_move32
_scalar_move32:
    .asciz	"mov32"

    .globl	_scalar_move32s                 ## @scalar_move32s
_scalar_move32s:
    .asciz	"mov32s"

    .globl	_scalar_select                  ## @scalar_select
_scalar_select:
    .asciz	"select"

    .globl	_ir_scalar_move                 ## @ir_scalar_move
_ir_scalar_move:
    .asciz	"  store i64 #b, ptr %v.#s\n"

    .globl	_ir_narrow_move                 ## @ir_narrow_move
_ir_narrow_move:
    .asciz	"  %left.#0 = trunc i64 #b to i32\n  %r.#0 = #s i32 %left.#0 to i64\n"

    .globl	_ir_scalar_select               ## @ir_scalar_select
_ir_scalar_select:
    .asciz	"  %cond.#0 = icmp ne i64 #b, 0\n  %r.#0 = select i1 %cond.#0, i64 #c, i64 #d\n"

    .globl	_ir_symbol_address              ## @ir_symbol_address
_ir_symbol_address:
    .asciz	"  %base.#0 = ptrtoint ptr @#s to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	_ir_tls_address                 ## @ir_tls_address
_ir_tls_address:
    .asciz	"  %tls.#0 = call ptr @llvm.threadlocal.address.p0(ptr @#s)\n  %base.#0 = ptrtoint ptr %tls.#0 to i64\n  %r.#0 = add i64 %base.#0, #1\n"

    .globl	_ir_return_value                ## @ir_return_value
_ir_return_value:
    .asciz	"  ret #s %out.#0\n"

    .globl	_ir_return_void                 ## @ir_return_void
_ir_return_void:
    .asciz	"  ret void\n"

.subsections_via_symbols
