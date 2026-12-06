    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_rv_address_delimiter           ## -- Begin function rv_address_delimiter
    .p2align	4
_rv_address_delimiter:                  ## @rv_address_delimiter
## %bb.0:                               ## %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
                                        ## -- End function
    .globl	_asmx_address_register          ## -- Begin function asmx_address_register
    .p2align	4
_asmx_address_register:                 ## @asmx_address_register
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
    movq	%rsi, %r14
    movq	%rdi, %r15
    addq	$64, %r15
    xorl	%ebx, %ebx
    .p2align	4
LBB1_1:                                 ## %bb.next
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %r12
    movq	(%r15), %r15
    testq	%r15, %r15
    je	LBB1_4
## %bb.2:                               ## %next.22
                                        ##   in Loop: Header=BB1_1 Depth=1
    movq	8(%r15), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_1
## %bb.3:
    movq	%r12, %rbx
LBB1_4:                                 ## %common.ret
    movq	%rbx, %rax
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_address_discard             ## -- Begin function rv_address_discard
    .p2align	4
_rv_address_discard:                    ## @rv_address_discard
## %bb.0:                               ## %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	%rdi, %rbx
    movq	16(%rdi), %rdi
    movq	24(%rbx), %r14
    callq	_free
    movq	%r14, %rdi
    callq	_free
    movq	%rbx, %rdi
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_free                           ## TAILCALL
                                        ## -- End function
    .globl	_asmx_discard_address           ## -- Begin function asmx_discard_address
    .p2align	4
_asmx_discard_address:                  ## @asmx_discard_address
## %bb.0:                               ## %entry
    pushq	%r14
    pushq	%rbx
    pushq	%rax
    movq	(%rdi), %rbx
    movq	(%rbx), %rax
    movq	%rax, (%rdi)
    movq	16(%rbx), %rdi
    movq	24(%rbx), %r14
    callq	_free
    movq	%r14, %rdi
    callq	_free
    movq	%rbx, %rdi
    addq	$8, %rsp
    popq	%rbx
    popq	%r14
    jmp	_free                           ## TAILCALL
                                        ## -- End function
    .globl	_asmx_remember_address          ## -- Begin function asmx_remember_address
    .p2align	4
_asmx_remember_address:                 ## @asmx_remember_address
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
    movq	%rcx, %rbx
    movq	%rdx, %r13
    movq	%rsi, %r15
    movq	%rdi, %r14
    leaq	64(%rdi), %rbp
    xorl	%r12d, %r12d
    .p2align	4
LBB4_1:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	LBB4_3
## %bb.2:                               ## %next.22.i
                                        ##   in Loop: Header=BB4_1 Depth=1
    movq	8(%rbp), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB4_1
    jmp	LBB4_5
LBB4_3:                                 ## %next.67
    movq	%r13, %rdi
    callq	_strdup
    testq	%rax, %rax
    je	LBB4_4
## %bb.6:                               ## %next.72
    movq	%rax, %r12
    movl	$40, %edi
    callq	_malloc
    testq	%rax, %rax
    je	LBB4_8
## %bb.7:                               ## %next.76
    movq	64(%r14), %rcx
    movq	72(%r14), %rdx
    movq	%rcx, (%rax)
    movq	%r15, 8(%rax)
    movq	%r12, 16(%rax)
    movq	%rdx, 24(%rax)
    movq	%rbx, 32(%rax)
    movq	%rax, 64(%r14)
    movq	$0, 72(%r14)
    movl	$1, %r12d
    jmp	LBB4_5
LBB4_8:                                 ## %bb.release
    movq	%r12, %rdi
    callq	_free
LBB4_4:
    xorl	%r12d, %r12d
LBB4_5:                                 ## %common.ret
    movq	%r12, %rax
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
    .globl	_asmx_clear_addresses           ## -- Begin function asmx_clear_addresses
    .p2align	4
_asmx_clear_addresses:                  ## @asmx_clear_addresses
## %bb.0:                               ## %entry
    pushq	%r15
    pushq	%r14
    pushq	%rbx
    movq	%rdi, %r14
    movq	72(%rdi), %rdi
    callq	_free
    movq	$0, 72(%r14)
    movq	64(%r14), %rbx
    movq	$0, 64(%r14)
    testq	%rbx, %rbx
    je	LBB5_2
    .p2align	4
