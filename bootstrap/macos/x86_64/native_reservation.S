    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_clear_reservation         ## -- Begin function asmx_clear_reservation
    .p2align	4
_asmx_clear_reservation:                ## @asmx_clear_reservation
## %bb.0:                               ## %entry
    pushq	%rbx
    movq	%rdi, %rbx
    movq	80(%rdi), %rdi
    callq	_free
    movq	$0, 80(%rbx)
    movq	$0, 88(%rbx)
    popq	%rbx
    retq
                                        ## -- End function
    .globl	_asmx_reservation_label         ## -- Begin function asmx_reservation_label
    .p2align	4
_asmx_reservation_label:                ## @asmx_reservation_label
## %bb.0:                               ## %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	80(%rdi), %rdi
    callq	_free
    movq	$0, 80(%r14)
    movq	$0, 88(%r14)
    movq	%rbx, %rdi
    callq	_strdup
    movq	%rax, 80(%r14)
    xorl	%ecx, %ecx
    testq	%rax, %rax
    setne	%cl
    movq	%rcx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    retq
                                        ## -- End function
    .globl	_reserve_punct                  ## -- Begin function reserve_punct
    .p2align	4
_reserve_punct:                         ## @reserve_punct
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
                                        ## -- End function
    .globl	_reserve_width                  ## -- Begin function reserve_width
    .p2align	4
_reserve_width:                         ## @reserve_width
## %bb.0:                               ## %entry
    movzbl	3(%rdi), %eax
    xorl	%ecx, %ecx
    cmpb	$100, %al
    sete	%cl
    leaq	(%rcx,%rcx,2), %rcx
    cmpb	$119, %al
    movl	$2, %eax
    cmovneq	%rcx, %rax
    retq
                                        ## -- End function
    .globl	_reserve_order                  ## -- Begin function reserve_order
    .p2align	4
_reserve_order:                         ## @reserve_order
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$0, 4(%rdi)
    je	LBB4_1
## %bb.2:                               ## %next.58
    movq	%rdi, %rbx
    addq	$4, %rbx
    leaq	_reservation_acquire(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	LBB4_3
LBB4_5:                                 ## %common.ret
    popq	%rbx
    retq
LBB4_1:
    xorl	%eax, %eax
    popq	%rbx
    retq
LBB4_3:                                 ## %next.66
    leaq	_reservation_release(%rip), %rsi
    movq	%rbx, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	LBB4_5
## %bb.4:                               ## %next.74
    leaq	_reservation_full(%rip), %rsi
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
    .globl	_reserve_address                ## -- Begin function reserve_address
    .p2align	4
_reserve_address:                       ## @reserve_address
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
    movq	%rsi, %rax
    subq	%rdx, %rax
    addq	$-3, %rax
    cmpq	$1, %rax
    ja	LBB5_6
## %bb.1:                               ## %next.100
    movq	-24(%rdi,%rsi,8), %r8
    cmpb	$40, (%r8)
    jne	LBB5_6
## %bb.2:                               ## %next.111
    movq	-8(%rdi,%rsi,8), %r8
    cmpb	$41, (%r8)
    jne	LBB5_6
## %bb.3:                               ## %next.121
    testq	%rax, %rax
    je	LBB5_8
## %bb.4:                               ## %next.123
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdi,%rdx,8), %rdi
    movq	%rcx, %r15
    movq	%rcx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB5_6
## %bb.5:                               ## %next.135
    cmpq	$0, (%r15)
    movq	%rbx, %rsi
    movq	%r14, %rdi
    je	LBB5_8
LBB5_6:
    xorl	%eax, %eax
LBB5_7:                                 ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
LBB5_8:                                 ## %bb.known
    movq	-16(%rdi,%rsi,8), %rdi
    callq	_asmx_rv_register
    jmp	LBB5_7
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_load                   ## -- Begin function reserve_load
    .p2align	4
_reserve_load:                          ## @reserve_load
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
    cmpq	$0, 80(%r8)
    sete	%al
    cmpq	$6, %rcx
    setb	%r10b
    orb	%al, %r10b
    movq	$-1, %rax
    jne	LBB6_26
## %bb.1:                               ## %next.166
    movq	(%rdx), %r12
    movzbl	3(%r12), %ebp
    xorl	%r10d, %r10d
    cmpb	$100, %bpl
    sete	%r10b
    leaq	(%r10,%r10,2), %r10
    cmpb	$119, %bpl
    movl	$2, %ebx
    cmovneq	%r10, %rbx
    testq	%rbx, %rbx
    je	LBB6_26
