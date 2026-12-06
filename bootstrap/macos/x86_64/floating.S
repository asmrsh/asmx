    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_floating_record                ## -- Begin function floating_record
    .p2align	4
_floating_record:                       ## @floating_record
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
    leaq	_floating_operations(%rip), %rbx
    xorl	%r12d, %r12d
    movq	%rbx, %r14
    jmp	LBB0_1
    .p2align	4
LBB0_11:                                ## %bb.advance
                                        ##   in Loop: Header=BB0_1 Depth=1
    leaq	6(%r14), %rbx
    incq	%r12
    cmpb	$0, 6(%r14)
    movq	%rbx, %r14
    je	LBB0_8
LBB0_1:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    callq	_strlen
    movq	%rax, %r13
    leaq	1(%r14,%rax), %rbp
    addq	%rax, %r14
    movq	%rbp, %rdi
    callq	_strlen
    leaq	1(%rax,%r14), %r14
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB0_11
## %bb.2:                               ## %next.31
                                        ##   in Loop: Header=BB0_1 Depth=1
    addq	%r15, %r13
    movq	%r13, %rdi
    leaq	_floating_suffix32(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_3
## %bb.4:                               ## %next.42
                                        ##   in Loop: Header=BB0_1 Depth=1
    movq	%r13, %rdi
    leaq	_floating_suffix64(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_11
## %bb.5:
    movl	$5, %eax
    jmp	LBB0_6
LBB0_3:
    movl	$4, %eax
LBB0_6:                                 ## %bb.matched
    movzbl	5(%r14), %ecx
    testq	%rcx, %rcx
    je	LBB0_10
## %bb.7:                               ## %bb.matched
    cmpl	%ecx, %eax
    je	LBB0_10
LBB0_8:
    xorl	%r14d, %r14d
    jmp	LBB0_9
LBB0_10:                                ## %bb.write
    incq	%r14
    movq	(%rsp), %rcx                    ## 8-byte Reload
    movq	%rbp, (%rcx)
    movq	%rax, 8(%rcx)
    movq	%r12, 16(%rcx)
LBB0_9:                                 ## %common.ret
    movq	%r14, %rax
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
    .globl	_floating_type                  ## -- Begin function floating_type
    .p2align	4
_floating_type:                         ## @floating_type
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    testq	%rdi, %rdi
    cmovneq	%rdi, %rax
    retq
                                        ## -- End function
    .globl	_floating_suffix                ## -- Begin function floating_suffix
    .p2align	4
_floating_suffix:                       ## @floating_suffix
## %bb.0:                               ## %entry
    cmpq	$4, %rdi
    leaq	_floating_ir32(%rip), %rcx
    leaq	_floating_ir64(%rip), %rax
    cmoveq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_emit_float                ## -- Begin function asmx_emit_float
    .p2align	4
_asmx_emit_float:                       ## @asmx_emit_float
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
    subq	$168, %rsp
    .cfi_def_cfa_offset 224
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %r13
    movq	%r8, 72(%rsp)                   ## 8-byte Spill
    movq	%rdx, %rbx
    movq	%rsi, %r12
    movq	%rdi, %r14
    movq	%rcx, 40(%rsp)                  ## 8-byte Spill
    leaq	64(%rcx), %rsi
    movq	(%rdi), %rdi
    callq	_floating_record
    testq	%rax, %rax
    je	LBB3_9
## %bb.1:                               ## %next.116
    movzbl	2(%rax), %r15d
    leaq	2(%r15,%r15), %rdx
    movl	$1, %ecx
    cmpq	%rdx, %r12
    jne	LBB3_25
## %bb.2:                               ## %next.139
    movq	%r13, 128(%rsp)                 ## 8-byte Spill
    movq	%r14, 32(%rsp)                  ## 8-byte Spill
    movq	%rbx, 16(%rsp)                  ## 8-byte Spill
    movq	40(%rsp), %rbp                  ## 8-byte Reload
    leaq	96(%rbp), %r13
    movq	64(%rbp), %rcx
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    movq	72(%rbp), %rdx
    movq	80(%rbp), %rcx
    movq	%rcx, 112(%rsp)                 ## 8-byte Spill
    movzbl	3(%rax), %ecx
    movb	%cl, 15(%rsp)                   ## 1-byte Spill
    movzbl	(%rax), %edi
    testq	%rdi, %rdi
    cmoveq	%rdx, %rdi
    movzbl	1(%rax), %eax
    testq	%rax, %rax
    movq	%rdx, 120(%rsp)                 ## 8-byte Spill
    cmoveq	%rdx, %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    movq	%rdi, 80(%rsp)                  ## 8-byte Spill
    callq	_asmx_llvm_type
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    movq	%r13, 136(%rsp)                 ## 8-byte Spill
    movq	%r15, 64(%rsp)                  ## 8-byte Spill
    testq	%r15, %r15
    je	LBB3_7
## %bb.3:                               ## %next.158.preheader
    leaq	32(%rbp), %rbx
    movq	32(%rsp), %rax                  ## 8-byte Reload
    leaq	16(%rax), %r14
    movq	64(%rsp), %r15                  ## 8-byte Reload
    leaq	96(%rbp), %r13
    movq	16(%rsp), %r12                  ## 8-byte Reload
    .p2align	4
LBB3_4:                                 ## %next.158
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB3_24
## %bb.5:                               ## %next.171
                                        ##   in Loop: Header=BB3_4 Depth=1
    movq	8(%r14), %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	72(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB3_24
## %bb.6:                               ## %next.184
                                        ##   in Loop: Header=BB3_4 Depth=1
    movq	16(%r12), %r8
    leaq	1(%r8), %rax
    movq	%rax, 16(%r12)
    movq	%r8, (%rbx)
    movl	$1, %r9d
    movq	%r13, %rdi
    leaq	64(%rbp), %rsi
    movq	80(%rsp), %rdx                  ## 8-byte Reload
    movq	%rbp, %rcx
    callq	_asmx_render_cast
    movq	%rax, %r13
    addq	$8, %rbx
    addq	$16, %r14
    decq	%r15
    jne	LBB3_4
LBB3_7:                                 ## %bb.instruction
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	16(%rcx), %rdx
    leaq	1(%rdx), %rax
    movq	16(%rcx), %xmm0                 ## xmm0 = mem[0],zero
    movq	%rax, 16(%rcx)
    leaq	64(%rbp), %r15
    movq	%rdx, (%r15)
    movzbl	15(%rsp), %ebx                  ## 1-byte Folded Reload
    cmpb	$2, %bl
    movq	%rdx, 104(%rsp)                 ## 8-byte Spill
    movdqa	%xmm0, 144(%rsp)                ## 16-byte Spill
    jne	LBB3_10
## %bb.8:                               ## %bb.call_intrinsic
    movq	120(%rsp), %r14                 ## 8-byte Reload
    movq	112(%rsp), %rax                 ## 8-byte Reload
    leal	(%r14,%rax,2), %ecx
    addb	$60, %cl
    movl	$1, %eax
                                        ## kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rax
    movq	128(%rsp), %rcx                 ## 8-byte Reload
    orq	%rax, (%rcx)
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_llvm_type
    cmpq	$4, %r14
    leaq	_floating_ir32(%rip), %rdx
    leaq	_floating_ir64(%rip), %rcx
    cmoveq	%rdx, %rcx
    movq	%rax, 72(%rbp)
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 80(%rbp)
    leaq	88(%rbp), %rax
    leaq	_floating_ir_call(%rip), %rsi
    jmp	LBB3_11
LBB3_9:
    movl	$2, %ecx
    jmp	LBB3_25
LBB3_24:
    movl	$1, %ecx
    jmp	LBB3_25
LBB3_10:                                ## %next.225
    leaq	80(%rbp), %rax
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 72(%rbp)
    leaq	_floating_ir_plain(%rip), %rsi
    movq	56(%rsp), %rcx                  ## 8-byte Reload
LBB3_11:                                ## %bb.parameters
    movq	%rcx, (%rax)
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	64(%rsp), %r14                  ## 8-byte Reload
    testq	%r14, %r14
    je	LBB3_15
## %bb.12:                              ## %bb.parameter_value.peel
    cmpb	$2, %bl
    leaq	_floating_ir_parameter(%rip), %rcx
    leaq	_floating_ir_operand(%rip), %r12
    cmoveq	%rcx, %r12
    movq	40(%rsp), %rbp                  ## 8-byte Reload
    movq	32(%rbp), %rcx
    movq	%rcx, 64(%rbp)
    movq	56(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbx, 72(%rbp)
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpl	$1, %r14d
    je	LBB3_15
## %bb.13:                              ## %bb.parameter_value.preheader
    movl	%ebx, %ecx
    shrl	$8, %ecx
    movl	%ebx, %edx
    shrl	$16, %edx
    movq	%rbx, %rsi
    shrq	$32, %rsi
    movq	%rbx, %rdi
    shrq	$40, %rdi
    movq	%rbx, %r8
    shrq	$48, %r8
    movq	%rbx, %r9
    shrq	$56, %r9
    movd	%ebx, %xmm0
    shrl	$24, %ebx
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %edx, %xmm0
    pinsrb	$3, %ebx, %xmm0
    pinsrb	$4, %esi, %xmm0
    pinsrb	$5, %edi, %xmm0
    pinsrb	$6, %r8d, %xmm0
    pinsrb	$7, %r9d, %xmm0
    movdqa	%xmm0, 80(%rsp)                 ## 16-byte Spill
    leaq	40(%rbp), %rbx
    decq	%r14
    leaq	_floating_ir_comma(%rip), %r13
    .p2align	4
LBB3_14:                                ## %bb.parameter_value
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    movq	%r13, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	(%rbx), %rcx
    movq	%rcx, 64(%rbp)
    movdqa	80(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 72(%rbp)
    movq	%rax, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    addq	$8, %rbx
    decq	%r14
    jne	LBB3_14
LBB3_15:                                ## %bb.close
    movzbl	15(%rsp), %ecx                  ## 1-byte Folded Reload
    cmpb	$1, %cl
    jne	LBB3_17
## %bb.16:                              ## %next.334
    movq	24(%rsp), %rbp                  ## 8-byte Reload
    movq	%rbp, %rdi
    movq	%rax, %r12
    callq	_asmx_llvm_type
    leaq	_floating_ir_conversion(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r12
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    jmp	LBB3_18
LBB3_17:                                ## %bb.complete
    cmpb	$2, %cl
    leaq	_floating_ir_close(%rip), %rcx
    leaq	_floating_ir_nl(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r12
    movq	32(%rsp), %rbx                  ## 8-byte Reload
    movq	24(%rsp), %rbp                  ## 8-byte Reload
LBB3_18:                                ## %bb.result_value
    movq	16(%rsp), %r14                  ## 8-byte Reload
    movaps	144(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, (%r15)
    cmpq	$7, %rbp
    jne	LBB3_20
## %bb.19:                              ## %bb.comparison
    leaq	_floating_ir_boolean(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB3_21
LBB3_20:                                ## %next.362
    leaq	_floating_ir_result(%rip), %rsi
    movq	40(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%r13, %rcx
    movq	104(%rsp), %r8                  ## 8-byte Reload
    xorl	%r9d, %r9d
    callq	_asmx_render_cast
LBB3_21:                                ## %bb.assign
    movq	%rax, %r12
    movq	8(%rbx), %r13
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	72(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    movl	$1, %ecx
    je	LBB3_25
## %bb.22:                              ## %next.403
    leaq	_floating_ir_store(%rip), %rsi
    movq	%r12, %rdi
    movq	%r15, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movq	8(%r14), %rsi
    movq	136(%rsp), %rdi                 ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
LBB3_25:                                ## %common.ret
    movl	%ecx, %eax
    addq	$168, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_declare_float             ## -- Begin function asmx_declare_float
    .p2align	4
_asmx_declare_float:                    ## @asmx_declare_float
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
    movq	%rdx, %rbx
    movq	%rsi, 40(%rsp)                  ## 8-byte Spill
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    leaq	_floating_operations(%rip), %r12
    movl	$2, 12(%rsp)                    ## 4-byte Folded Spill
    xorl	%r13d, %r13d
    jmp	LBB4_1
    .p2align	4
LBB4_10:                                ## %next.559
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	16(%rsp), %rax                  ## 8-byte Reload
    leaq	6(%rax), %r12
    movq	24(%rsp), %r13                  ## 8-byte Reload
    incq	%r13
    addl	$2, 12(%rsp)                    ## 4-byte Folded Spill
    cmpb	$0, 6(%rax)
    je	LBB4_11
LBB4_1:                                 ## %next.437
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB4_2 Depth 2
                                        ##       Child Loop BB4_6 Depth 3
    movq	%r12, %rdi
    callq	_strlen
    leaq	(%r12,%rax), %r14
    leaq	1(%r12,%rax), %r15
    movq	%r15, %rdi
    callq	_strlen
    leaq	1(%rax,%r14), %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%r13, 24(%rsp)                  ## 8-byte Spill
    leaq	(%r13,%r13), %rbp
    movl	%r15d, %eax
    shrl	$8, %eax
    movl	%r15d, %ecx
    shrl	$16, %ecx
    movq	%r15, %rdx
    shrq	$32, %rdx
    movq	%r15, %rsi
    shrq	$40, %rsi
    movq	%r15, %rdi
    shrq	$48, %rdi
    movq	%r15, %r8
    shrq	$56, %r8
    movd	%r15d, %xmm0
    shrl	$24, %r15d
    pinsrb	$1, %eax, %xmm0
    pinsrb	$2, %ecx, %xmm0
    pinsrb	$3, %r15d, %xmm0
    pinsrb	$4, %edx, %xmm0
    pinsrb	$5, %esi, %xmm0
    pinsrb	$6, %edi, %xmm0
    pinsrb	$7, %r8d, %xmm0
    movdqa	%xmm0, 48(%rsp)                 ## 16-byte Spill
    movl	$4, %eax
    movb	$1, %r15b
    jmp	LBB4_2
    .p2align	4
LBB4_7:                                 ## %bb.close
                                        ##   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rdi
    leaq	_floating_ir_close(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	96(%rbx), %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB4_8
LBB4_9:                                 ## %bb.next_precision
                                        ##   in Loop: Header=BB4_2 Depth=2
    incq	%rbp
    movl	$5, %eax
    xorl	%r15d, %r15d
    cmpl	%ebp, 12(%rsp)                  ## 4-byte Folded Reload
    je	LBB4_10
LBB4_2:                                 ## %bb.precision_entry
                                        ##   Parent Loop BB4_1 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB4_6 Depth 3
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    btq	%rbp, %rcx
    jae	LBB4_9
## %bb.3:                               ## %next.462
                                        ##   in Loop: Header=BB4_2 Depth=2
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movzbl	1(%rcx), %edi
    testq	%rdi, %rdi
    movzbl	2(%rcx), %r14d
    cmoveq	%rax, %rdi
    testq	%r14, %r14
    movzbl	3(%rcx), %r13d
    cmoveq	%rax, %r14
    callq	_asmx_llvm_type
    movq	%rax, %r12
    movq	%r14, %rdi
    callq	_asmx_llvm_type
    testb	$1, %r15b
    leaq	_floating_ir64(%rip), %rcx
    leaq	_floating_ir32(%rip), %rdx
    cmovneq	%rdx, %rcx
    movq	%rax, 8(%rbx)
    movdqa	48(%rsp), %xmm0                 ## 16-byte Reload
    movq	%xmm0, 16(%rbx)
    movq	%rcx, 24(%rbx)
    leaq	96(%rbx), %rdi
    leaq	_floating_ir_declaration(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    testq	%r13, %r13
    je	LBB4_7
## %bb.4:                               ## %bb.parameter_type.peel
                                        ##   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rdi
    leaq	_floating_ir_text(%rip), %r14
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    cmpl	$1, %r13d
    leaq	_floating_ir_comma(%rip), %r15
    je	LBB4_7
## %bb.5:                               ## %bb.parameter_type.preheader
                                        ##   in Loop: Header=BB4_2 Depth=2
    decq	%r13
    .p2align	4
LBB4_6:                                 ## %bb.parameter_type
                                        ##   Parent Loop BB4_1 Depth=1
                                        ##     Parent Loop BB4_2 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    decq	%r13
    jne	LBB4_6
    jmp	LBB4_7
LBB4_8:
    movl	$1, %r15d
LBB4_11:                                ## %common.ret
    movl	%r15d, %eax
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_floating_operations            ## @floating_operations
_floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"

    .globl	_floating_suffix32              ## @floating_suffix32
_floating_suffix32:
    .asciz	".f32"

    .globl	_floating_suffix64              ## @floating_suffix64
_floating_suffix64:
    .asciz	".f64"

    .globl	_floating_ir32                  ## @floating_ir32
_floating_ir32:
    .asciz	"f32"

    .globl	_floating_ir64                  ## @floating_ir64
_floating_ir64:
    .asciz	"f64"

    .globl	_floating_ir_plain              ## @floating_ir_plain
_floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "

    .globl	_floating_ir_call               ## @floating_ir_call
_floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("

    .globl	_floating_ir_declaration        ## @floating_ir_declaration
_floating_ir_declaration:
    .asciz	"declare #b @#c#d("

    .globl	_floating_ir_parameter          ## @floating_ir_parameter
_floating_ir_parameter:
    .asciz	"#b %out.#0"

    .globl	_floating_ir_operand            ## @floating_ir_operand
_floating_ir_operand:
    .asciz	"%out.#0"

    .globl	_floating_ir_text               ## @floating_ir_text
_floating_ir_text:
    .asciz	"#s"

    .globl	_floating_ir_nl                 ## @floating_ir_nl
_floating_ir_nl:
    .asciz	"\n"

    .globl	_floating_ir_close              ## @floating_ir_close
_floating_ir_close:
    .asciz	")\n"

    .globl	_floating_ir_comma              ## @floating_ir_comma
_floating_ir_comma:
    .asciz	", "

    .globl	_floating_ir_conversion         ## @floating_ir_conversion
_floating_ir_conversion:
    .asciz	" to #s\n"

    .globl	_floating_ir_result             ## @floating_ir_result
_floating_ir_result:
    .asciz	"%fp.#0"

    .globl	_floating_ir_boolean            ## @floating_ir_boolean
_floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"

    .globl	_floating_ir_store              ## @floating_ir_store
_floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

.subsections_via_symbols