LBB5_1:                                 ## %next.117
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbx), %r15
    movq	16(%rbx), %rdi
    movq	24(%rbx), %r14
    callq	_free
    movq	%r14, %rdi
    callq	_free
    movq	%rbx, %rdi
    callq	_free
    movq	%r15, %rbx
    testq	%r15, %r15
    jne	LBB5_1
LBB5_2:                                 ## %bb.done
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
                                        ## -- End function
    .globl	_rv_address_high                ## -- Begin function rv_address_high
    .p2align	4
_rv_address_high:                       ## @rv_address_high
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
    cmpq	$7, %rcx
    jne	LBB6_19
## %bb.1:                               ## %next.132
    movq	16(%rdx), %rcx
    cmpb	$44, (%rcx)
    jne	LBB6_19
## %bb.2:                               ## %next.139
    movq	32(%rdx), %rcx
    cmpb	$40, (%rcx)
    jne	LBB6_19
## %bb.3:                               ## %next.146
    movq	48(%rdx), %rcx
    cmpb	$41, (%rcx)
    jne	LBB6_19
## %bb.4:                               ## %next.153
    movq	%r8, %r15
    movq	%rdi, %r14
    movq	%rsi, %rbx
    movq	%rdx, %rbp
    movq	24(%rdx), %r13
    testq	%r9, %r9
    je	LBB6_8
