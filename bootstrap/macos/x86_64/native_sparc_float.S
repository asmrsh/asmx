    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_sparc_fp_name                  ## -- Begin function sparc_fp_name
    .p2align	4
_sparc_fp_name:                         ## @sparc_fp_name
## %bb.0:                               ## %entry
    leaq	_sparc_float_registers(%rip), %rax
    leaq	(%rax,%rdi,4), %rax
    retq
                                        ## -- End function
    .globl	_asmx_sparc_fp_argument         ## -- Begin function asmx_sparc_fp_argument
    .p2align	4
_asmx_sparc_fp_argument:                ## @asmx_sparc_fp_argument
## %bb.0:                               ## %entry
    cmpq	$4, %rsi
    jne	LBB1_1
## %bb.3:                               ## %bb.single_argument
    leaq	_sparc_float_registers(%rip), %rax
    leaq	4(%rax,%rdi,8), %rax
    retq
LBB1_1:                                 ## %next.14
    leaq	(%rdi,%rdi,4), %rax
    leaq	(%rdi,%rax,2), %rcx
    leaq	_sparc_float_arguments(%rip), %rax
    addq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_asmx_sparc_fp_call_name        ## -- Begin function asmx_sparc_fp_call_name
    .p2align	4
_asmx_sparc_fp_call_name:               ## @asmx_sparc_fp_call_name
## %bb.0:                               ## %entry
    leaq	(%rdi,%rdi,2), %rax
    leaq	_sparc_float_call_arguments(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    retq
                                        ## -- End function
    .globl	_asmx_sparc_fp_call_argument    ## -- Begin function asmx_sparc_fp_call_argument
    .p2align	4
_asmx_sparc_fp_call_argument:           ## @asmx_sparc_fp_call_argument
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    leaq	(%rdx,%rdx,2), %rsi
    leaq	_sparc_float_call_arguments(%rip), %r8
    leaq	(%r8,%rsi,4), %r8
    shlq	$3, %rdx
    xorl	%esi, %esi
    cmpq	$4, %rcx
    sete	%sil
    leaq	(%rdx,%rsi,4), %rcx
    leaq	_sparc_float_registers(%rip), %rdx
    leaq	_sparc_read_single(%rip), %r9
    leaq	_sparc_read_double(%rip), %rsi
    cmoveq	%r9, %rsi
    leaq	(%rcx,%rdx), %r9
    leaq	4(%rcx,%rdx), %rcx
    movq	%r9, 8(%rax)
    movq	%rcx, 16(%rax)
    movq	%rax, %rdx
    movq	%r8, %rcx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_fp_register         ## -- Begin function asmx_sparc_fp_register
    .p2align	4
_asmx_sparc_fp_register:                ## @asmx_sparc_fp_register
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
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    ## imm = 0x6625
    jne	LBB4_6
## %bb.1:                               ## %next.78
    movq	%rdx, %r14
    movq	%rsi, %rbx
    addq	$2, %rdi
    movq	%rdx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB4_6
## %bb.2:                               ## %next.87
    movq	(%r14), %rax
    cmpq	$32, %rbx
    jne	LBB4_3
## %bb.5:                               ## %bb.single
    cmpq	$32, %rax
    jae	LBB4_6
    jmp	LBB4_4
LBB4_3:                                 ## %next.93
    cmpq	$64, %rax
    setae	%cl
    movl	%eax, %edx
    andl	$1, %edx
    orb	%cl, %dl
    je	LBB4_4
LBB4_6:                                 ## %bb.invalid
    movq	$-1, %rax
LBB4_4:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_sparc_fp_pair                  ## -- Begin function sparc_fp_pair
    .p2align	4
_sparc_fp_pair:                         ## @sparc_fp_pair
## %bb.0:                               ## %entry
    leaq	_sparc_float_registers(%rip), %rax
    leaq	(%rax,%rsi,4), %rcx
    leaq	4(%rax,%rsi,4), %rax
    movq	%rcx, 8(%rdi)
    movq	%rax, 16(%rdi)
    retq
                                        ## -- End function
    .globl	_asmx_sparc_float_read          ## -- Begin function asmx_sparc_float_read
    .p2align	4
_asmx_sparc_float_read:                 ## @asmx_sparc_float_read
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    leaq	_sparc_float_registers(%rip), %rsi
    leaq	(%rsi,%rdx,4), %r9
    leaq	4(%rsi,%rdx,4), %rdx
    movq	%r9, 8(%rax)
    movq	%rdx, 16(%rax)
    cmpq	$32, %rcx
    leaq	_sparc_read_single(%rip), %rcx
    leaq	_sparc_read_double(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdx
    movq	%r8, %rcx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_float_write         ## -- Begin function asmx_sparc_float_write
    .p2align	4
_asmx_sparc_float_write:                ## @asmx_sparc_float_write
    .cfi_startproc
## %bb.0:                               ## %entry
    movq	%rsi, %rax
    leaq	_sparc_float_registers(%rip), %rsi
    leaq	(%rsi,%rdx,4), %r9
    leaq	4(%rsi,%rdx,4), %rdx
    movq	%r9, 8(%rax)
    movq	%rdx, 16(%rax)
    cmpq	$32, %rcx
    leaq	_sparc_write_single(%rip), %rcx
    leaq	_sparc_write_double(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdx
    movq	%r8, %rcx
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_float_return        ## -- Begin function asmx_sparc_float_return
    .p2align	4
_asmx_sparc_float_return:               ## @asmx_sparc_float_return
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
    movq	%rsi, %rbx
    cmpq	$4, %rdx
    leaq	_sparc_float_registers(%rip), %rax
    movq	%rax, 8(%rsi)
    leaq	_sparc_float_registers+4(%rip), %rax
    movq	%rax, 16(%rsi)
    leaq	_sparc_read_single(%rip), %rax
    leaq	_sparc_read_double(%rip), %rsi
    cmoveq	%rax, %rsi
    leaq	_sparc_fp_result(%rip), %r14
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    leaq	_sparc_fp_return(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_float_clobbers      ## -- Begin function asmx_sparc_float_clobbers
    .p2align	4
_asmx_sparc_float_clobbers:             ## @asmx_sparc_float_clobbers
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r12
    .cfi_def_cfa_offset 32
    pushq	%rbx
    .cfi_def_cfa_offset 40
    pushq	%rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rsi, %rbx
    movq	%rdi, %rax
    xorl	%r15d, %r15d
    leaq	_sparc_float_registers(%rip), %r12
    leaq	_sparc_fp_kill(%rip), %r14
    .p2align	4
LBB9_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    leaq	(%r15,%r12), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    addq	$4, %r15
    cmpq	$256, %r15                      ## imm = 0x100
    jne	LBB9_1
## %bb.2:                               ## %next.234
    leaq	_sparc_fcc_clobbers(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    jmp	_asmx_render                    ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_sparc_fcc                      ## -- Begin function sparc_fcc
    .p2align	4
_sparc_fcc:                             ## @sparc_fcc
## %bb.0:                               ## %entry
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1667458597, %eax               ## imm = 0x63636625
    jne	LBB10_2
## %bb.1:                               ## %next.252
    movzwl	4(%rdi), %eax
    addq	$-48, %rax
    cmpq	$4, %rax
    jb	LBB10_4
LBB10_2:
    xorl	%eax, %eax
    retq
LBB10_4:                                ## %next.260
    leaq	(%rax,%rax,4), %rcx
    leaq	_sparc_fcc_names(%rip), %rax
    addq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_sparc_fp_convert               ## -- Begin function sparc_fp_convert
    .p2align	4
_sparc_fp_convert:                      ## @sparc_fp_convert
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
    jne	LBB11_1
## %bb.3:                               ## %next.278
    movq	%rdx, %r14
    movq	%rdi, %rbp
    movq	%rsi, %rbx
    leaq	_sparc_fp_conversions(%rip), %rsi
    movl	$21, %edx
    movq	%r8, %r12
    movq	%r8, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB11_1
## %bb.4:                               ## %next.287
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	LBB11_1
## %bb.5:                               ## %next.301
    movq	8(%r14), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    ## imm = 0x6625
    jne	LBB11_1
## %bb.6:                               ## %next.78.i
    movzbl	18(%rax), %r15d
    movzbl	19(%rax), %r13d
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movzbl	20(%rax), %eax
    movb	%al, 15(%rsp)                   ## 1-byte Spill
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB11_1
## %bb.7:                               ## %next.87.i
    movb	%r13b, 14(%rsp)                 ## 1-byte Spill
    movq	%rbx, %rsi
    movq	(%rbx), %r13
    cmpb	$32, %r15b
    jne	LBB11_8
## %bb.9:                               ## %bb.single.i
    cmpq	$31, %r13
    jbe	LBB11_10
    jmp	LBB11_1
LBB11_8:                                ## %next.93.i
    xorl	%eax, %eax
    cmpq	$64, %r13
    setae	%al
    movl	%r13d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r13
    sete	%cl
    orb	%al, %cl
    jne	LBB11_1
LBB11_10:                               ## %next.314
    movq	24(%r14), %rdi
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    ## imm = 0x6625
    jne	LBB11_1
## %bb.11:                              ## %next.78.i43
    addq	$2, %rdi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB11_1
## %bb.12:                              ## %next.87.i47
    movq	%rbx, %rdx
    movq	(%rbx), %r14
    cmpb	$32, 14(%rsp)                   ## 1-byte Folded Reload
    jne	LBB11_13
## %bb.14:                              ## %bb.single.i57
    cmpq	$31, %r14
    movq	%rbp, %rdi
    ja	LBB11_1
LBB11_15:                               ## %next.327
    cmpb	$32, %r15b
    leaq	_sparc_float_registers(%rip), %r15
    leaq	(%r15,%r13,4), %rax
    leaq	4(%r15,%r13,4), %rcx
    movq	%rax, 8(%rdx)
    movq	%rcx, 16(%rdx)
    leaq	_sparc_read_single(%rip), %rax
    leaq	_sparc_read_double(%rip), %rsi
    cmoveq	%rax, %rsi
    leaq	_sparc_fp_left(%rip), %rbp
    movq	%rbp, %rcx
    callq	_asmx_render
    movzwl	(%r12), %ecx
    cmpl	$26982, %ecx                    ## imm = 0x6966
    jne	LBB11_16
## %bb.17:                              ## %next.345
    leaq	_sparc_fp_signed_word(%rip), %rsi
    leaq	_sparc_fp_left(%rip), %rcx
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
LBB11_16:
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movzbl	14(%rsp), %r12d                 ## 1-byte Folded Reload
    addq	$8, %rcx
    movzbl	15(%rsp), %edx                  ## 1-byte Folded Reload
    movq	%rdx, (%rbx)
    movq	%rcx, 8(%rbx)
    movq	%rbp, 16(%rbx)
    leaq	_sparc_fp_unary(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$32, %r12b
    leaq	(%r15,%r14,4), %rcx
    leaq	4(%r15,%r14,4), %rdx
    movq	%rcx, 8(%rbx)
    movq	%rdx, 16(%rbx)
    leaq	_sparc_write_single(%rip), %rcx
    leaq	_sparc_write_double(%rip), %rsi
    cmoveq	%rcx, %rsi
    leaq	_sparc_fp_result(%rip), %rcx
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB11_2
LBB11_13:                               ## %next.93.i51
    xorl	%eax, %eax
    cmpq	$64, %r14
    setae	%al
    movl	%r14d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r14
    sete	%cl
    orb	%al, %cl
    movq	%rbp, %rdi
    je	LBB11_15
LBB11_1:
    xorl	%eax, %eax
LBB11_2:                                ## %common.ret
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
    .globl	_sparc_fp_compare               ## -- Begin function sparc_fp_compare
    .p2align	4
_sparc_fp_compare:                      ## @sparc_fp_compare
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
    leaq	_sparc_fp_compares(%rip), %rsi
    movl	$9, %edx
    movq	%r8, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB12_13
## %bb.1:                               ## %next.403
    cmpq	$4, %r15
    je	LBB12_2
## %bb.3:                               ## %next.403
    cmpq	$6, %r15
    jne	LBB12_13
## %bb.4:                               ## %next.412
    movq	8(%r12), %rcx
    movd	(%rcx), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	$1667458597, %edx               ## imm = 0x63636625
    jne	LBB12_13
## %bb.5:                               ## %next.252.i
    movzwl	4(%rcx), %ecx
    addq	$-48, %rcx
    cmpq	$3, %rcx
    ja	LBB12_13
## %bb.6:                               ## %sparc_fcc.exit
    leaq	(%rcx,%rcx,4), %rcx
    leaq	_sparc_fcc_names(%rip), %r15
    addq	%rcx, %r15
    je	LBB12_13
## %bb.7:                               ## %next.419
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB12_13
## %bb.8:
    addq	$16, %r12
    jmp	LBB12_9
LBB12_2:
    leaq	_sparc_fcc_names(%rip), %r15
LBB12_9:                                ## %bb.operands
    movq	8(%r12), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    ## imm = 0x6625
    jne	LBB12_13
## %bb.10:                              ## %next.78.i
    movzbl	8(%rax), %ebp
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB12_13
## %bb.11:                              ## %next.87.i
    movq	(%rbx), %r13
    testb	%bpl, %bpl
    je	LBB12_12
## %bb.14:                              ## %bb.single.i
    cmpq	$31, %r13
    jbe	LBB12_15
    jmp	LBB12_13
LBB12_12:                               ## %next.93.i
    xorl	%eax, %eax
    cmpq	$64, %r13
    setae	%al
    movl	%r13d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r13
    sete	%cl
    orb	%al, %cl
    jne	LBB12_13
LBB12_15:                               ## %next.446
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB12_13
## %bb.16:                              ## %next.454
    movq	24(%r12), %rdi
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    ## imm = 0x6625
    jne	LBB12_13
## %bb.17:                              ## %next.78.i49
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB12_13
## %bb.18:                              ## %next.87.i53
    movq	(%rbx), %r12
    testb	%bpl, %bpl
    je	LBB12_19
## %bb.21:                              ## %bb.single.i63
    cmpq	$32, %r12
    jae	LBB12_13
## %bb.22:
    leaq	_sparc_read_single(%rip), %rdx
    movb	$32, 7(%rsp)                    ## 1-byte Folded Spill
    jmp	LBB12_23
LBB12_19:                               ## %next.93.i57
    xorl	%eax, %eax
    cmpq	$64, %r12
    setae	%al
    movl	%r12d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r12
    sete	%cl
    orb	%al, %cl
    je	LBB12_20
LBB12_13:
    xorl	%eax, %eax
LBB12_24:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB12_20:
    leaq	_sparc_read_double(%rip), %rdx
    movb	$64, 7(%rsp)                    ## 1-byte Folded Spill
LBB12_23:                               ## %next.467
    leaq	_sparc_float_registers(%rip), %rbp
    leaq	(%rbp,%r13,4), %rax
    leaq	4(%rbp,%r13,4), %rcx
    movq	%rax, 8(%rbx)
    movq	%rcx, 16(%rbx)
    leaq	_sparc_fp_left(%rip), %rcx
    movq	%r14, %rdi
    movq	%rdx, %r14
    movq	%rdx, %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    leaq	(%rbp,%r12,4), %rcx
    leaq	4(%rbp,%r12,4), %rdx
    movq	%rcx, 8(%rbx)
    movq	%rdx, 16(%rbx)
    leaq	_sparc_fp_right(%rip), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%rbx, %rdx
    callq	_asmx_render
    movzbl	7(%rsp), %ecx                   ## 1-byte Folded Reload
    movq	%rcx, (%rbx)
    leaq	_sparc_fp_predicates(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB12_24
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_sparc_float_branch        ## -- Begin function asmx_sparc_float_branch
    .p2align	4
_asmx_sparc_float_branch:               ## @asmx_sparc_float_branch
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
    movq	%r8, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdx), %rdi
    leaq	_sparc_fp_branches(%rip), %rsi
    movl	$9, %edx
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB13_28
## %bb.1:                               ## %next.522
    movq	8(%r12), %rdi
    cmpq	$2, %r13
    je	LBB13_12
## %bb.2:                               ## %next.522
    cmpq	$4, %r13
    je	LBB13_8
## %bb.3:                               ## %next.522
    cmpq	$6, %r13
    jne	LBB13_28
## %bb.4:                               ## %next.526
    cmpb	$44, (%rdi)
    jne	LBB13_28
## %bb.5:                               ## %next.534
    movq	%rax, %rbp
    movq	16(%r12), %r13
    leaq	_sparc_fp_taken(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB13_7
## %bb.6:                               ## %next.544
    leaq	_sparc_fp_not_taken(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB13_28
LBB13_7:                                ## %bb.plain.thread
    movq	24(%r12), %rdi
    addq	$16, %r12
    movq	%rbp, %rax
LBB13_8:                                ## %next.567
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1667458597, %ecx               ## imm = 0x63636625
    jne	LBB13_28
## %bb.9:                               ## %next.252.i
    movzwl	4(%rdi), %ecx
    addq	$-48, %rcx
    cmpq	$3, %rcx
    ja	LBB13_28
## %bb.21:                              ## %sparc_fcc.exit
    leaq	(%rcx,%rcx,4), %rcx
    leaq	_sparc_fcc_names(%rip), %r13
    addq	%rcx, %r13
    je	LBB13_28
## %bb.22:                              ## %next.572
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB13_28
## %bb.23:                              ## %next.580
    movq	%rax, %rbp
    movq	24(%r12), %rdi
    jmp	LBB13_13
LBB13_12:
    movq	%rax, %rbp
    leaq	_sparc_fcc_names(%rip), %r13
LBB13_13:                               ## %bb.condition
    callq	_asmx_native_label
    testq	%rax, %rax
    je	LBB13_28
## %bb.14:                              ## %next.587
    movq	%rax, %r12
    movzbl	8(%rbp), %ecx
    movb	$0, (%r15)
    movb	$0, (%rbx)
    movl	$5, %eax
    testl	%ecx, %ecx
    je	LBB13_29
## %bb.15:                              ## %next.587
    cmpl	$15, %ecx
    jne	LBB13_24
## %bb.16:
    leaq	_sparc_fp_jump(%rip), %rsi
    jmp	LBB13_25
LBB13_28:
    xorl	%eax, %eax
LBB13_29:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB13_24:                               ## %next.599
    movzbl	%cl, %eax
    movq	%rax, (%r14)
    leaq	_sparc_fp_mask(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    leaq	_sparc_fp_branch(%rip), %rsi
LBB13_25:                               ## %bb.transfer
    movq	%rbx, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movl	$5, %eax
    jmp	LBB13_29
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_sparc_float         ## -- Begin function asmx_lower_sparc_float
    .p2align	4
_asmx_lower_sparc_float:                ## @asmx_lower_sparc_float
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
    movq	%rcx, %r12
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r15
    movq	(%rdx), %r13
    leaq	_sparc_float_operations(%rip), %rsi
    movl	$17, %edx
    movq	%r13, %rdi
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB14_29
## %bb.1:                               ## %next.640
    movzbl	16(%rax), %ebp
    xorl	%ecx, %ecx
    cmpb	$2, %bpl
    setb	%cl
    leaq	4(%rcx,%rcx), %rcx
    cmpq	%rcx, %r12
    jne	LBB14_15
## %bb.2:                               ## %next.655
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	LBB14_15
## %bb.3:                               ## %next.663
    movq	8(%r14), %rdi
    movzwl	(%rdi), %ecx
    cmpl	$26149, %ecx                    ## imm = 0x6625
    jne	LBB14_15
## %bb.4:                               ## %next.78.i
    movq	%rax, %r12
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_15
## %bb.5:                               ## %next.87.i
    movq	(%rbx), %rax
    testb	$1, %bpl
    je	LBB14_6
## %bb.8:                               ## %bb.single.i
    cmpq	$31, %rax
    ja	LBB14_15
## %bb.9:
    leaq	_sparc_read_single(%rip), %rsi
    jmp	LBB14_10
LBB14_29:                               ## %bb.compare
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    movq	%r13, %r8
    callq	_sparc_fp_compare
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB14_28
## %bb.30:                              ## %next.796
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    movq	%r12, %rcx
    movq	%r13, %r8
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_sparc_fp_convert               ## TAILCALL
LBB14_6:                                ## %next.93.i
    xorl	%ecx, %ecx
    cmpq	$64, %rax
    setae	%cl
    movl	%eax, %edx
    andl	$1, %edx
    orl	%edx, %ecx
    cmpq	$-1, %rax
    sete	%dl
    orb	%cl, %dl
    jne	LBB14_15
## %bb.7:
    leaq	_sparc_read_double(%rip), %rsi
LBB14_10:                               ## %next.676
    movl	%ebp, %ecx
    notb	%cl
    movzbl	%cl, %r13d
    andl	$1, %r13d
    shll	$5, %r13d
    addq	$32, %r13
    leaq	_sparc_float_registers(%rip), %rdx
    leaq	(%rdx,%rax,4), %rcx
    leaq	4(%rdx,%rax,4), %rax
    movq	%rcx, 8(%rbx)
    movq	%rax, 16(%rbx)
    leaq	_sparc_fp_left(%rip), %rcx
    movq	%r15, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movq	%rax, %r15
    movq	24(%r14), %rdi
    cmpb	$1, %bpl
    jbe	LBB14_11
LBB14_19:                               ## %bb.result
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    ## imm = 0x6625
    jne	LBB14_15
## %bb.20:                              ## %next.78.i100
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_15
## %bb.21:                              ## %next.87.i104
    movq	(%rbx), %r14
    testb	$1, %bpl
    je	LBB14_22
## %bb.23:                              ## %bb.single.i114
    cmpq	$31, %r14
    jbe	LBB14_24
    jmp	LBB14_15
LBB14_11:                               ## %next.692
    movzwl	(%rdi), %eax
    cmpl	$26149, %eax                    ## imm = 0x6625
    jne	LBB14_15
## %bb.12:                              ## %next.78.i76
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB14_15
## %bb.13:                              ## %next.87.i80
    movq	(%rbx), %rdx
    testb	$1, %bpl
    je	LBB14_14
## %bb.16:                              ## %bb.single.i90
    cmpq	$31, %rdx
    jbe	LBB14_17
    jmp	LBB14_15
LBB14_22:                               ## %next.93.i108
    xorl	%eax, %eax
    cmpq	$64, %r14
    setae	%al
    movl	%r14d, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %r14
    sete	%cl
    orb	%al, %cl
    jne	LBB14_15
LBB14_24:                               ## %next.736
    cmpb	$3, %bpl
    jbe	LBB14_26
## %bb.25:
    leaq	_sparc_fp_left(%rip), %rcx
    jmp	LBB14_27
LBB14_14:                               ## %next.93.i84
    xorl	%eax, %eax
    cmpq	$64, %rdx
    setae	%al
    movl	%edx, %ecx
    andl	$1, %ecx
    orl	%ecx, %eax
    cmpq	$-1, %rdx
    sete	%cl
    orb	%al, %cl
    jne	LBB14_15
LBB14_17:                               ## %next.703
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    jne	LBB14_15
## %bb.18:                              ## %next.711
    leaq	_sparc_fp_right(%rip), %r8
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rcx
    callq	_asmx_sparc_float_read
    movq	%rax, %r15
    movq	40(%r14), %rdi
    jmp	LBB14_19
LBB14_15:
    xorl	%eax, %eax
LBB14_28:                               ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB14_26:                               ## %next.741
    cmpb	$2, %bpl
    leaq	_sparc_fp_unary(%rip), %rax
    leaq	_sparc_fp_binary(%rip), %rsi
    cmovaeq	%rax, %rsi
    addq	$8, %r12
    movq	%r13, (%rbx)
    movq	%r12, 8(%rbx)
    leaq	_sparc_fp_left(%rip), %rax
    movq	%rax, 16(%rbx)
    leaq	_sparc_fp_right(%rip), %rax
    movq	%rax, 24(%rbx)
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    leaq	_sparc_fp_result(%rip), %rcx
LBB14_27:                               ## %bb.store
    leaq	_sparc_float_registers(%rip), %rdx
    leaq	(%rdx,%r14,4), %rax
    leaq	4(%rdx,%r14,4), %rdx
    movq	%rax, 8(%rbx)
    movq	%rdx, 16(%rbx)
    leaq	_sparc_write_single(%rip), %rax
    leaq	_sparc_write_double(%rip), %rsi
    testb	$1, %bpl
    cmovneq	%rax, %rsi
    movq	%r15, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB14_28
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_sparc_float_registers          ## @sparc_float_registers
_sparc_float_registers:
    .asciz	"f0\000\000f1\000\000f2\000\000f3\000\000f4\000\000f5\000\000f6\000\000f7\000\000f8\000\000f9\000\000f10\000f11\000f12\000f13\000f14\000f15\000f16\000f17\000f18\000f19\000f20\000f21\000f22\000f23\000f24\000f25\000f26\000f27\000f28\000f29\000f30\000f31\000f32\000f33\000f34\000f35\000f36\000f37\000f38\000f39\000f40\000f41\000f42\000f43\000f44\000f45\000f46\000f47\000f48\000f49\000f50\000f51\000f52\000f53\000f54\000f55\000f56\000f57\000f58\000f59\000f60\000f61\000f62\000f63"

    .globl	_sparc_float_arguments          ## @sparc_float_arguments
_sparc_float_arguments:
    .asciz	"sparc_arg0\000sparc_arg1\000sparc_arg2\000sparc_arg3\000sparc_arg4\000sparc_arg5"

    .globl	_sparc_float_call_arguments     ## @sparc_float_call_arguments
_sparc_float_call_arguments:
    .asciz	"sparc_call0\000sparc_call1\000sparc_call2\000sparc_call3\000sparc_call4\000sparc_call5"

    .globl	_sparc_float_operations         ## @sparc_float_operations
_sparc_float_operations:
    .asciz	"fadds\000\000\000fadd\000\000\000\000\001faddd\000\000\000fadd\000\000\000\000\000fsubs\000\000\000fsub\000\000\000\000\001fsubd\000\000\000fsub\000\000\000\000\000fmuls\000\000\000fmul\000\000\000\000\001fmuld\000\000\000fmul\000\000\000\000\000fdivs\000\000\000fdiv\000\000\000\000\001fdivd\000\000\000fdiv\000\000\000\000\000fabss\000\000\000fabs\000\000\000\000\003fabsd\000\000\000fabs\000\000\000\000\002fnegs\000\000\000fneg\000\000\000\000\003fnegd\000\000\000fneg\000\000\000\000\002fsqrts\000\000sqrt\000\000\000\000\003fsqrtd\000\000sqrt\000\000\000\000\002fmovs\000\000\000mov\000\000\000\000\000\005fmovd\000\000\000mov\000\000\000\000\000\004"

    .globl	_sparc_fp_left                  ## @sparc_fp_left
_sparc_fp_left:
    .asciz	"__asmx_sparc_fp_left"

    .globl	_sparc_fp_right                 ## @sparc_fp_right
_sparc_fp_right:
    .asciz	"__asmx_sparc_fp_right"

    .globl	_sparc_fp_result                ## @sparc_fp_result
_sparc_fp_result:
    .asciz	"__asmx_sparc_fp_result"

    .globl	_sparc_read_single              ## @sparc_read_single
_sparc_read_single:
    .asciz	"    mov32 #s, #b\n"

    .globl	_sparc_read_double              ## @sparc_read_double
_sparc_read_double:
    .asciz	"    shl #s, #b, 32\n    or #s, #s, #c\n"

    .globl	_sparc_write_single             ## @sparc_write_single
_sparc_write_single:
    .asciz	"    mov32 #b, #s\n"

    .globl	_sparc_write_double             ## @sparc_write_double
_sparc_write_double:
    .asciz	"    lshr #b, #s, 32\n    mov32 #c, #s\n"

    .globl	_sparc_fp_binary                ## @sparc_fp_binary
_sparc_fp_binary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c, #d\n"

    .globl	_sparc_fp_unary                 ## @sparc_fp_unary
_sparc_fp_unary:
    .asciz	"    #b.f#0 __asmx_sparc_fp_result, #c\n"

    .globl	_sparc_fp_return                ## @sparc_fp_return
_sparc_fp_return:
    .asciz	"    ret #s\n"

    .globl	_sparc_fp_conversions           ## @sparc_fp_conversions
_sparc_fp_conversions:
    .asciz	"fitos\000\000\000sitofp\000\000\000\000   fitod\000\000\000sitofp\000\000\000\000 @@fxtos\000\000\000sitofp\000\000\000\000@  fxtod\000\000\000sitofp\000\000\000\000@@@fstoi\000\000\000fptosi32\000\000   fdtoi\000\000\000fptosi32\000\000@ @fstox\000\000\000fptosi\000\000\000\000 @ fdtox\000\000\000fptosi\000\000\000\000@@@fstod\000\000\000fpext\000\000\000\000\000 @@fdtos\000\000\000fptrunc\000\000\000@  "

    .globl	_sparc_fp_signed_word           ## @sparc_fp_signed_word
_sparc_fp_signed_word:
    .asciz	"    mov32s #s, #s\n"

    .globl	_sparc_fp_kill                  ## @sparc_fp_kill
_sparc_fp_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_sparc_fcc_names                ## @sparc_fcc_names
_sparc_fcc_names:
    .asciz	"fcc0\000fcc1\000fcc2\000fcc3"

    .globl	_sparc_fcc_clobbers             ## @sparc_fcc_clobbers
_sparc_fcc_clobbers:
    .asciz	"    .asmx_kill fcc0\n    .asmx_kill fcc1\n    .asmx_kill fcc2\n    .asmx_kill fcc3\n"

    .globl	_sparc_fp_compares              ## @sparc_fp_compares
_sparc_fp_compares:
    .asciz	"fcmps\000\000\000\001fcmpd\000\000\000\000fcmpes\000\000\001fcmped\000\000\000"

    .globl	_sparc_fp_branches              ## @sparc_fp_branches
_sparc_fp_branches:
    .asciz	"fbn\000\000\000\000\000\000fbne\000\000\000\000\016fblg\000\000\000\000\006fbul\000\000\000\000\nfbl\000\000\000\000\000\002fbug\000\000\000\000\ffbg\000\000\000\000\000\004fbu\000\000\000\000\000\bfba\000\000\000\000\000\017fbe\000\000\000\000\000\001fbue\000\000\000\000\tfbge\000\000\000\000\005fbuge\000\000\000\rfble\000\000\000\000\003fbule\000\000\000\013fbo\000\000\000\000\000\007"

    .globl	_sparc_fp_predicates            ## @sparc_fp_predicates
_sparc_fp_predicates:
    .asciz	"    fcmplt.f#0 __asmx_sparc_fp_less, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    fcmplt.f#0 __asmx_sparc_fp_more, __asmx_sparc_fp_right, __asmx_sparc_fp_left\n    fcmpeq.f#0 __asmx_sparc_fp_equal, __asmx_sparc_fp_left, __asmx_sparc_fp_right\n    select #s, __asmx_sparc_fp_equal, 0, 3\n    select #s, __asmx_sparc_fp_more, 2, #s\n    select #s, __asmx_sparc_fp_less, 1, #s\n"

    .globl	_sparc_fp_mask                  ## @sparc_fp_mask
_sparc_fp_mask:
    .asciz	"    shl __asmx_sparc_fp_test, 1, #s\n    and __asmx_sparc_fp_test, #0, __asmx_sparc_fp_test\n    ne __asmx_sparc_fp_test, __asmx_sparc_fp_test, 0\n"

    .globl	_sparc_fp_branch                ## @sparc_fp_branch
_sparc_fp_branch:
    .asciz	"    br __asmx_sparc_fp_test, asmx_bb_#s\n"

    .globl	_sparc_fp_jump                  ## @sparc_fp_jump
_sparc_fp_jump:
    .asciz	"    jmp asmx_bb_#s\n"

    .globl	_sparc_fp_taken                 ## @sparc_fp_taken
_sparc_fp_taken:
    .asciz	"pt"

    .globl	_sparc_fp_not_taken             ## @sparc_fp_not_taken
_sparc_fp_not_taken:
    .asciz	"pn"

.subsections_via_symbols
