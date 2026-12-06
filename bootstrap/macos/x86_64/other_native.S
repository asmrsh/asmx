    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_other_register            ## -- Begin function asmx_other_register
    .p2align	4
_asmx_other_register:                   ## @asmx_other_register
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
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movzbl	(%rdi), %eax
    cmpq	$11, %rsi
    jbe	LBB0_7
## %bb.1:                               ## %bb.mips_register
    cmpb	$36, %al
    jne	LBB0_22
## %bb.2:                               ## %next.163
    leaq	_loong_zero_register(%rip), %rsi
    movq	%rdi, %r15
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB0_11
## %bb.3:                               ## %next.171
    movq	%r15, %rdi
    incq	%rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_22
## %bb.4:                               ## %next.180
    movq	(%rbx), %rax
    testq	%rax, %rax
    je	LBB0_11
## %bb.5:                               ## %next.180
    cmpq	$1, %rax
    je	LBB0_22
## %bb.6:                               ## %next.188
    cmpq	$16, %rax
    setb	%cl
    movq	%rax, %rdx
    andq	$-2, %rdx
    cmpq	$24, %rdx
    jmp	LBB0_18
LBB0_7:                                 ## %next.9
    cmpq	$8, %rsi
    je	LBB0_13
## %bb.8:                               ## %next.9
    cmpq	$9, %rsi
    jne	LBB0_19
## %bb.9:                               ## %bb.loong_register
    cmpb	$36, %al
    jne	LBB0_22
## %bb.10:                              ## %next.84
    leaq	_loong_zero_register(%rip), %rsi
    movq	%rdi, %r15
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB0_26
LBB0_11:                                ## %bb.constant_zero
    testq	%r14, %r14
    jne	LBB0_22
## %bb.12:
    leaq	_other_zero(%rip), %rax
    jmp	LBB0_23
LBB0_13:                                ## %bb.s390_register
    cmpb	$37, %al
    jne	LBB0_22
## %bb.14:                              ## %next.52
    cmpb	$114, 1(%rdi)
    jne	LBB0_22
## %bb.15:                              ## %next.58
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_22
## %bb.16:                              ## %next.67
    movq	(%rbx), %rax
    cmpq	$6, %rax
    ja	LBB0_22
## %bb.17:                              ## %next.73
    setne	%cl
    testb	$1, %r14b
LBB0_18:                                ## %next.73
    sete	%dl
    orb	%cl, %dl
    je	LBB0_22
    jmp	LBB0_25
LBB0_19:                                ## %next.17
    xorl	%ecx, %ecx
    cmpb	$37, %al
    sete	%cl
    xorl	%eax, %eax
    cmpb	$114, (%rdi,%rcx)
    sete	%al
    addq	%rdi, %rax
    addq	%rcx, %rax
    movq	%rax, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_22
## %bb.20:                              ## %next.36
    movq	(%rbx), %rax
    testq	%rax, %rax
    je	LBB0_24
## %bb.21:                              ## %next.40
    leaq	-13(%rax), %rcx
    cmpq	$-10, %rcx
    jae	LBB0_25
LBB0_22:                                ## %bb.invalid
    xorl	%eax, %eax
LBB0_23:                                ## %common.ret
    popq	%rbx
    popq	%r14
    popq	%r15
    retq
LBB0_24:
    xorl	%eax, %eax
