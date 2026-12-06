    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_native_data_section       ## -- Begin function asmx_native_data_section
    .p2align	4
_asmx_native_data_section:              ## @asmx_native_data_section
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
    cmpb	$46, (%rdi)
    jne	LBB0_6
## %bb.1:                               ## %next.11.preheader
    movq	%rdi, %rbx
    leaq	_native_data_sections(%rip), %r14
    leaq	_native_data_sections+9(%rip), %r12
    jmp	LBB0_2
    .p2align	4
LBB0_5:                                 ## %bb.advance
                                        ##   in Loop: Header=BB0_2 Depth=1
    movq	%r12, %r14
    cmpb	$0, (%r12)
    leaq	9(%r12), %r12
    je	LBB0_6
LBB0_2:                                 ## %next.11
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    callq	_strlen
    movq	%rax, %r15
    movq	%rbx, %rdi
    movq	%r14, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB0_5
## %bb.3:                               ## %next.23
                                        ##   in Loop: Header=BB0_2 Depth=1
    movzbl	(%rbx,%r15), %ecx
    movl	$1, %eax
    testl	%ecx, %ecx
    je	LBB0_7
## %bb.4:                               ## %next.23
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpl	$46, %ecx
    jne	LBB0_5
    jmp	LBB0_7
LBB0_6:
    xorl	%eax, %eax
LBB0_7:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_data_line          ## -- Begin function asmx_native_data_line
    .p2align	4
