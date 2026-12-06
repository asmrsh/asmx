    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_asmx_native_fp_register        ## -- Begin function asmx_native_fp_register
    .p2align	4
_asmx_native_fp_register:               ## @asmx_native_fp_register
    .cfi_startproc
## %bb.0:                               ## %entry
    cmpq	$1, %rdi
    je	LBB0_4
## %bb.1:                               ## %entry
    cmpq	$3, %rdi
    je	LBB0_6
## %bb.2:                               ## %entry
    cmpq	$16, %rdi
    jne	LBB0_3
## %bb.7:                               ## %bb.sparc_fp
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    jmp	_asmx_sparc_fp_argument         ## TAILCALL
LBB0_6:                                 ## %bb.riscv
    addq	$10, %rsi
    movq	%rsi, %rdi
    jmp	_asmx_rv_fp_name                ## TAILCALL
LBB0_4:                                 ## %bb.sse
    movq	%rsi, %rdi
    cmpq	$6, %rdx
    jbe	LBB0_8
## %bb.5:                               ## %bb.packed
    jmp	_asmx_x86_packed_name           ## TAILCALL
LBB0_3:                                 ## %next.14
    movq	%rsi, %rdi
    jmp	_asmx_arm_fp_name               ## TAILCALL
LBB0_8:                                 ## %next.23
    movq	%rdx, %rsi
    jmp	_asmx_x86_fp_name               ## TAILCALL
    .cfi_endproc
                                        ## -- End function
    .globl	_asmx_native_parameter          ## -- Begin function asmx_native_parameter
    .p2align	4
_asmx_native_parameter:                 ## @asmx_native_parameter
## %bb.0:                               ## %entry
    cmpq	$16, %rdi
    jne	LBB1_1
## %bb.8:                               ## %bb.sparc_out
    cmpq	$5, %rsi
    ja	LBB1_10
## %bb.9:                               ## %next.105
    leaq	_native_out_parameters(%rip), %rax
    leaq	(%rax,%rsi,4), %rax
    retq
LBB1_1:                                 ## %next.55
    movq	%rdi, %rax
    andq	$-2, %rax
    cmpq	$14, %rax
    jne	LBB1_2
## %bb.6:                               ## %bb.mips_o32
    cmpq	$3, %rsi
    ja	LBB1_10
## %bb.7:                               ## %next.93
    leaq	_native_o32_parameters(%rip), %rax
    leaq	(%rax,%rsi,4), %rax
    retq
LBB1_2:                                 ## %next.61
    decq	%rdi
    cmpq	$13, %rdi
    setae	%al
    cmpq	$8, %rsi
    setae	%cl
    orb	%al, %cl
    jne	LBB1_10
## %bb.3:                               ## %next.72
    shlq	$5, %rdi
    leaq	_native_arguments(%rip), %rax
    leaq	(%rax,%rsi,4), %rax
    cmpb	$0, (%rdi,%rax)
    je	LBB1_10
## %bb.4:
    addq	%rdi, %rax
    retq
LBB1_10:                                ## %bb.missing
    xorl	%eax, %eax
    retq
                                        ## -- End function
    .globl	_asmx_native_header             ## -- Begin function asmx_native_header
    .p2align	4
_asmx_native_header:                    ## @asmx_native_header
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
    subq	$104, %rsp
    .cfi_def_cfa_offset 160
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, 16(%rsp)                  ## 8-byte Spill
    movq	%rdx, %rbx
    movq	%rsi, %rcx
    movq	%rdi, 64(%rsp)                  ## 8-byte Spill
    movq	%r9, 48(%rsp)                   ## 8-byte Spill
    leaq	8192(%r9), %rax
    movq	%rax, 8(%rsp)                   ## 8-byte Spill
    testq	%r8, %r8
    je	LBB2_2
## %bb.1:                               ## %next.128
    movq	16(%r8), %r13
    jmp	LBB2_3
LBB2_2:
    xorl	%r13d, %r13d
LBB2_3:                                 ## %bb.header
    movq	%r8, (%rsp)                     ## 8-byte Spill
    leaq	_native_open(%rip), %rsi
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_render
    movq	%rax, %r15
    movq	%rbx, %rax
    andq	$-6, %rax
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    movq	%rbx, 56(%rsp)                  ## 8-byte Spill
    movq	%rax, 72(%rsp)                  ## 8-byte Spill
    je	LBB2_36