## %bb.2:                               ## %next.173
    cmpq	$11, %r9
    jne	LBB6_4
## %bb.3:                               ## %next.173
    cmpb	$100, %bpl
    je	LBB6_26
LBB6_4:                                 ## %next.182
    movq	%rcx, %r13
    movq	%rdx, %r14
    movq	%r8, 32(%rsp)                   ## 8-byte Spill
    movq	%rdi, 40(%rsp)                  ## 8-byte Spill
    movq	%r9, 48(%rsp)                   ## 8-byte Spill
    movq	%rsi, 24(%rsp)                  ## 8-byte Spill
    cmpb	$0, 4(%r12)
    je	LBB6_8
## %bb.5:                               ## %next.58.i
    addq	$4, %r12
    leaq	_reservation_acquire(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    movl	$1, %r15d
    testq	%rcx, %rcx
    jne	LBB6_9
## %bb.6:                               ## %next.66.i
    leaq	_reservation_release(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB6_20
LBB6_7:
    movq	$-1, %rax
    jmp	LBB6_26
LBB6_8:
    xorl	%r15d, %r15d
LBB6_9:                                 ## %next.194
    movq	16(%r14), %rdx
    cmpb	$44, (%rdx)
    jne	LBB6_26
## %bb.10:                              ## %next.201
    leaq	-6(%r13), %rsi
    cmpq	$1, %rsi
    ja	LBB6_26
## %bb.11:                              ## %next.100.i
    movq	%r14, %rcx
    movq	%r13, %rdx
    movq	-24(%r14,%r13,8), %rdi
    cmpb	$40, (%rdi)
    jne	LBB6_26
## %bb.12:                              ## %next.111.i
    movq	-8(%rcx,%rdx,8), %rdi
    cmpb	$41, (%rdi)
    jne	LBB6_26
## %bb.13:                              ## %next.121.i
    testq	%rsi, %rsi
    je	LBB6_16
## %bb.14:                              ## %next.123.i
    movq	24(%rcx), %rdi
    movq	24(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB6_7
## %bb.15:                              ## %next.135.i
    movq	24(%rsp), %rax                  ## 8-byte Reload
    cmpq	$0, (%rax)
    movq	$-1, %rax
    movq	%r14, %rcx
    movq	%r13, %rdx
    jne	LBB6_26
LBB6_16:                                ## %reserve_address.exit
    movq	-16(%rcx,%rdx,8), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_7
## %bb.17:                              ## %next.211
    movq	%rax, %r12
    movq	8(%r14), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_7
## %bb.18:                              ## %next.218
    cmpb	$48, (%rax)
    je	LBB6_7
## %bb.24:                              ## %next.224
    movq	%rax, %r13
    movq	%rax, %rdi
    movq	%r12, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    movq	$-1, %rax
    jne	LBB6_26
## %bb.25:                              ## %next.231
    movq	32(%rsp), %rax                  ## 8-byte Reload
    movq	$1, 88(%rax)
    movq	%r12, 96(%rax)
    movq	%r13, 104(%rax)
    movq	%rbx, 112(%rax)
    movq	%r15, 120(%rax)
    leaq	_reservation_load(%rip), %rax
    movq	%rax, 8(%rsp)
    movq	%r15, (%rsp)
    movq	$0, 16(%rsp)
    leaq	_reservation_observed(%rip), %rdx
    leaq	_reservation_zero(%rip), %r8
    movq	40(%rsp), %rdi                  ## 8-byte Reload
    movq	24(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	%r12, %rcx
    movq	%rbx, %r9
    callq	_asmx_native_atomic_emit
    cmpq	$11, 48(%rsp)                   ## 8-byte Folded Reload
    leaq	_reservation_lr32(%rip), %rcx
    leaq	_reservation_lr32s(%rip), %rdx
    cmoveq	%rcx, %rdx
    cmpb	$100, %bpl
    leaq	_reservation_lr64(%rip), %rsi
    cmovneq	%rdx, %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB6_26
LBB6_20:                                ## %next.74.i
    leaq	_reservation_full(%rip), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movl	$3, %r15d
    testq	%rax, %rax
    movq	$-1, %rax
    jne	LBB6_9
LBB6_26:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_store                  ## -- Begin function reserve_store
    .p2align	4
_reserve_store:                         ## @reserve_store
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
    movq	$-1, %rax
    cmpq	$8, %rcx
    jb	LBB7_25
## %bb.1:                               ## %next.298
    movq	(%rdx), %r14
    movzbl	3(%r14), %r10d
    xorl	%r11d, %r11d
    cmpb	$100, %r10b
    sete	%r11b
    leaq	(%r11,%r11,2), %r11
    cmpb	$119, %r10b
    movl	$2, %ebx
    cmovneq	%r11, %rbx
    cmpq	112(%r8), %rbx
    jne	LBB7_25
## %bb.2:                               ## %next.310
    cmpb	$0, 4(%r14)
    je	LBB7_5
## %bb.3:                               ## %next.58.i
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    movq	%rdx, 32(%rsp)                  ## 8-byte Spill
    movq	%r9, %rbp
    movq	%r8, %r13
    movq	%rdi, %r15
    movq	%rsi, %r12
    addq	$4, %r14
    leaq	_reservation_acquire(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_6
LBB7_24:
    movq	$-1, %rax
    jmp	LBB7_25
LBB7_5:
    xorl	%r10d, %r10d
    xorl	%r11d, %r11d
    jmp	LBB7_11
LBB7_6:                                 ## %next.66.i
    leaq	_reservation_release(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_8
## %bb.7:
    movl	$2, %r11d
    xorl	%r10d, %r10d
    jmp	LBB7_10
LBB7_8:                                 ## %next.74.i
    leaq	_reservation_full(%rip), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_24
## %bb.9:
    movl	$3, %r11d
    movb	$1, %r10b
LBB7_10:                                ## %next.322
    movq	$-1, %rax
    movq	%r12, %rsi
    movq	%r15, %rdi
    movq	%r13, %r8
    movq	%rbp, %r9
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
LBB7_11:                                ## %next.322
    movq	120(%r8), %r14
    orq	%r14, %r11
    cmpq	$3, %r11
    movl	$4, %r15d
    cmovneq	%r11, %r15
    cmpq	$3, %r14
    cmoveq	%r14, %r15
    testb	%r10b, %r10b
    movl	$3, %ebp
    cmoveq	%r15, %rbp
    movq	16(%rdx), %r10
    cmpb	$44, (%r10)
    jne	LBB7_25
## %bb.12:                              ## %next.349
    movq	32(%rdx), %r10
    cmpb	$44, (%r10)
    jne	LBB7_25
## %bb.13:                              ## %next.356
    leaq	-8(%rcx), %r10
    cmpq	$1, %r10
    ja	LBB7_25
## %bb.14:                              ## %next.100.i
    movq	-24(%rdx,%rcx,8), %r11
    cmpb	$40, (%r11)
    jne	LBB7_25
## %bb.15:                              ## %next.111.i
    movq	-8(%rdx,%rcx,8), %r11
    cmpb	$41, (%r11)
    jne	LBB7_25
## %bb.16:                              ## %next.121.i
    movq	%r9, 32(%rsp)                   ## 8-byte Spill
    movq	%r8, %r13
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    testq	%r10, %r10
    je	LBB7_19
## %bb.17:                              ## %next.123.i
    movq	%rcx, %r14
    movq	%rdx, %r15
    movq	40(%rdx), %rdi
    movq	%rsi, %r12
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB7_24
## %bb.18:                              ## %next.135.i
    movq	%r12, %rsi
    cmpq	$0, (%r12)
    movq	$-1, %rax
    movq	%r15, %rdx
    movq	%r14, %rcx
    je	LBB7_19
LBB7_25:                                ## %common.ret
    addq	$56, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB7_19:                                ## %reserve_address.exit
    movq	%rsi, 48(%rsp)                  ## 8-byte Spill
    movq	%rdx, %r14
    movq	-16(%rdx,%rcx,8), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB7_24
## %bb.20:                              ## %next.366
    movq	%rax, %r15
    movq	96(%r13), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_24
## %bb.21:                              ## %next.375
    movq	8(%r14), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB7_24
## %bb.22:                              ## %next.382
    cmpb	$48, (%rax)
    je	LBB7_24
## %bb.30:                              ## %next.388
    movq	%rax, 40(%rsp)                  ## 8-byte Spill
    movq	%rax, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB7_24
## %bb.32:                              ## %next.395
    movq	24(%r14), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB7_24
## %bb.33:                              ## %next.402
    movq	%rax, %r12
    cmpq	$0, 32(%rsp)                    ## 8-byte Folded Reload
    je	LBB7_35
## %bb.34:                              ## %next.404
    movq	128(%r13), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB7_25
LBB7_35:                                ## %bb.emit
    movq	%r13, %rax
    movq	$3, 88(%r13)
    movq	40(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, 136(%rax)
    leaq	_reservation_observed(%rip), %rax
    movq	%rax, 16(%rsp)
    leaq	_reservation_cas(%rip), %rax
    movq	%rax, 8(%rsp)
    movq	%rbp, (%rsp)
    leaq	_reservation_received(%rip), %rdx
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	48(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	%r15, %rcx
    movq	%r12, %r8
    movq	%rbx, %r9
    callq	_asmx_native_atomic_emit
    leaq	_reservation_status(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB7_25
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_gp                     ## -- Begin function reserve_gp
    .p2align	4
_reserve_gp:                            ## @reserve_gp
    .cfi_startproc
## %bb.0:                               ## %entry
    cmpq	$2, %rsi
    jne	_asmx_rv_register               ## TAILCALL
## %bb.1:                               ## %bb.a64
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jae	LBB8_3
## %bb.2:                               ## %common.ret
    xorl	%eax, %eax
    retq
LBB8_3:                                 ## %next.475
    movzbl	%al, %esi
    jmp	_asmx_arm_register              ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_prepare                ## -- Begin function reserve_prepare
    .p2align	4
_reserve_prepare:                       ## @reserve_prepare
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
    movq	$-1, %rbx
    cmpq	$6, %rsi
    jne	LBB9_19
## %bb.1:                               ## %next.494
    movq	%rcx, %r15
    movq	%rdx, %r14
    movq	%rdi, %r12
    movq	%r8, (%rsp)                     ## 8-byte Spill
    movq	(%rdi), %rbp
    leaq	_reservation_alu(%rip), %r13
    .p2align	4
LBB9_3:                                 ## %next.501
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_4
## %bb.2:                               ## %bb.next
                                        ##   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	LBB9_3
    jmp	LBB9_19
LBB9_4:                                 ## %bb.registers
    movq	8(%r12), %rdi
    cmpq	$2, %r15
    jne	LBB9_5
## %bb.6:                               ## %bb.a64.i
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	LBB9_19
## %bb.7:                               ## %next.475.i
    movzbl	%al, %esi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    jne	LBB9_9
    jmp	LBB9_19
LBB9_5:                                 ## %next.459.i
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB9_19
LBB9_9:                                 ## %next.521
    movq	96(%r14), %rsi
    movq	%rax, %r13
    movq	%rax, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_10
LBB9_19:                                ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB9_10:                                ## %next.530
    movq	24(%r12), %rdi
    cmpq	$2, %r15
    jne	LBB9_11
## %bb.12:                              ## %bb.a64.i40
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	LBB9_19
## %bb.13:                              ## %next.475.i45
    movzbl	%al, %esi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    callq	_asmx_arm_register
    jmp	LBB9_14
LBB9_11:                                ## %next.459.i37
    callq	_asmx_rv_register
LBB9_14:                                ## %reserve_gp.exit48
    testq	%rax, %rax
    je	LBB9_19
## %bb.15:                              ## %next.541
    movq	104(%r14), %rbp
    movq	%rax, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_16
LBB9_18:                                ## %bb.keep
    movq	$2, 88(%r14)
    movq	%r13, 128(%r14)
    xorl	%ebx, %ebx
    jmp	LBB9_19
LBB9_16:                                ## %next.550
    movq	40(%r12), %rdi
    movq	%r15, %rsi
    movq	(%rsp), %rdx                    ## 8-byte Reload
    callq	_reserve_gp
    testq	%rax, %rax
    je	LBB9_19
## %bb.17:                              ## %next.561
    movq	%rax, %rdi
    movq	%rbp, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_18
    jmp	LBB9_19
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_retry                  ## -- Begin function reserve_retry
    .p2align	4
_reserve_retry:                         ## @reserve_retry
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
    movq	%r8, %r12
    movq	%rcx, %rbp
    movq	%rdx, (%rsp)                    ## 8-byte Spill
    movq	%rsi, %rbx
    movq	%rdi, %r15
    movq	(%rdi), %r13
    cmpq	$2, %rcx
    leaq	_reservation_bnez(%rip), %rax
    leaq	_reservation_cbnz(%rip), %rsi
    cmovneq	%rax, %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_8
## %bb.1:                               ## %next.597
    movq	$-1, %r14
    cmpq	$4, %rbx
    jne	LBB10_17
## %bb.2:                               ## %next.601
    movq	8(%r15), %rdi
    cmpq	$2, %rbp
    je	LBB10_4
## %bb.3:                               ## %next.459.i
    callq	_asmx_rv_register
    jmp	LBB10_6
LBB10_8:                                ## %bb.explicit
    cmpq	$2, %rbp
    setne	%al
    cmpq	$6, %rbx
    sete	%cl
    andb	%al, %cl
    movq	$-1, %r14
    cmpb	$1, %cl
    jne	LBB10_17
## %bb.9:                               ## %next.629
    leaq	_reservation_bne(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_17
## %bb.10:                              ## %next.637
    movq	8(%r15), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB10_17
## %bb.11:                              ## %next.644
    movq	%rax, %r12
    movq	24(%r15), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB10_17
## %bb.12:                              ## %next.651
    movzbl	(%r12), %ecx
    cmpb	$48, %cl
    sete	%dl
    cmpb	$48, (%rax)
    setne	%sil
    xorb	%dl, %sil
    jne	LBB10_17
## %bb.13:                              ## %next.664
    cmpb	$48, %cl
    cmoveq	%rax, %r12
    movq	(%rsp), %rbx                    ## 8-byte Reload
    movq	136(%rbx), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movl	$40, %ecx
    jmp	LBB10_14
LBB10_4:                                ## %bb.a64.i
    movzbl	(%rdi), %eax
    leal	-121(%rax), %ecx
    cmpb	$-2, %cl
    jb	LBB10_17
## %bb.5:                               ## %next.475.i
    movzbl	%al, %esi
    movq	%r12, %rdx
    callq	_asmx_arm_register
LBB10_6:                                ## %reserve_gp.exit
    testq	%rax, %rax
    movq	(%rsp), %rbx                    ## 8-byte Reload
    je	LBB10_17
## %bb.7:                               ## %next.612
    movq	136(%rbx), %rsi
    movq	%rax, %rdi
    callq	_asmx_streq
    movl	$24, %ecx
LBB10_14:                               ## %next.664
    testq	%rax, %rax
    je	LBB10_17
## %bb.15:                              ## %bb.target
    movq	(%r15,%rcx), %rdi
    movq	80(%rbx), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_16
## %bb.18:                              ## %next.688
    movq	80(%rbx), %rdi
    callq	_free
    movq	$0, 80(%rbx)
    movq	$0, 88(%rbx)
    xorl	%r14d, %r14d
    jmp	LBB10_17
LBB10_16:
    movq	$-1, %r14
LBB10_17:                               ## %common.ret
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
    .globl	_asmx_lower_rv_reservation      ## -- Begin function asmx_lower_rv_reservation
    .p2align	4
_asmx_lower_rv_reservation:             ## @asmx_lower_rv_reservation
    .cfi_startproc
## %bb.0:                               ## %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rsi, %r10
    movq	88(%r8), %rsi
    cmpq	$3, %rsi
    jne	LBB11_2
## %bb.1:                               ## %bb.retry
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r8, %rdx
    movq	%r9, %rcx
    movq	%r10, %r8
    popq	%rbx
    jmp	_reserve_retry                  ## TAILCALL
LBB11_2:                                ## %next.704
    movq	(%rdx), %rax
    movzwl	(%rax), %r11d
    cmpq	$29292, %r11                    ## imm = 0x726C
    je	LBB11_4
## %bb.3:                               ## %next.704
    cmpl	$25459, %r11d                   ## imm = 0x6373
    jne	LBB11_8
LBB11_4:                                ## %next.717
    cmpb	$46, 2(%rax)
    jne	LBB11_8
## %bb.5:                               ## %next.723
    cmpl	$29292, %r11d                   ## imm = 0x726C
    jne	LBB11_13
## %bb.6:                               ## %bb.load
    movq	$-1, %rax
    testq	%rsi, %rsi
    jne	LBB11_7
## %bb.16:                              ## %next.746
    movq	%r10, %rsi
    popq	%rbx
    jmp	_reserve_load                   ## TAILCALL
LBB11_8:                                ## %bb.other
    cmpq	$1, %rsi
    je	LBB11_12
## %bb.9:                               ## %bb.other
    movq	$-1, %rax
    testq	%rsi, %rsi
    jne	LBB11_7
## %bb.10:                              ## %next.767
    movd	%r11d, %xmm0
    movd	%xmm0, %eax
    cmpb	$46, %al
    je	LBB11_11
## %bb.15:                              ## %next.773
    movq	80(%r8), %rdi
    movq	%r8, %rbx
    callq	_free
    movq	$0, 80(%rbx)
    movq	$0, 88(%rbx)
LBB11_11:
    xorl	%eax, %eax
    popq	%rbx
    retq
LBB11_7:                                ## %common.ret
    popq	%rbx
    retq
LBB11_12:                               ## %bb.prepare
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    movq	%r8, %rdx
    movq	%r9, %rcx
    movq	%r10, %r8
    popq	%rbx
    jmp	_reserve_prepare                ## TAILCALL
LBB11_13:                               ## %next.725
    testq	%rsi, %rsi
    je	LBB11_17
## %bb.14:                              ## %next.727
    xorl	%r9d, %r9d
    cmpq	$2, %rsi
    sete	%r9b
    movq	%r10, %rsi
    popq	%rbx
    jmp	_reserve_store                  ## TAILCALL
LBB11_17:
    movq	$-1, %rax
    popq	%rbx
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_reserve_arm_memory             ## -- Begin function reserve_arm_memory
    .p2align	4
_reserve_arm_memory:                    ## @reserve_arm_memory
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
    movq	128(%rsp), %r15
    xorl	%eax, %eax
    testq	%r15, %r15
    sete	%al
    leaq	6(%rax,%rax), %r10
    movq	$-1, %rax
    cmpq	%r10, %rcx
    jne	LBB12_27
## %bb.1:                               ## %next.818
    movq	16(%rdx), %rcx
    cmpb	$44, (%rcx)
    jne	LBB12_27
## %bb.2:                               ## %next.825
    movl	$24, %ecx
    testq	%r15, %r15
    jne	LBB12_4
## %bb.3:                               ## %next.827
    movq	32(%rdx), %r10
    movl	$40, %ecx
    cmpb	$44, (%r10)
    jne	LBB12_27
LBB12_4:                                ## %bb.shape
    movq	(%rcx,%rdx), %r10
    cmpb	$91, (%r10)
    jne	LBB12_27
## %bb.5:                               ## %next.844
    movq	16(%rdx,%rcx), %r10
    cmpb	$93, (%r10)
    jne	LBB12_27
## %bb.6:                               ## %next.854
    movq	%r9, %rbp
    movq	%r8, 40(%rsp)                   ## 8-byte Spill
    movq	%rdi, 64(%rsp)                  ## 8-byte Spill
    movq	%rdx, %rbx
    movq	8(%rdx,%rcx), %rdi
    movq	%rsi, %rdx
    movl	$120, %esi
    movq	%rdx, 48(%rsp)                  ## 8-byte Spill
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB12_26
## %bb.7:                               ## %next.869
    xorl	%ecx, %ecx
    testq	%r15, %r15
    sete	%cl
    shll	$4, %ecx
    movq	8(%rbx,%rcx), %rdi
    movzbl	(%rdi), %r13d
    leal	-121(%r13), %ecx
    cmpb	$-2, %cl
    jb	LBB12_26
## %bb.10:                              ## %next.885
    movq	%rax, 32(%rsp)                  ## 8-byte Spill
    movzbl	%r13b, %esi
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB12_26
## %bb.11:                              ## %next.894
    movq	%rax, 56(%rsp)                  ## 8-byte Spill
    xorl	%r14d, %r14d
    cmpb	$119, %r13b
    sete	%r12b
    movq	%rbp, %rdi
    callq	_strlen
    movq	(%rbx), %rsi
    movzbl	(%rsi,%rax), %edi
    testb	%dil, %dil
    je	LBB12_18
## %bb.12:                              ## %next.906
    cmpb	$119, %r13b
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    jne	LBB12_26
## %bb.13:                              ## %next.908
    movq	%rax, %r8
    cmpb	$104, %dil
    movq	$-1, %rax
    je	LBB12_15
## %bb.14:                              ## %next.908
    movzbl	%dil, %r9d
    cmpl	$98, %r9d
    jne	LBB12_27
LBB12_15:                               ## %next.917
    xorl	%r14d, %r14d
    cmpb	$104, %dil
    sete	%dil
    cmpb	$0, 1(%r8,%rsi)
    jne	LBB12_27
## %bb.16:
    movb	%dil, %r14b
    jmp	LBB12_19
LBB12_18:
    movb	%r12b, %r14b
    xorq	$3, %r14
    movq	$-1, %rax
    movq	40(%rsp), %rdx                  ## 8-byte Reload
    movq	32(%rsp), %rcx                  ## 8-byte Reload
LBB12_19:                               ## %bb.apply
    movq	136(%rsp), %r12
    movq	88(%rdx), %rbp
    testq	%r15, %r15
    je	LBB12_28
## %bb.20:                              ## %next.929
    testq	%rbp, %rbp
    jne	LBB12_27
## %bb.21:                              ## %next.931
    cmpq	$0, 80(%rdx)
    je	LBB12_27
## %bb.22:                              ## %next.935
    movq	56(%rsp), %rbx                  ## 8-byte Reload
    cmpb	$48, (%rbx)
    je	LBB12_27
## %bb.23:                              ## %next.941
    movq	%rbx, %rdi
    movq	%rcx, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    jne	LBB12_27
## %bb.24:                              ## %next.948
    movq	%r12, %rdx
    movq	40(%rsp), %r12                  ## 8-byte Reload
    movq	$1, 88(%r12)
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	%rcx, 96(%r12)
    movq	%rbx, 104(%r12)
    movq	%r14, 112(%r12)
    movq	%rdx, 120(%r12)
    leaq	_reservation_load(%rip), %rax
    movq	%rax, 8(%rsp)
    movq	%rdx, (%rsp)
    movq	$0, 16(%rsp)
    leaq	_reservation_observed(%rip), %rdx
    leaq	_reservation_zero(%rip), %r8
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %r9
    movq	48(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rsi
    callq	_asmx_native_atomic_emit
    cmpb	$120, %r13b
    leaq	_reservation_lr64(%rip), %rcx
    leaq	_reservation_lr32(%rip), %rsi
    cmoveq	%rcx, %rsi
LBB12_25:                               ## %common.ret
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB12_27
LBB12_28:                               ## %bb.store
    testq	%rbp, %rbp
    je	LBB12_27
## %bb.29:                              ## %next.1001
    cmpq	%r14, 112(%rdx)
    jne	LBB12_27
## %bb.30:                              ## %next.1008
    movq	96(%rdx), %rsi
    movq	%rcx, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB12_26
## %bb.31:                              ## %next.1017
    movq	8(%rbx), %rdi
    movl	$119, %esi
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    callq	_asmx_arm_register
    testq	%rax, %rax
    je	LBB12_26
## %bb.32:                              ## %next.1027
    cmpb	$48, (%rax)
    je	LBB12_26
## %bb.36:                              ## %next.1033
    movq	%rax, %rbx
    movq	%rax, %rdi
    movq	56(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB12_26
## %bb.38:                              ## %next.1040
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB12_40
LBB12_26:
    movq	$-1, %rax
LBB12_27:                               ## %common.ret
    addq	$72, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB12_40:                               ## %next.1047
    cmpq	$2, %rbp
    movq	56(%rsp), %r15                  ## 8-byte Reload
    jne	LBB12_42
## %bb.41:                              ## %next.1051
    movq	40(%rsp), %rax                  ## 8-byte Reload
    movq	128(%rax), %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB12_27
LBB12_42:                               ## %bb.exchange
    movq	%r12, %rcx
    movq	40(%rsp), %r12                  ## 8-byte Reload
    orq	120(%r12), %rcx
    cmpq	$3, %rcx
    movl	$4, %eax
    cmovneq	%rcx, %rax
    movq	$3, 88(%r12)
    movq	%rbx, 136(%r12)
    leaq	_reservation_observed(%rip), %rcx
    movq	%rcx, 16(%rsp)
    leaq	_reservation_cas(%rip), %rcx
    movq	%rcx, 8(%rsp)
    movq	%rax, (%rsp)
    leaq	_reservation_received(%rip), %rdx
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %r9
    movq	48(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	%r15, %r8
    callq	_asmx_native_atomic_emit
    leaq	_reservation_status(%rip), %rsi
    jmp	LBB12_25
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_arm_reservation     ## -- Begin function asmx_lower_arm_reservation
    .p2align	4
_asmx_lower_arm_reservation:            ## @asmx_lower_arm_reservation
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
    movq	%rcx, %r14
    movq	%rsi, %rbx
    movq	88(%r8), %rbp
    cmpq	$3, %rbp
    jne	LBB13_1
## %bb.18:                              ## %bb.retry
    movl	$2, %ecx
    movq	%rdx, %rdi
    movq	%r14, %rsi
    movq	%r8, %rdx
    movq	%rbx, %r8
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_reserve_retry                  ## TAILCALL
LBB13_1:                                ## %next.1120
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    movq	%r8, %r15
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    movq	(%rdx), %r13
    leaq	_reservation_a64_ldxr(%rip), %r12
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB13_2
## %bb.4:                               ## %next.1131
    leaq	_reservation_a64_ldaxr(%rip), %r12
    movl	$5, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB13_5
## %bb.7:                               ## %next.1140
    leaq	_reservation_a64_stxr(%rip), %r12
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB13_8
## %bb.9:                               ## %next.1149
    leaq	_reservation_a64_stlxr(%rip), %r12
    movl	$5, %edx
    movq	%r13, %rdi
    movq	%r12, %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB13_10
## %bb.11:                              ## %next.1158
    cmpq	$1, %rbp
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    je	LBB13_17
## %bb.12:                              ## %next.1158
    movq	$-1, %rax
    testq	%rbp, %rbp
    jne	LBB13_16
## %bb.13:                              ## %next.1164
    cmpb	$46, (%r13)
    je	LBB13_15
## %bb.14:                              ## %next.1170
    movq	80(%r15), %rdi
    callq	_free
    movq	$0, 80(%r15)
    movq	$0, 88(%r15)
LBB13_15:                               ## %common.ret
    xorl	%eax, %eax
    jmp	LBB13_16
LBB13_2:
    movl	$1, %eax
    xorl	%ecx, %ecx
    jmp	LBB13_6
LBB13_5:
    movl	$1, %eax
    movl	$1, %ecx
    jmp	LBB13_6
LBB13_8:
    xorl	%eax, %eax
    xorl	%ecx, %ecx
    jmp	LBB13_6
LBB13_10:
    movl	$2, %ecx
    xorl	%eax, %eax
LBB13_6:                                ## %bb.emit
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    movq	%rcx, 8(%rsp)
    movq	%rax, (%rsp)
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbx, %rsi
    movq	%r14, %rcx
    movq	%r15, %r8
    movq	%r12, %r9
    callq	_reserve_arm_memory
LBB13_16:                               ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB13_17:                               ## %bb.alu
    movl	$2, %ecx
    movq	%r14, %rsi
    movq	%r15, %rdx
    movq	%rbx, %r8
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_reserve_prepare                ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_reservation_alu                ## @reservation_alu
_reservation_alu:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000"

    .globl	_reservation_acquire            ## @reservation_acquire
_reservation_acquire:
    .asciz	".aq"

    .globl	_reservation_release            ## @reservation_release
_reservation_release:
    .asciz	".rl"

    .globl	_reservation_full               ## @reservation_full
_reservation_full:
    .asciz	".aqrl"

    .globl	_reservation_bnez               ## @reservation_bnez
_reservation_bnez:
    .asciz	"bnez"

    .globl	_reservation_bne                ## @reservation_bne
_reservation_bne:
    .asciz	"bne"

    .globl	_reservation_cbnz               ## @reservation_cbnz
_reservation_cbnz:
    .asciz	"cbnz"

    .globl	_reservation_a64_ldxr           ## @reservation_a64_ldxr
_reservation_a64_ldxr:
    .asciz	"ldxr"

    .globl	_reservation_a64_ldaxr          ## @reservation_a64_ldaxr
_reservation_a64_ldaxr:
    .asciz	"ldaxr"

    .globl	_reservation_a64_stxr           ## @reservation_a64_stxr
_reservation_a64_stxr:
    .asciz	"stxr"

    .globl	_reservation_a64_stlxr          ## @reservation_a64_stlxr
_reservation_a64_stlxr:
    .asciz	"stlxr"

    .globl	_reservation_load               ## @reservation_load
_reservation_load:
    .asciz	"load"

    .globl	_reservation_cas                ## @reservation_cas
_reservation_cas:
    .asciz	"cas"

    .globl	_reservation_zero               ## @reservation_zero
_reservation_zero:
    .asciz	"0"

    .globl	_reservation_observed           ## @reservation_observed
_reservation_observed:
    .asciz	"__asmx_lr_value"

    .globl	_reservation_received           ## @reservation_received
_reservation_received:
    .asciz	"__asmx_sc_value"

    .globl	_reservation_lr64               ## @reservation_lr64
_reservation_lr64:
    .asciz	"    mov #s, __asmx_lr_value\n"

    .globl	_reservation_lr32               ## @reservation_lr32
_reservation_lr32:
    .asciz	"    mov32 #s, __asmx_lr_value\n"

    .globl	_reservation_lr32s              ## @reservation_lr32s
_reservation_lr32s:
    .asciz	"    mov32s #s, __asmx_lr_value\n"

    .globl	_reservation_status             ## @reservation_status
_reservation_status:
    .asciz	"    ne #s, __asmx_sc_value, __asmx_lr_value\n"

.subsections_via_symbols
