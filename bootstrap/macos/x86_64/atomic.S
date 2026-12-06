    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_atomic_record                  ## -- Begin function atomic_record
    .p2align	4
_atomic_record:                         ## @atomic_record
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
    cmpb	$0, (%rdi)
    je	LBB0_4
## %bb.1:                               ## %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %rbx
    .p2align	4
LBB0_2:                                 ## %next.6
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_5
## %bb.3:                               ## %next.13
                                        ##   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r15)
    leaq	(%rbx,%r15), %rbx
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
    .globl	_atomic_type                    ## -- Begin function atomic_type
    .p2align	4
_atomic_type:                           ## @atomic_type
## %bb.0:                               ## %entry
    leaq	_atomic_widths(%rip), %rax
    leaq	(%rax,%rdi,4), %rax
    retq
                                        ## -- End function
    .globl	_atomic_write                   ## -- Begin function atomic_write
    .p2align	4
_atomic_write:                          ## @atomic_write
## %bb.0:                               ## %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	_fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rcx
    retq
                                        ## -- End function
    .globl	_asmx_emit_fence                ## -- Begin function asmx_emit_fence
    .p2align	4
_asmx_emit_fence:                       ## @asmx_emit_fence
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
    movl	$1, %ebx
    cmpq	$2, %rsi
    jne	LBB3_7
## %bb.1:                               ## %next.47
    movq	%rcx, %r14
    movq	%rdx, %r13
    movq	8(%rdi), %r12
    leaq	_atomic_orders(%rip), %r15
    .p2align	4
LBB3_2:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB3_4
## %bb.3:                               ## %next.13.i
                                        ##   in Loop: Header=BB3_2 Depth=1
    cmpb	$0, 21(%r15)
    leaq	21(%r15), %r15
    jne	LBB3_2
    jmp	LBB3_7
LBB3_4:                                 ## %atomic_record.exit
    testq	%r15, %r15
    je	LBB3_7
## %bb.5:                               ## %next.58
    cmpb	$0, 20(%r15)
    je	LBB3_7
## %bb.6:                               ## %next.62
    leaq	8192(%r14), %rdx
    leaq	_atomic_fence_ir(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rcx
    callq	_asmx_render
    movq	8(%r13), %rsi
    movq	%r14, %rdi
    callq	_fputs
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
LBB3_7:                                 ## %common.ret
    movl	%ebx, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_emit_atomic               ## -- Begin function asmx_emit_atomic
    .p2align	4
_asmx_emit_atomic:                      ## @asmx_emit_atomic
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
    movl	$1, %ebx
    movq	%rsi, %rax
    orq	$2, %rax
    cmpq	$14, %rax
    jne	LBB4_48
## %bb.1:                               ## %next.103.preheader
    leaq	16(%rdi), %rax
    movl	$2, %r9d
    .p2align	4
LBB4_3:                                 ## %next.103
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rax), %r10
    cmpb	$44, (%r10)
    jne	LBB4_48
## %bb.2:                               ## %bb.separators
                                        ##   in Loop: Header=BB4_3 Depth=1
    addq	$2, %r9
    addq	$16, %rax
    cmpq	%rsi, %r9
    jb	LBB4_3
## %bb.4:                               ## %bb.operation
    movq	%rsi, %rbp
    movq	%rcx, %r13
    movq	%r8, 40(%rsp)                   ## 8-byte Spill
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	88(%rdi), %r12
    leaq	_atomic_actions+17(%rip), %r15
    xorl	%r14d, %r14d
    .p2align	4
LBB4_5:                                 ## %next.6.i
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-17(%r15), %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_7
## %bb.6:                               ## %next.13.i
                                        ##   in Loop: Header=BB4_5 Depth=1
    addq	$-17, %r14
    cmpb	$0, (%r15)
    leaq	17(%r15), %r15
    jne	LBB4_5
    jmp	LBB4_48
LBB4_7:                                 ## %atomic_record.exit
    leaq	_atomic_actions(%rip), %r12
    cmpq	%r12, %r14
    je	LBB4_48
## %bb.8:                               ## %next.127
    cmpq	$14, %rbp
    sete	%al
    subq	%r14, %r12
    movzbl	16(%r12), %r15d
    cmpb	$5, %r15b
    sete	%cl
    xorb	%al, %cl
    jne	LBB4_48
