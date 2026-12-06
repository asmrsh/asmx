    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_cli_lookup                ## -- Begin function asmx_cli_lookup
    .p2align	4
_asmx_cli_lookup:                       ## @asmx_cli_lookup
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
    leaq	_cli_extern(%rip), %rsi
    callq	_asmx_streq
    movl	$100, %r14d
    testq	%rax, %rax
    jne	LBB0_6
## %bb.1:                               ## %next.8
    leaq	_cli_extern_data(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$101, %r14d
    testq	%rax, %rax
    jne	LBB0_6
## %bb.2:                               ## %next.16
    leaq	_cli_indirect(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movl	$102, %r14d
    testq	%rax, %rax
    jne	LBB0_6
## %bb.3:                               ## %next.29.preheader
    leaq	_cli_options(%rip), %r15
    xorl	%r14d, %r14d
    .p2align	4
LBB0_4:                                 ## %next.29
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_7
## %bb.5:                               ## %next.36
                                        ##   in Loop: Header=BB0_4 Depth=1
    cmpb	$0, 24(%r15)
    leaq	24(%r15), %r15
    jne	LBB0_4
    jmp	LBB0_6
LBB0_7:                                 ## %bb.found
    movzbl	16(%r15), %r14d
LBB0_6:                                 ## %common.ret
    movq	%r14, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_cli_architecture          ## -- Begin function asmx_cli_architecture
    .p2align	4
_asmx_cli_architecture:                 ## @asmx_cli_architecture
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
    leaq	_cli_architectures(%rip), %r15
    xorl	%ebx, %ebx
    .p2align	4
LBB1_1:                                 ## %next.52
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_4
## %bb.2:                               ## %next.59
                                        ##   in Loop: Header=BB1_1 Depth=1
    incq	%rbx
    cmpb	$0, 16(%r15)
    leaq	16(%r15), %r15
    jne	LBB1_1
## %bb.3:
    movq	$-1, %rbx
LBB1_4:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_triple             ## -- Begin function asmx_native_triple
    .p2align	4
_asmx_native_triple:                    ## @asmx_native_triple
## %bb.0:                               ## %entry
    leaq	-1(%rdi), %rax
    cmpq	$15, %rax
    ja	LBB2_1
## %bb.2:                               ## %switch.lookup
    leaq	l_switch.table.asmx_target_triple(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
LBB2_1:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_target_triple             ## -- Begin function asmx_target_triple
    .p2align	4
_asmx_target_triple:                    ## @asmx_target_triple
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
    leaq	_cli_architectures(%rip), %r14
    movq	$-1, %r15
    .p2align	4
LBB3_1:                                 ## %next.52.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_3
## %bb.2:                               ## %next.59.i
                                        ##   in Loop: Header=BB3_1 Depth=1
    incq	%r15
    cmpb	$0, 16(%r14)
    leaq	16(%r14), %r14
    jne	LBB3_1
    jmp	LBB3_5
LBB3_3:                                 ## %asmx_cli_architecture.exit
    cmpq	$15, %r15
    ja	LBB3_5
## %bb.4:                               ## %switch.lookup
    leaq	l_switch.table.asmx_target_triple(%rip), %rax
    movq	(%rax,%r15,8), %rbx
LBB3_5:                                 ## %asmx_native_triple.exit
    movq	%rbx, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_cli_has_prefix                 ## -- Begin function cli_has_prefix
    .p2align	4
_cli_has_prefix:                        ## @cli_has_prefix
## %bb.0:                               ## %entry
    movzbl	(%rsi), %ecx
    movl	$1, %eax
    testb	%cl, %cl
    je	LBB4_5
## %bb.1:                               ## %next.136.preheader
    incq	%rsi
    .p2align	4
LBB4_2:                                 ## %next.136
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%cl, (%rdi)
    jne	LBB4_3
## %bb.4:                               ## %next.143
                                        ##   in Loop: Header=BB4_2 Depth=1
    incq	%rdi
    movzbl	(%rsi), %ecx
    incq	%rsi
    testb	%cl, %cl
    jne	LBB4_2
LBB4_5:                                 ## %common.ret
    retq
LBB4_3:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_target_class              ## -- Begin function asmx_target_class
    .p2align	4
_asmx_target_class:                     ## @asmx_target_class
## %bb.0:                               ## %entry
    movb	$112, %dl
    leaq	_prefix_powerpc+1(%rip), %rax
    movq	%rdi, %rcx
    .p2align	4
LBB5_1:                                 ## %next.136.i
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	LBB5_2
## %bb.9:                               ## %next.143.i
                                        ##   in Loop: Header=BB5_1 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB5_1
## %bb.10:
    movl	$1, %eax
    retq
LBB5_2:                                 ## %next.136.i10.preheader
    movb	$109, %dl
    leaq	_prefix_mips64+1(%rip), %rax
    movq	%rdi, %rcx
    .p2align	4
LBB5_3:                                 ## %next.136.i10
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	LBB5_4
## %bb.11:                              ## %next.143.i19
                                        ##   in Loop: Header=BB5_3 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB5_3
## %bb.12:
    movl	$2, %eax
    retq
LBB5_4:                                 ## %next.136.i27.preheader
    movb	$116, %dl
    leaq	_prefix_thumb+1(%rip), %rax
    movq	%rdi, %rcx
    .p2align	4
LBB5_5:                                 ## %next.136.i27
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	LBB5_6
## %bb.13:                              ## %next.143.i36
                                        ##   in Loop: Header=BB5_5 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	LBB5_5
## %bb.14:
    movl	$3, %eax
    retq
LBB5_6:                                 ## %next.136.i44.preheader
    movb	$115, %cl
    leaq	_prefix_sparc+1(%rip), %rax
    .p2align	4
LBB5_7:                                 ## %next.136.i44
                                        ## =>This Inner Loop Header: Depth=1
    cmpb	%cl, (%rdi)
    jne	LBB5_8
## %bb.15:                              ## %next.143.i53
                                        ##   in Loop: Header=BB5_7 Depth=1
    incq	%rdi
    movzbl	(%rax), %ecx
    incq	%rax
    testb	%cl, %cl
    jne	LBB5_7
## %bb.16:
    movl	$4, %eax
    retq
LBB5_8:
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_cli                       ## -- Begin function asmx_cli
    .p2align	4
_asmx_cli:                              ## @asmx_cli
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
    movq	%rcx, %r14
    movq	%rdx, %r15
    movl	%edi, %ebp
    leaq	_cli_clang_default(%rip), %rax
    movq	%rax, 16(%rdx)
    leaq	_cli_emit_default(%rip), %rax
    movq	%rax, 56(%rdx)
    cmpl	$2, %edi
    movq	%rsi, (%rsp)                    ## 8-byte Spill
    jne	LBB6_4
## %bb.1:                               ## %next.204
    movq	%rsi, %rdi
    movq	%r14, %rsi
    movq	%r14, %rdx
    movq	%r8, %rbx
    movq	%r8, %rcx
    callq	_asmx_elf_word
    movq	%rax, %r13
    leaq	_cli_help(%rip), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB6_56
## %bb.2:                               ## %next.221
    leaq	_cli_help_short(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB6_56
## %bb.3:                               ## %next.229
    leaq	_cli_version(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$3, %eax
    testq	%rcx, %rcx
    jne	LBB6_56
    jmp	LBB6_5
LBB6_4:                                 ## %bb.argument.preheader
    movq	%r8, %rbx
    movl	$1, %eax
    jb	LBB6_56
LBB6_5:                                 ## %next.242.lr.ph
    movl	%ebp, %eax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movl	$1, %r12d
    movq	(%rsp), %r13                    ## 8-byte Reload
    movq	%rbx, 8(%rsp)                   ## 8-byte Spill
    .p2align	4
LBB6_6:                                 ## %next.242
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB6_16 Depth 2
                                        ##     Child Loop BB6_30 Depth 2
                                        ##     Child Loop BB6_27 Depth 2
                                        ##     Child Loop BB6_43 Depth 2
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbp
    cmpb	$45, (%rax)
    jne	LBB6_10
## %bb.7:                               ## %next.260
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	_cli_stop(%rip), %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_14
## %bb.8:                               ## %bb.last_input
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	2(%r12), %rax
    cmpq	16(%rsp), %rax                  ## 8-byte Folded Reload
    jne	LBB6_55
## %bb.9:                               ## %next.429
                                        ##   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbp
LBB6_10:                                ## %bb.input
                                        ##   in Loop: Header=BB6_6 Depth=1
    cmpq	$0, (%r15)
    jne	LBB6_55
## %bb.11:                              ## %next.445
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, (%r15)
LBB6_12:                                ## %bb.next
                                        ##   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    cmpq	16(%rsp), %r12                  ## 8-byte Folded Reload
    jb	LBB6_6
    jmp	LBB6_13
LBB6_14:                                ## %next.268
                                        ##   in Loop: Header=BB6_6 Depth=1
    cmpb	$0, 1(%rbp)
    je	LBB6_10
## %bb.15:                              ## %bb.split.preheader
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %r13
    .p2align	4
LBB6_16:                                ## %bb.split
                                        ##   Parent Loop BB6_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movzbl	(%r13), %eax
    testl	%eax, %eax
    je	LBB6_23
## %bb.17:                              ## %bb.split
                                        ##   in Loop: Header=BB6_16 Depth=2
    cmpl	$61, %eax
    je	LBB6_19
## %bb.18:                              ## %next.281
                                        ##   in Loop: Header=BB6_16 Depth=2
    incq	%r13
    jmp	LBB6_16
LBB6_19:                                ## %bb.attached
                                        ##   in Loop: Header=BB6_6 Depth=1
    movb	$0, (%r13)
    movq	%rbp, %rdi
    leaq	_cli_extern(%rip), %rsi
    callq	_asmx_streq
    movl	$100, %ebx
    testq	%rax, %rax
    jne	LBB6_22
## %bb.20:                              ## %next.8.i
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    leaq	_cli_extern_data(%rip), %rsi
    callq	_asmx_streq
    movl	$101, %ebx
    testq	%rax, %rax
    jne	LBB6_22
## %bb.21:                              ## %next.16.i
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    leaq	_cli_indirect(%rip), %rsi
    callq	_asmx_streq
    movl	$102, %ebx
    testq	%rax, %rax
    je	LBB6_29
LBB6_22:                                ## %asmx_cli_lookup.exit.thread
                                        ##   in Loop: Header=BB6_6 Depth=1
    movb	$61, (%r13)
    incq	%r13
    jmp	LBB6_39
LBB6_23:                                ## %bb.separate
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    leaq	_cli_extern(%rip), %rsi
    callq	_asmx_streq
    movl	$100, %ebx
    testq	%rax, %rax
    jne	LBB6_36
## %bb.24:                              ## %next.8.i90
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    leaq	_cli_extern_data(%rip), %rsi
    callq	_asmx_streq
    movl	$101, %ebx
    testq	%rax, %rax
    jne	LBB6_36
## %bb.25:                              ## %next.16.i93
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    leaq	_cli_indirect(%rip), %rsi
    callq	_asmx_streq
    movl	$102, %ebx
    testq	%rax, %rax
    jne	LBB6_36
## %bb.26:                              ## %next.29.i96.preheader
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	_cli_options(%rip), %r13
LBB6_27:                                ## %next.29.i96
                                        ##   Parent Loop BB6_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_35
## %bb.28:                              ## %next.36.i106
                                        ##   in Loop: Header=BB6_27 Depth=2
    cmpb	$0, 24(%r13)
    leaq	24(%r13), %r13
    movl	$0, %ebx
    jne	LBB6_27
    jmp	LBB6_36
LBB6_29:                                ## %next.29.i.preheader
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	_cli_options(%rip), %rbx
LBB6_30:                                ## %next.29.i
                                        ##   Parent Loop BB6_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_33
## %bb.31:                              ## %next.36.i
                                        ##   in Loop: Header=BB6_30 Depth=2
    cmpb	$0, 24(%rbx)
    leaq	24(%rbx), %rbx
    jne	LBB6_30
    jmp	LBB6_32
LBB6_33:                                ## %asmx_cli_lookup.exit
                                        ##   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%rbx), %ebx
    movb	$61, (%r13)
    testq	%rbx, %rbx
    je	LBB6_55
## %bb.34:                              ##   in Loop: Header=BB6_6 Depth=1
    incq	%r13
    jmp	LBB6_39
LBB6_35:                                ## %bb.found.i100
                                        ##   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%r13), %ebx
LBB6_36:                                ## %asmx_cli_lookup.exit112
                                        ##   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    cmpq	16(%rsp), %r12                  ## 8-byte Folded Reload
    jae	LBB6_55
## %bb.37:                              ## %next.302
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%r14, %rdx
    movq	8(%rsp), %rcx                   ## 8-byte Reload
    callq	_asmx_elf_word
    cmpb	$45, (%rax)
    je	LBB6_55
## %bb.38:                              ## %next.302
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%rax, %r13
    movl	$0, %eax
    testq	%rbx, %rbx
    je	LBB6_56
LBB6_39:                                ## %next.322
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	-96(%rbx), %rax
    cmpq	$6, %rax
    ja	LBB6_41
## %bb.40:                              ## %next.322
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	LJTI6_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
LBB6_57:                                ## %bb.source_signature
                                        ##   in Loop: Header=BB6_6 Depth=1
    xorl	%esi, %esi
    cmpl	$100, %ebx
    sete	%sil
    movq	%r13, %rdi
    callq	_asmx_native_signature_cli
    jmp	LBB6_60
LBB6_41:                                ## %next.350
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%r13, (%rbx,%r15)
    jmp	LBB6_52
LBB6_42:                                ## %next.52.i.preheader
                                        ##   in Loop: Header=BB6_6 Depth=1
    xorl	%ebx, %ebx
    leaq	_cli_architectures(%rip), %rbp
    .p2align	4
LBB6_43:                                ## %next.52.i
                                        ##   Parent Loop BB6_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_50
## %bb.44:                              ## %next.59.i
                                        ##   in Loop: Header=BB6_43 Depth=2
    decq	%rbx
    cmpb	$0, 16(%rbp)
    leaq	16(%rbp), %rbp
    movl	$0, %eax
    jne	LBB6_43
    jmp	LBB6_56
LBB6_45:                                ## %bb.source_arity
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    leaq	64(%r15), %rbx
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_55
## %bb.46:                              ## %next.373
                                        ##   in Loop: Header=BB6_6 Depth=1
    cmpq	$8, (%rbx)
    ja	LBB6_55
## %bb.47:                              ## %next.379
                                        ##   in Loop: Header=BB6_6 Depth=1
    movb	$1, 73(%r15)
    jmp	LBB6_52
LBB6_59:                                ## %bb.source_data
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    callq	_asmx_native_external_data_cli
    jmp	LBB6_60
LBB6_58:                                ## %bb.indirect_signature
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    callq	_asmx_native_indirect_cli
LBB6_60:                                ## %bb.source_data
                                        ##   in Loop: Header=BB6_6 Depth=1
    testl	%eax, %eax
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    movq	(%rsp), %r13                    ## 8-byte Reload
    je	LBB6_12
    jmp	LBB6_55
LBB6_48:                                ## %bb.os_runtime
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	_cli_system(%rip), %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_53
## %bb.49:                              ## %bb.system_runtime
                                        ##   in Loop: Header=BB6_6 Depth=1
    movb	$0, 74(%r15)
    jmp	LBB6_52
LBB6_50:                                ## %asmx_cli_architecture.exit
                                        ##   in Loop: Header=BB6_6 Depth=1
    cmpq	$1, %rbx
    je	LBB6_55
## %bb.51:                              ## %next.361
                                        ##   in Loop: Header=BB6_6 Depth=1
    negb	%bl
    movb	%bl, 72(%r15)
LBB6_52:                                ## %bb.next
                                        ##   in Loop: Header=BB6_6 Depth=1
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    movq	(%rsp), %r13                    ## 8-byte Reload
    jmp	LBB6_12
LBB6_53:                                ## %next.408
                                        ##   in Loop: Header=BB6_6 Depth=1
    leaq	_cli_external(%rip), %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	8(%rsp), %rbx                   ## 8-byte Reload
    je	LBB6_55
## %bb.54:                              ## %next.416
                                        ##   in Loop: Header=BB6_6 Depth=1
    movb	$1, 74(%r15)
    movq	(%rsp), %r13                    ## 8-byte Reload
    jmp	LBB6_12
LBB6_13:
    movl	$1, %eax
    jmp	LBB6_56
LBB6_32:                                ## %asmx_cli_lookup.exit.thread117
    movb	$61, (%r13)
LBB6_55:
    xorl	%eax, %eax
LBB6_56:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
    .p2align	2
    .data_region jt32
L6_0_set_42 = LBB6_42-LJTI6_0
L6_0_set_45 = LBB6_45-LJTI6_0
L6_0_set_57 = LBB6_57-LJTI6_0
L6_0_set_48 = LBB6_48-LJTI6_0
L6_0_set_59 = LBB6_59-LJTI6_0
L6_0_set_58 = LBB6_58-LJTI6_0
LJTI6_0:
    .long	L6_0_set_42
    .long	L6_0_set_45
    .long	L6_0_set_57
    .long	L6_0_set_48
    .long	L6_0_set_57
    .long	L6_0_set_59
    .long	L6_0_set_58
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_cli_options                    ## @cli_options
_cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_cli_architectures              ## @cli_architectures
_cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"

    .globl	_cli_help                       ## @cli_help
_cli_help:
    .asciz	"--help"

    .globl	_cli_help_short                 ## @cli_help_short
_cli_help_short:
    .asciz	"-h"

    .globl	_cli_version                    ## @cli_version
_cli_version:
    .asciz	"--version"

    .globl	_cli_stop                       ## @cli_stop
_cli_stop:
    .asciz	"--"

    .globl	_cli_clang_default              ## @cli_clang_default
_cli_clang_default:
    .asciz	"clang"

    .globl	_cli_emit_default               ## @cli_emit_default
_cli_emit_default:
    .asciz	"asm"

    .globl	_cli_system                     ## @cli_system
_cli_system:
    .asciz	"system"

    .globl	_cli_external                   ## @cli_external
_cli_external:
    .asciz	"external"

    .globl	_cli_extern                     ## @cli_extern
_cli_extern:
    .asciz	"--extern"

    .globl	_cli_extern_data                ## @cli_extern_data
_cli_extern_data:
    .asciz	"--extern-data"

    .globl	_cli_indirect                   ## @cli_indirect
_cli_indirect:
    .asciz	"--indirect"

    .globl	_triple_x86_64                  ## @triple_x86_64
_triple_x86_64:
    .asciz	"x86_64-linux-gnu"

    .globl	_triple_aarch64                 ## @triple_aarch64
_triple_aarch64:
    .asciz	"aarch64-linux-gnu"

    .globl	_triple_riscv64                 ## @triple_riscv64
_triple_riscv64:
    .asciz	"riscv64-linux-gnu"

    .globl	_triple_armv7                   ## @triple_armv7
_triple_armv7:
    .asciz	"armv7-linux-gnueabihf"

    .globl	_triple_thumbv7                 ## @triple_thumbv7
_triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"

    .globl	_triple_powerpc64le             ## @triple_powerpc64le
_triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"

    .globl	_triple_powerpc64               ## @triple_powerpc64
_triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"

    .globl	_triple_s390x                   ## @triple_s390x
_triple_s390x:
    .asciz	"s390x-linux-gnu"

    .globl	_triple_loongarch64             ## @triple_loongarch64
_triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"

    .globl	_triple_i386                    ## @triple_i386
_triple_i386:
    .asciz	"i386-linux-gnu"

    .globl	_triple_riscv32                 ## @triple_riscv32
_triple_riscv32:
    .asciz	"riscv32-linux-gnu"

    .globl	_triple_mips64                  ## @triple_mips64
_triple_mips64:
    .asciz	"mips64-linux-gnuabi64"

    .globl	_triple_mips64el                ## @triple_mips64el
_triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"

    .globl	_triple_mips                    ## @triple_mips
_triple_mips:
    .asciz	"mips-linux-gnu"

    .globl	_triple_mipsel                  ## @triple_mipsel
_triple_mipsel:
    .asciz	"mipsel-linux-gnu"

    .globl	_triple_sparc                   ## @triple_sparc
_triple_sparc:
    .asciz	"sparcv9-linux-gnu"

    .globl	_prefix_powerpc                 ## @prefix_powerpc
_prefix_powerpc:
    .asciz	"powerpc64"

    .globl	_prefix_mips64                  ## @prefix_mips64
_prefix_mips64:
    .asciz	"mips64"

    .globl	_prefix_thumb                   ## @prefix_thumb
_prefix_thumb:
    .asciz	"thumb"

    .globl	_prefix_sparc                   ## @prefix_sparc
_prefix_sparc:
    .asciz	"sparc"

    .section	__DATA,__const
    .p2align	3, 0x0                          ## @switch.table.asmx_target_triple
l_switch.table.asmx_target_triple:
    .quad	_triple_x86_64
    .quad	_triple_aarch64
    .quad	_triple_riscv64
    .quad	_triple_armv7
    .quad	_triple_thumbv7
    .quad	_triple_powerpc64le
    .quad	_triple_powerpc64
    .quad	_triple_s390x
    .quad	_triple_loongarch64
    .quad	_triple_i386
    .quad	_triple_riscv32
    .quad	_triple_mips64
    .quad	_triple_mips64el
    .quad	_triple_mips
    .quad	_triple_mipsel
    .quad	_triple_sparc

.subsections_via_symbols