_asmx_native_data_line:                 ## @asmx_native_data_line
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
    movq	%rsi, %r12
    movq	%rdi, %r15
    movq	(%rdi), %r14
    leaq	_native_data_section_directive(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_3
## %bb.1:                               ## %next.52
    cmpq	$2, %r12
    jae	LBB1_9
LBB1_2:                                 ## %bb.invalid
    movq	$-1, %rax
    jmp	LBB1_28
LBB1_3:                                 ## %bb.direct_section
    movq	%rbx, (%rsp)                    ## 8-byte Spill
    cmpb	$46, (%r14)
    jne	LBB1_16
## %bb.4:                               ## %next.11.i33.preheader
    leaq	_native_data_sections(%rip), %r13
    leaq	_native_data_sections+9(%rip), %rbx
    jmp	LBB1_6
    .p2align	4
LBB1_5:                                 ## %bb.advance.i39
                                        ##   in Loop: Header=BB1_6 Depth=1
    movq	%rbx, %r13
    cmpb	$0, (%rbx)
    leaq	9(%rbx), %rbx
    je	LBB1_16
LBB1_6:                                 ## %next.11.i33
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	_strlen
    movq	%rax, %rbp
    movq	%r14, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB1_5
## %bb.7:                               ## %next.23.i45
                                        ##   in Loop: Header=BB1_6 Depth=1
    movzbl	(%r14,%rbp), %eax
    testl	%eax, %eax
    je	LBB1_15
## %bb.8:                               ## %next.23.i45
                                        ##   in Loop: Header=BB1_6 Depth=1
    cmpl	$46, %eax
    jne	LBB1_5
    jmp	LBB1_15
LBB1_9:                                 ## %next.56
    movq	8(%r15), %r14
    cmpb	$46, (%r14)
    jne	LBB1_23
## %bb.10:                              ## %next.11.i.preheader
    leaq	_native_data_sections(%rip), %r15
    leaq	_native_data_sections+9(%rip), %r13
    jmp	LBB1_12
    .p2align	4
LBB1_11:                                ## %bb.advance.i
                                        ##   in Loop: Header=BB1_12 Depth=1
    movq	%r13, %r15
    cmpb	$0, (%r13)
    leaq	9(%r13), %r13
    je	LBB1_23
LBB1_12:                                ## %next.11.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	_strlen
    movq	%rax, %r12
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB1_11
## %bb.13:                              ## %next.23.i
                                        ##   in Loop: Header=BB1_12 Depth=1
    movzbl	(%r14,%r12), %eax
    testl	%eax, %eax
    je	LBB1_15
## %bb.14:                              ## %next.23.i
                                        ##   in Loop: Header=BB1_12 Depth=1
    cmpl	$46, %eax
    jne	LBB1_11
LBB1_15:                                ## %common.ret.loopexit69
    movl	$1, %eax
    jmp	LBB1_28
LBB1_16:                                ## %next.86
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    je	LBB1_27
## %bb.17:                              ## %next.88
    leaq	_native_data_text_section(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB1_28
## %bb.18:                              ## %next.96
    cmpq	$2, %r12
    jne	LBB1_20
## %bb.19:                              ## %next.100
    movq	8(%r15), %rcx
    movl	$1, %eax
    cmpb	$58, (%rcx)
    je	LBB1_28
LBB1_20:                                ## %next.113.preheader
    leaq	_native_data_directives(%rip), %rbx
    movq	%rbx, %r15
    .p2align	4
LBB1_21:                                ## %next.113
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_15
## %bb.22:                              ## %next.120
                                        ##   in Loop: Header=BB1_21 Depth=1
    movq	%rbx, %rdi
    callq	_strlen
    leaq	1(%r15,%rax), %rbx
    cmpb	$0, 1(%r15,%rax)
    movq	%rbx, %r15
    jne	LBB1_21
    jmp	LBB1_2
LBB1_23:                                ## %next.63
    testq	%rbx, %rbx
    je	LBB1_27
## %bb.24:                              ## %next.65
    leaq	_native_data_stack(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB1_28
## %bb.25:                              ## %next.73
    leaq	_native_data_stack_quoted(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB1_28
    jmp	LBB1_2
LBB1_27:
    xorl	%eax, %eax
LBB1_28:                                ## %common.ret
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
    .globl	_asmx_lower_data_address        ## -- Begin function asmx_lower_data_address
    .p2align	4
_asmx_lower_data_address:               ## @asmx_lower_data_address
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
    jne	LBB2_8
## %bb.1:                               ## %next.141
    movq	%rdx, %r15
    movq	%rdi, %r12
    movq	%rsi, %rbx
    movq	%r8, %r13
    cmpq	$2, %r8
    leaq	_native_data_a64_adr(%rip), %rax
    leaq	_native_data_rv_adr(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	(%rdx), %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_8
## %bb.2:                               ## %next.158
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB2_8
## %bb.3:                               ## %next.166
    movq	24(%r15), %r14
    movq	%r14, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB2_8
## %bb.4:                               ## %next.173
    movq	8(%r15), %rdi
    cmpq	$2, %r13
    jne	LBB2_5
## %bb.6:                               ## %bb.a64
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB2_8
LBB2_10:                                ## %next.188
    movq	%r12, %rdi
    cmpb	$48, (%rax)
    jne	LBB2_11
## %bb.12:                              ## %bb.skip
    movb	$0, (%rdi)
    movl	$1, %eax
    jmp	LBB2_9
LBB2_5:                                 ## %next.177
    callq	_asmx_rv_register
    testq	%rax, %rax
    jne	LBB2_10
LBB2_8:
    xorl	%eax, %eax
LBB2_9:                                 ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB2_11:                                ## %next.194
    movq	%rax, 8(%rbx)
    leaq	_native_data_address(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB2_9
    .cfi_endproc
                                        ## -- End function
    .globl	_native_data_character          ## -- Begin function native_data_character
    .p2align	4
_native_data_character:                 ## @native_data_character
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %eax
    retq
                                        ## -- End function
    .globl	_asmx_arm_page_begin            ## -- Begin function asmx_arm_page_begin
    .p2align	4
_asmx_arm_page_begin:                   ## @asmx_arm_page_begin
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
    movq	%rcx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %r12
    cmpq	$7, %rsi
    je	LBB4_2
## %bb.1:                               ## %entry
    cmpq	$4, %r14
    jne	LBB4_13
LBB4_2:                                 ## %next.236
    movq	%rdx, %r15
    movq	(%r12), %rdi
    leaq	_native_data_adrp(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_13
## %bb.3:                               ## %next.246
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	LBB4_13
## %bb.4:                               ## %next.254
    movq	8(%r12), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB4_13
## %bb.5:                               ## %next.264
    cmpb	$48, (%rax)
    jne	LBB4_6
LBB4_13:
    xorl	%eax, %eax
LBB4_14:                                ## %common.ret
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
LBB4_6:                                 ## %next.270
    leaq	24(%r12), %rcx
    cmpq	$7, %r14
    jne	LBB4_7
## %bb.8:                               ## %next.272
    movq	(%rcx), %rcx
    cmpb	$58, (%rcx)
    jne	LBB4_13
## %bb.9:                               ## %next.280
    movq	%rax, %r13
    movq	32(%r12), %rdi
    leaq	_native_data_got(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_13
## %bb.10:                              ## %next.290
    movq	40(%r12), %rax
    cmpb	$58, (%rax)
    jne	LBB4_13
## %bb.11:                              ## %next.298
    addq	$48, %r12
    movq	%r12, %rcx
    jmp	LBB4_12
LBB4_7:
    movq	%rax, %r13
LBB4_12:                                ## %bb.save_symbol
    movq	(%rcx), %r12
    movq	%r12, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB4_13
## %bb.15:                              ## %next.307
    movq	%r12, %rdi
    callq	_strlen
    leaq	1(%rax), %rdx
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	_memcpy
    cmpq	$7, %r14
    sete	40(%rbx)
    movq	%r13, %rax
    jmp	LBB4_14
    .cfi_endproc
                                        ## -- End function
    .globl	_native_data_lo_address         ## -- Begin function native_data_lo_address
    .p2align	4
_native_data_lo_address:                ## @native_data_lo_address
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
    movq	%r8, %r12
    movq	%rcx, %rbx
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	%rdi, %r15
    movq	(%rdi,%rsi,8), %rdi
    movl	$120, %esi
    movq	%r8, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB5_6
## %bb.1:                               ## %next.343
    movq	%r13, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_6
## %bb.2:                               ## %next.350
    movq	8(%r15,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	LBB5_6
## %bb.3:                               ## %next.361
    movq	16(%r15,%r14,8), %rax
    cmpb	$58, (%rax)
    jne	LBB5_6
## %bb.4:                               ## %next.372
    movq	24(%r15,%r14,8), %rdi
    cmpb	$0, 40(%r12)
    leaq	_native_data_lo12(%rip), %rax
    leaq	_native_data_got_lo12(%rip), %rsi
    cmoveq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_6
## %bb.5:                               ## %next.392
    movq	32(%r15,%r14,8), %rax
    cmpb	$58, (%rax)
    jne	LBB5_6
## %bb.7:                               ## %next.403
    movq	40(%r15,%r14,8), %rdi
    movq	%rbx, %rsi
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    jmp	_asmx_streq                     ## TAILCALL
LBB5_6:                                 ## %common.ret
    xorl	%eax, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_arm_page_pair             ## -- Begin function asmx_arm_page_pair
    .p2align	4
_asmx_arm_page_pair:                    ## @asmx_arm_page_pair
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
    movq	%rdx, %r13
    movq	%rsi, %r14
    movq	(%rdx), %rbp
    cmpb	$0, 40(%rsi)
    je	LBB6_16
## %bb.1:                               ## %bb.got_load
    cmpq	$11, %r15
    jne	LBB6_36
## %bb.2:                               ## %next.493
    movq	%r9, %r15
    movq	%rdi, %r12
    leaq	_native_data_ldr(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.3:                               ## %next.501
    movq	32(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB6_36
## %bb.4:                               ## %next.343.i117
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.5:                               ## %next.350.i120
    movq	40(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.6:                               ## %next.361.i130
    movq	48(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.7:                               ## %next.372.i139
    movq	56(%r13), %rdi
    cmpb	$0, 40(%r14)
    leaq	_native_data_lo12(%rip), %rax
    leaq	_native_data_got_lo12(%rip), %rsi
    cmoveq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.8:                               ## %next.392.i151
    movq	64(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.9:                               ## %native_data_lo_address.exit165
    movq	72(%r13), %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.10:                              ## %next.513
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.11:                              ## %next.521
    movq	24(%r13), %rax
    cmpb	$91, (%rax)
    jne	LBB6_36
## %bb.12:                              ## %next.529
    movq	80(%r13), %rax
    cmpb	$93, (%rax)
    jne	LBB6_36
## %bb.13:                              ## %next.537
    movq	8(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB6_36
## %bb.14:                              ## %next.547
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	LBB6_36
## %bb.79:                              ## %next.553
    movq	%r13, 8(%r14)
    leaq	_native_data_address(%rip), %rsi
    movq	%r12, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    jmp	LBB6_80
LBB6_16:                                ## %next.428
    movq	%r9, %r12
    movq	%rdi, 8(%rsp)                   ## 8-byte Spill
    leaq	_native_data_a64_add(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_30
## %bb.17:                              ## %next.436
    cmpq	$9, %r15
    jne	LBB6_36
## %bb.18:                              ## %next.440
    movq	24(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB6_36
## %bb.19:                              ## %next.343.i
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.20:                              ## %next.350.i
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.21:                              ## %next.361.i
    movq	40(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.22:                              ## %next.372.i
    movq	48(%r13), %rdi
    cmpb	$0, 40(%r14)
    leaq	_native_data_lo12(%rip), %rax
    leaq	_native_data_got_lo12(%rip), %rsi
    cmoveq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.23:                              ## %next.392.i
    movq	56(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.24:                              ## %native_data_lo_address.exit
    movq	64(%r13), %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.25:                              ## %next.452
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.26:                              ## %next.460
    movq	8(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB6_36
## %bb.27:                              ## %next.470
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	LBB6_83
## %bb.28:                              ## %next.476
    movq	%r13, 8(%r14)
    leaq	_native_data_address(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r14, %rdx
    movq	%r12, %rcx
LBB6_80:                                ## %next.727
    callq	_asmx_render
LBB6_81:                                ## %next.727
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
LBB6_82:                                ## %next.727
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	LBB6_84
LBB6_83:                                ## %bb.kill_page
    leaq	_native_data_page_kill(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB6_84
LBB6_30:                                ## %bb.transfer
    cmpq	$11, %r15
    jne	LBB6_36
## %bb.31:                              ## %next.575.preheader
    leaq	_native_data_a64_memory(%rip), %r15
    .p2align	4
LBB6_32:                                ## %next.575
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB6_42
## %bb.33:                              ## %next.582
                                        ##   in Loop: Header=BB6_32 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	LBB6_32
    jmp	LBB6_36
LBB6_42:                                ## %bb.read_transfer
    movzbl	6(%r15), %r15d
    movq	32(%r13), %rdi
    movl	$120, %esi
    movq	%r14, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB6_36
## %bb.43:                              ## %next.343.i192
    movq	%rbx, %rdi
    movq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.44:                              ## %next.350.i195
    movq	40(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.45:                              ## %next.361.i205
    movq	48(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.46:                              ## %next.372.i214
    movq	56(%r13), %rdi
    cmpb	$0, 40(%r14)
    leaq	_native_data_lo12(%rip), %rax
    leaq	_native_data_got_lo12(%rip), %rsi
    cmoveq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.47:                              ## %next.392.i226
    movq	64(%r13), %rax
    cmpb	$58, (%rax)
    jne	LBB6_36
## %bb.48:                              ## %native_data_lo_address.exit240
    movq	72(%r13), %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_36
## %bb.49:                              ## %next.602
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB6_36
## %bb.50:                              ## %next.610
    movq	24(%r13), %rax
    cmpb	$91, (%rax)
    jne	LBB6_36
## %bb.51:                              ## %next.618
    movq	80(%r13), %rax
    cmpb	$93, (%rax)
    jne	LBB6_36
## %bb.52:                              ## %next.626
    movl	%r15d, %ebp
    andl	$7, %ebp
    movq	8(%r13), %rdi
    movzbl	(%rdi), %eax
    leal	-119(%rax), %ecx
    cmpb	$2, %cl
    jae	LBB6_86
## %bb.53:                              ## %bb.integer_transfer
    movzbl	%al, %esi
    cmpb	$119, %al
    sete	%al
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	%r14, %rdx
    callq	_asmx_arm_register
    jmp	LBB6_89
LBB6_86:                                ## %next.639
    testq	%rbp, %rbp
    jne	LBB6_36
## %bb.88:                              ## %next.641
    xorl	%esi, %esi
    cmpb	$115, %al
    sete	%sil
    movq	%rsi, 16(%rsp)                  ## 8-byte Spill
    xorq	$5, %rsi
    movq	%r14, %rdx
    callq	_asmx_arm_float_register
LBB6_89:                                ## %bb.native_width
    movq	%rax, %r13
    testq	%rax, %rax
    je	LBB6_36
## %bb.90:                              ## %next.661
    movzbl	(%r13), %eax
    movb	%al, 7(%rsp)                    ## 1-byte Spill
    cmpb	$48, %al
    jne	LBB6_94
## %bb.91:                              ## %next.661
    movl	%r15d, %eax
    andl	$8, %eax
    jne	LBB6_94
LBB6_36:
    xorl	%eax, %eax
LBB6_84:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB6_94:                                ## %next.672
    leaq	_native_data_width32(%rip), %rax
    leaq	_native_data_width64(%rip), %rcx
    cmpb	$0, 16(%rsp)                    ## 1-byte Folded Reload
    cmovneq	%rax, %rcx
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    cmpq	$3, %rbp
    ja	LBB6_36
## %bb.95:                              ## %next.672
    leaq	LJTI6_0(%rip), %rax
    movslq	(%rax,%rbp,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
LBB6_96:                                ## %bb.byte
    leaq	_native_data_width8(%rip), %rax
    jmp	LBB6_99
LBB6_97:                                ## %bb.half
    leaq	_native_data_width16(%rip), %rax
    jmp	LBB6_99
LBB6_98:                                ## %bb.signed
    leaq	_native_data_signed32(%rip), %rax
LBB6_99:                                ## %bb.emit
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
LBB6_100:                               ## %bb.emit
    leaq	_native_data_address_temp(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%r13, 8(%r14)
    movq	%r15, %r12
    andq	$8, %r12
    leaq	_native_data_page_load(%rip), %rcx
    leaq	_native_data_page_store(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    cmpb	$118, 7(%rsp)                   ## 1-byte Folded Reload
    jne	LBB6_103
## %bb.101:                             ## %bb.emit
    testq	%r12, %r12
    jne	LBB6_103
## %bb.102:                             ## %next.717
    movl	$2, %ecx
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    movq	%r14, %rsi
    movq	%r13, %rdx
    callq	_asmx_arm_vector_low
    jmp	LBB6_81
LBB6_103:                               ## %bb.join
    testb	$8, %r15b
    je	LBB6_82
    jmp	LBB6_83
    .cfi_endproc
    .p2align	2
    .data_region jt32
L6_0_set_100 = LBB6_100-LJTI6_0
L6_0_set_96 = LBB6_96-LJTI6_0
L6_0_set_97 = LBB6_97-LJTI6_0
L6_0_set_98 = LBB6_98-LJTI6_0
LJTI6_0:
    .long	L6_0_set_100
    .long	L6_0_set_96
    .long	L6_0_set_97
    .long	L6_0_set_98
    .end_data_region
                                        ## -- End function
    .globl	_asmx_lower_arm_address         ## -- Begin function asmx_lower_arm_address
    .p2align	4
_asmx_lower_arm_address:                ## @asmx_lower_arm_address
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
    movq	%r8, %r14
    movq	%rcx, %r13
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, (%rsp)                    ## 8-byte Spill
    leaq	256(%rsi), %r12
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    callq	_asmx_arm_page_begin
    testq	%rax, %rax
    je	LBB7_4
## %bb.1:                               ## %next.764
    movq	%rax, %rbp
    movzbl	40(%rbx), %ecx
    movq	%r14, %rdi
    movq	%rax, %rsi
    movq	%r12, %rdx
    callq	_asmx_remember_address
    testq	%rax, %rax
    je	LBB7_20
## %bb.2:                               ## %next.777
    leaq	_native_data_page_kill(%rip), %rsi
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
LBB7_3:                                 ## %common.ret
    movl	$1, %eax
    jmp	LBB7_21
LBB7_4:                                 ## %bb.maybe_low
    cmpq	$0, 64(%r14)
    je	LBB7_13
## %bb.5:                               ## %next.792
    movq	%r13, %rax
    orq	$2, %rax
    cmpq	$11, %rax
    jne	LBB7_14
## %bb.6:                               ## %next.801
    xorl	%eax, %eax
    cmpq	$11, %r13
    sete	%al
    movq	24(%r15,%rax,8), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB7_20
## %bb.7:                               ## %next.814
    movq	%rax, %rbp
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	_asmx_address_register
    testq	%rax, %rax
    je	LBB7_20
## %bb.8:                               ## %next.821
    movq	%rax, %r12
    movq	(%rax), %rax
    movq	16(%rax), %rcx
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	32(%rax), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	8(%r15), %rdi
    xorl	%esi, %esi
    cmpb	$119, (%rdi)
    setne	%sil
    addq	$119, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB7_11
## %bb.9:                               ## %next.844
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	_asmx_address_register
    testq	%rax, %rax
    je	LBB7_11
## %bb.10:                              ## %next.844
    cmpq	%r12, %rax
    jne	LBB7_20
LBB7_11:                                ## %bb.apply
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movb	%al, 40(%rbx)
    movq	(%rsp), %rdi                    ## 8-byte Reload
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    movq	16(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_arm_page_pair
    testq	%rax, %rax
    je	LBB7_20
## %bb.12:                              ## %next.877
    movq	%r12, %rdi
    callq	_asmx_discard_address
    jmp	LBB7_3
LBB7_14:                                ## %bb.ordinary_alu
    cmpq	$4, %r13
    jb	LBB7_20
## %bb.15:                              ## %next.884
    movq	(%r15), %r12
    leaq	_native_data_page_safe(%rip), %r13
    .p2align	4
LBB7_16:                                ## %next.891
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB7_18
## %bb.17:                              ## %bb.look_alu
                                        ##   in Loop: Header=BB7_16 Depth=1
    cmpb	$0, 4(%r13)
    leaq	4(%r13), %r13
    jne	LBB7_16
    jmp	LBB7_20
LBB7_18:                                ## %bb.checked_alu
    movq	8(%r15), %rdi
    xorl	%esi, %esi
    cmpb	$119, (%rdi)
    setne	%sil
    addq	$119, %rsi
    movq	%rbx, %rdx
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB7_20
## %bb.19:                              ## %next.917
    movq	%r14, %rdi
    movq	%rax, %rsi
    callq	_asmx_address_register
    testq	%rax, %rax
    je	LBB7_13
LBB7_20:                                ## %bb.invalid
    movq	$-1, %rax
    jmp	LBB7_21
LBB7_13:
    xorl	%eax, %eax
LBB7_21:                                ## %common.ret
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
    .globl	_native_data_text               ## -- Begin function native_data_text
    .p2align	4
_native_data_text:                      ## @native_data_text
## %bb.0:                               ## %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
    popq	%rcx
    retq
                                        ## -- End function
    .globl	_native_external_data           ## -- Begin function native_external_data
    .p2align	4
_native_external_data:                  ## @native_external_data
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbx
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    leaq	56(%rdi), %r13
    movq	(%rsi), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    leaq	104(%rsi), %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    addq	$120, %rsi
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    xorl	%ebp, %ebp
    movq	$-1, %r15
    .p2align	4
LBB9_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r13), %r13
    testq	%r13, %r13
    je	LBB9_2
## %bb.3:                               ## %next.952
                                        ##   in Loop: Header=BB9_1 Depth=1
    movq	8(%r13), %r12
    movq	%r12, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_get_native_signature
    testq	%rax, %rax
    jne	LBB9_6
## %bb.4:                               ## %next.961
                                        ##   in Loop: Header=BB9_1 Depth=1
    movq	16(%r13), %r14
    xorl	%esi, %esi
    testq	%r14, %r14
    sete	%sil
    orl	$-2, %esi
    movq	%r12, %rdi
    movl	$1, %edx
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_reference_function
    testl	%eax, %eax
    je	LBB9_6
## %bb.5:                               ## %next.980
                                        ##   in Loop: Header=BB9_1 Depth=1
    orq	%r14, %rbp
    testq	%r14, %r14
    leaq	_native_thread_external(%rip), %rsi
    leaq	_native_section_external(%rip), %rax
    cmoveq	%rax, %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    jne	LBB9_1
    jmp	LBB9_6
LBB9_2:
    movq	%rbp, %r15
LBB9_6:                                 ## %common.ret
    movq	%r15, %rax
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_data_blob               ## -- Begin function native_data_blob
    .p2align	4
_native_data_blob:                      ## @native_data_blob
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
    movq	%rsi, 8(%rsp)                   ## 8-byte Spill
    movq	%rdi, %r12
    addq	$8192, %r8                      ## imm = 0x2000
    movq	8(%rdx), %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	16(%rdx), %rax
    movq	32(%rdx), %r15
    movq	40(%rdx), %rbp
    testb	$1, %al
    leaq	_native_section_const(%rip), %rsi
    leaq	_native_section_global(%rip), %rdi
    cmoveq	%rsi, %rdi
    testl	$1024, %eax                     ## imm = 0x400
    leaq	_native_section_public(%rip), %rsi
    leaq	_native_thread_local(%rip), %rax
    cmoveq	%rsi, %rax
    movq	64(%rdx), %r13
    movq	%rcx, 8192(%rbx)
    movq	%rbp, 8200(%rbx)
    movq	%rdi, 8208(%rbx)
    leaq	_native_section_header(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r8, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r12, %r14
    movq	%r12, %rsi
    callq	_fputs
    movl	$1, %r12d
    cmpl	$-1, %eax
    je	LBB10_6
## %bb.1:                               ## %next.1066
    cmpq	$8, 16(%rsp)                    ## 8-byte Folded Reload
    jne	LBB10_2
## %bb.3:                               ## %bb.zero
    leaq	_native_section_zero(%rip), %rdi
    movq	%r14, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    jne	LBB10_4
    jmp	LBB10_6
LBB10_2:                                ## %next.1070
    addq	8(%rsp), %r15                   ## 8-byte Folded Reload
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    callq	_asmx_emit_native_hex
    testq	%rax, %rax
    jne	LBB10_6
LBB10_4:                                ## %bb.align
    cmpq	$1, %r13
    adcq	$0, %r13
    leaq	-1(%r13), %rax
    testq	%rax, %r13
    jne	LBB10_6
## %bb.5:                               ## %next.1102
    movq	%r13, 8192(%rbx)
    leaq	_native_section_align(%rip), %rsi
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_fputs
    xorl	%r12d, %r12d
    cmpl	$-1, %eax
    sete	%r12b
LBB10_6:                                ## %common.ret
    movq	%r12, %rax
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
    .globl	_asmx_emit_native_hex           ## -- Begin function asmx_emit_native_hex
    .p2align	4
_asmx_emit_native_hex:                  ## @asmx_emit_native_hex
## %bb.0:                               ## %entry
    pushq	%rbp
    pushq	%r15
    pushq	%r14
    pushq	%r13
    pushq	%r12
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    testq	%rdx, %rdx
    je	LBB11_1
## %bb.2:                               ## %next.1128
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %r13
    leaq	_native_section_open(%rip), %rdi
    movq	%rbx, %rsi
    callq	_fputs
    movl	$1, %ecx
    cmpl	$-1, %eax
    je	LBB11_10
## %bb.3:                               ## %bb.byte.preheader
    xorl	%ebp, %ebp
    leaq	_native_section_hex(%rip), %r14
    movq	%r15, %rax
    .p2align	4
LBB11_4:                                ## %bb.byte
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r13,%rbp), %ecx
    movl	%ecx, %edx
    shrl	$4, %edx
    andl	$15, %ecx
    movzbl	(%rdx,%r14), %edx
    movzbl	(%rcx,%r14), %ecx
    movb	$92, (%rax)
    movb	%dl, 1(%rax)
    movb	%cl, 2(%rax)
    addq	$3, %rax
    incq	%rbp
    movq	%rax, %rcx
    subq	%r15, %rcx
    cmpq	$240, %rcx
    setb	%cl
    cmpq	%r12, %rbp
    setb	%dl
    testb	%dl, %cl
    jne	LBB11_4
## %bb.5:                               ## %bb.flush
                                        ##   in Loop: Header=BB11_4 Depth=1
    movb	$0, (%rax)
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB11_6
## %bb.7:                               ## %next.1184
                                        ##   in Loop: Header=BB11_4 Depth=1
    movq	%r15, %rax
    cmpq	%r12, %rbp
    jb	LBB11_4
## %bb.8:
    leaq	_native_section_close(%rip), %rdi
    jmp	LBB11_9
LBB11_1:
    leaq	_native_section_zero(%rip), %rdi
LBB11_9:                                ## %bb.finish
    movq	%rbx, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    jmp	LBB11_10
LBB11_6:
    movl	$1, %ecx
LBB11_10:                               ## %bb.done
    movq	%rcx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
                                        ## -- End function
    .globl	_native_data_symbol             ## -- Begin function native_data_symbol
    .p2align	4
_native_data_symbol:                    ## @native_data_symbol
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
    movq	%r9, 40(%rsp)                   ## 8-byte Spill
    movq	%r8, 48(%rsp)                   ## 8-byte Spill
    movq	%rcx, 32(%rsp)                  ## 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %r15
    movq	%rdi, %rbx
    movq	112(%rsp), %rax
    movzbl	8240(%rax), %ebp
    movzbl	8241(%rax), %r14d
    xorl	%r12d, %r12d
    movl	$4, %edx
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB12_15
## %bb.1:                               ## %next.1219
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	_asmx_elf_string
    movl	$1, %r12d
    testq	%rax, %rax
    je	LBB12_15
## %bb.2:                               ## %next.1228
    movq	%rax, %r13
    testb	%bpl, %bpl
    je	LBB12_3
## %bb.4:                               ## %bb.elf64
    movzbl	4(%rbx), %r15d
    movzbl	5(%rbx), %eax
    movb	%al, 31(%rsp)                   ## 1-byte Spill
    movl	$8, %esi
    movl	$8, %edx
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbp
    movl	$16, %esi
    movl	$8, %edx
    jmp	LBB12_5
LBB12_3:                                ## %next.1230
    movzbl	12(%rbx), %r15d
    movzbl	13(%rbx), %eax
    movb	%al, 31(%rsp)                   ## 1-byte Spill
    movl	$4, %esi
    movl	$4, %edx
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rbp
    movl	$8, %esi
    movl	$4, %edx
LBB12_5:                                ## %bb.metadata
    movq	%rbx, %rdi
    movq	%r14, %rcx
    callq	_asmx_elf_word
    movq	%rax, %rsi
    movzbl	%r15b, %eax
    movl	%eax, %ebx
    shrl	$4, %ebx
    andq	$15, %rax
    sete	%dl
    cmpq	$6, %rax
    sete	%cl
    orb	%dl, %cl
    cmpb	$36, (%r13)
    jne	LBB12_9
## %bb.6:                               ## %bb.metadata
    testq	%rbx, %rbx
    jne	LBB12_9
## %bb.7:                               ## %bb.metadata
    testb	%cl, %cl
    je	LBB12_9
## %bb.8:
    xorl	%r12d, %r12d
LBB12_15:                               ## %common.ret
    movq	%r12, %rax
LBB12_16:                               ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB12_9:                                ## %next.1291
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	16(%rdx), %r14
    xorl	%edx, %edx
    cmpl	$2, %eax
    setb	%dl
    testl	$1024, %r14d                    ## imm = 0x400
    movzbl	%cl, %eax
    cmovnel	%eax, %edx
    cmpb	$47, %r15b
    ja	LBB12_15
## %bb.10:                              ## %next.1291
    testb	%dl, %dl
    je	LBB12_15
## %bb.11:                              ## %next.1313
    movzbl	31(%rsp), %r15d                 ## 1-byte Folded Reload
    testb	$1, %r15b
    jne	LBB12_15
## %bb.12:                              ## %next.1324
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	40(%rax), %rax
    subq	%rbp, %rax
    setb	%cl
    cmpq	%rax, %rsi
    seta	%al
    orb	%cl, %al
    jne	LBB12_15
## %bb.13:                              ## %next.1339
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    leaq	_native_section_reserved(%rip), %rsi
    movl	$10, %edx
    movq	%r13, %rdi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB12_15
## %bb.14:                              ## %next.1348
    xorl	%esi, %esi
    testl	$1024, %r14d                    ## imm = 0x400
    sete	%sil
    movq	40(%rsp), %rax                  ## 8-byte Reload
    leaq	104(%rax), %rcx
    leaq	120(%rax), %r8
    orl	$-2, %esi
    movq	%r13, %rdi
    movl	$1, %edx
    callq	_asmx_reference_function
    testl	%eax, %eax
    je	LBB12_15
## %bb.17:                              ## %next.1366
    andb	$3, %r15b
    cmpq	$2, %rbx
    leaq	_native_section_weak(%rip), %rax
    leaq	_native_section_public(%rip), %rcx
    cmovneq	%rcx, %rax
    testq	%rbx, %rbx
    leaq	_native_section_local(%rip), %rdx
    cmovneq	%rax, %rdx
    leaq	_native_section_hidden(%rip), %rax
    cmoveq	%rcx, %rax
    cmpb	$2, %r15b
    cmovneq	%rcx, %rax
    testl	$1024, %r14d                    ## imm = 0x400
    leaq	_native_thread_alias(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rsi, 16(%rsp)
    movq	%rax, 8(%rsp)
    movq	%rdx, (%rsp)
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	112(%rsp), %rsi
    movq	%r13, %rdx
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	48(%rsp), %r8                   ## 8-byte Reload
    movq	%rbp, %r9
    callq	_native_data_alias
    jmp	LBB12_16
    .cfi_endproc
                                        ## -- End function
    .globl	_native_data_alias              ## -- Begin function native_data_alias
    .p2align	4
_native_data_alias:                     ## @native_data_alias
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
    movq	%r9, %r14
    movq	%r8, %r15
    movq	%rdx, %rax
    movq	%rsi, %rbx
    movq	%rdi, %r12
    movq	64(%rsp), %rdx
    movq	56(%rsp), %rsi
    movq	48(%rsp), %rdi
    leaq	8192(%rbx), %r13
    movq	%rcx, 8192(%rbx)
    movq	%rdi, 8200(%rbx)
    movq	%rsi, 8208(%rbx)
    movq	%rdx, 8216(%rbx)
    leaq	_native_alias_head(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r13, %rdx
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%r15, 8200(%rbx)
    movq	%r14, 8216(%rbx)
    leaq	_native_alias_tail(%rip), %rsi
    movq	%rax, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	(%r12), %rsi
    movq	%rbx, %rdi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_data_symbols            ## -- Begin function native_data_symbols
    .p2align	4
_native_data_symbols:                   ## @native_data_symbols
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
    movq	%rcx, %r15
    movq	152(%rsp), %rcx
    movzbl	8240(%rcx), %r12d
    xorl	%eax, %eax
    testb	%r12b, %r12b
    setne	%al
    leaq	16(,%rax,8), %rbx
    movl	$1, %eax
    cmpq	%rbx, 72(%r8)
    jne	LBB14_21
## %bb.1:                               ## %next.1495
    movq	%rdi, %rbp
    movq	%r9, 72(%rsp)                   ## 8-byte Spill
    movzbl	8241(%rcx), %eax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movq	40(%r8), %r14
    movq	48(%r8), %rcx
    movq	32(%r8), %r13
    addq	%rdi, %r13
    movq	%rsi, 56(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%r15, %r8
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB14_20
## %bb.2:                               ## %next.1520
    cmpq	$3, 8(%r15)
    jne	LBB14_20
## %bb.3:                               ## %next.1526
    xorl	%eax, %eax
    testb	%r12b, %r12b
    sete	%cl
    testq	%r14, %r14
    je	LBB14_19
## %bb.4:                               ## %next.1542.lr.ph
    movq	40(%r15), %rdx
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	32(%r15), %rdx
    addq	%rbp, %rdx
    movq	%rdx, 16(%rsp)                  ## 8-byte Spill
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	56(%rdx), %rdx
    movq	%rdx, 64(%rsp)                  ## 8-byte Spill
    movb	%cl, %al
    leaq	6(,%rax,8), %rax
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    xorl	%eax, %eax
    testb	%r12b, %r12b
    sete	%al
    leaq	4(,%rax,8), %rax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    jmp	LBB14_6
    .p2align	4
LBB14_5:                                ## %bb.advance
                                        ##   in Loop: Header=BB14_6 Depth=1
    addq	%rbx, %r13
    testq	%r14, %r14
    je	LBB14_19
LBB14_6:                                ## %next.1542
                                        ## =>This Inner Loop Header: Depth=1
    subq	%rbx, %r14
    jb	LBB14_20
## %bb.7:                               ## %next.1550
                                        ##   in Loop: Header=BB14_6 Depth=1
    movl	$2, %edx
    movq	%r13, %rdi
    movq	80(%rsp), %rsi                  ## 8-byte Reload
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB14_12
## %bb.8:                               ## %next.1560
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	%rax, %r12
    cmpq	64(%rsp), %rax                  ## 8-byte Folded Reload
    jae	LBB14_5
## %bb.9:                               ## %next.1565
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	72(%rsp), %rax                  ## 8-byte Reload
    cmpb	$0, (%r12,%rax)
    je	LBB14_5
## %bb.10:                              ## %next.1570
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	%rbp, %rdi
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	%r12, %rcx
    movq	%r15, %r8
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB14_20
## %bb.11:                              ## %next.1583
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	152(%rsp), %rax
    movq	%rax, (%rsp)
    movq	%r13, %rdi
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	144(%rsp), %r9
    callq	_native_data_symbol
    testq	%rax, %rax
    je	LBB14_5
    jmp	LBB14_20
    .p2align	4
LBB14_12:                               ## %bb.undefined
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	48(%rsp), %rax                  ## 8-byte Reload
    movzbl	(%rax,%r13), %eax
    andb	$15, %al
    cmpb	$6, %al
    jne	LBB14_5
## %bb.13:                              ## %next.1611
                                        ##   in Loop: Header=BB14_6 Depth=1
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_elf_word
    testq	%rax, %rax
    je	LBB14_20
## %bb.14:                              ## %next.1620
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	%rax, %rdx
    callq	_asmx_elf_string
    testq	%rax, %rax
    je	LBB14_20
## %bb.15:                              ## %next.1629
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	144(%rsp), %rcx
    movq	144(%rcx), %rsi
    movq	%rax, %rdi
    callq	_asmx_find_native_external_data
    testq	%rax, %rax
    je	LBB14_5
## %bb.16:                              ## %next.1638
                                        ##   in Loop: Header=BB14_6 Depth=1
    movq	$1, 16(%rax)
    jmp	LBB14_5
LBB14_20:
    movl	$1, %eax
LBB14_21:                               ## %common.ret
    addq	$88, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB14_19:
    xorl	%eax, %eax
    jmp	LBB14_21
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_native_elf_data      ## -- Begin function asmx_emit_native_elf_data
    .p2align	4
_asmx_emit_native_elf_data:             ## @asmx_emit_native_elf_data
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
    subq	$136, %rsp
    .cfi_def_cfa_offset 192
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, %rbp
    cmpq	$2, (%rdx)
    movq	%r8, %r12
    sete	8240(%r8)
    movq	%rcx, %rbx
    cmpq	$2, 8(%rdx)
    movq	%rsi, %r13
    sete	8241(%r8)
    movq	%rdi, %r14
    addq	$8248, %r8                      ## imm = 0x2038
    movq	56(%rdx), %r15
    movq	64(%rdx), %rcx
    movq	%r8, 56(%rsp)                   ## 8-byte Spill
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB15_1
## %bb.2:                               ## %next.1685
    movq	%rbx, 80(%rsp)                  ## 8-byte Spill
    movq	8288(%r12), %rax
    movq	%rax, 128(%rsp)                 ## 8-byte Spill
    movq	8280(%r12), %rax
    movq	%r14, 40(%rsp)                  ## 8-byte Spill
    addq	%r14, %rax
    movq	%rax, 120(%rsp)                 ## 8-byte Spill
    movl	$1, %ebx
    movl	$1, %esi
    movq	%r15, %rdi
    callq	_calloc
    testq	%rax, %rax
    je	LBB15_58
## %bb.3:                               ## %bb.sections.preheader
    movq	%rax, %r14
    cmpq	$2, %r15
    jb	LBB15_4
## %bb.5:                               ## %next.1703.lr.ph
    movq	%r15, 64(%rsp)                  ## 8-byte Spill
    movq	%r14, 32(%rsp)                  ## 8-byte Spill
    leaq	8328(%r12), %rax
    movq	%rax, 112(%rsp)                 ## 8-byte Spill
    movl	$1, %eax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movl	$1, %r15d
    movq	$0, 104(%rsp)                   ## 8-byte Folded Spill
    movq	$0, 96(%rsp)                    ## 8-byte Folded Spill
    movq	%r12, 88(%rsp)                  ## 8-byte Spill
    movq	%r13, 72(%rsp)                  ## 8-byte Spill
    movq	40(%rsp), %rbx                  ## 8-byte Reload
    leaq	8248(%r12), %r14
    jmp	LBB15_6
LBB15_17:                               ##   in Loop: Header=BB15_6 Depth=1
    movq	88(%rsp), %r12                  ## 8-byte Reload
    movq	72(%rsp), %r13                  ## 8-byte Reload
LBB15_20:                               ## %bb.next_section
                                        ##   in Loop: Header=BB15_6 Depth=1
    movq	40(%rsp), %rbx                  ## 8-byte Reload
    movq	56(%rsp), %r14                  ## 8-byte Reload
LBB15_21:                               ## %bb.next_section
                                        ##   in Loop: Header=BB15_6 Depth=1
    incq	%r15
    cmpq	64(%rsp), %r15                  ## 8-byte Folded Reload
    je	LBB15_22
LBB15_6:                                ## %next.1703
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB15_13 Depth 2
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r15, %rcx
    movq	%r14, %r8
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB15_7
## %bb.8:                               ## %next.1716
                                        ##   in Loop: Header=BB15_6 Depth=1
    movq	8256(%r12), %rax
    cmpq	$8, %rax
    je	LBB15_10
## %bb.9:                               ## %next.1716
                                        ##   in Loop: Header=BB15_6 Depth=1
    cmpq	$1, %rax
    jne	LBB15_21
LBB15_10:                               ## %next.1727
                                        ##   in Loop: Header=BB15_6 Depth=1
    movq	(%r14), %rdx
    movq	120(%rsp), %rdi                 ## 8-byte Reload
    movq	128(%rsp), %rsi                 ## 8-byte Reload
    callq	_asmx_elf_string
    testq	%rax, %rax
    je	LBB15_7
## %bb.11:                              ## %next.1738
                                        ##   in Loop: Header=BB15_6 Depth=1
    movq	%rax, %r14
    cmpb	$46, (%rax)
    jne	LBB15_20
## %bb.12:                              ## %next.11.i.preheader
                                        ##   in Loop: Header=BB15_6 Depth=1
    leaq	_native_data_sections+9(%rip), %r13
    leaq	_native_data_sections(%rip), %r12
    jmp	LBB15_13
    .p2align	4
LBB15_16:                               ## %bb.advance.i
                                        ##   in Loop: Header=BB15_13 Depth=2
    movq	%r13, %r12
    cmpb	$0, (%r13)
    leaq	9(%r13), %r13
    je	LBB15_17
LBB15_13:                               ## %next.11.i
                                        ##   Parent Loop BB15_6 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%r12, %rdi
    callq	_strlen
    movq	%rax, %rbx
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%rax, %rdx
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB15_16
## %bb.14:                              ## %next.23.i
                                        ##   in Loop: Header=BB15_13 Depth=2
    movzbl	(%r14,%rbx), %eax
    testl	%eax, %eax
    je	LBB15_18
## %bb.15:                              ## %next.23.i
                                        ##   in Loop: Header=BB15_13 Depth=2
    cmpl	$46, %eax
    jne	LBB15_16
LBB15_18:                               ## %next.1743
                                        ##   in Loop: Header=BB15_6 Depth=1
    movq	88(%rsp), %r12                  ## 8-byte Reload
    movq	8264(%r12), %rbx
    movl	%ebx, %eax
    andl	$6, %eax
    cmpl	$2, %eax
    movq	72(%rsp), %r13                  ## 8-byte Reload
    jne	LBB15_7
## %bb.19:                              ## %next.1751
                                        ##   in Loop: Header=BB15_6 Depth=1
    movl	$12, %edx
    movq	%r14, %rdi
    leaq	_native_section_relro(%rip), %rsi
    callq	_strncmp
    andl	$1024, %ebx                     ## imm = 0x400
    orq	%rbx, 96(%rsp)                  ## 8-byte Folded Spill
    cmpl	$1, %eax
    movl	$0, %eax
    adcb	$1, %al
    testq	%rbx, %rbx
    movzbl	%al, %eax
    movl	$3, %ecx
    cmovnel	%ecx, %eax
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movb	%al, (%r15,%rcx)
    incq	104(%rsp)                       ## 8-byte Folded Spill
    jmp	LBB15_20
LBB15_1:
    movl	$1, %ebx
    jmp	LBB15_58
LBB15_4:
    xorl	%r15d, %r15d
    xorl	%r13d, %r13d
    movq	80(%rsp), %rbx                  ## 8-byte Reload
LBB15_51:                               ## %bb.externals
    movq	144(%rbx), %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    callq	_native_external_data
    movl	$1, %ecx
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    testq	%rax, %rax
    js	LBB15_57
## %bb.52:                              ## %next.1984
    orq	%r13, %rax
    je	LBB15_53
## %bb.54:                              ## %next.1989
    movq	136(%rbx), %rax
    movq	8(%rax), %rdi
    testq	%rdi, %rdi
    je	LBB15_56
## %bb.55:                              ## %next.1995
    leaq	_native_thread_target(%rip), %rsi
    callq	_strstr
    testq	%rax, %rax
    je	LBB15_57
LBB15_56:                               ## %bb.tls_declaration
    movq	(%rbx), %rsi
    leaq	_native_thread_intrinsic(%rip), %rdi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    jmp	LBB15_57
LBB15_7:
    movq	32(%rsp), %r14                  ## 8-byte Reload
    xorl	%r15d, %r15d
    jmp	LBB15_57
LBB15_22:                               ## %bb.relocation_check
    cmpq	$0, 104(%rsp)                   ## 8-byte Folded Reload
    je	LBB15_23
## %bb.24:                              ## %next.1780
    movl	$8, %esi
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    callq	_calloc
    testq	%rax, %rax
    movq	32(%rsp), %r14                  ## 8-byte Reload
    je	LBB15_25
## %bb.26:                              ## %next.1791.lr.ph
    movq	%rax, %r15
    movl	$1, %eax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movl	$1, %ebx
    jmp	LBB15_27
    .p2align	4
LBB15_35:                               ## %bb.next_relocation
                                        ##   in Loop: Header=BB15_27 Depth=1
    incq	%rbx
    cmpq	%rbx, 64(%rsp)                  ## 8-byte Folded Reload
    je	LBB15_36
LBB15_27:                               ## %next.1791
                                        ## =>This Inner Loop Header: Depth=1
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	56(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB15_57
## %bb.28:                              ## %next.1804
                                        ##   in Loop: Header=BB15_27 Depth=1
    movq	8256(%r12), %rax
    cmpq	$9, %rax
    je	LBB15_30
## %bb.29:                              ## %next.1804
                                        ##   in Loop: Header=BB15_27 Depth=1
    cmpq	$4, %rax
    jne	LBB15_35
LBB15_30:                               ## %next.1815
                                        ##   in Loop: Header=BB15_27 Depth=1
    movq	8304(%r12), %rax
    cmpq	64(%rsp), %rax                  ## 8-byte Folded Reload
    jae	LBB15_57
## %bb.31:                              ## %next.1822
                                        ##   in Loop: Header=BB15_27 Depth=1
    movzbl	(%rax,%r14), %ecx
    testl	%ecx, %ecx
    je	LBB15_35
## %bb.32:                              ## %next.1822
                                        ##   in Loop: Header=BB15_27 Depth=1
    cmpl	$3, %ecx
    je	LBB15_57
## %bb.33:                              ## %next.1831
                                        ##   in Loop: Header=BB15_27 Depth=1
    cmpq	$0, (%r15,%rax,8)
    jne	LBB15_57
## %bb.34:                              ## %next.1838
                                        ##   in Loop: Header=BB15_27 Depth=1
    movq	%rbx, (%r15,%rax,8)
    jmp	LBB15_35
LBB15_53:
    movq	$0, 48(%rsp)                    ## 8-byte Folded Spill
    jmp	LBB15_57
LBB15_23:
    xorl	%r15d, %r15d
    movq	32(%rsp), %r14                  ## 8-byte Reload
LBB15_45:                               ## %next.1931.lr.ph
    movl	$1, %eax
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movl	$1, %ebx
    jmp	LBB15_46
    .p2align	4
LBB15_49:                               ## %bb.next_table
                                        ##   in Loop: Header=BB15_46 Depth=1
    incq	%rbx
    cmpq	%rbx, 64(%rsp)                  ## 8-byte Folded Reload
    je	LBB15_50
LBB15_46:                               ## %next.1931
                                        ## =>This Inner Loop Header: Depth=1
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	112(%rsp), %r8                  ## 8-byte Reload
    callq	_asmx_elf_section
    testq	%rax, %rax
    je	LBB15_57
## %bb.47:                              ## %next.1944
                                        ##   in Loop: Header=BB15_46 Depth=1
    cmpq	$2, 8336(%r12)
    jne	LBB15_49
## %bb.48:                              ## %next.1950
                                        ##   in Loop: Header=BB15_46 Depth=1
    movq	%r12, 8(%rsp)
    movq	80(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    movq	112(%rsp), %r8                  ## 8-byte Reload
    movq	%r14, %r9
    callq	_native_data_symbols
    testq	%rax, %rax
    je	LBB15_49
    jmp	LBB15_57
LBB15_25:
    xorl	%r15d, %r15d
    jmp	LBB15_57
LBB15_50:
    movq	80(%rsp), %rbx                  ## 8-byte Reload
    movq	96(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB15_51
LBB15_36:                               ## %bb.emit
    movq	80(%rsp), %rax                  ## 8-byte Reload
    movq	(%rax), %rbx
    movq	%r15, %r13
    leaq	8(%r15), %r14
    movl	$1, %r15d
    jmp	LBB15_37
LBB15_41:                               ## %next.1888
                                        ##   in Loop: Header=BB15_37 Depth=1
    movq	%rbx, %rdi
    movq	40(%rsp), %rsi                  ## 8-byte Reload
    movq	56(%rsp), %rdx                  ## 8-byte Reload
    movq	%r15, %rcx
    callq	_native_data_blob
    testq	%rax, %rax
    je	LBB15_43
    jmp	LBB15_39
LBB15_37:                               ## %next.1851
                                        ## =>This Inner Loop Header: Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movzbl	(%rax,%r15), %r12d
    testb	%r12b, %r12b
    je	LBB15_43
## %bb.38:                              ## %next.1856
                                        ##   in Loop: Header=BB15_37 Depth=1
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	72(%rsp), %rsi                  ## 8-byte Reload
    movq	%rbp, %rdx
    movq	%r15, %rcx
    movq	56(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_elf_section
    movl	$1, %ecx
    movq	%rcx, 48(%rsp)                  ## 8-byte Spill
    testq	%rax, %rax
    je	LBB15_39
## %bb.40:                              ## %next.1869
                                        ##   in Loop: Header=BB15_37 Depth=1
    movq	88(%rsp), %r8                   ## 8-byte Reload
    movq	8264(%r8), %rcx
    xorl	%eax, %eax
    cmpb	$2, %r12b
    sete	%al
    notq	%rax
    andq	%rcx, %rax
    movl	%ecx, %edx
    shrl	$8, %edx
    movl	%ecx, %esi
    shrl	$16, %esi
    movl	%ecx, %edi
    shrl	$24, %edi
    movq	%rcx, %r11
    shrq	$32, %r11
    movq	%rcx, %r9
    shrq	$40, %r9
    movq	%rcx, %r10
    shrq	$48, %r10
    shrq	$56, %rcx
    movd	%eax, %xmm0
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r11d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    pinsrb	$7, %ecx, %xmm0
    movq	%xmm0, 8264(%r8)
    movq	(%r14), %r9
    testq	%r9, %r9
    je	LBB15_41
## %bb.59:                              ## %bb.emit_relocated
                                        ##   in Loop: Header=BB15_37 Depth=1
    andl	$1, %eax
    movq	%r8, 8(%rsp)
    movq	80(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, (%rsp)
    movq	%rax, 16(%rsp)
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	72(%rsp), %rsi                  ## 8-byte Reload
    movq	%rbp, %rdx
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	%r15, %r8
    callq	_asmx_emit_native_relocated
    testq	%rax, %rax
    jne	LBB15_39
LBB15_43:                               ## %bb.next_blob
                                        ##   in Loop: Header=BB15_37 Depth=1
    incq	%r15
    addq	$8, %r14
    cmpq	%r15, 64(%rsp)                  ## 8-byte Folded Reload
    jne	LBB15_37
## %bb.44:
    movq	32(%rsp), %r14                  ## 8-byte Reload
    movq	%r13, %r15
    movq	88(%rsp), %r12                  ## 8-byte Reload
    movq	72(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB15_45
LBB15_39:
    movq	32(%rsp), %r14                  ## 8-byte Reload
    movq	%r13, %r15
LBB15_57:                               ## %common.ret.sink.split
    movq	%r15, %rdi
    callq	_free
    movq	%r14, %rdi
    callq	_free
    movq	48(%rsp), %rbx                  ## 8-byte Reload
LBB15_58:                               ## %common.ret
    movq	%rbx, %rax
    addq	$136, %rsp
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
    .globl	_native_data_sections           ## @native_data_sections
_native_data_sections:
    .asciz	".data\000\000\000\000.bss\000\000\000\000\000.rodata\000\000.sdata\000\000\000.sbss\000\000\000\000.srodata\000.tdata\000\000\000.tbss\000\000\000\000"

    .globl	_native_section_header          ## @native_section_header
_native_section_header:
    .asciz	"@asmx.data.#0 = private #s#c [#1 x i8] "

    .globl	_native_section_global          ## @native_section_global
_native_section_global:
    .asciz	"global"

    .globl	_native_section_const           ## @native_section_const
_native_section_const:
    .asciz	"constant"

    .globl	_native_section_open            ## @native_section_open
_native_section_open:
    .asciz	"c\""

    .globl	_native_section_close           ## @native_section_close
_native_section_close:
    .asciz	"\""

    .globl	_native_section_zero            ## @native_section_zero
_native_section_zero:
    .asciz	"zeroinitializer"

    .globl	_native_section_align           ## @native_section_align
_native_section_align:
    .asciz	", align #0\n"

    .globl	_native_section_hex             ## @native_section_hex
_native_section_hex:
    .ascii	"0123456789ABCDEF"

    .globl	_native_section_public          ## @native_section_public
_native_section_public:
    .space	1

    .globl	_native_section_local           ## @native_section_local
_native_section_local:
    .asciz	"private"

    .globl	_native_section_weak            ## @native_section_weak
_native_section_weak:
    .asciz	"weak"

    .globl	_native_section_hidden          ## @native_section_hidden
_native_section_hidden:
    .asciz	" hidden"

    .globl	_native_section_reserved        ## @native_section_reserved
_native_section_reserved:
    .asciz	"asmx.data."

    .globl	_native_section_relro           ## @native_section_relro
_native_section_relro:
    .asciz	".data.rel.ro"

    .globl	_native_thread_local            ## @native_thread_local
_native_thread_local:
    .asciz	"thread_local "

    .globl	_native_thread_alias            ## @native_thread_alias
_native_thread_alias:
    .asciz	" thread_local"

    .globl	_native_thread_intrinsic        ## @native_thread_intrinsic
_native_thread_intrinsic:
    .asciz	"declare ptr @llvm.threadlocal.address.p0(ptr)\n"

    .globl	_native_thread_target           ## @native_thread_target
_native_thread_target:
    .asciz	"-linux-"

    .globl	_native_alias_head              ## @native_alias_head
_native_alias_head:
    .asciz	"@#s = #b#c#d alias [#0 x i8], ptr getelementptr (i8, ptr @asmx.data."

    .globl	_native_alias_tail              ## @native_alias_tail
_native_alias_tail:
    .asciz	"#1, i64 #3)\n"

    .globl	_native_section_external        ## @native_section_external
_native_section_external:
    .asciz	"@#s = external global i8\n"

    .globl	_native_thread_external         ## @native_thread_external
_native_thread_external:
    .asciz	"@#s = external thread_local global i8\n"

    .globl	_native_data_text_section       ## @native_data_text_section
_native_data_text_section:
    .asciz	".text"

    .globl	_native_data_section_directive  ## @native_data_section_directive
_native_data_section_directive:
    .asciz	".section"

    .globl	_native_data_stack              ## @native_data_stack
_native_data_stack:
    .asciz	".note.GNU-stack"

    .globl	_native_data_stack_quoted       ## @native_data_stack_quoted
_native_data_stack_quoted:
    .asciz	"\".note.GNU-stack\""

    .globl	_native_data_a64_adr            ## @native_data_a64_adr
_native_data_a64_adr:
    .asciz	"adr"

    .globl	_native_data_rv_adr             ## @native_data_rv_adr
_native_data_rv_adr:
    .asciz	"lla"

    .globl	_native_data_address            ## @native_data_address
_native_data_address:
    .asciz	"    addr #b, #s\n"

    .globl	_native_data_adrp               ## @native_data_adrp
_native_data_adrp:
    .asciz	"adrp"

    .globl	_native_data_a64_add            ## @native_data_a64_add
_native_data_a64_add:
    .asciz	"add"

    .globl	_native_data_lo12               ## @native_data_lo12
_native_data_lo12:
    .asciz	"lo12"

    .globl	_native_data_got                ## @native_data_got
_native_data_got:
    .asciz	"got"

    .globl	_native_data_got_lo12           ## @native_data_got_lo12
_native_data_got_lo12:
    .asciz	"got_lo12"

    .globl	_native_data_ldr                ## @native_data_ldr
_native_data_ldr:
    .asciz	"ldr"

    .globl	_native_data_page_safe          ## @native_data_page_safe
_native_data_page_safe:
    .asciz	"add\000sub\000and\000orr\000eor\000mov\000mul\000lsl\000lsr\000asr\000"

    .globl	_native_data_a64_memory         ## @native_data_a64_memory
_native_data_a64_memory:
    .asciz	"ldr\000\000\000\000\000ldrb\000\000\001\000ldrh\000\000\002\000ldrsw\000\003\000str\000\000\000\b\000strb\000\000\t\000strh\000\000\n\000"

    .globl	_native_data_address_temp       ## @native_data_address_temp
_native_data_address_temp:
    .asciz	"    addr __asmx_page_address, #s\n"

    .globl	_native_data_page_kill          ## @native_data_page_kill
_native_data_page_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_native_data_page_load          ## @native_data_page_load
_native_data_page_load:
    .asciz	"    load#s #b, __asmx_page_address, 0\n"

    .globl	_native_data_page_store         ## @native_data_page_store
_native_data_page_store:
    .asciz	"    store#s __asmx_page_address, 0, #b\n"

    .globl	_native_data_width8             ## @native_data_width8
_native_data_width8:
    .asciz	"8"

    .globl	_native_data_width16            ## @native_data_width16
_native_data_width16:
    .asciz	"16"

    .globl	_native_data_width32            ## @native_data_width32
_native_data_width32:
    .asciz	"32"

    .globl	_native_data_signed32           ## @native_data_signed32
_native_data_signed32:
    .asciz	"32s"

    .globl	_native_data_width64            ## @native_data_width64
_native_data_width64:
    .asciz	"64"

    .globl	_native_data_directives         ## @native_data_directives
_native_data_directives:
    .asciz	".globl\000.global\000.local\000.hidden\000.weak\000.type\000.size\000.p2align\000.balign\000.align\000.byte\000.value\000.short\000.hword\000.word\000.long\000.quad\000.xword\000.dword\000.gpdword\000.2byte\000.4byte\000.8byte\000.zero\000.space\000.skip\000.ascii\000.asciz\000.string\000.ident\000.addrsig\000.addrsig_sym\000"

.subsections_via_symbols