## %bb.9:                               ## %next.138
    addq	$8, %r12
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	72(%rax), %r14
    leaq	_atomic_orders+10(%rip), %rbp
    .p2align	4
LBB4_10:                                ## %next.6.i180
                                        ## =>This Inner Loop Header: Depth=1
    leaq	-10(%rbp), %rdi
    movq	%r14, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB4_12
## %bb.11:                              ## %next.13.i185
                                        ##   in Loop: Header=BB4_10 Depth=1
    cmpb	$0, 11(%rbp)
    leaq	21(%rbp), %rbp
    jne	LBB4_10
    jmp	LBB4_48
LBB4_12:                                ## %atomic_record.exit191
    movq	%rbp, %r14
    subq	$10, %r14
    jne	LBB4_13
LBB4_48:                                ## %common.ret
    movl	%ebx, %eax
    addq	$88, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB4_13:                                ## %next.153
    movl	%r15d, %eax
    xorb	$7, %al
    movl	%r15d, %ecx
    xorb	$6, %cl
    movzbl	10(%rbp), %edx
    movl	%edx, %esi
    andb	$-2, %sil
    xorb	$2, %sil
    andb	$-3, %dl
    xorb	$1, %dl
    orb	%al, %dl
    sete	%al
    orb	%cl, %sil
    je	LBB4_48
## %bb.14:                              ## %next.153
    testb	%al, %al
    jne	LBB4_48
## %bb.15:                              ## %next.180
    movb	%r15b, 15(%rsp)                 ## 1-byte Spill
    leaq	8192(%r13), %r15
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	56(%rax), %rdi
    movq	%r15, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB4_48
## %bb.16:                              ## %next.191
    movq	%r14, 56(%rsp)                  ## 8-byte Spill
    movq	(%r15), %rcx
    leaq	-1(%rcx), %r14
    movq	%rcx, %rax
    xorq	%r14, %rax
    cmpq	%r14, %rax
    jbe	LBB4_48
## %bb.17:                              ## %next.191.split
    rep		bsfq	%rcx, %rax
    cmpq	$3, %rax
    ja	LBB4_48
## %bb.18:                              ## %bb.operands
    movq	%rax, 48(%rsp)                  ## 8-byte Spill
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rax), %rdi
    movq	%r13, %rsi
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_48
## %bb.19:                              ## %next.215
    leaq	32(%r13), %rcx
    movq	%rcx, 72(%rsp)                  ## 8-byte Spill
    leaq	64(%r13), %rax
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    cmpb	$6, 15(%rsp)                    ## 1-byte Folded Reload
    jne	LBB4_20
LBB4_23:                                ## %bb.setup
    leaq	_atomic_widths(%rip), %rax
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    leaq	(%rax,%rcx,4), %rax
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	16(%rdx), %rax
    movq	160(%rdx), %rsi
    movl	$1, %edi
                                        ## kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rdi
    leaq	1(%rax), %rcx
    movq	%rcx, 16(%rdx)
    orl	%esi, %edi
    movl	%esi, %ecx
    shrl	$8, %ecx
    movl	%esi, %r8d
    shrl	$16, %r8d
    movl	%esi, %r9d
    shrl	$24, %r9d
    movq	%rsi, %r10
    shrq	$32, %r10
    movq	%rsi, %r11
    shrq	$40, %r11
    movq	%rsi, %r15
    shrq	$48, %r15
    movd	%edi, %xmm0
    pinsrb	$1, %ecx, %xmm0
    pinsrb	$2, %r8d, %xmm0
    pinsrb	$3, %r9d, %xmm0
    pinsrb	$4, %r10d, %xmm0
    pinsrb	$5, %r11d, %xmm0
    pinsrb	$6, %r15d, %xmm0
    shrq	$56, %rsi
    pinsrb	$7, %esi, %xmm0
    movq	%xmm0, 160(%rdx)
    leaq	128(%r13), %rdi
    movq	%rax, 8192(%r13)
    movq	%r13, 8200(%r13)
    movq	%r14, 8208(%r13)
    leaq	_atomic_address(%rip), %rsi
    movq	%rdi, 48(%rsp)                  ## 8-byte Spill
    leaq	8192(%r13), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%rdx, %rcx
    movq	%rdx, 8200(%r13)
    movq	80(%rsp), %rdx                  ## 8-byte Reload
    movq	%rdx, 8208(%r13)
    decq	%rcx
    jne	LBB4_25