LBB0_25:                                ## %bb.found
    leaq	_common_registers(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    jmp	LBB0_23
LBB0_26:                                ## %next.92
    movq	%r15, %rdi
    movzbl	1(%r15), %eax
    addq	$2, %rdi
    cmpl	$97, %eax
    je	LBB0_33
## %bb.27:                              ## %next.92
    cmpl	$116, %eax
    je	LBB0_32
## %bb.28:                              ## %next.92
    cmpl	$114, %eax
    jne	LBB0_22
## %bb.29:                              ## %next.108
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_22
## %bb.30:                              ## %next.115
    movq	(%rbx), %rax
    testq	%rax, %rax
    je	LBB0_11
## %bb.31:                              ## %next.121
    leaq	-21(%rax), %rcx
    cmpq	$-17, %rcx
    jb	LBB0_22
    jmp	LBB0_25
LBB0_32:                                ## %bb.loong_temporary
    movq	%rbx, %rsi
    callq	_asmx_literal
    jmp	LBB0_22
LBB0_33:                                ## %bb.loong_argument
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB0_22
## %bb.34:                              ## %next.136
    movq	(%rbx), %rax
    cmpq	$7, %rax
    ja	LBB0_22
## %bb.35:                              ## %next.142
    addq	$4, %rax
    jmp	LBB0_25
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_lower_other               ## -- Begin function asmx_lower_other
    .p2align	4
_asmx_lower_other:                      ## @asmx_lower_other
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
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %rdi
    cmpq	$1, %rcx
    je	LBB1_6
## %bb.1:                               ## %entry
    movq	%rdx, %r13
    cmpq	$2, %rcx
    jne	LBB1_10
## %bb.2:                               ## %bb.return_register
    cmpq	$11, %r8
    jbe	LBB1_18
## %bb.3:                               ## %bb.mips_return
    leaq	_mips_jr(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.4:                               ## %next.505
    movq	8(%r13), %r15
    leaq	_mips_return_alias(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    movl	$2, %r12d
    leaq	_other_s390_return(%rip), %rsi
    testq	%rax, %rax
    jne	LBB1_30
## %bb.5:                               ## %next.515
    leaq	_mips_return_reg(%rip), %rax
    jmp	LBB1_22
LBB1_6:                                 ## %bb.return_single
    cmpq	$12, %r8
    setae	%al
    cmpq	$8, %r8
    sete	%cl
    orb	%al, %cl
    jne	LBB1_23
## %bb.7:                               ## %next.452
    cmpq	$9, %r8
    jne	LBB1_28
## %bb.8:                               ## %bb.loong_return_single
    leaq	_other_loong_ret(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.9:
    movl	$2, %r12d
    leaq	_other_loong_return(%rip), %rsi
    jmp	LBB1_30
LBB1_10:                                ## %next.236
    movq	%rcx, %rax
    andq	$-3, %rax
    cmpq	$4, %rax
    jne	LBB1_23
## %bb.11:                              ## %next.245
    movq	%rcx, 24(%rsp)                  ## 8-byte Spill
    cmpq	$8, %r8
    leaq	_s390_codes(%rip), %rax
    leaq	_ppc_codes(%rip), %rcx
    cmoveq	%rax, %rcx
    cmpq	$9, %r8
    sete	%bpl
    leaq	_loong_codes(%rip), %rax
    cmovneq	%rcx, %rax
    movq	%r8, %r12
    cmpq	$12, %r8
    setae	15(%rsp)                        ## 1-byte Folded Spill
    leaq	_mips_codes(%rip), %rsi
    cmovbq	%rax, %rsi
    movl	$24, %edx
    movq	%rdi, 32(%rsp)                  ## 8-byte Spill
    callq	_asmx_x86_find
    testq	%rax, %rax
    je	LBB1_23
## %bb.12:                              ## %next.263
    movq	%rax, %r15
    movzbl	20(%rax), %eax
    movb	%al, 14(%rsp)                   ## 1-byte Spill
    movq	8(%r13), %rdi
    movl	$1, %ecx
    movq	%r12, %rsi
    movq	%rbx, %rdx
    callq	_asmx_other_register
    testq	%rax, %rax
    je	LBB1_23
## %bb.13:                              ## %next.279
    movq	16(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	LBB1_23
## %bb.14:                              ## %next.287
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    orb	%bpl, 15(%rsp)                  ## 1-byte Folded Spill
    movq	24(%r13), %rbp
    cmpb	$105, 14(%rsp)                  ## 1-byte Folded Reload
    jne	LBB1_32
## %bb.15:                              ## %bb.move_constant
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_23
## %bb.16:                              ## %next.353
    cmpb	$0, 15(%rsp)                    ## 1-byte Folded Reload
    je	LBB1_45
## %bb.17:
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    jmp	LBB1_46
LBB1_18:                                ## %next.474
    cmpq	$9, %r8
    jne	LBB1_24
## %bb.19:                              ## %bb.loong_return_register
    leaq	_other_loong_jr(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.20:                              ## %next.532
    movq	8(%r13), %r15
    leaq	_other_loong_ra(%rip), %rsi
    movq	%r15, %rdi
    callq	_asmx_streq
    movl	$2, %r12d
    leaq	_other_loong_return(%rip), %rsi
    testq	%rax, %rax
    jne	LBB1_30
## %bb.21:                              ## %next.542
    leaq	_other_loong_r1(%rip), %rax
LBB1_22:                                ## %next.542
    movq	%r15, %rdi
    movq	%rsi, %r15
    movq	%rax, %rsi
    callq	_asmx_streq
    movq	%r15, %rsi
    testq	%rax, %rax
    jne	LBB1_30
    jmp	LBB1_23
LBB1_24:                                ## %next.476
    cmpq	$8, %r8
    jne	LBB1_23
## %bb.25:                              ## %next.478
    leaq	_other_s390_br(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.26:                              ## %next.486
    movq	8(%r13), %rdi
    leaq	_other_s390_ret_reg(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.27:
    movl	$2, %r12d
    leaq	_other_s390_return(%rip), %rsi
    jmp	LBB1_30
LBB1_28:                                ## %next.454
    leaq	_other_ppc_ret(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_23
## %bb.29:
    movl	$2, %r12d
    leaq	_other_ppc_return(%rip), %rsi
LBB1_30:                                ## %common.ret.sink.split
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%r12, %rax
    jmp	LBB1_31
LBB1_32:                                ## %next.293
    movq	%rbp, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_other_register
    movq	%rax, %rbp
    xorl	%eax, %eax
    testq	%rbp, %rbp
    je	LBB1_31
## %bb.33:                              ## %next.303
    movzbl	14(%rsp), %edx                  ## 1-byte Folded Reload
    cmpb	$102, %dl
    je	LBB1_48
## %bb.34:                              ## %next.303
    movzbl	%dl, %eax
    cmpl	$109, %eax
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    je	LBB1_46
## %bb.35:                              ## %next.311
    cmpq	$6, %rcx
    jne	LBB1_23
## %bb.36:                              ## %next.315
    movq	32(%r13), %rax
    cmpb	$44, (%rax)
    jne	LBB1_23
## %bb.37:                              ## %next.323
    movq	40(%r13), %r13
    cmpb	$107, %dl
    jne	LBB1_51
## %bb.38:                              ## %bb.binary_constant
    movq	%r13, %rdi
    movq	%rbx, %rsi
    callq	_asmx_literal
    testq	%rax, %rax
    je	LBB1_23
## %bb.39:                              ## %next.387
    movq	$-2048, %rax                    ## imm = 0xF800
    addq	(%rbx), %rax
    cmpq	$-4096, %rax                    ## imm = 0xF000
    jb	LBB1_23
## %bb.40:                              ## %next.398
    cmpb	$0, 15(%rsp)                    ## 1-byte Folded Reload
    jne	LBB1_53
## %bb.41:                              ## %next.403
    cmpb	$48, 1(%rbp)
    jne	LBB1_53
## %bb.42:                              ## %next.409
    leaq	_ppc_addi(%rip), %rsi
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB1_44
## %bb.43:                              ## %next.417
    leaq	_ppc_subi(%rip), %rsi
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB1_53
LBB1_44:                                ## %bb.zero_base
    leaq	_other_zero(%rip), %rdx
    jmp	LBB1_54
LBB1_45:                                ## %bb.check_constant
    movq	$-2048, %rax                    ## imm = 0xF800
    addq	(%rbx), %rax
    cmpq	$-4096, %rax                    ## imm = 0xF000
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    jb	LBB1_23
LBB1_46:                                ## %bb.emit_move
    cmpq	$4, %rcx
    jne	LBB1_23
## %bb.47:
    leaq	_other_move(%rip), %rsi
    jmp	LBB1_50
LBB1_48:                                ## %bb.inplace_binary
    movq	16(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, %rdx
    cmpq	$4, 24(%rsp)                    ## 8-byte Folded Reload
    jne	LBB1_23
LBB1_49:                                ## %bb.emit_binary
    movq	%rbp, 24(%rbx)
    leaq	_other_binary(%rip), %rsi
    movq	%rdx, %rbp
LBB1_50:                                ## %bb.emit
    addq	$8, %r15
    movq	%r15, (%rbx)
    movq	%rax, 8(%rbx)
    movq	%rbp, 16(%rbx)
    movl	$1, %r12d
    jmp	LBB1_30
LBB1_23:
    xorl	%eax, %eax
LBB1_31:                                ## %common.ret
    addq	$40, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB1_51:                                ## %next.329
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_other_register
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    je	LBB1_31
## %bb.52:                              ## %next.339
    cmpb	$114, 14(%rsp)                  ## 1-byte Folded Reload
    movq	%rbp, %rdx
    cmoveq	%rcx, %rdx
    cmovneq	%rcx, %rbp
    jmp	LBB1_55
LBB1_53:
    movq	%rbp, %rdx
LBB1_54:                                ## %bb.emit_binary
    movq	%r13, %rbp
LBB1_55:                                ## %bb.emit_binary
    movq	16(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB1_49
    .cfi_endproc
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_ppc_codes                      ## @ppc_codes
_ppc_codes:
    .asciz	"mr\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000add\000\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000addi\000\000\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000sub\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000subf\000\000\000\000sub\000\000\000\000\000\000\000\000\000r\000\000\000subi\000\000\000\000sub\000\000\000\000\000\000\000\000\000k\000\000\000mulld\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000mullw\000\000\000mul32s\000\000\000\000\000\000b\000\000\000mulli\000\000\000mul\000\000\000\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000sldi\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srdi\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_loong_codes                    ## @loong_codes
_loong_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li.d\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000li.w\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000add.d\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sub.d\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000mul.d\000\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000addi.d\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000add.w\000\000\000add32s\000\000\000\000\000\000b\000\000\000sub.w\000\000\000sub32s\000\000\000\000\000\000b\000\000\000mul.w\000\000\000mul32s\000\000\000\000\000\000b\000\000\000addi.w\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000slli.d\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000srli.d\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000srai.d\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_s390_codes                     ## @s390_codes
_s390_codes:
    .asciz	"lgr\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000lghi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000lgfi\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000llilf\000\000\000mov32\000\000\000\000\000\000\000i\000\000\000agr\000\000\000\000\000add\000\000\000\000\000\000\000\000\000f\000\000\000sgr\000\000\000\000\000sub\000\000\000\000\000\000\000\000\000f\000\000\000msgr\000\000\000\000mul\000\000\000\000\000\000\000\000\000f\000\000\000ngr\000\000\000\000\000and\000\000\000\000\000\000\000\000\000f\000\000\000ogr\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000f\000\000\000xgr\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000f\000\000\000agrk\000\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000sgrk\000\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000msgrkc\000\000mul\000\000\000\000\000\000\000\000\000b\000\000\000ngrk\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000ogrk\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xgrk\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_mips_codes                     ## @mips_codes
_mips_codes:
    .asciz	"move\000\000\000\000mov\000\000\000\000\000\000\000\000\000m\000\000\000li\000\000\000\000\000\000mov32s\000\000\000\000\000\000i\000\000\000dli\000\000\000\000\000mov\000\000\000\000\000\000\000\000\000i\000\000\000daddu\000\000\000add\000\000\000\000\000\000\000\000\000b\000\000\000dsubu\000\000\000sub\000\000\000\000\000\000\000\000\000b\000\000\000daddiu\000\000add\000\000\000\000\000\000\000\000\000k\000\000\000addu\000\000\000\000add32s\000\000\000\000\000\000b\000\000\000subu\000\000\000\000sub32s\000\000\000\000\000\000b\000\000\000addiu\000\000\000add32s\000\000\000\000\000\000k\000\000\000and\000\000\000\000\000and\000\000\000\000\000\000\000\000\000b\000\000\000or\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000b\000\000\000xor\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000b\000\000\000andi\000\000\000\000and\000\000\000\000\000\000\000\000\000k\000\000\000ori\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000k\000\000\000xori\000\000\000\000xor\000\000\000\000\000\000\000\000\000k\000\000\000dsll\000\000\000\000shl\000\000\000\000\000\000\000\000\000k\000\000\000dsrl\000\000\000\000lshr\000\000\000\000\000\000\000\000k\000\000\000dsra\000\000\000\000ashr\000\000\000\000\000\000\000\000k\000\000\000sll\000\000\000\000\000shl32s\000\000\000\000\000\000k\000\000\000srl\000\000\000\000\000lshr32s\000\000\000\000\000k\000\000\000sra\000\000\000\000\000ashr32s\000\000\000\000\000k\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	_common_registers               ## @common_registers
_common_registers:
    .asciz	"r0\000\000r1\000\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r12\000r13\000r14\000r15\000r16\000r17\000r18\000r19\000r20\000r21\000r22\000r23\000r24\000r25\000r26\000r27\000r28\000r29\000r30\000r31"

    .globl	_other_move                     ## @other_move
_other_move:
    .asciz	"    #a #b, #c\n"

    .globl	_other_binary                   ## @other_binary
_other_binary:
    .asciz	"    #a #b, #c, #d\n"

    .globl	_other_ppc_ret                  ## @other_ppc_ret
_other_ppc_ret:
    .asciz	"blr"

    .globl	_other_ppc_return               ## @other_ppc_return
_other_ppc_return:
    .asciz	"    ret r3\n"

    .globl	_other_s390_br                  ## @other_s390_br
_other_s390_br:
    .asciz	"br"

    .globl	_other_s390_ret_reg             ## @other_s390_ret_reg
_other_s390_ret_reg:
    .asciz	"%r14"

    .globl	_other_s390_return              ## @other_s390_return
_other_s390_return:
    .asciz	"    ret r2\n"

    .globl	_other_loong_ret                ## @other_loong_ret
_other_loong_ret:
    .asciz	"ret"

    .globl	_other_loong_jr                 ## @other_loong_jr
_other_loong_jr:
    .asciz	"jr"

    .globl	_other_loong_ra                 ## @other_loong_ra
_other_loong_ra:
    .asciz	"$ra"

    .globl	_other_loong_r1                 ## @other_loong_r1
_other_loong_r1:
    .asciz	"$r1"

    .globl	_other_loong_return             ## @other_loong_return
_other_loong_return:
    .asciz	"    ret r4\n"

    .globl	_other_zero                     ## @other_zero
_other_zero:
    .asciz	"0"

    .globl	_ppc_addi                       ## @ppc_addi
_ppc_addi:
    .asciz	"addi"

    .globl	_ppc_subi                       ## @ppc_subi
_ppc_subi:
    .asciz	"subi"

    .globl	_loong_zero_register            ## @loong_zero_register
_loong_zero_register:
    .asciz	"$zero"

    .globl	_mips_jr                        ## @mips_jr
_mips_jr:
    .asciz	"jr"

    .globl	_mips_return_alias              ## @mips_return_alias
_mips_return_alias:
    .asciz	"$ra"

    .globl	_mips_return_reg                ## @mips_return_reg
_mips_return_reg:
    .asciz	"$31"

.subsections_via_symbols