## %bb.4:                               ## %next.156.lr.ph
    xorl	%ecx, %ecx
    cmpq	$10, %rax
    sete	%cl
    movq	%rbx, %rax
    andq	$-2, %rax
    movq	%rax, 88(%rsp)                  ## 8-byte Spill
    leaq	-1(%rbx), %rax
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    shlq	$5, %rax
    leaq	_native_arguments(%rip), %rdx
    addq	%rax, %rdx
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    orq	%r13, %rcx
    movq	%rcx, 96(%rsp)                  ## 8-byte Spill
    leaq	_native_rv32_pair_names(%rip), %r14
    xorl	%ebp, %ebp
    xorl	%r12d, %r12d
    movq	$0, 32(%rsp)                    ## 8-byte Folded Spill
    movq	%r13, 40(%rsp)                  ## 8-byte Spill
    jmp	LBB2_8
LBB2_5:                                 ## %next.198
                                        ##   in Loop: Header=BB2_8 Depth=1
    addq	$2, %r12
    movl	$1, %r13d
    movq	%r14, %rbx
    .p2align	4
LBB2_6:                                 ## %bb.typed_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%r13, %rdi
    callq	_asmx_type_name
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	%rbx, 8200(%rcx)
    movq	%r15, %rdi
    leaq	_native_typed_parameter(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rax, %rcx
LBB2_7:                                 ## %bb.advance
                                        ##   in Loop: Header=BB2_8 Depth=1
    callq	_asmx_render
    movq	%rax, %r15
    incq	%rbp
    addq	$10, %r14
    cmpq	%rbp, 16(%rsp)                  ## 8-byte Folded Reload
    movq	56(%rsp), %rbx                  ## 8-byte Reload
    movq	40(%rsp), %r13                  ## 8-byte Reload
    je	LBB2_36
LBB2_8:                                 ## %next.156
                                        ## =>This Inner Loop Header: Depth=1
    testq	%rbp, %rbp
    je	LBB2_10
## %bb.9:                               ## %next.158
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%r15, %rdi
    leaq	_native_separator(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
LBB2_10:                                ## %bb.parameter_name
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	24(%rsp), %rcx                  ## 8-byte Reload
    testq	%r13, %r13
    je	LBB2_16
## %bb.11:                              ## %bb.explicit_type
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	(%rsp), %rax                    ## 8-byte Reload
    movzbl	24(%rax,%rbp), %r13d
    cmpq	$3, %r13
    jbe	LBB2_17
## %bb.12:                              ## %bb.floating_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$1, %rbx
    je	LBB2_30
## %bb.13:                              ## %bb.floating_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$3, %rbx
    je	LBB2_29
## %bb.14:                              ## %bb.floating_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %rbx
    jne	LBB2_32
## %bb.15:                              ## %bb.sparc_fp.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%rbp, %rdi
    movq	%r13, %rsi
    callq	_asmx_sparc_fp_argument
    jmp	LBB2_34
    .p2align	4
LBB2_16:                                ##   in Loop: Header=BB2_8 Depth=1
    movl	$2, %r13d
LBB2_17:                                ## %bb.integer_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %rbx
    jne	LBB2_19
## %bb.18:                              ## %bb.sparc_out.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%rbp, %rbx
    leaq	_native_out_parameters(%rip), %rax
    cmpq	$5, %rbp
    jbe	LBB2_21
    jmp	LBB2_102
    .p2align	4
LBB2_19:                                ## %next.55.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$14, 88(%rsp)                   ## 8-byte Folded Reload
    jne	LBB2_24
## %bb.20:                              ## %bb.mips_o32.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%r12, %rbx
    leaq	_native_o32_parameters(%rip), %rax
    cmpq	$3, %r12
    ja	LBB2_102
LBB2_21:                                ## %asmx_native_parameter.exit
                                        ##   in Loop: Header=BB2_8 Depth=1
    shlq	$2, %rbx
    addq	%rax, %rbx
    je	LBB2_102
LBB2_22:                                ## %bb.ordinary_parameter
                                        ##   in Loop: Header=BB2_8 Depth=1
    incq	%r12
    cmpq	$0, 96(%rsp)                    ## 8-byte Folded Reload
    jne	LBB2_6
## %bb.23:                              ## %next.208
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%r15, %rdi
    leaq	_native_parameter(%rip), %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbx, %rcx
    jmp	LBB2_7
LBB2_24:                                ## %next.61.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movl	$1, %eax
    cmpq	$12, 80(%rsp)                   ## 8-byte Folded Reload
    ja	LBB2_100
## %bb.25:                              ## %next.61.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpq	$7, %r12
    ja	LBB2_100
## %bb.26:                              ## %next.72.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpb	$0, (%rcx,%r12,4)
    je	LBB2_100
## %bb.27:                              ## %next.189
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%rbx, %rax
    leaq	(%rcx,%r12,4), %rbx
    cmpq	$11, %rax
    jne	LBB2_22
## %bb.28:                              ## %next.189
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpl	$1, %r13d
    je	LBB2_5
    jmp	LBB2_22
LBB2_29:                                ## %bb.riscv.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    leaq	10(%rax), %rdi
    callq	_asmx_rv_fp_name
    jmp	LBB2_34
LBB2_30:                                ## %bb.sse.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    cmpb	$6, %r13b
    jbe	LBB2_33
## %bb.31:                              ## %bb.packed.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    callq	_asmx_x86_packed_name
    jmp	LBB2_34
LBB2_32:                                ## %next.14.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    cmoveq	%rbp, %rdi
    callq	_asmx_arm_fp_name
    jmp	LBB2_34
LBB2_33:                                ## %next.23.i
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    callq	_asmx_x86_fp_name
    .p2align	4
LBB2_34:                                ## %asmx_native_fp_register.exit
                                        ##   in Loop: Header=BB2_8 Depth=1
    movq	%rax, %rbx
    testq	%rax, %rax
    je	LBB2_102
## %bb.35:                              ## %next.231
                                        ##   in Loop: Header=BB2_8 Depth=1
    incq	32(%rsp)                        ## 8-byte Folded Spill
    jmp	LBB2_6
LBB2_36:                                ## %bb.return_type
    cmpq	$10, 72(%rsp)                   ## 8-byte Folded Reload
    sete	%al
    testq	%r13, %r13
    setne	%cl
    orb	%al, %cl
    je	LBB2_43
## %bb.37:                              ## %bb.prologue
    testq	%r13, %r13
    movl	$2, %edi
    cmovneq	%r13, %rdi
    callq	_asmx_type_name
    leaq	_native_result(%rip), %rsi
    movq	%r15, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rax, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    cmpq	$16, %rbx
    jne	LBB2_72
## %bb.38:                              ## %bb.sparc_argument.preheader
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB2_99
## %bb.39:                              ## %next.498.lr.ph
    xorl	%ebx, %ebx
    xorl	%r13d, %r13d
    jmp	LBB2_41
    .p2align	4
LBB2_40:                                ## %bb.next_sparc
                                        ##   in Loop: Header=BB2_41 Depth=1
    incq	%r13
    addq	$2, %rbx
    cmpq	%r13, 16(%rsp)                  ## 8-byte Folded Reload
    je	LBB2_99
LBB2_41:                                ## %next.498
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rsp), %rax                    ## 8-byte Reload
    cmpb	$5, 24(%rax,%r13)
    jne	LBB2_40
## %bb.42:                              ## %next.507
                                        ##   in Loop: Header=BB2_41 Depth=1
    movl	$5, %esi
    movq	%r13, %rdi
    callq	_asmx_sparc_fp_argument
    movl	$64, %ecx
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	_asmx_sparc_float_write
    movq	%rax, %r15
    jmp	LBB2_40
LBB2_102:
    movl	$1, %eax
    jmp	LBB2_100
LBB2_43:                                ## %next.291.thread
    leaq	_native_close(%rip), %rsi
    movq	%r15, %rdi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	%rax, %r15
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    setne	%al
LBB2_44:                                ## %next.305
    movq	%rbx, %r14
    andq	$-2, %r14
    cmpq	$4, %r14
    sete	%cl
    cmpq	$3, %rbx
    sete	%dl
    andb	%al, %dl
    orb	%cl, %dl
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    setne	%al
    andb	%dl, %al
    cmpb	$1, %al
    jne	LBB2_99
## %bb.45:                              ## %next.326.lr.ph
    movq	56(%rsp), %rax                  ## 8-byte Reload
    shlq	$5, %rax
    leaq	_native_arguments(%rip), %rcx
    leaq	-32(%rax,%rcx), %r12
    xorl	%r13d, %r13d
    movq	%r12, 40(%rsp)                  ## 8-byte Spill
    xorl	%ebp, %ebp
    xorl	%edx, %edx
    jmp	LBB2_50
    .p2align	4
LBB2_71:                                ##   in Loop: Header=BB2_50 Depth=1
    movq	24(%rsp), %rdx                  ## 8-byte Reload
LBB2_49:                                ## %bb.next_parameter
                                        ##   in Loop: Header=BB2_50 Depth=1
    incq	%rbp
    addq	$4, %r12
    cmpq	%rbp, 16(%rsp)                  ## 8-byte Folded Reload
    je	LBB2_99
LBB2_50:                                ## %next.326
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	$4, %r14
    jne	LBB2_54
## %bb.51:                              ## %next.61.i204
                                        ##   in Loop: Header=BB2_50 Depth=1
    cmpq	$7, %rbp
    ja	LBB2_46
## %bb.52:                              ## %next.72.i209
                                        ##   in Loop: Header=BB2_50 Depth=1
    cmpb	$0, (%r12)
    je	LBB2_46
## %bb.53:                              ##   in Loop: Header=BB2_50 Depth=1
    movq	%r12, %rcx
    jmp	LBB2_47
    .p2align	4
LBB2_54:                                ## %next.328
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	(%rsp), %rax                    ## 8-byte Reload
    movzbl	24(%rax,%rbp), %ebx
    cmpb	$3, %bl
    jbe	LBB2_59
## %bb.55:                              ## %bb.normalize_float
                                        ##   in Loop: Header=BB2_50 Depth=1
    movzbl	%bl, %esi
    movq	56(%rsp), %rax                  ## 8-byte Reload
    cmpq	$1, %rax
    movq	%rdx, 24(%rsp)                  ## 8-byte Spill
    je	LBB2_65
## %bb.56:                              ## %bb.normalize_float
                                        ##   in Loop: Header=BB2_50 Depth=1
    cmpq	$3, %rax
    je	LBB2_64
## %bb.57:                              ## %bb.normalize_float
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	%r13, %rdi
    cmpq	$16, %rax
    jne	LBB2_67
## %bb.58:                              ## %bb.sparc_fp.i196
                                        ##   in Loop: Header=BB2_50 Depth=1
    callq	_asmx_sparc_fp_argument
    jmp	LBB2_69
    .p2align	4
LBB2_46:                                ## %bb.missing.i217
                                        ##   in Loop: Header=BB2_50 Depth=1
    xorl	%ecx, %ecx
LBB2_47:                                ## %bb.expand
                                        ##   in Loop: Header=BB2_50 Depth=1
    leaq	_native_narrow(%rip), %rsi
LBB2_48:                                ## %bb.expand
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rdi
    movq	%rdx, %r15
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    callq	_asmx_render
    movq	%r15, %rdx
    movq	%rax, %r15
    jmp	LBB2_49
    .p2align	4
LBB2_59:                                ## %next.61.i159
                                        ##   in Loop: Header=BB2_50 Depth=1
    cmpq	$7, %rdx
    ja	LBB2_62
## %bb.60:                              ## %next.72.i164
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	40(%rsp), %rax                  ## 8-byte Reload
    cmpb	$0, (%rax,%rdx,4)
    je	LBB2_62
## %bb.61:                              ##   in Loop: Header=BB2_50 Depth=1
    movq	40(%rsp), %rax                  ## 8-byte Reload
    leaq	(%rax,%rdx,4), %rcx
    jmp	LBB2_63
LBB2_62:                                ## %bb.missing.i172
                                        ##   in Loop: Header=BB2_50 Depth=1
    xorl	%ecx, %ecx
LBB2_63:                                ## %asmx_native_parameter.exit185
                                        ##   in Loop: Header=BB2_50 Depth=1
    incq	%rdx
    leaq	_native_sign_extend(%rip), %rsi
    cmpb	$2, %bl
    je	LBB2_48
    jmp	LBB2_49
LBB2_64:                                ## %bb.riscv.i186
                                        ##   in Loop: Header=BB2_50 Depth=1
    leaq	10(%r13), %rdi
    callq	_asmx_rv_fp_name
    jmp	LBB2_69
LBB2_65:                                ## %bb.sse.i190
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	%r13, %rdi
    cmpb	$6, %bl
    jbe	LBB2_68
## %bb.66:                              ## %asmx_native_fp_register.exit200.thread
                                        ##   in Loop: Header=BB2_50 Depth=1
    callq	_asmx_x86_packed_name
    incq	%r13
    movq	24(%rsp), %rdx                  ## 8-byte Reload
    jmp	LBB2_49
LBB2_67:                                ## %next.14.i198
                                        ##   in Loop: Header=BB2_50 Depth=1
    callq	_asmx_arm_fp_name
    jmp	LBB2_69
LBB2_68:                                ## %next.23.i192
                                        ##   in Loop: Header=BB2_50 Depth=1
    callq	_asmx_x86_fp_name
    .p2align	4
LBB2_69:                                ## %asmx_native_fp_register.exit200
                                        ##   in Loop: Header=BB2_50 Depth=1
    incq	%r13
    cmpb	$4, %bl
    jne	LBB2_71
## %bb.70:                              ## %next.362
                                        ##   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    callq	_asmx_rv_box_float
    movq	%rax, %r15
    jmp	LBB2_71
LBB2_72:                                ## %next.284
    cmpq	$11, %rbx
    setne	%cl
    cmpq	$0, (%rsp)                      ## 8-byte Folded Reload
    setne	%al
    sete	%dl
    orb	%cl, %dl
    jne	LBB2_87
## %bb.73:                              ## %bb.rv32_argument.preheader
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB2_99
## %bb.74:                              ## %next.446.lr.ph
    addq	$24, (%rsp)                     ## 8-byte Folded Spill
    leaq	_native_rv32_pair_names(%rip), %rbx
    xorl	%r14d, %r14d
    leaq	_native_arguments(%rip), %r12
    leaq	_native_rv32_split(%rip), %r13
    jmp	LBB2_77
    .p2align	4
LBB2_75:                                ##   in Loop: Header=BB2_77 Depth=1
    movq	%rcx, %r14
LBB2_76:                                ## %bb.next_rv32
                                        ##   in Loop: Header=BB2_77 Depth=1
    addq	$10, %rbx
    incq	%rax
    movq	%rax, (%rsp)                    ## 8-byte Spill
    decq	16(%rsp)                        ## 8-byte Folded Spill
    je	LBB2_99
LBB2_77:                                ## %next.446
                                        ## =>This Inner Loop Header: Depth=1
    leaq	1(%r14), %rcx
    movq	(%rsp), %rax                    ## 8-byte Reload
    cmpb	$1, (%rax)
    jne	LBB2_75
## %bb.78:                              ## %next.61.i234
                                        ##   in Loop: Header=BB2_77 Depth=1
    cmpq	$7, %r14
    ja	LBB2_81
## %bb.79:                              ## %next.72.i239
                                        ##   in Loop: Header=BB2_77 Depth=1
    cmpb	$0, 320(%r12,%r14,4)
    je	LBB2_81
## %bb.80:                              ##   in Loop: Header=BB2_77 Depth=1
    leaq	320(%r12,%r14,4), %rdx
    jmp	LBB2_82
    .p2align	4
LBB2_81:                                ## %asmx_native_parameter.exit260.thread335
                                        ##   in Loop: Header=BB2_77 Depth=1
    xorl	%edx, %edx
LBB2_82:                                ## %next.61.i264
                                        ##   in Loop: Header=BB2_77 Depth=1
    movl	$1, %eax
    cmpq	$7, %rcx
    ja	LBB2_100
## %bb.83:                              ## %next.72.i269
                                        ##   in Loop: Header=BB2_77 Depth=1
    cmpb	$0, 320(%r12,%rcx,4)
    je	LBB2_100
## %bb.84:                              ## %next.469
                                        ##   in Loop: Header=BB2_77 Depth=1
    leaq	320(%r12,%rcx,4), %rax
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	%rdx, 8200(%rcx)
    movq	%rax, 8208(%rcx)
    movq	%r15, %rdi
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   ## 8-byte Reload
    movq	%rbx, %rcx
    callq	_asmx_render
    movq	%rax, %r15
    addq	$2, %r14
    movq	(%rsp), %rax                    ## 8-byte Reload
    jmp	LBB2_76
LBB2_87:                                ## %next.291
    leaq	-3(%rbx), %rcx
    cmpq	$-2, %rcx
    jb	LBB2_44
## %bb.88:                              ## %bb.alias_parameter.preheader
    cmpq	$0, 16(%rsp)                    ## 8-byte Folded Reload
    je	LBB2_99
## %bb.89:                              ## %next.391.lr.ph
    addq	$24, (%rsp)                     ## 8-byte Folded Spill
    xorl	%ebx, %ebx
    jmp	LBB2_93
LBB2_90:                                ## %bb.next_float
                                        ##   in Loop: Header=BB2_93 Depth=1
    movq	%rax, %r15
LBB2_91:                                ## %bb.next_float
                                        ##   in Loop: Header=BB2_93 Depth=1
    incq	%rbx
LBB2_92:                                ## %bb.next_alias
                                        ##   in Loop: Header=BB2_93 Depth=1
    incq	%r14
    movq	%r14, (%rsp)                    ## 8-byte Spill
    decq	16(%rsp)                        ## 8-byte Folded Spill
    je	LBB2_99
LBB2_93:                                ## %next.391
                                        ## =>This Inner Loop Header: Depth=1
    movq	(%rsp), %r14                    ## 8-byte Reload
    movzbl	(%r14), %eax
    cmpb	$4, %al
    jb	LBB2_92
## %bb.94:                              ## %next.400
                                        ##   in Loop: Header=BB2_93 Depth=1
    cmpq	$2, 56(%rsp)                    ## 8-byte Folded Reload
    jne	LBB2_97
## %bb.95:                              ## %bb.arm_alias
                                        ##   in Loop: Header=BB2_93 Depth=1
    cmpb	$7, %al
    jb	LBB2_91
## %bb.96:                              ## %next.426
                                        ##   in Loop: Header=BB2_93 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_arm_fp_name
    movl	$1, %ecx
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    callq	_asmx_arm_vector_low
    jmp	LBB2_90
LBB2_97:                                ## %next.402
                                        ##   in Loop: Header=BB2_93 Depth=1
    cmpb	$4, %al
    je	LBB2_91
## %bb.98:                              ## %next.406
                                        ##   in Loop: Header=BB2_93 Depth=1
    xorl	%ecx, %ecx
    cmpb	$7, %al
    setae	%cl
    leaq	1(%rcx,%rcx), %r13
    movq	%rbx, %rdi
    callq	_asmx_x86_packed_name
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   ## 8-byte Reload
    movq	%rax, %rdx
    movq	%r13, %rcx
    callq	_asmx_x86_sync_low
    jmp	LBB2_90
LBB2_99:                                ## %bb.emit
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
LBB2_100:                               ## %common.ret
    addq	$104, %rsp
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
    .cfi_endproc
                                        ## -- End function
    .globl	_native_rv32_pair               ## -- Begin function native_rv32_pair
    .p2align	4
_native_rv32_pair:                      ## @native_rv32_pair
## %bb.0:                               ## %entry
    leaq	(%rdi,%rdi,4), %rax
    leaq	_native_rv32_pair_names(%rip), %rcx
    leaq	(%rcx,%rax,2), %rax
    retq
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_native_arguments               ## @native_arguments
_native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"

    .globl	_native_open                    ## @native_open
_native_open:
    .asciz	".func #s("

    .globl	_native_o32_parameters          ## @native_o32_parameters
_native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"

    .globl	_native_out_parameters          ## @native_out_parameters
_native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"

    .globl	_native_rv32_pair_names         ## @native_rv32_pair_names
_native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"

    .globl	_native_rv32_split              ## @native_rv32_split
_native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"

    .globl	_native_separator               ## @native_separator
_native_separator:
    .asciz	", "

    .globl	_native_parameter               ## @native_parameter
_native_parameter:
    .asciz	"#s"

    .globl	_native_typed_parameter         ## @native_typed_parameter
_native_typed_parameter:
    .asciz	"#b:#s"

    .globl	_native_result                  ## @native_result
_native_result:
    .asciz	") -> #s\n"

    .globl	_native_close                   ## @native_close
_native_close:
    .asciz	")\n"

    .globl	_native_narrow                  ## @native_narrow
_native_narrow:
    .asciz	"    mov32 #s, #s\n"

    .globl	_native_sign_extend             ## @native_sign_extend
_native_sign_extend:
    .asciz	"    mov32s #s, #s\n"

.subsections_via_symbols
