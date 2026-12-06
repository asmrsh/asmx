    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_choose_os_pack            ## -- Begin function asmx_choose_os_pack
    .p2align	4
_asmx_choose_os_pack:                   ## @asmx_choose_os_pack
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
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movq	%rsi, %r15
    movq	%rdi, %r13
    xorl	%r12d, %r12d
    movl	$4, %edx
    movq	%rsi, %rdi
    xorl	%esi, %esi
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB0_4
## %bb.1:                               ## %next.12.preheader
    xorl	%r12d, %r12d
    .p2align	4
LBB0_2:                                 ## %next.12
                                        ## =>This Inner Loop Header: Depth=1
    addq	%rbx, %rax
    movq	%r13, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.22
                                        ##   in Loop: Header=BB0_2 Depth=1
    addq	$8, %r15
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    jne	LBB0_2
    jmp	LBB0_4
LBB0_5:                                 ## %bb.found
    movl	$4, %esi
    movl	$4, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r12
    addq	%rbx, %r12
LBB0_4:                                 ## %common.ret
    movq	%r12, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_codegen_os_literal             ## -- Begin function codegen_os_literal
    .p2align	4
_codegen_os_literal:                    ## @codegen_os_literal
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
    movq	%rdi, %rbx
    shlq	$2, %rsi
    leaq	(%rsi,%rsi,8), %r14
    leaq	_os_codegen_literals(%rip), %r15
    leaq	-36(%r15,%r14), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_3
## %bb.1:
    xorl	%ecx, %ecx
    jmp	LBB1_2
LBB1_3:                                 ## %next.54
    leaq	-24(%r14,%r15), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$2, %ecx
    testq	%rax, %rax
    jne	LBB1_2
## %bb.4:                               ## %next.54.1
    leaq	-12(%r14,%r15), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$4, %ecx
    testq	%rax, %rax
    je	LBB1_5
LBB1_2:                                 ## %bb.found
    leaq	_os_codegen_digits(%rip), %rax
    addq	%rcx, %rax
LBB1_6:                                 ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
LBB1_5:
    xorl	%eax, %eax
    jmp	LBB1_6
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_os                   ## -- Begin function asmx_emit_os
    .p2align	4
_asmx_emit_os:                          ## @asmx_emit_os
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 56(%rsp)                   ## 8-byte Spill
    movq	%r8, 64(%rsp)                   ## 8-byte Spill
    movq	%rcx, 72(%rsp)                  ## 8-byte Spill
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    movq	%rsi, 80(%rsp)                  ## 8-byte Spill
    movq	160(%rsp), %rax
    movzbl	40(%rax), %ebx
    movq	24(%rax), %r14
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    movq	(%rdi), %r15
    movl	$4, %edx
    movq	%r14, %rdi
    xorl	%esi, %esi
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB2_13
## %bb.1:                               ## %next.97.preheader
    xorl	%r13d, %r13d
    movq	%r14, %r12
    xorl	%ebp, %ebp
    .p2align	4
LBB2_2:                                 ## %next.97
                                        ## =>This Inner Loop Header: Depth=1
    addq	%r14, %rax
    movq	%r15, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_4
## %bb.3:                               ## %next.107
                                        ##   in Loop: Header=BB2_2 Depth=1
    addq	$16, %r12
    incq	%rbp
    movl	$4, %edx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    addq	$12, %r13
    testq	%rax, %rax
    jne	LBB2_2
    jmp	LBB2_13
LBB2_4:                                 ## %bb.found
    movl	$4, %esi
    movl	$4, %edx
    movq	%r12, %rdi
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    addq	%r14, %rax
    movq	40(%rsp), %r14                  ## 8-byte Reload
    leaq	112(%r14), %rsi
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    callq	_asmx_find_contract
    leaq	_os_codegen_conflict(%rip), %rcx
    testq	%rax, %rax
    je	LBB2_6