## %bb.24:
    leaq	8192(%r13), %r14
    jmp	LBB4_26
LBB4_20:                                ## %next.217
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	40(%rax), %rdi
    movq	72(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_48
## %bb.21:                              ## %next.230
    cmpb	$5, 15(%rsp)                    ## 1-byte Folded Reload
    jne	LBB4_23
## %bb.22:                              ## %next.232
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	104(%rax), %rdi
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	40(%rsp), %rcx                  ## 8-byte Reload
    callq	_asmx_read_operand
    testl	%eax, %eax
    jne	LBB4_48
    jmp	LBB4_23
LBB4_25:                                ## %next.296
    leaq	_atomic_endian(%rip), %rsi
    movq	%rax, %rdi
    leaq	8192(%r13), %r14
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB4_26:                                ## %bb.lower
    movzbl	15(%rsp), %r15d                 ## 1-byte Folded Reload
    cmpb	$6, %r15b
    jne	LBB4_27
## %bb.42:                              ## %bb.load_value
    leaq	_atomic_load(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB4_43
LBB4_27:                                ## %next.307
    cmpq	$8, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_value_long(%rip), %rcx
    leaq	_atomic_value_short(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	72(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 8216(%r13)
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$5, %r15b
    jne	LBB4_28
## %bb.37:                              ## %bb.compare_exchange
    movq	16(%rsp), %r15                  ## 8-byte Reload
    cmpq	$8, %r15
    leaq	_atomic_cmp_long(%rip), %rcx
    leaq	_atomic_cmp_short(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	64(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 8216(%r13)
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$1, %r15
    leaq	_atomic_byte_expected(%rip), %rcx
    leaq	_atomic_encode_expected(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    jmp	LBB4_38
LBB4_28:                                ## %next.326
    cmpb	$7, 15(%rsp)                    ## 1-byte Folded Reload
    jne	LBB4_30
## %bb.29:
    leaq	8192(%r13), %r14
LBB4_38:                                ## %bb.encode
    leaq	_atomic_exchange(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$1, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_byte_update(%rip), %rcx
    leaq	_atomic_encode_update(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpb	$7, 15(%rsp)                    ## 1-byte Folded Reload
    jne	LBB4_39
## %bb.46:                              ## %bb.commit_store
    leaq	_atomic_store(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	56(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB4_47
LBB4_30:                                ## %next.328
    leaq	_atomic_start(%rip), %rsi
    movq	%rax, %rdi
    leaq	8192(%r13), %r14
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    cmpq	$1, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_byte_decode(%rip), %rcx
    leaq	_atomic_decode(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movzbl	15(%rsp), %ecx                  ## 1-byte Folded Reload
    decl	%ecx
    cmpl	$3, %ecx
    ja	LBB4_48
## %bb.31:                              ## %next.328
    leaq	LJTI4_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
LBB4_32:
    leaq	_atomic_update(%rip), %rsi
    jmp	LBB4_36
LBB4_34:                                ## %bb.clear
    leaq	_atomic_clear(%rip), %rsi
    jmp	LBB4_36
LBB4_35:                                ## %bb.minimum_maximum
    leaq	_atomic_minmax(%rip), %rsi
    jmp	LBB4_36
LBB4_33:                                ## %bb.exchange
    leaq	_atomic_exchange(%rip), %rsi
LBB4_36:                                ## %bb.encode.thread
    movq	%rax, %rdi
    leaq	8192(%r13), %r14
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
    cmpq	$1, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_byte_update(%rip), %rcx
    leaq	_atomic_encode_update(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
LBB4_39:                                ## %next.421
    leal	-10(%rbp), %ecx
    movq	56(%rsp), %r11                  ## 8-byte Reload
    movl	%r11d, %edx
    shrl	$8, %edx
    movl	%r11d, %esi
    shrl	$16, %esi
    movl	%r11d, %edi
    shrl	$24, %edi
    movq	%r11, %r8
    shrq	$32, %r8
    movq	%r11, %r9
    shrq	$40, %r9
    movq	%r11, %r10
    shrq	$48, %r10
    shrq	$56, %r11
    movzbl	%cl, %ecx
    movd	%ecx, %xmm0
    pinsrb	$1, %edx, %xmm0
    pinsrb	$2, %esi, %xmm0
    pinsrb	$3, %edi, %xmm0
    pinsrb	$4, %r8d, %xmm0
    pinsrb	$5, %r9d, %xmm0
    pinsrb	$6, %r10d, %xmm0
    movzbl	15(%rsp), %r15d                 ## 1-byte Folded Reload
    cmpb	$5, %r15b
    pinsrb	$7, %r11d, %xmm0
    movq	%xmm0, 8216(%r13)
    leaq	_atomic_strong_exchange(%rip), %rcx
    leaq	_atomic_weak_exchange(%rip), %rsi
    cmoveq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
    cmpb	$5, %r15b
    jne	LBB4_40
## %bb.41:                              ## %bb.cas_read
    leaq	_atomic_cas_read(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
LBB4_43:                                ## %bb.decode_read
    callq	_asmx_render
    cmpq	$1, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_byte_read(%rip), %rcx
    leaq	_atomic_decode_read(%rip), %rsi
    cmoveq	%rcx, %rsi
LBB4_44:                                ## %bb.result
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r13
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %r12
    movq	%r12, %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_write_register
    testq	%rax, %rax
    je	LBB4_48
## %bb.45:                              ## %next.494
    cmpq	$8, 16(%rsp)                    ## 8-byte Folded Reload
    leaq	_atomic_result_long(%rip), %rax
    leaq	_atomic_result_short(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    leaq	_atomic_assign(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
LBB4_47:                                ## %bb.write
    callq	_asmx_render
    movq	24(%rsp), %rax                  ## 8-byte Reload
    movq	8(%rax), %rsi
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    callq	_fputs
    xorl	%ebx, %ebx
    cmpl	$-1, %eax
    sete	%bl
    jmp	LBB4_48
LBB4_40:                                ## %next.441
    leaq	_atomic_retry(%rip), %rsi
    jmp	LBB4_44
    .cfi_endproc
    .p2align	2
    .data_region jt32
L4_0_set_32 = LBB4_32-LJTI4_0
L4_0_set_33 = LBB4_33-LJTI4_0
L4_0_set_34 = LBB4_34-LJTI4_0
L4_0_set_35 = LBB4_35-LJTI4_0
LJTI4_0:
    .long	L4_0_set_32
    .long	L4_0_set_33
    .long	L4_0_set_34
    .long	L4_0_set_35
    .end_data_region
                                        ## -- End function
    .globl	_asmx_declare_atomics           ## -- Begin function asmx_declare_atomics
    .p2align	4
_asmx_declare_atomics:                  ## @asmx_declare_atomics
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
    xorl	%ebx, %ebx
    testq	%rsi, %rsi
    je	LBB5_9
## %bb.1:                               ## %next.543
    movq	%rdx, %r14
    movq	%rsi, %r12
    movq	%rdi, %r15
    leaq	_atomic_declarations(%rip), %rdi
    movq	%r15, %rsi
    callq	_fputs
    movl	$1, %ebx
    cmpl	$-1, %eax
    je	LBB5_9
## %bb.2:                               ## %next.551
    leaq	8192(%r14), %r13
    testb	$2, %r12b
    je	LBB5_4
## %bb.3:                               ## %next.564
    leaq	_atomic_bswap_decl(%rip), %rsi
    leaq	_atomic_widths+4(%rip), %rcx
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_9
LBB5_4:                                 ## %bb.advance
    testb	$4, %r12b
    je	LBB5_6
## %bb.5:                               ## %next.564.1
    leaq	_atomic_bswap_decl(%rip), %rsi
    leaq	_atomic_widths+8(%rip), %rcx
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_9
LBB5_6:                                 ## %bb.advance.1
    testb	$8, %r12b
    je	LBB5_8
## %bb.7:                               ## %next.564.2
    leaq	_atomic_bswap_decl(%rip), %rsi
    leaq	_atomic_widths+12(%rip), %rcx
    movq	%r14, %rdi
    movq	%r13, %rdx
    callq	_asmx_render
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB5_9
LBB5_8:                                 ## %bb.advance.2
    xorl	%ebx, %ebx
LBB5_9:                                 ## %common.ret
    movl	%ebx, %eax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_atomic_orders                  ## @atomic_orders
_atomic_orders:
    .asciz	"monotonic\000monotonic\000\000acquire\000\000\000acquire\000\000\000\001release\000\000\000monotonic\000\002acq_rel\000\000\000acquire\000\000\000\003seq_cst\000\000\000seq_cst\000\000\000\004"

    .globl	_atomic_actions                 ## @atomic_actions
_atomic_actions:
    .asciz	"add\000\000\000\000\000add\000\000\000\000\000\001sub\000\000\000\000\000sub\000\000\000\000\000\001and\000\000\000\000\000and\000\000\000\000\000\001or\000\000\000\000\000\000or\000\000\000\000\000\000\001xor\000\000\000\000\000xor\000\000\000\000\000\001xchg\000\000\000\000\000\000\000\000\000\000\000\000\002clear\000\000\000\000\000\000\000\000\000\000\000\003min\000\000\000\000\000slt\000\000\000\000\000\004max\000\000\000\000\000sgt\000\000\000\000\000\004umin\000\000\000\000ult\000\000\000\000\000\004umax\000\000\000\000ugt\000\000\000\000\000\004cas\000\000\000\000\000\000\000\000\000\000\000\000\000\005load\000\000\000\000\000\000\000\000\000\000\000\000\006store\000\000\000\000\000\000\000\000\000\000\000\007"

    .globl	_atomic_widths                  ## @atomic_widths
_atomic_widths:
    .asciz	"i8\000\000i16\000i32\000i64"

    .globl	_atomic_address                 ## @atomic_address
_atomic_address:
    .asciz	"  %atom.ptr.#0 = inttoptr i64 #b to ptr\n  %atom.low.#0 = and i64 #b, #2\n  %atom.aligned.#0 = icmp eq i64 %atom.low.#0, 0\n  br i1 %atom.aligned.#0, label %atom.ready.#0, label %atom.trap.#0\natom.trap.#0:\n  call void @llvm.trap()\n  unreachable\natom.ready.#0:\n"

    .globl	_atomic_endian                  ## @atomic_endian
_atomic_endian:
    .asciz	"  %atom.endian.#0 = load i8, ptr @asmx.endian, align 1\n  %atom.swap.#0 = icmp ne i8 %atom.endian.#0, 1\n"

    .globl	_atomic_value_short             ## @atomic_value_short
_atomic_value_short:
    .asciz	"  %atom.value.#0 = trunc i64 #d to #c\n"

    .globl	_atomic_value_long              ## @atomic_value_long
_atomic_value_long:
    .asciz	"  %atom.value.#0 = add i64 #d, 0\n"

    .globl	_atomic_cmp_short               ## @atomic_cmp_short
_atomic_cmp_short:
    .asciz	"  %atom.compare.#0 = trunc i64 #d to #c\n"

    .globl	_atomic_cmp_long                ## @atomic_cmp_long
_atomic_cmp_long:
    .asciz	"  %atom.compare.#0 = add i64 #d, 0\n"

    .globl	_atomic_start                   ## @atomic_start
_atomic_start:
    .asciz	"  %atom.first.#0 = load atomic #c, ptr %atom.ptr.#0 monotonic, align #1\n  br label %atom.retry.#0\natom.retry.#0:\n  %atom.expected.#0 = phi #c [ %atom.first.#0, %atom.ready.#0 ], [ %atom.observed.#0, %atom.retry.#0 ]\n"

    .globl	_atomic_decode                  ## @atomic_decode
_atomic_decode:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.#0\n"

    .globl	_atomic_byte_decode             ## @atomic_byte_decode
_atomic_byte_decode:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.#0, 0\n"

    .globl	_atomic_update                  ## @atomic_update
_atomic_update:
    .asciz	"  %atom.next.#0 = #s #c %atom.prior.#0, %atom.value.#0\n"

    .globl	_atomic_exchange                ## @atomic_exchange
_atomic_exchange:
    .asciz	"  %atom.next.#0 = add #c %atom.value.#0, 0\n"

    .globl	_atomic_clear                   ## @atomic_clear
_atomic_clear:
    .asciz	"  %atom.not.#0 = xor #c %atom.value.#0, -1\n  %atom.next.#0 = and #c %atom.not.#0, %atom.prior.#0\n"

    .globl	_atomic_minmax                  ## @atomic_minmax
_atomic_minmax:
    .asciz	"  %atom.keep.#0 = icmp #s #c %atom.prior.#0, %atom.value.#0\n  %atom.next.#0 = select i1 %atom.keep.#0, #c %atom.prior.#0, #c %atom.value.#0\n"

    .globl	_atomic_encode_update           ## @atomic_encode_update
_atomic_encode_update:
    .asciz	"  %atom.bswap.next.#0 = call #c @llvm.bswap.#c(#c %atom.next.#0)\n  %atom.update.#0 = select i1 %atom.swap.#0, #c %atom.bswap.next.#0, #c %atom.next.#0\n"

    .globl	_atomic_byte_update             ## @atomic_byte_update
_atomic_byte_update:
    .asciz	"  %atom.update.#0 = add i8 %atom.next.#0, 0\n"

    .globl	_atomic_encode_expected         ## @atomic_encode_expected
_atomic_encode_expected:
    .asciz	"  %atom.bswap.cmp.#0 = call #c @llvm.bswap.#c(#c %atom.compare.#0)\n  %atom.expected.#0 = select i1 %atom.swap.#0, #c %atom.bswap.cmp.#0, #c %atom.compare.#0\n"

    .globl	_atomic_byte_expected           ## @atomic_byte_expected
_atomic_byte_expected:
    .asciz	"  %atom.expected.#0 = add i8 %atom.compare.#0, 0\n"

    .globl	_atomic_weak_exchange           ## @atomic_weak_exchange
_atomic_weak_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg weak ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	_atomic_strong_exchange         ## @atomic_strong_exchange
_atomic_strong_exchange:
    .asciz	"  %atom.attempt.#0 = cmpxchg ptr %atom.ptr.#0, #c %atom.expected.#0, #c %atom.update.#0 #d #s, align #1\n"

    .globl	_atomic_retry                   ## @atomic_retry
_atomic_retry:
    .asciz	"  %atom.observed.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n  %atom.success.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 1\n  br i1 %atom.success.#0, label %atom.done.#0, label %atom.retry.#0\natom.done.#0:\n"

    .globl	_atomic_cas_read                ## @atomic_cas_read
_atomic_cas_read:
    .asciz	"  %atom.expected.old.#0 = extractvalue { #c, i1 } %atom.attempt.#0, 0\n"

    .globl	_atomic_load                    ## @atomic_load
_atomic_load:
    .asciz	"  %atom.expected.old.#0 = load atomic #c, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	_atomic_store                   ## @atomic_store
_atomic_store:
    .asciz	"  store atomic #c %atom.update.#0, ptr %atom.ptr.#0 #s, align #1\n"

    .globl	_atomic_decode_read             ## @atomic_decode_read
_atomic_decode_read:
    .asciz	"  %atom.bswap.old.#0 = call #c @llvm.bswap.#c(#c %atom.expected.old.#0)\n  %atom.prior.#0 = select i1 %atom.swap.#0, #c %atom.bswap.old.#0, #c %atom.expected.old.#0\n"

    .globl	_atomic_byte_read               ## @atomic_byte_read
_atomic_byte_read:
    .asciz	"  %atom.prior.#0 = add i8 %atom.expected.old.#0, 0\n"

    .globl	_atomic_result_short            ## @atomic_result_short
_atomic_result_short:
    .asciz	"  %atom.result.#0 = zext #c %atom.prior.#0 to i64\n"

    .globl	_atomic_result_long             ## @atomic_result_long
_atomic_result_long:
    .asciz	"  %atom.result.#0 = add i64 %atom.prior.#0, 0\n"

    .globl	_atomic_assign                  ## @atomic_assign
_atomic_assign:
    .asciz	"  store i64 %atom.result.#0, ptr %v.#s\n"

    .globl	_atomic_fence_ir                ## @atomic_fence_ir
_atomic_fence_ir:
    .asciz	"  fence #s\n"

    .globl	_atomic_declarations            ## @atomic_declarations
_atomic_declarations:
    .asciz	"@asmx.endian = private unnamed_addr constant i16 1, align 2\ndeclare void @llvm.trap()\n"

    .globl	_atomic_bswap_decl              ## @atomic_bswap_decl
_atomic_bswap_decl:
    .asciz	"declare #s @llvm.bswap.#s(#s)\n"

.subsections_via_symbols
