    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_clear_x86_tls             ## -- Begin function asmx_clear_x86_tls
    .p2align	4
_asmx_clear_x86_tls:                    ## @asmx_clear_x86_tls
## %bb.0:                               ## %entry
    pushq	%rbx
    movq	%rdi, %rbx
    movq	176(%rdi), %rdi
    testq	%rdi, %rdi
    je	LBB0_2
## %bb.1:                               ## %next.4
    callq	_free
LBB0_2:                                 ## %bb.cleared
    movq	$0, 176(%rbx)
    movq	$0, 184(%rbx)
    movq	$0, 192(%rbx)
    movq	$0, 200(%rbx)
    movq	$0, 208(%rbx)
    popq	%rbx
    retq
                                        ## -- End function
    .globl	_ie_address                     ## -- Begin function ie_address
    .p2align	4
_ie_address:                            ## @ie_address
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
    cmpq	$5, %rdx
    jb	LBB1_13
## %bb.1:                               ## %next.25
    movq	%r8, %r12
    movq	%rcx, %r15
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rsi,%rdi), %rdi
    leaq	_ie_fs(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_13
## %bb.2:                               ## %next.36
    movq	8(%r14,%rbx), %rax
    cmpb	$58, (%rax)
    jne	LBB1_13
## %bb.3:                               ## %next.47
    movq	16(%rbx,%r14), %rdi
    cmpb	$40, (%rdi)
    jne	LBB1_5
## %bb.4:
    addq	$16, %rbx
LBB1_9:                                 ## %bb.open_paren
    movq	8(%r14,%rbx), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    cmpq	%r15, %rax
    jne	LBB1_13
## %bb.10:                              ## %next.94
    movq	16(%rbx,%r14), %rax
    cmpb	$41, (%rax)
    jne	LBB1_13
## %bb.11:
    addq	$16, %rbx
    jmp	LBB1_12
LBB1_5:                                 ## %next.58
    cmpq	$5, %r13
    je	LBB1_13
## %bb.6:                               ## %next.62
    movq	%r12, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_13
## %bb.7:                               ## %next.69
    movq	24(%rbx,%r14), %rax
    cmpb	$40, (%rax)
    jne	LBB1_13
## %bb.8:
    addq	$24, %rbx
    jmp	LBB1_9
LBB1_13:                                ## %bb.no
    xorl	%ebx, %ebx
LBB1_12:                                ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_ie_register                    ## -- Begin function ie_register
    .p2align	4
_ie_register:                           ## @ie_register
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB2_3
## %bb.1:                               ## %next.115
    movl	$52, %esi
    movq	%rbx, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB2_3
## %bb.2:                               ## %next.121
    movl	$50, %esi
    movq	%rbx, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB2_4
LBB2_3:                                 ## %bb.done
    popq	%rbx
    retq
LBB2_4:                                 ## %next.127
    movl	$49, %esi
    movq	%rbx, %rdi
    popq	%rbx
    jmp	_asmx_x86_register              ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_tls_preserves_basis        ## -- Begin function x86_tls_preserves_basis
    .p2align	4
_x86_tls_preserves_basis:               ## @x86_tls_preserves_basis
## %bb.0:                               ## %entry
    movzwl	(%rdi), %eax
    movzbl	2(%rdi), %ecx
    cmpq	$28525, %rax                    ## imm = 0x6F6D
    sete	%dl
    cmpb	$118, %cl
    sete	%sil
    andb	%dl, %sil
    cmpq	$25697, %rax                    ## imm = 0x6461
    sete	%dl
    cmpb	$100, %cl
    sete	%dil
    andb	%dl, %dil
    cmpq	$25964, %rax                    ## imm = 0x656C
    sete	%al
    cmpb	$97, %cl
    sete	%cl
    andb	%al, %cl
    orb	%sil, %dil
    orb	%cl, %dil
    movzbl	%dil, %eax
    retq
                                        ## -- End function
    .globl	_x86_add_thread_pointer         ## -- Begin function x86_add_thread_pointer
    .p2align	4
_x86_add_thread_pointer:                ## @x86_add_thread_pointer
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
    cmpq	$6, %rcx
    jne	LBB4_7
## %bb.1:                               ## %next.176
    movq	%rdx, %r15
    movq	%rdi, %r14
    movq	%rsi, %rbx
    movq	%r8, %r12
    movq	(%rdx), %rdi
    leaq	_ie_add(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_7
## %bb.2:                               ## %next.186
    movq	8(%r15), %rdi
    leaq	_ie_fs(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_7
## %bb.3:                               ## %next.196
    movq	16(%r15), %rax
    cmpb	$58, (%rax)
    jne	LBB4_7
## %bb.4:                               ## %next.204
    movq	24(%r15), %rdi
    leaq	_ie_zero(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_7
## %bb.5:                               ## %next.214
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	LBB4_7
## %bb.6:                               ## %next.222
    movq	40(%r15), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    cmpq	%r12, %rax
    jne	LBB4_7
## %bb.9:                               ## %next.233
    movq	%r12, %rcx
    leaq	_ie_materialize(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB4_8
LBB4_7:
    xorl	%eax, %eax
LBB4_8:                                 ## %common.ret
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_tls_initial     ## -- Begin function asmx_lower_x86_tls_initial
    .p2align	4
_asmx_lower_x86_tls_initial:            ## @asmx_lower_x86_tls_initial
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
    movq	%r8, %rbx
    movq	%rcx, %r13
    movq	%rdx, %r15
    movq	%rsi, 32(%rsp)                  ## 8-byte Spill
    movq	%rdi, %r14
    movq	(%rdx), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    movq	192(%r8), %rbp
    cmpq	$7, %rcx
    jne	LBB5_10
## %bb.1:                               ## %next.258
    leaq	_ie_mov(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_10
## %bb.2:                               ## %next.266
    movq	8(%r15), %r12
    movq	%r12, %rdi
    callq	_asmx_x86_initial_symbol
    testq	%rax, %rax
    je	LBB5_10
## %bb.3:                               ## %next.273
    movq	16(%r15), %rcx
    movq	$-1, %rax
    cmpb	$40, (%rcx)
    jne	LBB5_21
## %bb.4:                               ## %next.281
    movq	24(%r15), %rdi
    leaq	_gd_rip(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_22
## %bb.5:                               ## %next.291
    movq	32(%r15), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	LBB5_21
## %bb.6:                               ## %next.299
    movq	40(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	LBB5_21
## %bb.7:                               ## %next.307
    movq	48(%r15), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB5_22
## %bb.8:                               ## %next.315
    movq	%rax, %r15
    leaq	_ie_rsp(%rip), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_52
LBB5_22:
    movq	$-1, %rax
    jmp	LBB5_21
LBB5_10:                                ## %bb.boundary
    testq	%rbp, %rbp
    je	LBB5_20
## %bb.11:                              ## %next.351
    movq	%r14, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    callq	_x86_add_thread_pointer
    testq	%rax, %rax
    je	LBB5_15
## %bb.12:                              ## %bb.release
    movq	$0, 192(%rbx)
    movq	$0, 40(%rbx)
LBB5_13:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB5_21
LBB5_15:                                ## %next.364
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movzbl	(%rax), %eax
    cmpl	$46, %eax
    je	LBB5_19
## %bb.16:                              ## %next.364
    cmpl	$106, %eax
    je	LBB5_19
## %bb.17:                              ## %next.375
    leaq	_gd_call(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB5_19
## %bb.18:                              ## %next.383
    leaq	_gd_callq(%rip), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_23
LBB5_19:                                ## %bb.clear
    movq	$0, 192(%rbx)
LBB5_20:                                ## %common.ret
    xorl	%eax, %eax
LBB5_21:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB5_23:                                ## %next.391
    cmpq	$2, %r13
    jne	LBB5_26
## %bb.24:                              ## %next.395
    movq	8(%r15), %rax
    cmpb	$58, (%rax)
    je	LBB5_19
    jmp	LBB5_27
LBB5_26:                                ## %bb.scan
    jb	LBB5_19
LBB5_27:                                ## %next.408.lr.ph
    movl	$5, %eax
    subq	%r13, %rax
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movl	$1, %ecx
    movb	$1, %al
    movl	%eax, 20(%rsp)                  ## 4-byte Spill
LBB5_28:                                ## %next.408.outer
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB5_30 Depth 2
    leaq	(,%rcx,8), %r14
    movq	%r13, %rax
    subq	%rcx, %rax
    jmp	LBB5_30
LBB5_29:                                ## %bb.advance
                                        ##   in Loop: Header=BB5_30 Depth=2
    incq	%rcx
    addq	$8, %r14
    movq	48(%rsp), %rax                  ## 8-byte Reload
    decq	%rax
    cmpq	%r13, %rcx
    jae	LBB5_49
LBB5_30:                                ## %next.408
                                        ##   Parent Loop BB5_28 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    cmpq	$5, %rax
    jb	LBB5_42
## %bb.31:                              ## %next.25.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	(%r15,%r14), %rdi
    leaq	_ie_fs(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB5_42
## %bb.32:                              ## %next.36.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	8(%r15,%r14), %rax
    cmpb	$58, (%rax)
    jne	LBB5_42
## %bb.33:                              ## %next.47.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	16(%r15,%r14), %rdi
    cmpb	$40, (%rdi)
    jne	LBB5_38
## %bb.34:                              ##   in Loop: Header=BB5_30 Depth=2
    movq	24(%rsp), %rax                  ## 8-byte Reload
    leaq	(,%rax,8), %r12
    addq	$16, %r12
LBB5_35:                                ## %bb.open_paren.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	8(%r12,%r15), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    cmpq	%rbp, %rax
    jne	LBB5_42
## %bb.36:                              ## %next.94.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	%r12, %rcx
    addq	$16, %rcx
    je	LBB5_42
## %bb.37:                              ## %next.94.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	16(%r12,%r15), %rax
    cmpb	$41, (%rax)
    jne	LBB5_42
    jmp	LBB5_48
LBB5_38:                                ## %next.58.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	40(%rsp), %rax                  ## 8-byte Reload
    addq	24(%rsp), %rax                  ## 8-byte Folded Reload
    je	LBB5_42
## %bb.39:                              ## %next.62.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_42
## %bb.40:                              ## %next.69.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	24(%r15,%r14), %rax
    cmpb	$40, (%rax)
    jne	LBB5_42
## %bb.41:                              ##   in Loop: Header=BB5_30 Depth=2
    leaq	24(%r14), %r12
    jmp	LBB5_35
LBB5_42:                                ## %bb.other
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	(%r15,%r14), %r12
    movl	$56, %esi
    movq	%r12, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB5_46
## %bb.43:                              ## %next.115.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movl	$52, %esi
    movq	%r12, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB5_46
## %bb.44:                              ## %next.121.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movl	$50, %esi
    movq	%r12, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB5_46
## %bb.45:                              ## %next.127.i
                                        ##   in Loop: Header=BB5_30 Depth=2
    movl	$49, %esi
    movq	%r12, %rdi
    callq	_asmx_x86_register
LBB5_46:                                ## %ie_register.exit
                                        ##   in Loop: Header=BB5_30 Depth=2
    cmpq	%rbp, %rax
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB5_29
## %bb.47:                              ## %next.443
                                        ##   in Loop: Header=BB5_30 Depth=2
    movq	$0, 192(%rbx)
    jmp	LBB5_29
LBB5_48:                                ## %bb.advance.thread
                                        ##   in Loop: Header=BB5_28 Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    movq	%rcx, %r14
    callq	_asmx_x86_mark_initial_tls
    shrq	$3, %r14
    incq	%r14
    movl	$0, 20(%rsp)                    ## 4-byte Folded Spill
    movq	%r14, %rcx
    cmpq	%r13, %r14
    jb	LBB5_28
    jmp	LBB5_50
LBB5_49:                                ## %bb.continuation
    testb	$1, 20(%rsp)                    ## 1-byte Folded Reload
    jne	LBB5_19
LBB5_50:                                ## %next.449
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_x86_tls_preserves_basis
    testq	%rax, %rax
    jne	LBB5_20
    jmp	LBB5_19
LBB5_52:                                ## %next.323
    leaq	_ie_initial(%rip), %rcx
    movq	%r14, %rdi
    movq	32(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	_asmx_x86_initial_tls
    movq	%rax, %rdi
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB5_21
## %bb.53:                              ## %next.335
    leaq	_ie_kill(%rip), %rsi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	_asmx_render
    movq	%r15, 192(%rbx)
    jmp	LBB5_13
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_tls_local_name             ## -- Begin function x86_tls_local_name
    .p2align	4
_x86_tls_local_name:                    ## @x86_tls_local_name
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
    movq	%rdi, %r15
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB6_1
## %bb.2:                               ## %next.470
    addq	$56, %rbx
    xorl	%r14d, %r14d
    .p2align	4
LBB6_3:                                 ## %bb.externs
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	LBB6_4
## %bb.5:                               ## %next.474
                                        ##   in Loop: Header=BB6_3 Depth=1
    movq	8(%rbx), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_3
    jmp	LBB6_6
LBB6_1:
    xorl	%r14d, %r14d
    jmp	LBB6_6
LBB6_4:
    movl	$1, %r14d
LBB6_6:                                 ## %common.ret
    movq	%r14, %rax
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_x86_tls_module      ## -- Begin function asmx_lower_x86_tls_module
    .p2align	4
_asmx_lower_x86_tls_module:             ## @asmx_lower_x86_tls_module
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
    movq	%r8, 16(%rsp)                   ## 8-byte Spill
    cmpq	$0, 200(%r8)
    je	LBB7_27
## %bb.1:                               ## %next.496
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %rbx
    leaq	_ld_rax(%rip), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    cmpq	$2, %r12
    jb	LBB7_26
## %bb.2:                               ## %next.506.lr.ph.lr.ph
    movq	16(%rsp), %rax                  ## 8-byte Reload
    addq	$56, %rax
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    movb	$1, %dl
    movl	$1, %ecx
    xorl	%eax, %eax
    movq	%r15, 24(%rsp)                  ## 8-byte Spill
    movq	%r12, 8(%rsp)                   ## 8-byte Spill
    movq	%rbx, 56(%rsp)                  ## 8-byte Spill
LBB7_3:                                 ## %next.506.lr.ph
                                        ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB7_5 Depth 2
                                        ##     Child Loop BB7_19 Depth 2
    movl	%edx, 40(%rsp)                  ## 4-byte Spill
    movl	%eax, 44(%rsp)                  ## 4-byte Spill
    leaq	(,%rcx,8), %r15
    movq	$-24, %r13
    subq	%r15, %r13
    movq	$-16, %r14
    subq	%r15, %r14
    movq	%r15, %rbx
    xorq	$-8, %rbx
    jmp	LBB7_5
    .p2align	4
LBB7_4:                                 ## %bb.advance
                                        ##   in Loop: Header=BB7_5 Depth=2
    incq	%rcx
    addq	$-8, %r13
    addq	$-8, %r14
    addq	$-8, %rbx
    addq	$8, %r15
    cmpq	%r12, %rcx
    jae	LBB7_22
LBB7_5:                                 ## %next.506
                                        ##   Parent Loop BB7_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	%rcx, 32(%rsp)                  ## 8-byte Spill
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	(%rax,%r15), %rbp
    movq	%rbp, %rdi
    callq	_asmx_x86_module_symbol
    testq	%rax, %rax
    jne	LBB7_13
## %bb.6:                               ## %bb.other
                                        ##   in Loop: Header=BB7_5 Depth=2
    movl	$56, %esi
    movq	%rbp, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    je	LBB7_8
## %bb.7:                               ##   in Loop: Header=BB7_5 Depth=2
    movq	8(%rsp), %r12                   ## 8-byte Reload
    jmp	LBB7_11
    .p2align	4
LBB7_8:                                 ## %next.115.i
                                        ##   in Loop: Header=BB7_5 Depth=2
    movl	$52, %esi
    movq	%rbp, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    movq	8(%rsp), %r12                   ## 8-byte Reload
    jne	LBB7_11
## %bb.9:                               ## %next.121.i
                                        ##   in Loop: Header=BB7_5 Depth=2
    movl	$50, %esi
    movq	%rbp, %rdi
    callq	_asmx_x86_register
    testq	%rax, %rax
    jne	LBB7_11
## %bb.10:                              ## %next.127.i
                                        ##   in Loop: Header=BB7_5 Depth=2
    movl	$49, %esi
    movq	%rbp, %rdi
    callq	_asmx_x86_register
    .p2align	4
LBB7_11:                                ## %ie_register.exit
                                        ##   in Loop: Header=BB7_5 Depth=2
    cmpq	48(%rsp), %rax                  ## 8-byte Folded Reload
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB7_4
## %bb.12:                              ## %next.585
                                        ##   in Loop: Header=BB7_5 Depth=2
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	$0, 200(%rax)
    jmp	LBB7_4
    .p2align	4
LBB7_13:                                ## %next.516
                                        ##   in Loop: Header=BB7_3 Depth=1
    movq	%rax, %r12
    movq	8(%rsp), %rax                   ## 8-byte Reload
    subq	32(%rsp), %rax                  ## 8-byte Folded Reload
    cmpq	$4, %rax
    setb	%al
    movl	44(%rsp), %ecx                  ## 4-byte Reload
    orb	%al, %cl
    movq	$-1, %rax
    testb	$1, %cl
    jne	LBB7_28
## %bb.14:                              ## %next.525
                                        ##   in Loop: Header=BB7_3 Depth=1
    movq	24(%rsp), %r15                  ## 8-byte Reload
    movq	%r15, %rcx
    subq	%rbx, %rcx
    movq	(%rcx), %rcx
    cmpb	$40, (%rcx)
    jne	LBB7_28
## %bb.15:                              ## %next.536
                                        ##   in Loop: Header=BB7_3 Depth=1
    movq	%r15, %rax
    subq	%r14, %rax
    movq	(%rax), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    cmpq	48(%rsp), %rax                  ## 8-byte Folded Reload
    jne	LBB7_31
## %bb.16:                              ## %next.550
                                        ##   in Loop: Header=BB7_3 Depth=1
    movq	%r15, %rax
    subq	%r13, %rax
    movq	(%rax), %rax
    cmpb	$41, (%rax)
    jne	LBB7_31
## %bb.17:                              ## %next.561
                                        ##   in Loop: Header=BB7_3 Depth=1
    movb	$0, (%r12)
    movq	%rbp, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB7_29
## %bb.18:                              ## %bb.externs.i.preheader
                                        ##   in Loop: Header=BB7_3 Depth=1
    movq	64(%rsp), %rbx                  ## 8-byte Reload
    .p2align	4
LBB7_19:                                ## %bb.externs.i
                                        ##   Parent Loop BB7_3 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	LBB7_21
## %bb.20:                              ## %next.474.i
                                        ##   in Loop: Header=BB7_19 Depth=2
    movq	8(%rbx), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_19
    jmp	LBB7_29
LBB7_21:                                ## %next.572
                                        ##   in Loop: Header=BB7_3 Depth=1
    movb	$64, (%r12)
    movq	56(%rsp), %rbx                  ## 8-byte Reload
    movq	%rbp, 32(%rbx)
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    addq	$4, %rcx
    movb	$1, %al
    xorl	%edx, %edx
    movq	8(%rsp), %r12                   ## 8-byte Reload
    cmpq	%r12, %rcx
    jb	LBB7_3
    jmp	LBB7_23
LBB7_22:                                ## %bb.completed
    testb	$1, 40(%rsp)                    ## 1-byte Folded Reload
    movq	24(%rsp), %r15                  ## 8-byte Reload
    jne	LBB7_26
LBB7_23:                                ## %next.591
    movq	(%r15), %rax
    movzwl	(%rax), %edi
    movzbl	2(%rax), %r8d
    cmpq	$28525, %rdi                    ## imm = 0x6F6D
    setne	%r9b
    cmpb	$118, %r8b
    setne	%dl
    cmpq	$25697, %rdi                    ## imm = 0x6461
    setne	%cl
    cmpb	$100, %r8b
    setne	%sil
    cmpq	$25964, %rdi                    ## imm = 0x656C
    sete	%dil
    cmpb	$97, %r8b
    sete	%r8b
    xorl	%eax, %eax
    testb	%r8b, %dil
    jne	LBB7_28
## %bb.24:                              ## %next.591
    orb	%dl, %r9b
    je	LBB7_28
## %bb.25:                              ## %next.591
    orb	%sil, %cl
    je	LBB7_28
LBB7_26:                                ## %bb.clear
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	$0, 200(%rax)
LBB7_27:                                ## %common.ret
    xorl	%eax, %eax
LBB7_28:                                ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB7_29:                                ## %x86_tls_local_name.exit.thread
    movb	$64, (%r12)
LBB7_31:
    movq	$-1, %rax
    jmp	LBB7_28
    .cfi_endproc
                                        ## -- End function
    .globl	_x86_resolve_tls_descriptor     ## -- Begin function x86_resolve_tls_descriptor
    .p2align	4
_x86_resolve_tls_descriptor:            ## @x86_resolve_tls_descriptor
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
    movq	$-1, %rax
    cmpq	$5, %rcx
    jne	LBB8_12
## %bb.1:                               ## %next.612
    movq	16(%rdx), %rcx
    cmpb	$40, (%rcx)
    jne	LBB8_12
## %bb.2:                               ## %next.620
    movq	%rdi, %r15
    movq	%rsi, %r14
    movq	%r9, %rbx
    movq	%r8, %rbp
    movq	%rdx, %r12
    movq	24(%rdx), %rdi
    leaq	_ld_rax(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_11
## %bb.3:                               ## %next.630
    movq	32(%r12), %rax
    cmpb	$41, (%rax)
    movq	$-1, %rax
    jne	LBB8_12
## %bb.4:                               ## %next.638
    movq	8(%r12), %r12
    cmpb	$42, (%r12)
    jne	LBB8_12
## %bb.5:                               ## %next.646
    incq	%r12
    movq	%r12, %r13
    .p2align	4
LBB8_6:                                 ## %bb.scan
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r13), %ecx
    testl	%ecx, %ecx
    je	LBB8_12
## %bb.7:                               ## %bb.scan
                                        ##   in Loop: Header=BB8_6 Depth=1
    cmpl	$64, %ecx
    je	LBB8_9
## %bb.8:                               ## %next.657
                                        ##   in Loop: Header=BB8_6 Depth=1
    incq	%r13
    jmp	LBB8_6
LBB8_9:                                 ## %bb.relocation
    leaq	_descriptor_call(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_13
## %bb.10:                              ## %next.667
    leaq	_descriptor_lower_call(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_11
LBB8_13:                                ## %bb.descriptor
    movb	$0, (%r13)
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	_asmx_streq
    movb	$64, (%r13)
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB8_12
## %bb.14:                              ## %next.686
    leaq	_descriptor_load(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	%rbp, %rdi
    callq	_asmx_clear_x86_tls
    leaq	_ld_rax(%rip), %rdi
    movl	$56, %esi
    callq	_asmx_x86_register
    movq	%rax, 192(%rbp)
    movq	$0, 40(%rbp)
    movl	$1, %eax
    jmp	LBB8_12
LBB8_11:
    movq	$-1, %rax
LBB8_12:                                ## %common.ret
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
    .globl	_asmx_lower_x86_tls_dynamic     ## -- Begin function asmx_lower_x86_tls_dynamic
    .p2align	4
_asmx_lower_x86_tls_dynamic:            ## @asmx_lower_x86_tls_dynamic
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
    movq	%rcx, %r13
    movq	%rdx, %rbx
    movq	%rsi, %r15
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movq	176(%r8), %r12
    movq	%r8, 40(%rsp)                   ## 8-byte Spill
    movq	184(%r8), %rbp
    movq	(%rdx), %r14
    leaq	_gd_data16(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_2
## %bb.1:                               ## %bb.data_prefix
    cmpq	$1, %r12
    movl	$2, %eax
    sbbq	$0, %rax
    cmpq	%rax, %rbp
    setb	%al
    cmpq	$1, %r13
    sete	%cl
    testb	%cl, %al
    movq	40(%rsp), %r13                  ## 8-byte Reload
    jne	LBB9_4
    jmp	LBB9_5
LBB9_2:                                 ## %next.729
    movq	%r13, 16(%rsp)                  ## 8-byte Spill
    movq	%rbp, 32(%rsp)                  ## 8-byte Spill
    movq	%rbx, 8(%rsp)                   ## 8-byte Spill
    movq	%r15, 48(%rsp)                  ## 8-byte Spill
    leaq	_gd_rex64(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_10
## %bb.3:                               ## %bb.rex_prefix
    testq	%r12, %r12
    setne	%al
    movq	32(%rsp), %rbp                  ## 8-byte Reload
    cmpq	$3, %rbp
    setb	%cl
    andb	%al, %cl
    cmpq	$1, 16(%rsp)                    ## 8-byte Folded Reload
    sete	%al
    andb	%cl, %al
    cmpb	$1, %al
    movq	40(%rsp), %r13                  ## 8-byte Reload
    jne	LBB9_5
LBB9_4:                                 ## %next.916
    cmpq	$2, 208(%r13)
    jne	LBB9_6
LBB9_5:                                 ## %bb.invalid
    movq	$-1, %rax
    jmp	LBB9_9
LBB9_6:                                 ## %next.922
    incq	%rbp
    movq	%rbp, 184(%r13)
LBB9_7:                                 ## %common.ret
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movb	$0, (%rax)
LBB9_8:                                 ## %common.ret
    movl	$1, %eax
LBB9_9:                                 ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB9_10:                                ## %next.737
    testq	%r12, %r12
    movq	40(%rsp), %rbx                  ## 8-byte Reload
    je	LBB9_17
## %bb.11:                              ## %bb.resolver
    leaq	_gd_callq(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_13
## %bb.12:                              ## %next.938
    leaq	_gd_call(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
LBB9_13:                                ## %bb.resolver_target
    movl	24(%rbx), %eax
    andl	$15, %eax
    cmpl	$8, %eax
    jne	LBB9_5
## %bb.14:                              ## %next.954
    cmpb	$0, 49(%rbx)
    jne	LBB9_5
## %bb.15:                              ## %next.958
    cmpq	$2, 208(%rbx)
    jne	LBB9_24
## %bb.16:                              ## %bb.descriptor_resolver
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	48(%rsp), %rsi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	16(%rsp), %rcx                  ## 8-byte Reload
    movq	%rbx, %r8
    movq	%r12, %r9
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_x86_resolve_tls_descriptor     ## TAILCALL
LBB9_17:                                ## %next.739
    leaq	_gd_lea(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$7, 16(%rsp)                    ## 8-byte Folded Reload
    sete	%cl
    andb	%al, %cl
    cmpb	$1, %cl
    jne	LBB9_47
## %bb.18:                              ## %next.751
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	8(%rax), %r13
    movq	%r13, %r14
    .p2align	4
LBB9_19:                                ## %bb.relocation
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    je	LBB9_47
## %bb.20:                              ## %bb.relocation
                                        ##   in Loop: Header=BB9_19 Depth=1
    cmpl	$64, %eax
    je	LBB9_22
## %bb.21:                              ## %next.762
                                        ##   in Loop: Header=BB9_19 Depth=1
    incq	%r14
    jmp	LBB9_19
LBB9_22:                                ## %bb.model
    leaq	_gd_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_31
## %bb.30:                              ## %next.772
    leaq	_gd_lower_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_42
LBB9_31:
    xorl	%ebp, %ebp
LBB9_32:                                ## %bb.validate
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	16(%rax), %rax
    cmpb	$40, (%rax)
    jne	LBB9_5
## %bb.33:                              ## %next.822
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	24(%rax), %rdi
    leaq	_gd_rip(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
## %bb.34:                              ## %next.832
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$41, (%rax)
    jne	LBB9_5
## %bb.35:                              ## %next.840
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	40(%rax), %rax
    cmpb	$44, (%rax)
    jne	LBB9_5
## %bb.36:                              ## %next.848
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	48(%rax), %rdi
    cmpl	$2, %ebp
    leaq	_ld_rax(%rip), %rax
    leaq	_gd_rdi(%rip), %rsi
    cmoveq	%rax, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
## %bb.37:                              ## %next.865
    movb	$0, (%r14)
    movq	%r13, %rdi
    cmpl	$1, %ebp
    jne	LBB9_49
## %bb.38:                              ## %bb.local_symbol
    movq	%rbx, %rsi
    callq	_x86_tls_local_name
    jmp	LBB9_50
LBB9_24:                                ## %next.964
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	8(%rax), %rdi
    movq	16(%rsp), %rax                  ## 8-byte Reload
    cmpq	$2, %rax
    je	LBB9_39
## %bb.25:                              ## %next.964
    cmpq	$5, %rax
    jne	LBB9_5
## %bb.26:                              ## %next.974
    leaq	_gd_got(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
## %bb.27:                              ## %next.982
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	16(%rax), %rax
    cmpb	$40, (%rax)
    jne	LBB9_5
## %bb.28:                              ## %next.990
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	24(%rax), %rdi
    leaq	_gd_rip(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
## %bb.29:                              ## %next.1000
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$41, (%rax)
    jne	LBB9_5
    jmp	LBB9_41
LBB9_39:                                ## %bb.classic
    callq	_asmx_native_call_symbol
    testq	%rax, %rax
    je	LBB9_5
## %bb.40:                              ## %next.1013
    leaq	_gd_resolver(%rip), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_5
LBB9_41:                                ## %bb.lower
    movq	208(%rbx), %r14
    testq	%r14, %r14
    leaq	_gd_load(%rip), %rax
    leaq	_ld_module(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	48(%rsp), %r15                  ## 8-byte Reload
    movq	%r15, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    movq	%rax, %rdi
    movq	%r15, %rsi
    callq	_asmx_emit_x86_call_clobbers
    movq	%rbx, %rdi
    callq	_asmx_clear_x86_tls
    movq	%r14, 200(%rbx)
    movq	$0, 40(%rbx)
    jmp	LBB9_8
LBB9_42:                                ## %next.780
    leaq	_ld_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movl	$1, %ebp
    testq	%rax, %rax
    jne	LBB9_46
## %bb.43:                              ## %next.788
    leaq	_ld_lower_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_46
## %bb.44:                              ## %next.796
    leaq	_descriptor_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    movl	$2, %ebp
    testq	%rax, %rax
    jne	LBB9_46
## %bb.45:                              ## %next.804
    leaq	_descriptor_lower_relocation(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_47
LBB9_46:                                ## %bb.unprefixed
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    jne	LBB9_5
    jmp	LBB9_32
LBB9_47:                                ## %bb.outside
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    jne	LBB9_5
## %bb.48:
    xorl	%eax, %eax
    jmp	LBB9_9
LBB9_49:                                ## %next.871
    callq	_asmx_is_data_name
LBB9_50:                                ## %bb.descriptor
    testq	%rax, %rax
    je	LBB9_5
## %bb.51:                              ## %next.881
    movq	%r13, %rdi
    callq	_strdup
    movb	$64, (%r14)
    testq	%rax, %rax
    je	LBB9_5
## %bb.52:                              ## %next.888
    movq	%rax, 176(%rbx)
    movq	$0, 184(%rbx)
    movq	%rbp, 208(%rbx)
    jmp	LBB9_7
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_gd_lea                         ## @gd_lea
_gd_lea:
    .asciz	"leaq"

    .globl	_gd_data16                      ## @gd_data16
_gd_data16:
    .asciz	"data16"

    .globl	_gd_rex64                       ## @gd_rex64
_gd_rex64:
    .asciz	"rex64"

    .globl	_gd_relocation                  ## @gd_relocation
_gd_relocation:
    .asciz	"@TLSGD"

    .globl	_gd_lower_relocation            ## @gd_lower_relocation
_gd_lower_relocation:
    .asciz	"@tlsgd"

    .globl	_ld_relocation                  ## @ld_relocation
_ld_relocation:
    .asciz	"@TLSLD"

    .globl	_ld_lower_relocation            ## @ld_lower_relocation
_ld_lower_relocation:
    .asciz	"@tlsld"

    .globl	_ld_rax                         ## @ld_rax
_ld_rax:
    .asciz	"%rax"

    .globl	_ld_module                      ## @ld_module
_ld_module:
    .asciz	"    .asmx_tls_addr __asmx_x86_tls_module, #s\n    .asmx_kill rax\n"

    .globl	_gd_rip                         ## @gd_rip
_gd_rip:
    .asciz	"%rip"

    .globl	_gd_rdi                         ## @gd_rdi
_gd_rdi:
    .asciz	"%rdi"

    .globl	_gd_call                        ## @gd_call
_gd_call:
    .asciz	"call"

    .globl	_gd_callq                       ## @gd_callq
_gd_callq:
    .asciz	"callq"

    .globl	_gd_resolver                    ## @gd_resolver
_gd_resolver:
    .asciz	"__tls_get_addr"

    .globl	_gd_got                         ## @gd_got
_gd_got:
    .asciz	"*__tls_get_addr@GOTPCREL"

    .globl	_gd_load                        ## @gd_load
_gd_load:
    .asciz	"    .asmx_tls_addr rax, #s\n"

    .globl	_descriptor_relocation          ## @descriptor_relocation
_descriptor_relocation:
    .asciz	"@TLSDESC"

    .globl	_descriptor_lower_relocation    ## @descriptor_lower_relocation
_descriptor_lower_relocation:
    .asciz	"@tlsdesc"

    .globl	_descriptor_call                ## @descriptor_call
_descriptor_call:
    .asciz	"@TLSCALL"

    .globl	_descriptor_lower_call          ## @descriptor_lower_call
_descriptor_lower_call:
    .asciz	"@tlscall"

    .globl	_descriptor_load                ## @descriptor_load
_descriptor_load:
    .asciz	"    .asmx_tls_addr __asmx_x86_initial_tls, #s\n    .asmx_kill rax\n"

    .globl	_ie_mov                         ## @ie_mov
_ie_mov:
    .asciz	"movq"

    .globl	_ie_add                         ## @ie_add
_ie_add:
    .asciz	"addq"

    .globl	_ie_zero                        ## @ie_zero
_ie_zero:
    .asciz	"0"

    .globl	_ie_fs                          ## @ie_fs
_ie_fs:
    .asciz	"%fs"

    .globl	_ie_rsp                         ## @ie_rsp
_ie_rsp:
    .asciz	"rsp"

    .globl	_ie_initial                     ## @ie_initial
_ie_initial:
    .asciz	"__asmx_x86_initial_tls"

    .globl	_ie_kill                        ## @ie_kill
_ie_kill:
    .asciz	"    .asmx_kill #s\n"

    .globl	_ie_materialize                 ## @ie_materialize
_ie_materialize:
    .asciz	"    mov #s, __asmx_x86_initial_tls\n"

.subsections_via_symbols