## %bb.5:                               ## %bb.absolute_high
    leaq	_rv_address_hi(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$3, %r12d
    testq	%rax, %rax
    jne	LBB6_10
## %bb.6:                               ## %next.181
    leaq	_rv_address_tprel_hi(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$5, %r12d
    testq	%rax, %rax
    jne	LBB6_10
    jmp	LBB6_18
LBB6_8:                                 ## %next.157
    leaq	_rv_address_got_hi(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$1, %r12d
    testq	%rax, %rax
    jne	LBB6_10
## %bb.9:                               ## %next.165
    leaq	_rv_address_pcrel_hi(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movl	$2, %r12d
    testq	%rax, %rax
    je	LBB6_18
LBB6_10:                                ## %bb.operand
    movq	8(%rbp), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB6_18
## %bb.11:                              ## %next.196
    movq	%rax, %r13
    cmpb	$48, (%rax)
    je	LBB6_18
## %bb.14:                              ## %next.202
    movq	40(%rbp), %rbp
    movq	%rbp, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB6_18
## %bb.15:                              ## %next.209
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	%r12, %rcx
    callq	_asmx_remember_address
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB6_19
## %bb.16:                              ## %next.220
    leaq	_rv_address_kill(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r13, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB6_19
LBB6_18:
    movq	$-1, %rax
LBB6_19:                                ## %common.ret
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
    .globl	_rv_address_tls_add             ## -- Begin function rv_address_tls_add
    .p2align	4
_rv_address_tls_add:                    ## @rv_address_tls_add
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
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    leaq	_rv_address_add(%rip), %rsi
    callq	_asmx_streq
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB7_33
## %bb.1:                               ## %next.246
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB7_33
## %bb.2:                               ## %next.253
    movq	32(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB7_33
## %bb.3:                               ## %next.260
    movq	48(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB7_33
## %bb.4:                               ## %next.267
    movq	64(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	LBB7_33
## %bb.5:                               ## %next.274
    movq	80(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	LBB7_33
## %bb.6:                               ## %next.281
    movq	56(%r12), %rdi
    leaq	_rv_address_tprel_add(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_19
## %bb.7:                               ## %next.291
    movq	40(%r12), %r13
    leaq	_rv_address_tp(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB7_9
## %bb.8:                               ## %next.301
    leaq	_rv_address_x4(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_19
LBB7_9:                                 ## %bb.high_register
    movq	24(%r12), %rdi
    callq	_asmx_rv_register
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    testq	%rax, %rax
    je	LBB7_19
## %bb.10:                              ## %next.316
    leaq	64(%r15), %rbp
    movq	%rbp, 16(%rsp)                  ## 8-byte Spill
LBB7_11:                                ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %r13
    movq	(%rbp), %rbp
    testq	%rbp, %rbp
    je	LBB7_19
## %bb.12:                              ## %next.22.i
                                        ##   in Loop: Header=BB7_11 Depth=1
    movq	8(%rbp), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_11
## %bb.13:                              ## %next.323
    movq	(%r13), %rbp
    cmpq	$5, 32(%rbp)
    jne	LBB7_19
## %bb.14:                              ## %next.331
    movq	16(%rbp), %r13
    movq	72(%r12), %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_19
## %bb.15:                              ## %next.342
    movq	8(%r12), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB7_19
## %bb.16:                              ## %next.349
    movq	%rax, %r12
    cmpb	$48, (%rax)
    movq	$-1, %rax
    je	LBB7_33
## %bb.17:                              ## %next.355
    cmpq	8(%rsp), %r12                   ## 8-byte Folded Reload
    jne	LBB7_26
## %bb.18:                              ## %bb.joined
    movq	$6, 32(%rbp)
    movb	$0, (%r14)
    jmp	LBB7_32
LBB7_19:
    movq	$-1, %rax
LBB7_33:                                ## %common.ret
    addq	$24, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB7_26:                                ## %next.360
    movl	$6, %ecx
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    callq	_asmx_remember_address
    movq	%rax, %rcx
    movq	$-1, %rax
    testq	%rcx, %rcx
    je	LBB7_33
## %bb.27:
    movq	16(%rsp), %r13                  ## 8-byte Reload
LBB7_28:                                ## %bb.next.i98
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r13, %r15
    movq	(%r13), %r13
    testq	%r13, %r13
    je	LBB7_30
## %bb.29:                              ## %next.22.i103
                                        ##   in Loop: Header=BB7_28 Depth=1
    movq	8(%r13), %rsi
    movq	8(%rsp), %rdi                   ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB7_28
    jmp	LBB7_31
LBB7_30:
    xorl	%r15d, %r15d
LBB7_31:                                ## %asmx_address_register.exit110
    movq	%r15, %rdi
    callq	_asmx_discard_address
    leaq	_rv_address_kill(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	_asmx_render
LBB7_32:                                ## %common.ret
    movl	$1, %eax
    jmp	LBB7_33
    .cfi_endproc
                                        ## -- End function
    .globl	_rv_address_low                 ## -- Begin function rv_address_low
    .p2align	4
_rv_address_low:                        ## @rv_address_low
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
    movq	%r8, %r15
    movq	%rcx, %rbp
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    leaq	_rv_address_addi(%rip), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    movq	$-1, %rcx
    testq	%rax, %rax
    je	LBB8_23
## %bb.1:                               ## %bb.add_shape
    cmpq	$9, %rbp
    jne	LBB8_33
## %bb.2:                               ## %next.464
    movq	%rbx, 32(%rsp)                  ## 8-byte Spill
    movq	32(%r12), %rdx
    cmpb	$44, (%rdx)
    jne	LBB8_33
## %bb.3:                               ## %next.471
    leaq	24(%r12), %rdx
    movl	$40, %ebp
    xorl	%ebx, %ebx
    movq	%rax, %r8
    xorl	%edi, %edi
LBB8_4:                                 ## %bb.apply
    movq	16(%r12), %rsi
    movq	$-1, %rcx
    cmpb	$44, (%rsi)
    jne	LBB8_33
## %bb.5:                               ## %next.480
    movq	8(%r12,%rbp), %rsi
    cmpb	$40, (%rsi)
    jne	LBB8_33
## %bb.6:                               ## %next.490
    movq	24(%r12,%rbp), %rsi
    cmpb	$41, (%rsi)
    jne	LBB8_33
## %bb.7:                               ## %next.500
    movq	%r8, (%rsp)                     ## 8-byte Spill
    movq	%rdi, 24(%rsp)                  ## 8-byte Spill
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	(%rdx), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB8_32
## %bb.8:                               ## %next.505
    movq	%rax, %r13
    movq	%rbp, 8(%rsp)                   ## 8-byte Spill
    movq	%rbx, 48(%rsp)                  ## 8-byte Spill
    addq	$64, %r15
    movq	%r15, %rbx
    .p2align	4
LBB8_9:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbx, %rbp
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	LBB8_32
## %bb.10:                              ## %next.22.i
                                        ##   in Loop: Header=BB8_9 Depth=1
    movq	8(%rbx), %rsi
    movq	%r13, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_9
## %bb.11:                              ## %next.512
    movq	(%rbp), %rax
    movq	32(%rax), %r13
    xorl	%edx, %edx
    cmpq	$1, %r13
    sete	%cl
    cmpq	$5, %r13
    je	LBB8_32
## %bb.12:                              ## %next.512
    movb	%cl, %dl
    movq	(%rsp), %rcx                    ## 8-byte Reload
    andl	%edx, %ecx
    jne	LBB8_32
## %bb.13:                              ## %next.540
    movq	%rdx, 40(%rsp)                  ## 8-byte Spill
    movq	16(%rax), %rbx
    movq	24(%rax), %rax
    movq	%rax, (%rsp)                    ## 8-byte Spill
    cmpq	$3, %r13
    leaq	_rv_address_lo(%rip), %rax
    leaq	_rv_address_pcrel_lo(%rip), %rcx
    cmoveq	%rax, %rcx
    cmpq	$6, %r13
    leaq	_rv_address_tprel_lo(%rip), %rsi
    cmovneq	%rcx, %rsi
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	(%rax,%r12), %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_32
## %bb.14:                              ## %next.563
    cmpq	$6, %r13
    movq	(%rsp), %rsi                    ## 8-byte Reload
    cmoveq	%rbx, %rsi
    cmpq	$3, %r13
    movq	8(%rsp), %rax                   ## 8-byte Reload
    movq	16(%r12,%rax), %rdi
    cmoveq	%rbx, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB8_32
## %bb.15:                              ## %next.582
    movq	8(%r12), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB8_32
## %bb.16:                              ## %next.589
    movq	%rax, %r12
    cmpb	$48, (%rax)
    setne	%al
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    orb	%dil, %al
    testb	$1, %al
    movq	$-1, %rcx
    je	LBB8_33
## %bb.17:                              ## %bb.next.i150.preheader
    movq	%rbx, (%rsp)                    ## 8-byte Spill
LBB8_18:                                ## %bb.next.i150
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r15, %rbx
    movq	(%r15), %r15
    testq	%r15, %r15
    movq	16(%rsp), %rax                  ## 8-byte Reload
    je	LBB8_21
## %bb.19:                              ## %next.22.i155
                                        ##   in Loop: Header=BB8_18 Depth=1
    movq	8(%r15), %rsi
    movq	%r12, %rdi
    callq	_asmx_streq
    movq	24(%rsp), %rdi                  ## 8-byte Reload
    movq	$-1, %rcx
    testq	%rax, %rax
    je	LBB8_18
## %bb.20:                              ## %asmx_address_register.exit162
    cmpq	%rbp, %rbx
    setne	%al
    orb	%dil, %al
    movq	16(%rsp), %rax                  ## 8-byte Reload
    jne	LBB8_33
LBB8_21:                                ## %next.623
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    movq	%r12, 8(%rdx)
    orq	40(%rsp), %rax                  ## 8-byte Folded Reload
    je	LBB8_39
## %bb.22:                              ## %bb.output_address
    cmpq	$6, %r13
    leaq	_rv_address_tls_value(%rip), %rax
    leaq	_rv_address_value(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%r14, %rdi
    movq	(%rsp), %rcx                    ## 8-byte Reload
    jmp	LBB8_40
LBB8_23:                                ## %next.409
    cmpq	$10, %rbp
    jne	LBB8_33
## %bb.24:                              ## %next.418.preheader
    movq	%rbx, 32(%rsp)                  ## 8-byte Spill
    movq	%rax, %rbx
    leaq	_rv_address_access(%rip), %rbp
    .p2align	4
LBB8_25:                                ## %next.418
                                        ## =>This Inner Loop Header: Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB8_28
## %bb.26:                              ## %next.425
                                        ##   in Loop: Header=BB8_25 Depth=1
    cmpb	$0, 8(%rbp)
    leaq	8(%rbp), %rbp
    jne	LBB8_25
LBB8_32:
    movq	$-1, %rcx
    jmp	LBB8_33
LBB8_28:                                ## %bb.load_shape
    movzbl	6(%rbp), %edi
    testb	$8, %dil
    leaq	_rv_address_widths(%rip), %rax
    leaq	_rv_address_store_widths(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	56(%r12), %rax
    cmpb	$40, (%rax)
    movq	$-1, %rcx
    jne	LBB8_33
## %bb.29:                              ## %next.451
    movq	72(%r12), %rsi
    cmpb	$41, (%rsi)
    jne	LBB8_33
## %bb.30:                              ## %next.458
    movq	%rbx, %rax
    movl	%edi, %ecx
    andl	$7, %ecx
    leaq	(%rdx,%rcx,4), %rbx
    leaq	64(%r12), %rdx
    xorl	%r8d, %r8d
    testq	%rdi, %rdi
    setne	%r8b
    andl	$8, %edi
    shrl	$3, %edi
    movl	$24, %ebp
    jmp	LBB8_4
LBB8_39:                                ## %next.631
    cmpq	$6, %r13
    leaq	_rv_address_tls_memory(%rip), %rax
    leaq	_rv_address_memory(%rip), %rsi
    cmoveq	%rax, %rsi
    movq	%rdi, %r15
    movq	%r14, %rdi
    movq	%rdx, %rbx
    movq	(%rsp), %rcx                    ## 8-byte Reload
    callq	_asmx_render
    leaq	_rv_address_write(%rip), %rcx
    leaq	_rv_address_read(%rip), %rsi
    testb	%r15b, %r15b
    cmovneq	%rcx, %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	48(%rsp), %rcx                  ## 8-byte Reload
LBB8_40:                                ## %bb.release
    callq	_asmx_render
    movq	%rbp, %rdi
    callq	_asmx_discard_address
    movl	$1, %ecx
LBB8_33:                                ## %common.ret
    movq	%rcx, %rax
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
    .globl	_rv_address_safe_alu            ## -- Begin function rv_address_safe_alu
    .p2align	4
_rv_address_safe_alu:                   ## @rv_address_safe_alu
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
    movq	$-1, %rbx
    cmpq	$4, %rsi
    jb	LBB9_9
## %bb.1:                               ## %next.687
    movq	%rdx, %r14
    movq	%rdi, %r15
    movq	(%rdi), %r12
    leaq	_rv_address_safe(%rip), %r13
    .p2align	4
LBB9_3:                                 ## %next.694
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB9_4
## %bb.2:                               ## %bb.next
                                        ##   in Loop: Header=BB9_3 Depth=1
    cmpb	$0, 8(%r13)
    leaq	8(%r13), %r13
    jne	LBB9_3
    jmp	LBB9_9
LBB9_4:                                 ## %bb.destination
    movq	8(%r15), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB9_9
## %bb.5:                               ## %next.710
    movq	%rax, %r15
    addq	$64, %r14
    .p2align	4
LBB9_6:                                 ## %bb.next.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%r14), %r14
    testq	%r14, %r14
    je	LBB9_7
## %bb.8:                               ## %next.22.i
                                        ##   in Loop: Header=BB9_6 Depth=1
    movq	8(%r14), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB9_6
    jmp	LBB9_9
LBB9_7:
    xorl	%ebx, %ebx
LBB9_9:                                 ## %common.ret
    movq	%rbx, %rax
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_rv_address          ## -- Begin function asmx_lower_rv_address
    .p2align	4
_asmx_lower_rv_address:                 ## @asmx_lower_rv_address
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
    movq	%rsi, %r15
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    cmpq	$0, 72(%r8)
    je	LBB10_7
## %bb.1:                               ## %bb.relative_high
    leaq	_rv_address_auipc(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$7, %r13
    sete	%cl
    andb	%al, %cl
    movq	$-1, %rax
    cmpb	$1, %cl
    jne	LBB10_39
## %bb.2:                               ## %next.132.i
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	LBB10_39
## %bb.3:                               ## %next.139.i
    movq	32(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	LBB10_39
## %bb.4:                               ## %next.146.i
    movq	48(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	LBB10_39
## %bb.5:                               ## %next.153.i
    movq	24(%r12), %rbp
    leaq	_rv_address_got_hi(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$1, %r13d
    testq	%rax, %rax
    jne	LBB10_19
## %bb.6:                               ## %next.165.i
    leaq	_rv_address_pcrel_hi(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$2, %r13d
    testq	%rax, %rax
    jne	LBB10_19
    jmp	LBB10_38
LBB10_7:                                ## %next.730
    cmpq	$7, %r13
    je	LBB10_13
## %bb.8:                               ## %next.730
    cmpq	$2, %r13
    jne	LBB10_24
## %bb.9:                               ## %next.734
    leaq	_rv_address_anchor(%rip), %rsi
    movl	$10, %edx
    movq	%rdi, %rbp
    callq	_strncmp
    testl	%eax, %eax
    jne	LBB10_24
## %bb.10:                              ## %next.743
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	LBB10_24
## %bb.11:                              ## %next.750
    movq	%rbp, %rdi
    callq	_strdup
    testq	%rax, %rax
    je	LBB10_38
## %bb.12:                              ## %next.755
    movq	%rax, 72(%rbx)
    movb	$0, (%r14)
    movl	$1, %eax
    jmp	LBB10_39
LBB10_13:                               ## %next.787
    leaq	_rv_address_lui(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_24
## %bb.14:                              ## %next.132.i49
    movq	16(%r12), %rcx
    movq	$-1, %rax
    cmpb	$44, (%rcx)
    jne	LBB10_39
## %bb.15:                              ## %next.139.i57
    movq	32(%r12), %rcx
    cmpb	$40, (%rcx)
    jne	LBB10_39
## %bb.16:                              ## %next.146.i65
    movq	48(%r12), %rcx
    cmpb	$41, (%rcx)
    jne	LBB10_39
## %bb.17:                              ## %next.153.i73
    movq	24(%r12), %rbp
    leaq	_rv_address_hi(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$3, %r13d
    testq	%rax, %rax
    jne	LBB10_19
## %bb.18:                              ## %next.181.i
    leaq	_rv_address_tprel_hi(%rip), %rsi
    movq	%rbp, %rdi
    callq	_asmx_streq
    movl	$5, %r13d
    testq	%rax, %rax
    je	LBB10_38
LBB10_19:                               ## %bb.operand.i
    movq	8(%r12), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB10_38
## %bb.20:                              ## %next.196.i
    movq	%rax, %rbp
    cmpb	$48, (%rax)
    je	LBB10_38
## %bb.21:                              ## %next.202.i
    movq	40(%r12), %r12
    movq	%r12, %rdi
    callq	_asmx_is_data_name
    testq	%rax, %rax
    je	LBB10_38
## %bb.22:                              ## %next.209.i
    movq	%rbx, %rdi
    movq	%rbp, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    callq	_asmx_remember_address
    testq	%rax, %rax
    movq	$-1, %rax
    je	LBB10_39
## %bb.23:                              ## %next.220.i
    leaq	_rv_address_kill(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	_asmx_render
    movl	$1, %eax
    jmp	LBB10_39
LBB10_24:                               ## %bb.maybe_low
    cmpq	$0, 64(%rbx)
    je	LBB10_27
## %bb.25:                              ## %next.813
    cmpq	$11, %r13
    jne	LBB10_28
## %bb.26:                              ## %bb.join_tls
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	%rbx, %rcx
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_rv_address_tls_add             ## TAILCALL
LBB10_28:                               ## %next.817
    leaq	-9(%r13), %rax
    cmpq	$2, %rax
    jae	LBB10_30
## %bb.29:                              ## %bb.apply_low
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    movq	%rbx, %r8
    addq	$8, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    jmp	_rv_address_low                 ## TAILCALL
LBB10_30:                               ## %next.826
    movq	$-1, %rax
    cmpq	$4, %r13
    jb	LBB10_39
## %bb.31:                              ## %next.687.i
    addq	$64, %rbx
    movq	(%r12), %r14
    leaq	_rv_address_safe(%rip), %r15
    .p2align	4
LBB10_32:                               ## %next.694.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB10_34
## %bb.33:                              ## %bb.next.i
                                        ##   in Loop: Header=BB10_32 Depth=1
    cmpb	$0, 8(%r15)
    leaq	8(%r15), %r15
    jne	LBB10_32
    jmp	LBB10_38
LBB10_34:                               ## %bb.destination.i
    movq	8(%r12), %rdi
    callq	_asmx_rv_register
    testq	%rax, %rax
    je	LBB10_38
## %bb.35:                              ## %bb.next.i.i.preheader
    movq	%rax, %r14
LBB10_36:                               ## %bb.next.i.i
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rbx), %rbx
    testq	%rbx, %rbx
    je	LBB10_27
## %bb.37:                              ## %next.22.i.i
                                        ##   in Loop: Header=BB10_36 Depth=1
    movq	8(%rbx), %rsi
    movq	%r14, %rdi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB10_36
LBB10_38:
    movq	$-1, %rax
    jmp	LBB10_39
LBB10_27:
    xorl	%eax, %eax
LBB10_39:                               ## %common.ret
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
    .section	__TEXT,__const
    .globl	_rv_address_anchor              ## @rv_address_anchor
_rv_address_anchor:
    .asciz	".Lpcrel_hi"

    .globl	_rv_address_auipc               ## @rv_address_auipc
_rv_address_auipc:
    .asciz	"auipc"

    .globl	_rv_address_lui                 ## @rv_address_lui
_rv_address_lui:
    .asciz	"lui"

    .globl	_rv_address_add                 ## @rv_address_add
_rv_address_add:
    .asciz	"add"

    .globl	_rv_address_addi                ## @rv_address_addi
_rv_address_addi:
    .asciz	"addi"

    .globl	_rv_address_got_hi              ## @rv_address_got_hi
_rv_address_got_hi:
    .asciz	"%got_pcrel_hi"

    .globl	_rv_address_pcrel_hi            ## @rv_address_pcrel_hi
_rv_address_pcrel_hi:
    .asciz	"%pcrel_hi"

    .globl	_rv_address_pcrel_lo            ## @rv_address_pcrel_lo
_rv_address_pcrel_lo:
    .asciz	"%pcrel_lo"

    .globl	_rv_address_hi                  ## @rv_address_hi
_rv_address_hi:
    .asciz	"%hi"

    .globl	_rv_address_lo                  ## @rv_address_lo
_rv_address_lo:
    .asciz	"%lo"

    .globl	_rv_address_tprel_hi            ## @rv_address_tprel_hi
_rv_address_tprel_hi:
    .asciz	"%tprel_hi"

    .globl	_rv_address_tprel_add           ## @rv_address_tprel_add
_rv_address_tprel_add:
    .asciz	"%tprel_add"

    .globl	_rv_address_tprel_lo            ## @rv_address_tprel_lo
_rv_address_tprel_lo:
    .asciz	"%tprel_lo"

    .globl	_rv_address_tp                  ## @rv_address_tp
_rv_address_tp:
    .asciz	"tp"

    .globl	_rv_address_x4                  ## @rv_address_x4
_rv_address_x4:
    .asciz	"x4"

    .globl	_rv_address_access              ## @rv_address_access
_rv_address_access:
    .asciz	"ld\000\000\000\000\000\000lw\000\000\000\000\001\000lwu\000\000\000\002\000lh\000\000\000\000\003\000lhu\000\000\000\004\000lb\000\000\000\000\005\000lbu\000\000\000\006\000sd\000\000\000\000\b\000sw\000\000\000\000\t\000sh\000\000\000\000\n\000sb\000\000\000\000\013\000"

    .globl	_rv_address_safe                ## @rv_address_safe
_rv_address_safe:
    .asciz	"add\000\000\000\000\000addi\000\000\000\000sub\000\000\000\000\000and\000\000\000\000\000andi\000\000\000\000or\000\000\000\000\000\000ori\000\000\000\000\000xor\000\000\000\000\000xori\000\000\000\000sll\000\000\000\000\000slli\000\000\000\000srl\000\000\000\000\000srli\000\000\000\000sra\000\000\000\000\000srai\000\000\000\000mul\000\000\000\000\000mv\000\000\000\000\000\000li\000\000\000\000\000\000sext.w\000\000"

    .globl	_rv_address_widths              ## @rv_address_widths
_rv_address_widths:
    .asciz	"64\000\00032s\00032\000\00016s\00016\000\0008s\000\0008\000\000"

    .globl	_rv_address_store_widths        ## @rv_address_store_widths
_rv_address_store_widths:
    .asciz	"64\000\00032\000\00016\000\0008\000\000"

    .globl	_rv_address_value               ## @rv_address_value
_rv_address_value:
    .asciz	"    addr #b, #s\n"

    .globl	_rv_address_memory              ## @rv_address_memory
_rv_address_memory:
    .asciz	"    addr __asmx_rv_pcrel, #s\n"

    .globl	_rv_address_tls_value           ## @rv_address_tls_value
_rv_address_tls_value:
    .asciz	"    .asmx_tls_addr #b, #s\n"

    .globl	_rv_address_tls_memory          ## @rv_address_tls_memory
_rv_address_tls_memory:
    .asciz	"    .asmx_tls_addr __asmx_rv_pcrel, #s\n"

    .globl	_rv_address_read                ## @rv_address_read
_rv_address_read:
    .asciz	"    load#s #b, __asmx_rv_pcrel, 0\n"

    .globl	_rv_address_write               ## @rv_address_write
_rv_address_write:
    .asciz	"    store#s __asmx_rv_pcrel, 0, #b\n"

    .globl	_rv_address_kill                ## @rv_address_kill
_rv_address_kill:
    .asciz	"    .asmx_kill #s\n"

.subsections_via_symbols