## %bb.5:
    movq	160(%rsp), %r14
    movq	32(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB2_12
LBB2_6:                                 ## %next.130
    leaq	104(%r14), %rsi
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_symbols_find
    testq	%rax, %rax
    je	LBB2_8
## %bb.7:
    movq	160(%rsp), %r14
    movq	32(%rsp), %rax                  ## 8-byte Reload
    leaq	_os_codegen_conflict(%rip), %rcx
LBB2_12:                                ## %bb.diagnostic
    movq	%rcx, 112(%r14)
    movq	%r15, 120(%r14)
    movq	%rax, 104(%r14)
LBB2_13:                                ## %bb.invalid
    movl	$1, %eax
LBB2_30:                                ## %common.ret
    addq	$88, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_8:                                 ## %next.139
    cmpq	$0, 152(%rsp)
    sete	%al
    cmpq	$0, 168(%rsp)
    setne	%cl
    orb	%al, %cl
    movq	160(%rsp), %r14
    jne	LBB2_19
## %bb.9:                               ## %next.143
    movq	8(%r14), %rdi
    testq	%rdi, %rdi
    je	LBB2_10
## %bb.14:                              ## %next.147
    movl	$4, %edx
    movq	%r13, %rsi
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB2_15
LBB2_19:                                ## %bb.contract
    movl	$1, %eax
    movl	%ebp, %ecx
    shlq	%cl, %rax
    orq	%rax, (%r14)
    leaq	48(%r14), %rsi
    movzbl	11(%r12), %ecx
    movzbl	8(%r12), %eax
    movq	%rcx, 48(%r14)
    movq	%rax, 56(%r14)
    movq	$1, 64(%r14)
    movq	$1, 72(%r14)
    movq	$1, 80(%r14)
    movq	$1, 88(%r14)
    cmpb	$6, %cl
    jne	LBB2_20
## %bb.27:                              ## %bb.exit_call
    cmpq	$2, 80(%rsp)                    ## 8-byte Folded Reload
    jne	LBB2_13
## %bb.28:                              ## %bb.emit.thread
    movq	160(%rsp), %rcx
    leaq	96(%rcx), %rdi
    leaq	_os_codegen_comma(%rip), %rax
    movq	%rax, 96(%rcx)
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, 104(%rcx)
    movq	152(%rsp), %rax
    movq	%rax, 24(%rsp)
    movq	144(%rsp), %rax
    movq	%rax, 16(%rsp)
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    xorl	%ecx, %ecx
    movq	40(%rsp), %r8                   ## 8-byte Reload
    movq	72(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_bound_call
    testl	%eax, %eax
    jne	LBB2_13
## %bb.29:                              ## %next.297
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %rsi
    leaq	_os_codegen_unreachable(%rip), %rdi
    callq	_fputs
    movl	%eax, %ecx
    movl	$2, %eax
    cmpl	$-1, %ecx
    jne	LBB2_30
    jmp	LBB2_13
LBB2_20:                                ## %next.214
    movzbl	%al, %eax
    leaq	2(%rax,%rax), %rax
    cmpq	%rax, 80(%rsp)                  ## 8-byte Folded Reload
    jne	LBB2_13
## %bb.21:                              ## %next.223
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    movq	8(%rdx), %rcx
    movzbl	9(%r12), %eax
    testq	%rax, %rax
    je	LBB2_25
## %bb.22:                              ## %next.231
    movzbl	10(%r12), %ebx
    shll	$4, %ebx
    movq	24(%rdx,%rbx), %rdi
    cmpb	$64, (%rdi)
    jne	LBB2_25
## %bb.23:                              ## %next.246
    movq	%rcx, %r14
    movq	%rsi, %r15
    movq	%rax, %rsi
    callq	_codegen_os_literal
    testq	%rax, %rax
    je	LBB2_13
## %bb.24:                              ## %next.253
    movq	%r15, %rsi
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    movq	%rax, 24(%rdx,%rbx)
    movq	%r14, %rcx
LBB2_25:                                ## %bb.emit
    addq	$16, %rdx
    movq	152(%rsp), %rax
    movq	%rax, 24(%rsp)
    movq	144(%rsp), %rax
    movq	%rax, 16(%rsp)
    movq	56(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	64(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%rdx, %rdi
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %r8                   ## 8-byte Reload
    movq	72(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_emit_bound_call
    testl	%eax, %eax
    jne	LBB2_13
## %bb.26:
    xorl	%eax, %eax
    jmp	LBB2_30
LBB2_10:
    leaq	_os_codegen_missing(%rip), %rcx
LBB2_11:                                ## %bb.diagnostic
    movq	152(%rsp), %rax
    jmp	LBB2_12
LBB2_15:                                ## %next.159
    leaq	_os_codegen_unavailable(%rip), %rcx
    movl	$67100672, %eax                 ## imm = 0x3FFE000
    btq	%rbp, %rax
    jae	LBB2_11
## %bb.16:                              ## %next.165
    leaq	-16(%rbp), %rax
    cmpq	$-3, %rax
    jb	LBB2_19
## %bb.17:                              ## %next.171
    leaq	_os_codegen_wasm(%rip), %rsi
    movl	$4, %edx
    movq	152(%rsp), %rdi
    movq	%rcx, %rbx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB2_19
## %bb.18:
    movq	%rbx, %rcx
    jmp	LBB2_11
    .cfi_endproc
                                        ## -- End function
    .globl	_emit_os_declaration            ## -- Begin function emit_os_declaration
    .p2align	4
_emit_os_declaration:                   ## @emit_os_declaration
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
    movq	%r8, %r14
    movq	%rcx, (%rsp)                    ## 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rdi, %rbx
    leaq	8192(%r8), %r15
    movq	%rsi, %rdi
    callq	_asmx_llvm_type
    movq	%rax, 8200(%r14)
    leaq	_os_codegen_declare(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    testq	%r13, %r13
    je	LBB3_4
## %bb.1:                               ## %bb.parameter_type.peel
    leaq	_os_codegen_i64(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$1, %r13
    je	LBB3_4
## %bb.2:                               ## %bb.parameter_type.preheader
    decq	%r13
    leaq	_os_codegen_separator(%rip), %rbp
    leaq	_os_codegen_i64(%rip), %rbx
    .p2align	4
LBB3_3:                                 ## %bb.parameter_type
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    decq	%r13
    jne	LBB3_3
LBB3_4:                                 ## %bb.close
    cmpq	$6, %r12
    leaq	_os_codegen_exit(%rip), %rcx
    leaq	_os_codegen_close(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	(%rsp), %rsi                    ## 8-byte Reload
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
    .globl	_asmx_declare_os                ## -- Begin function asmx_declare_os
    .p2align	4
_asmx_declare_os:                       ## @asmx_declare_os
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, 72(%rsp)                  ## 8-byte Spill
    movq	(%rsi), %rbx
    testq	%rbx, %rbx
    je	LBB4_19
## %bb.1:                               ## %next.422.lr.ph
    movq	8(%rsi), %r13
    movq	24(%rsi), %r14
    movq	32(%rsi), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movzbl	40(%rsi), %r12d
    movq	(%rdi), %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    leaq	16(%rsi), %rax
    movq	%rax, 24(%rsp)                  ## 8-byte Spill
    addq	$104, %rdi
    movq	%rdi, 80(%rsp)                  ## 8-byte Spill
    xorl	%ebp, %ebp
    movq	%r14, 64(%rsp)                  ## 8-byte Spill
    movq	%r13, 40(%rsp)                  ## 8-byte Spill
    jmp	LBB4_4
    .p2align	4
LBB4_2:                                 ## %bb.declaration
                                        ##   in Loop: Header=BB4_4 Depth=1
    movl	$4, %esi
    movl	$4, %edx
    movq	%r14, %rdi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    movq	64(%rsp), %rcx                  ## 8-byte Reload
    leaq	(%rax,%rcx), %rdi
    movzbl	8(%r14), %edx
    movzbl	11(%r14), %esi
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	72(%rsp), %r8                   ## 8-byte Reload
    callq	_emit_os_declaration
    testl	%eax, %eax
    jne	LBB4_22
LBB4_3:                                 ## %bb.advance
                                        ##   in Loop: Header=BB4_4 Depth=1
    addq	$16, %r14
    incq	%rbp
    shrq	%rbx
    je	LBB4_19
LBB4_4:                                 ## %next.422
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB4_11 Depth 2
    testb	$1, %bl
    je	LBB4_3
## %bb.5:                               ## %next.426
                                        ##   in Loop: Header=BB4_4 Depth=1
    testq	%r13, %r13
    je	LBB4_2
## %bb.6:                               ## %next.428
                                        ##   in Loop: Header=BB4_4 Depth=1
    leaq	(%rbp,%rbp,2), %rax
    leaq	(%r13,%rax,4), %r15
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB4_2
## %bb.7:                               ## %next.442
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movl	$8, %esi
    movl	$4, %edx
    movq	%r15, 56(%rsp)                  ## 8-byte Spill
    movq	%r15, %rdi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB4_15
## %bb.8:                               ## %next.451
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r13
    addq	8(%rsp), %r13                   ## 8-byte Folded Reload
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB4_15
## %bb.9:                               ## %next.463.preheader
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r15
    jmp	LBB4_11
    .p2align	4
LBB4_10:                                ## %bb.next_dependency
                                        ##   in Loop: Header=BB4_11 Depth=2
    addq	$8, %r13
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r15
    testq	%rax, %rax
    je	LBB4_15
LBB4_11:                                ## %next.463
                                        ##   Parent Loop BB4_4 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    addq	8(%rsp), %r15                   ## 8-byte Folded Reload
    movq	%r15, %rdi
    movq	80(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_symbols_find
    testq	%rax, %rax
    jne	LBB4_20
## %bb.12:                              ## %next.473
                                        ##   in Loop: Header=BB4_11 Depth=2
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_symbols_find
    testq	%rax, %rax
    jne	LBB4_10
## %bb.13:                              ## %next.480
                                        ##   in Loop: Header=BB4_11 Depth=2
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_symbols_insert
    movl	$1, %r15d
    testq	%rax, %rax
    je	LBB4_23
## %bb.14:                              ## %next.487
                                        ##   in Loop: Header=BB4_11 Depth=2
    movl	$4, %esi
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rcx
    callq	_asmx_elf_word
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    leaq	(%rax,%rcx), %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    jne	LBB4_10
    jmp	LBB4_23
LBB4_15:                                ## %bb.globals
                                        ##   in Loop: Header=BB4_4 Depth=1
    movl	$4, %esi
    movl	$4, %edx
    movq	56(%rsp), %rdi                  ## 8-byte Reload
    movq	%r12, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    movq	8(%rsp), %r15                   ## 8-byte Reload
    movq	16(%rsp), %r13                  ## 8-byte Reload
    je	LBB4_17
## %bb.16:                              ## %next.517
                                        ##   in Loop: Header=BB4_4 Depth=1
    addq	%r15, %rax
    movq	%rax, %rdi
    movq	%r13, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB4_22
LBB4_17:                                ## %bb.definition
                                        ##   in Loop: Header=BB4_4 Depth=1
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    addq	%r15, %rdi
    movq	%r13, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    movq	40(%rsp), %r13                  ## 8-byte Reload
    jne	LBB4_3
    jmp	LBB4_22
LBB4_19:
    xorl	%r15d, %r15d
    jmp	LBB4_23
LBB4_20:                                ## %bb.diagnostic
    leaq	_os_codegen_import_conflict(%rip), %rax
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	%rax, 112(%rcx)
    movq	%r15, 104(%rcx)
LBB4_22:
    movl	$1, %r15d
LBB4_23:                                ## %common.ret
    movl	%r15d, %eax
    addq	$88, %rsp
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
    .globl	_os_codegen_literals            ## @os_codegen_literals
_os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"

    .globl	_os_codegen_digits              ## @os_codegen_digits
_os_codegen_digits:
    .asciz	"0\0001\0002"

    .globl	_os_codegen_comma               ## @os_codegen_comma
_os_codegen_comma:
    .asciz	","

    .globl	_os_codegen_separator           ## @os_codegen_separator
_os_codegen_separator:
    .asciz	", "

    .globl	_os_codegen_wasm                ## @os_codegen_wasm
_os_codegen_wasm:
    .asciz	"wasm"

    .globl	_os_codegen_unreachable         ## @os_codegen_unreachable
_os_codegen_unreachable:
    .asciz	"  unreachable\n"

    .globl	_os_codegen_declare             ## @os_codegen_declare
_os_codegen_declare:
    .asciz	"declare #b @#s("

    .globl	_os_codegen_i64                 ## @os_codegen_i64
_os_codegen_i64:
    .asciz	"i64"

    .globl	_os_codegen_close               ## @os_codegen_close
_os_codegen_close:
    .asciz	")\n"

    .globl	_os_codegen_exit                ## @os_codegen_exit
_os_codegen_exit:
    .asciz	") noreturn\n"

    .globl	_os_codegen_missing             ## @os_codegen_missing
_os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"

    .globl	_os_codegen_unavailable         ## @os_codegen_unavailable
_os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"

    .globl	_os_codegen_conflict            ## @os_codegen_conflict
_os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"

    .globl	_os_codegen_import_conflict     ## @os_codegen_import_conflict
_os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"

.subsections_via_symbols
