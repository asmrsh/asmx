    .build_version macos, 11, 0
    .section	__TEXT,__text,regular,pure_instructions
    .att_syntax
    .globl	_lift_emit                      ## -- Begin function lift_emit
    .p2align	4
_lift_emit:                             ## @lift_emit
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
    .globl	_lift_gcc_marker                ## -- Begin function lift_gcc_marker
    .p2align	4
_lift_gcc_marker:                       ## @lift_gcc_marker
## %bb.0:                               ## %entry
    movd	(%rdi), %xmm0                   ## xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    movq	%rax, %rcx
    xorq	$1111903278, %rcx               ## imm = 0x42464C2E
    xorq	$1162234926, %rax               ## imm = 0x45464C2E
    movq	%rsi, %rdx
    xorq	$1, %rdx
    xorq	$2, %rsi
    orq	%rax, %rsi
    setne	%al
    orq	%rcx, %rdx
    je	LBB1_3
## %bb.1:                               ## %entry
    testb	%al, %al
    je	LBB1_3
## %bb.2:
    xorl	%eax, %eax
    retq
LBB1_3:                                 ## %next.33
    movzbl	4(%rdi), %eax
    addb	$-58, %al
    cmpb	$-10, %al
    jae	LBB1_5
## %bb.4:
    xorl	%eax, %eax
    retq
LBB1_5:                                 ## %bb.digits.preheader
    addq	$5, %rdi
    xorl	%eax, %eax
    .p2align	4
LBB1_6:                                 ## %bb.digits
                                        ## =>This Inner Loop Header: Depth=1
    movzbl	(%rdi), %ecx
    testb	%cl, %cl
    je	LBB1_7
## %bb.8:                               ## %next.49
                                        ##   in Loop: Header=BB1_6 Depth=1
    addb	$-48, %cl
    incq	%rdi
    cmpb	$10, %cl
    jb	LBB1_6
## %bb.9:                               ## %common.ret
    retq
LBB1_7:
    movl	$1, %eax
    retq
                                        ## -- End function
    .globl	_asmx_lift_native               ## -- Begin function asmx_lift_native
    .p2align	4
_asmx_lift_native:                      ## @asmx_lift_native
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
    subq	$264, %rsp                      ## imm = 0x108
    .cfi_def_cfa_offset 320
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 232(%rsp)                  ## 8-byte Spill
    movq	%r8, 200(%rsp)                  ## 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, 192(%rsp)                 ## 8-byte Spill
    callq	_tmpfile
    testq	%rax, %rax
    je	LBB2_259
## %bb.1:                               ## %next.66
    movq	%rax, 64(%rsp)                  ## 8-byte Spill
    movq	8(%rbx), %rax
    movq	%rax, 96(%rsp)                  ## 8-byte Spill
    movq	$0, 9184(%rax)
    movq	32(%rbx), %rax
    movq	%rax, 72(%rsp)                  ## 8-byte Spill
    movq	40(%rbx), %rax
    movq	%rax, 128(%rsp)                 ## 8-byte Spill
    movq	48(%rbx), %rax
    movq	%rax, 144(%rsp)                 ## 8-byte Spill
    movzbl	72(%r15), %esi
    movq	$0, 120(%rsp)                   ## 8-byte Folded Spill
    cmpq	$14, %rsi
    sete	%bpl
    xorl	%edx, %edx
    cmpq	$2, %rsi
    sete	%dl
    cmpq	$11, %rsi
    sete	%r12b
    movq	$0, 160(%rsp)                   ## 8-byte Folded Spill
    cmpq	$3, %rsi
    movq	%r15, %rcx
    sete	%r15b
    movl	%esi, %edi
    andl	$-2, %edi
    xorl	%eax, %eax
    movq	%rdi, 176(%rsp)                 ## 8-byte Spill
    cmpq	$4, %rdi
    sete	%al
    cmpq	$16, %rsi
    movzbl	73(%rcx), %edi
    movb	%dil, 31(%rsp)                  ## 1-byte Spill
    movq	%rdx, 216(%rsp)                 ## 8-byte Spill
    leaq	(%rdx,%rax,2), %rax
    movl	$3, %edx
    cmovneq	%rax, %rdx
    movq	%rdx, 224(%rsp)                 ## 8-byte Spill
    movq	%rcx, 208(%rsp)                 ## 8-byte Spill
    movq	64(%rcx), %rax
    movq	%rax, 152(%rsp)                 ## 8-byte Spill
    movq	$0, 160(%r14)
    movq	$0, 168(%r14)
    movq	(%rbx), %rax
    movq	%rax, 168(%rsp)                 ## 8-byte Spill
    movq	%r14, 32(%rsp)                  ## 8-byte Spill
    movq	16(%r14), %r14
    testq	%r14, %r14
    movq	%rsi, 48(%rsp)                  ## 8-byte Spill
    je	LBB2_6
## %bb.2:
    xorl	%ebx, %ebx
    movq	128(%rsp), %r13                 ## 8-byte Reload
    .p2align	4
LBB2_3:                                 ## %next.127
                                        ## =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    callq	_asmx_native_word_contract
    testq	%rax, %rax
    je	LBB2_258
## %bb.4:                               ## %next.134
                                        ##   in Loop: Header=BB2_3 Depth=1
    movq	%r13, %rdi
    leaq	8192(%r13), %rsi
    movq	%r14, %rdx
    callq	_asmx_native_extern_line
    movq	%r13, %rdi
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB2_258
## %bb.5:                               ## %next.148
                                        ##   in Loop: Header=BB2_3 Depth=1
    movq	32(%r14), %r14
    testq	%r14, %r14
    movq	48(%rsp), %rsi                  ## 8-byte Reload
    jne	LBB2_3
LBB2_6:                                 ## %bb.next_line.preheader
    movq	96(%rsp), %rax                  ## 8-byte Reload
    addq	$24, %rax
    movq	%rax, 16(%rsp)                  ## 8-byte Spill
    movq	32(%rsp), %rax                  ## 8-byte Reload
    addq	$40, %rax
    movq	%rax, 88(%rsp)                  ## 8-byte Spill
    orb	%r15b, %r12b
    movq	160(%rsp), %rax                 ## 8-byte Reload
    movb	%r15b, %al
    movq	%rax, 160(%rsp)                 ## 8-byte Spill
    movq	120(%rsp), %rax                 ## 8-byte Reload
    movb	%bpl, %al
    movq	%rax, 120(%rsp)                 ## 8-byte Spill
    xorl	%eax, %eax
    cmpb	$12, %sil
    setae	%al
    movq	%rax, 80(%rsp)                  ## 8-byte Spill
    xorb	$1, %r12b
    movb	%r12b, 47(%rsp)                 ## 1-byte Spill
    movq	$0, 184(%rsp)                   ## 8-byte Folded Spill
    movq	$0, 104(%rsp)                   ## 8-byte Folded Spill
    movq	$0, 136(%rsp)                   ## 8-byte Folded Spill
    xorl	%ebp, %ebp
    xorl	%r15d, %r15d
    xorl	%r13d, %r13d
    movq	$0, 112(%rsp)                   ## 8-byte Folded Spill
    movq	128(%rsp), %r12                 ## 8-byte Reload
    .p2align	4
LBB2_7:                                 ## %bb.next_line
                                        ## =>This Inner Loop Header: Depth=1
    movq	192(%rsp), %rdi                 ## 8-byte Reload
    movq	96(%rsp), %rsi                  ## 8-byte Reload
    movq	224(%rsp), %rdx                 ## 8-byte Reload
    movq	200(%rsp), %rcx                 ## 8-byte Reload
    movq	232(%rsp), %r8                  ## 8-byte Reload
    callq	_asmx_host_tokenize
    cmpq	$-1, %rax
    je	LBB2_257
## %bb.8:                               ## %bb.next_line
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    je	LBB2_200
## %bb.9:                               ## %next.167
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %rcx                  ## 8-byte Reload
    movq	24(%rcx), %rbx
    movq	792(%rcx), %r14
    movq	9184(%rcx), %rax
    movsd	9184(%rcx), %xmm0               ## xmm0 = mem[0],zero
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	%rax, 144(%rcx)
    movq	$0, 8224(%r12)
    testq	%rbp, %rbp
    je	LBB2_13
## %bb.10:                              ## %bb.delay_slot
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    leaq	_lift_nop(%rip), %rsi
    callq	_asmx_streq
    xorl	%ecx, %ecx
    cmpq	$1, %r14
    sete	%cl
    andl	%eax, %ecx
    cmpq	$3, %rbp
    jbe	LBB2_16
## %bb.11:                              ## %bb.sparc_slot
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %rbp
    jne	LBB2_29
## %bb.12:                              ## %bb.sparc_restore
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_sparc_restore
    cmpq	$1, %rax
    je	LBB2_31
    jmp	LBB2_257
    .p2align	4
LBB2_13:                                ## %next.180
                                        ##   in Loop: Header=BB2_7 Depth=1
    movaps	%xmm0, 240(%rsp)                ## 16-byte Spill
    movq	%r13, 56(%rsp)                  ## 8-byte Spill
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	184(%rsp), %rdx                 ## 8-byte Reload
    callq	_asmx_native_data_line
    testq	%rax, %rax
    je	LBB2_24
## %bb.14:                              ## %next.180
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	LBB2_208
## %bb.15:                              ## %next.193
                                        ##   in Loop: Header=BB2_7 Depth=1
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    sete	%cl
    movq	%rcx, 184(%rsp)                 ## 8-byte Spill
    xorl	%ebp, %ebp
    movq	56(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB2_7
    .p2align	4
LBB2_16:                                ## %next.536
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %rbp
    je	LBB2_36
## %bb.17:                              ## %bb.mips_slot
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%rcx, %rcx
    jne	LBB2_21
## %bb.18:                              ## %next.544
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 136(%rsp)                   ## 8-byte Folded Reload
    je	LBB2_257
## %bb.19:                              ## %next.546
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	120(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	104(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, (%rsp)
    movl	$1, %r9d
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	72(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_mips_o32
    cmpq	$1, %rax
    jne	LBB2_257
## %bb.20:                              ## %next.566
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB2_257
LBB2_21:                                ## %bb.delayed_transfer
                                        ##   in Loop: Header=BB2_7 Depth=1
    xorl	%ebx, %ebx
    cmpq	$2, %rbp
    sete	%bl
    incq	%rbx
    cmpq	$2, %rbp
    jne	LBB2_39
## %bb.22:                              ## %bb.delayed_transfer
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	112(%rsp), %rax                 ## 8-byte Reload
    testq	%rax, %rax
    je	LBB2_39
## %bb.23:                              ## %next.582
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, 16(%rax)
    movq	72(%rsp), %rdi                  ## 8-byte Reload
    leaq	_lift_void_return(%rip), %rax
    cmoveq	%rax, %rdi
    jmp	LBB2_50
LBB2_24:                                ## %bb.text_line
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	48(%rsp), %rax                  ## 8-byte Reload
    cmpl	$1, %eax
    jne	LBB2_40
## %bb.25:                              ## %bb.text_line
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    jne	LBB2_40
## %bb.26:                              ## %next.204
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	32(%rsp), %rbp                  ## 8-byte Reload
    movq	%rbp, %rdx
    callq	_asmx_x86_frame_registers
    testq	%rax, %rax
    je	LBB2_207
## %bb.27:                              ## %next.213
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 168(%rbp)
    je	LBB2_59
LBB2_28:                                ## %bb.x86_setcc
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	88(%rsp), %r8                   ## 8-byte Reload
    movq	%rbp, %r9
    callq	_asmx_lower_x86_setcc
    movq	216(%rsp), %rcx                 ## 8-byte Reload
    movl	%ecx, %ebp
    testq	%rax, %rax
    jne	LBB2_66
    jmp	LBB2_64
LBB2_29:                                ## %next.592
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%rcx, %rcx
    jne	LBB2_32
## %bb.30:                              ## %next.594
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movl	$1, %r9d
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_sparc
    cmpq	$1, %rax
    jne	LBB2_257
LBB2_31:                                ## %next.623
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    cmpl	$-1, %eax
    je	LBB2_257
LBB2_32:                                ## %bb.sparc_transfer
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$5, %rbp
    ja	LBB2_37
## %bb.33:                              ## %bb.sparc_return
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$2, %ebx
    movq	112(%rsp), %rax                 ## 8-byte Reload
    testq	%rax, %rax
    je	LBB2_49
## %bb.34:                              ## %next.637
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	16(%rax), %rdx
    cmpq	$6, %rdx
    jne	LBB2_46
## %bb.35:                              ##   in Loop: Header=BB2_7 Depth=1
    leaq	_lift_void_return(%rip), %rdi
    jmp	LBB2_50
LBB2_36:                                ## %next.540
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$0, %ebp
    movq	%r13, %rbx
    testq	%rcx, %rcx
    jne	LBB2_7
    jmp	LBB2_258
LBB2_37:                                ## %bb.sparc_branch
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$1, %ebx
    cmpq	$7, %rbp
    jne	LBB2_39
## %bb.38:                              ## %next.661
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	88(%rsp), %rax                  ## 8-byte Reload
    movq	$0, (%rax)
LBB2_39:                                ##   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rdi                  ## 8-byte Reload
    jmp	LBB2_50
LBB2_40:                                ## %bb.try_arm_tls
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, %eax
    jne	LBB2_53
## %bb.41:                              ## %bb.try_arm_tls
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    jne	LBB2_53
## %bb.42:                              ## %next.289
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	32(%rsp), %rbp                  ## 8-byte Reload
    movq	%rbp, %rdx
    leaq	8192(%r12), %rcx
    callq	_asmx_arm_frame_registers
    testq	%rax, %rax
    je	LBB2_207
## %bb.43:                              ## %next.300
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_arm_tls_pointer
    testq	%rax, %rax
    jne	LBB2_66
## %bb.44:                              ## %bb.arm_reservation
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_arm_reservation
    testq	%rax, %rax
    movq	56(%rsp), %r13                  ## 8-byte Reload
    je	LBB2_74
## %bb.45:                              ##   in Loop: Header=BB2_7 Depth=1
    leaq	8192(%r12), %rbp
    testq	%rax, %rax
    jne	LBB2_69
    jmp	LBB2_78
LBB2_46:                                ## %next.643
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rdx, %rax
    andq	$-2, %rax
    cmpq	$4, %rax
    jne	LBB2_49
## %bb.47:                              ## %next.649
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    callq	_asmx_sparc_float_return
LBB2_48:                                ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    jmp	LBB2_50
LBB2_49:                                ##   in Loop: Header=BB2_7 Depth=1
    leaq	_lift_sparc_return(%rip), %rdi
LBB2_50:                                ## %bb.emit
                                        ##   in Loop: Header=BB2_7 Depth=1
    xorl	%ebp, %ebp
LBB2_51:                                ## %bb.emit
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movq	%rbx, %r15
LBB2_52:                                ## %next.425
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rbx
    cmpl	$-1, %eax
    jne	LBB2_7
    jmp	LBB2_258
LBB2_53:                                ## %bb.try_rv32_pointer
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    setne	%al
    orb	47(%rsp), %al                   ## 1-byte Folded Reload
    movq	32(%rsp), %rdx                  ## 8-byte Reload
    jne	LBB2_55
## %bb.54:                              ## %next.318
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	160(%rsp), %rcx                 ## 8-byte Reload
    callq	_asmx_rv_frame_registers
    testq	%rax, %rax
    je	LBB2_207
LBB2_55:                                ## %bb.rv32_pointer
                                        ##   in Loop: Header=BB2_7 Depth=1
    xorl	%ebp, %ebp
    cmpl	$11, 48(%rsp)                   ## 4-byte Folded Reload
    jne	LBB2_64
## %bb.56:                              ## %bb.rv32_pointer
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    jne	LBB2_64
## %bb.57:                              ## %next.334
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rbp
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	104(%rsp), %r8                  ## 8-byte Reload
    movq	32(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_lower_rv32_pointer
    testq	%rax, %rax
    jne	LBB2_67
## %bb.63:                              ##   in Loop: Header=BB2_7 Depth=1
    xorl	%ebp, %ebp
LBB2_64:                                ## %next.354
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    setne	%al
    orb	47(%rsp), %al                   ## 1-byte Folded Reload
    jne	LBB2_73
## %bb.65:                              ## %next.359
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    movq	48(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_lower_rv_reservation
    testq	%rax, %rax
    jne	LBB2_66
LBB2_73:                                ## %bb.pointers
                                        ##   in Loop: Header=BB2_7 Depth=1
    testb	%bpl, %bpl
    movq	56(%rsp), %r13                  ## 8-byte Reload
    je	LBB2_75
LBB2_74:                                ## %bb.arm_symbol
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rbp
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_arm_address
    testq	%rax, %rax
    jne	LBB2_69
    jmp	LBB2_78
LBB2_59:                                ## %next.217
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %r13                  ## 8-byte Reload
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_x86_tls_dynamic
    testq	%rax, %rax
    jne	LBB2_66
## %bb.60:                              ## %next.230
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_x86_tls_module
    testq	%rax, %rax
    jne	LBB2_66
## %bb.61:                              ## %next.243
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_x86_tls_initial
    testq	%rax, %rax
    jne	LBB2_66
## %bb.62:                              ## %next.256
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    movq	%rbp, %r8
    callq	_asmx_lower_x86_tls_pointer
    testq	%rax, %rax
    je	LBB2_28
LBB2_66:                                ##   in Loop: Header=BB2_7 Depth=1
    leaq	8192(%r12), %rbp
LBB2_67:                                ## %bb.symbol_status
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	56(%rsp), %r13                  ## 8-byte Reload
    testq	%rax, %rax
    je	LBB2_78
LBB2_69:                                ## %bb.symbol_status
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$-1, %rax
    je	LBB2_257
## %bb.70:                              ## %next.425
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
LBB2_71:                                ## %next.425
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
LBB2_72:                                ## %next.425
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$0, %ebp
    jmp	LBB2_52
LBB2_75:                                ## %next.392
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, 48(%rsp)                    ## 4-byte Folded Reload
    leaq	8192(%r12), %rbp
    jne	LBB2_78
## %bb.76:                              ## %next.392
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    jne	LBB2_78
## %bb.77:                              ## %next.397
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_rv_address
    testq	%rax, %rax
    jne	LBB2_69
LBB2_78:                                ## %bb.labels
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    leaq	_lift_globl(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    jne	LBB2_80
## %bb.79:                              ## %next.440
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    leaq	_lift_global(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_88
LBB2_80:                                ## %bb.global_label
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %r14
    jne	LBB2_257
## %bb.81:                              ## %next.668
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%r13, %r13
    je	LBB2_85
## %bb.82:                              ## %next.670
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 31(%rsp)                    ## 1-byte Folded Reload
    jne	LBB2_257
## %bb.83:                              ## %next.670
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %r15
    jne	LBB2_257
## %bb.84:                              ## %next.676
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    callq	_free
    xorl	%r15d, %r15d
LBB2_85:                                ## %bb.copy_name
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rbx
    movq	%rbx, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB2_214
## %bb.86:                              ## %next.685
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_strdup
    movq	%rax, %r13
    movl	$0, %ebp
    movl	$0, %ebx
LBB2_87:                                ## %next.513
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%rax, %rax
    jne	LBB2_7
    jmp	LBB2_258
LBB2_88:                                ## %next.448
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %r14
    jne	LBB2_99
## %bb.89:                              ## %next.452
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$58, (%rax)
    jne	LBB2_99
## %bb.90:                              ## %bb.label
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%r15, %r15
    je	LBB2_128
## %bb.91:                              ## %next.692
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	_lift_gcc_marker
    movl	$0, %ebp
    testq	%rax, %rax
    jne	LBB2_7
## %bb.92:                              ## %next.699
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$10, %edx
    movq	%rbx, %rdi
    leaq	_lift_end(%rip), %rsi
    callq	_strncmp
    testl	%eax, %eax
    je	LBB2_154
## %bb.93:                              ## %bb.block
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpb	$0, 48(%rax)
    jne	LBB2_257
## %bb.94:                              ## %next.716
                                        ##   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rax)
    movq	$0, 40(%rax)
    movq	%rbx, %rdi
    callq	_asmx_native_label
    testq	%rax, %rax
    leaq	8192(%r12), %r15
    je	LBB2_257
## %bb.95:                              ## %next.725
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %r14
    movq	48(%rsp), %rax                  ## 8-byte Reload
    cmpb	$11, %al
    ja	LBB2_98
## %bb.96:                              ## %next.725
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$2060, %ecx                     ## imm = 0x80C
    btl	%eax, %ecx
    jae	LBB2_98
## %bb.97:                              ## %next.730
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	32(%rsp), %rdi                  ## 8-byte Reload
    movq	%rbx, %rsi
    callq	_asmx_reservation_label
    testq	%rax, %rax
    je	LBB2_257
LBB2_98:                                ## %bb.emit_block
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	_lift_block(%rip), %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
    movq	%r12, %rdi
    movq	64(%rsp), %rsi                  ## 8-byte Reload
    callq	_fputs
    movl	$1, %r15d
    jmp	LBB2_72
LBB2_99:                                ## %bb.metadata
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$46, (%rbx)
    jne	LBB2_110
## %bb.100:                             ## %next.466
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$14, 176(%rsp)                  ## 4-byte Folded Reload
    jne	LBB2_102
## %bb.101:                             ## %next.468
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	16(%rsp), %rdi                  ## 8-byte Reload
    movq	%r14, %rsi
    movq	136(%rsp), %rdx                 ## 8-byte Reload
    callq	_asmx_mips_o32_reorder
    movq	%rax, 136(%rsp)                 ## 8-byte Spill
LBB2_102:                               ## %bb.known_metadata
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	48(%rsp), %rax                  ## 8-byte Reload
    cmpl	$16, %eax
    jne	LBB2_104
## %bb.103:                             ## %next.477
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_sparc_metadata
    movl	$0, %ebp
    testq	%rax, %rax
    jne	LBB2_7
LBB2_104:                               ## %bb.general_metadata
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_native_metadata
    movl	$0, %ebp
    testq	%rax, %rax
    jne	LBB2_7
## %bb.105:                             ## %next.487
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    leaq	_lift_section(%rip), %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_257
## %bb.106:                             ## %next.487
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %r15
    jne	LBB2_257
## %bb.107:                             ## %next.487
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %r14
    jb	LBB2_257
## %bb.108:                             ## %next.503
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	96(%rsp), %rax                  ## 8-byte Reload
    movq	32(%rax), %rbx
    movq	%rbx, %rdi
    leaq	_lift_gnu_stack(%rip), %rsi
    callq	_asmx_streq
    movl	$2, %r15d
    movl	$0, %ebp
    testq	%rax, %rax
    jne	LBB2_7
## %bb.109:                             ## %next.513
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    leaq	_lift_quoted_stack(%rip), %rsi
    callq	_asmx_streq
    movl	$0, %ebp
    movq	%r13, %rbx
    jmp	LBB2_87
LBB2_110:                               ## %bb.opcode
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    movq	48(%rsp), %r15                  ## 8-byte Reload
    jne	LBB2_257
## %bb.111:                             ## %next.849
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$3, %r15b
    jbe	LBB2_120
LBB2_112:                               ## %bb.registers
                                        ##   in Loop: Header=BB2_7 Depth=1
    leal	-1(%r15), %eax
    cmpl	$15, %eax
    ja	LBB2_155
## %bb.113:                             ## %bb.registers
                                        ##   in Loop: Header=BB2_7 Depth=1
    leaq	LJTI2_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
LBB2_114:                               ## %bb.maybe_rv_float
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	%r15, %r8
    callq	_asmx_lower_rv_atomic
    testq	%rax, %rax
    jne	LBB2_173
## %bb.115:                             ## %next.1075
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, %r15d
    jne	LBB2_117
## %bb.116:                             ## %next.1079
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_rv_float
    movq	48(%rsp), %r15                  ## 8-byte Reload
    testq	%rax, %rax
    jne	LBB2_173
LBB2_117:                               ## %bb.integer_risc
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	%r15, %r8
    callq	_asmx_lower_data_address
    testq	%rax, %rax
    jne	LBB2_173
## %bb.118:                             ## %next.1103
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	48(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_risc_integer
    testq	%rax, %rax
    jne	LBB2_173
## %bb.119:                             ## %next.1116
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	48(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_risc_full
    jmp	LBB2_173
LBB2_120:                               ## %next.853
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    movq	%r12, %r9
    callq	_asmx_lift_tail
    testq	%rax, %rax
    js	LBB2_257
## %bb.121:                             ## %next.870
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$2, %r15d
    movl	$0, %ebp
    jne	LBB2_7
## %bb.122:                             ## %next.872
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	48(%rsp), %r15                  ## 8-byte Reload
    cmpl	$1, %r15d
    leaq	8192(%r12), %rbp
    jne	LBB2_126
## %bb.123:                             ## %next.876
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$106, (%rbx)
    jne	LBB2_126
## %bb.124:                             ## %next.882
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpb	$0, 48(%rax)
    jne	LBB2_257
## %bb.125:                             ## %next.886
                                        ##   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rax)
LBB2_126:                               ## %bb.stack
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	16(%rsp), %rsi                  ## 8-byte Reload
    movq	%r14, %rdx
    movq	%r15, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    movq	%r12, %r9
    callq	_asmx_lift_stack
    testq	%rax, %rax
    je	LBB2_148
## %bb.127:                             ## %bb.stack
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$1, %r15d
    movl	$0, %ebp
    movq	%r13, %rbx
    cmpq	$-1, %rax
    jne	LBB2_7
    jmp	LBB2_258
LBB2_128:                               ## %bb.function_entry
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%r13, %r13
    movq	32(%rsp), %r14                  ## 8-byte Reload
    jne	LBB2_133
## %bb.129:                             ## %next.756
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 31(%rsp)                    ## 1-byte Folded Reload
    jne	LBB2_131
## %bb.130:                             ## %next.758
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	_asmx_get_native_signature
    testq	%rax, %rax
    je	LBB2_214
LBB2_131:                               ## %bb.implicit_entry
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_is_identifier
    testq	%rax, %rax
    je	LBB2_214
## %bb.132:                             ## %next.770
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_strdup
    movq	%rax, %r13
    testq	%rax, %rax
    je	LBB2_214
LBB2_133:                               ## %bb.match_entry
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    movq	%r13, %rsi
    callq	_asmx_streq
    testq	%rax, %rax
    je	LBB2_257
## %bb.134:                             ## %next.782
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r13, %rdi
    movq	%r14, %rsi
    callq	_asmx_get_native_signature
    movq	%rax, %rbx
    testq	%rax, %rax
    je	LBB2_141
## %bb.135:                             ## %next.789
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$0, 8(%rbx)
    movq	48(%rsp), %rsi                  ## 8-byte Reload
    jne	LBB2_257
## %bb.136:                             ## %next.793
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_native_word_contract
    testq	%rax, %rax
    je	LBB2_257
## %bb.137:                             ## %next.800
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	$1, 8(%rbx)
    decq	8(%r14)
    movq	(%rbx), %rax
    movq	%rax, 152(%rsp)                 ## 8-byte Spill
    movq	16(%rbx), %rax
    jmp	LBB2_143
LBB2_138:                               ## %bb.mips_o32
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	120(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, 8(%rsp)
    movq	104(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	72(%rsp), %r8                   ## 8-byte Reload
    xorl	%r9d, %r9d
    callq	_asmx_lower_mips_o32
    movq	%rax, %rbx
    movl	$1, %r15d
    cmpq	$3, %rax
    je	LBB2_165
## %bb.139:                             ## %bb.mips_o32
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$2, %ebp
    cmpq	$4, %rbx
    je	LBB2_7
    jmp	LBB2_174
LBB2_140:                               ## %bb.arm
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	%r15, %r8
    callq	_asmx_lower_arm32
    jmp	LBB2_173
LBB2_141:                               ## %bb.positional_arity
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 31(%rsp)                    ## 1-byte Folded Reload
    je	LBB2_257
## %bb.142:                             ##   in Loop: Header=BB2_7 Depth=1
    xorl	%eax, %eax
LBB2_143:                               ## %bb.function_header
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rax, 152(%r14)
    movq	%r14, %rdi
    callq	_asmx_reset_native_stack
    cmpl	$14, 176(%rsp)                  ## 4-byte Folded Reload
    jne	LBB2_145
## %bb.144:                             ## %next.822
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_mips_o32_pointer_mask
    movq	%rax, 104(%rsp)                 ## 8-byte Spill
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    jmp	LBB2_147
LBB2_145:                               ## %bb.rv32_header
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    cmpl	$11, %edx
    jne	LBB2_147
## %bb.146:                             ## %next.827
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rbx, %rdi
    callq	_asmx_rv32_pointer_mask
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    movq	%rax, 104(%rsp)                 ## 8-byte Spill
LBB2_147:                               ## %bb.write_header
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    movq	%r13, %rsi
    movq	152(%rsp), %rcx                 ## 8-byte Reload
    movq	%rbx, 112(%rsp)                 ## 8-byte Spill
    movq	%rbx, %r8
    movq	%r12, %r9
    callq	_asmx_native_header
    movl	$1, %r15d
    movl	$0, %ebp
    movq	%r13, %rbx
    testl	%eax, %eax
    je	LBB2_7
    jmp	LBB2_258
LBB2_148:                               ## %next.907
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$1, %r15d
    jne	LBB2_159
LBB2_149:                               ## %bb.x86_registers
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %r15                  ## 8-byte Reload
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_x86_division
    testq	%rax, %rax
    jne	LBB2_173
## %bb.150:                             ## %next.959
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    movq	88(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_x86_atomic
    testq	%rax, %rax
    jne	LBB2_173
## %bb.151:                             ## %next.972
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %rdi                 ## 8-byte Reload
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_x86_packed
    testq	%rax, %rax
    jne	LBB2_164
## %bb.152:                             ## %next.983
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	88(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_x86_float
    testq	%rax, %rax
    jne	LBB2_173
## %bb.153:                             ## %next.996
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	88(%rsp), %r8                   ## 8-byte Reload
    callq	_asmx_lower_x86_full
    jmp	LBB2_173
LBB2_154:                               ## %next.708
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$0, %ebp
    movq	%r13, %rbx
    cmpq	$2, %r15
    movl	$2, %r15d
    je	LBB2_7
    jmp	LBB2_258
LBB2_155:                               ## %bb.other
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	%r15, %r8
    callq	_asmx_lower_other
    jmp	LBB2_173
LBB2_156:                               ## %bb.i386
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	152(%rsp), %r8                  ## 8-byte Reload
    movq	88(%rsp), %r9                   ## 8-byte Reload
    callq	_asmx_lower_i386
    jmp	LBB2_173
LBB2_157:                               ## %bb.sparc_registers
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	72(%rsp), %rax                  ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    movq	32(%rsp), %r8                   ## 8-byte Reload
    xorl	%r9d, %r9d
    callq	_asmx_lower_sparc
    movq	%rax, %rbx
    cmpq	$3, %rax
    jb	LBB2_174
## %bb.158:                             ## %next.1204
                                        ##   in Loop: Header=BB2_7 Depth=1
    leaq	1(%rbx), %rbp
    movl	$1, %r15d
    movq	%r12, %rdi
    cmpq	$4, %rbx
    movl	$1, %ebx
    jbe	LBB2_7
    jmp	LBB2_51
LBB2_159:                               ## %next.909
                                        ##   in Loop: Header=BB2_7 Depth=1
    movzbl	(%rbx), %eax
    cmpl	$2, %r15d
    jne	LBB2_166
## %bb.160:                             ## %bb.arm_control
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$98, %al
    je	LBB2_168
## %bb.161:                             ## %switch.early.test
                                        ##   in Loop: Header=BB2_7 Depth=1
    movzwl	(%rbx), %eax
    cmpl	$25187, %eax                    ## imm = 0x6263
    je	LBB2_168
## %bb.162:                             ## %switch.early.test
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$25204, %eax                    ## imm = 0x6274
    je	LBB2_168
LBB2_163:                               ## %next.1018
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	144(%rsp), %rdi                 ## 8-byte Reload
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_arm_packed
    testq	%rax, %rax
    je	LBB2_170
LBB2_164:                               ##   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %r15
    movq	144(%rsp), %rdi                 ## 8-byte Reload
    jmp	LBB2_71
LBB2_165:                               ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbx, %rbp
    movl	$1, %ebx
    jmp	LBB2_51
LBB2_166:                               ## %bb.control_check
                                        ##   in Loop: Header=BB2_7 Depth=1
    movzbl	%al, %eax
    addl	$-98, %eax
    cmpl	$8, %eax
    ja	LBB2_112
## %bb.167:                             ## %bb.control_check
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$259, %ecx                      ## imm = 0x103
    btl	%eax, %ecx
    jae	LBB2_112
LBB2_168:                               ## %next.939
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpb	$0, 48(%rax)
    jne	LBB2_257
## %bb.169:                             ## %next.943
                                        ##   in Loop: Header=BB2_7 Depth=1
    movb	$1, 49(%rax)
    jmp	LBB2_112
LBB2_170:                               ## %next.1029
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_arm_atomic
    testq	%rax, %rax
    jne	LBB2_173
## %bb.171:                             ## %next.1040
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_arm_flags
    testq	%rax, %rax
    jne	LBB2_173
## %bb.172:                             ## %next.1051
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rbp
    movq	%rbp, %rsi
    movq	16(%rsp), %rdx                  ## 8-byte Reload
    movq	%r14, %rcx
    callq	_asmx_lower_arm_float
    testq	%rax, %rax
    movq	48(%rsp), %r15                  ## 8-byte Reload
    je	LBB2_117
LBB2_173:                               ## %bb.status
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rbx
LBB2_174:                               ## %bb.status
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$2, %rbx
    je	LBB2_176
## %bb.175:                             ## %bb.status
                                        ##   in Loop: Header=BB2_7 Depth=1
    testq	%rbx, %rbx
    jne	LBB2_48
    jmp	LBB2_257
LBB2_176:                               ## %next.1217
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	32(%rsp), %rax                  ## 8-byte Reload
    cmpq	$0, 24(%rax)
    movq	112(%rsp), %rcx                 ## 8-byte Reload
    jne	LBB2_257
## %bb.177:                             ## %next.1221
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpb	$0, 50(%rax)
    je	LBB2_257
## %bb.178:                             ## %next.1225
                                        ##   in Loop: Header=BB2_7 Depth=1
    movl	$2, %ebx
    testq	%rcx, %rcx
    movq	48(%rsp), %rdi                  ## 8-byte Reload
    je	LBB2_193
## %bb.179:                             ## %next.1229
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	16(%rcx), %r15
    cmpq	$6, %r15
    jne	LBB2_181
## %bb.180:                             ##   in Loop: Header=BB2_7 Depth=1
    leaq	_lift_void_return(%rip), %rdi
    movq	80(%rsp), %rbp                  ## 8-byte Reload
    jmp	LBB2_51
LBB2_181:                               ## %next.1235
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$11, %edi
    jne	LBB2_184
## %bb.182:                             ## %next.1235
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$1, %r15
    jne	LBB2_184
## %bb.183:                             ##   in Loop: Header=BB2_7 Depth=1
    leaq	_lift_rv32_return(%rip), %rdi
    movq	80(%rsp), %rbp                  ## 8-byte Reload
    jmp	LBB2_51
LBB2_184:                               ## %next.1242
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$7, %r15
    setb	%al
    movl	%r15d, %ecx
    andl	$6, %ecx
    cmpl	$4, %ecx
    setne	%cl
    testb	%cl, %al
    jne	LBB2_193
## %bb.185:                             ## %bb.typed_result
                                        ##   in Loop: Header=BB2_7 Depth=1
    xorl	%esi, %esi
    movq	%r15, %rdx
    callq	_asmx_native_fp_register
    movq	48(%rsp), %rcx                  ## 8-byte Reload
    movq	%rax, %r14
    cmpq	$1, %rcx
    jne	LBB2_188
## %bb.186:                             ## %bb.x86_result
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    cmpq	$4, %r15
    leaq	8192(%r12), %rbp
    je	LBB2_192
## %bb.187:                             ## %next.1299
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r14, 56(%rsp)                  ## 8-byte Spill
    xorl	%r14d, %r14d
    cmpq	$7, %r15
    setae	%r14b
    addl	%r14d, %r14d
    xorl	%edi, %edi
    callq	_asmx_x86_packed_name
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	%rax, %rdx
    movq	%r14, %rcx
    movq	56(%rsp), %r14                  ## 8-byte Reload
    callq	_asmx_x86_sync_low
    jmp	LBB2_191
LBB2_188:                               ## %next.1262
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$2, %ecx
    jne	LBB2_194
## %bb.189:                             ## %next.1262
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$6, %r15
    jbe	LBB2_194
## %bb.190:                             ## %bb.arm_result
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    leaq	8192(%r12), %rbp
    movq	%rbp, %rsi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	_asmx_arm_vector_low
LBB2_191:                               ## %bb.x86_return
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%rax, %rdi
LBB2_192:                               ## %bb.x86_return
                                        ##   in Loop: Header=BB2_7 Depth=1
    leaq	_lift_typed_return(%rip), %rsi
    movq	%rbp, %rdx
    movq	%r14, %rcx
    callq	_asmx_render
LBB2_193:                               ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	80(%rsp), %rbp                  ## 8-byte Reload
    jmp	LBB2_51
LBB2_194:                               ## %next.1267
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpl	$3, 48(%rsp)                    ## 4-byte Folded Reload
    jne	LBB2_197
## %bb.195:                             ## %next.1267
                                        ##   in Loop: Header=BB2_7 Depth=1
    cmpq	$4, %r15
    jne	LBB2_197
## %bb.196:                             ## %bb.boxed_return
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	128(%rsp), %r12                 ## 8-byte Reload
    movq	%r12, %rdi
    leaq	8192(%r12), %rsi
    movq	%r14, %rdx
    callq	_asmx_rv_return_float
    jmp	LBB2_198
LBB2_197:                               ## %next.1276
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	128(%rsp), %r12                 ## 8-byte Reload
    movq	%r12, %rdi
    leaq	_lift_typed_return(%rip), %rsi
    leaq	8192(%r12), %rdx
    movq	%r14, %rcx
    callq	_asmx_render
LBB2_198:                               ## %bb.emit
                                        ##   in Loop: Header=BB2_7 Depth=1
    movq	%r12, %rdi
    movq	80(%rsp), %rbp                  ## 8-byte Reload
    movq	56(%rsp), %r13                  ## 8-byte Reload
    jmp	LBB2_51
LBB2_200:                               ## %bb.done
    movq	32(%rsp), %rcx                  ## 8-byte Reload
    movq	184(%rcx), %rax
    orq	176(%rcx), %rax
    jne	LBB2_257
## %bb.203:                             ## %next.1349
    cmpq	$0, 160(%rcx)
    jne	LBB2_257
## %bb.209:                             ## %next.1353
    cmpq	$0, 168(%rcx)
    jne	LBB2_257
## %bb.217:                             ## %next.1357
    cmpq	$0, 88(%rcx)
    je	LBB2_221
LBB2_257:
    movq	%r13, %rbx
LBB2_258:                               ## %bb.release
    movq	32(%rsp), %r14                  ## 8-byte Reload
    movq	%r14, %rdi
    callq	_asmx_clear_x86_tls
    movq	%r14, %rdi
    callq	_asmx_clear_reservation
    movq	%r14, %rdi
    callq	_asmx_clear_addresses
    movq	%rbx, %rdi
    callq	_free
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    callq	_fclose
LBB2_259:                               ## %common.ret
    xorl	%eax, %eax
LBB2_260:                               ## %common.ret
    addq	$264, %rsp                      ## imm = 0x108
    popq	%rbx
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    popq	%rbp
    retq
LBB2_207:                               ## %bb.unsaved_register
    movaps	240(%rsp), %xmm0                ## 16-byte Reload
    movlps	%xmm0, 8192(%r12)
    leaq	_lift_unsaved(%rip), %rsi
    movq	%r12, %rdi
    leaq	8192(%r12), %rdx
    xorl	%ecx, %ecx
    callq	_asmx_render
    movq	168(%rsp), %rax                 ## 8-byte Reload
    movq	%r12, 152(%rax)
LBB2_208:                               ## %bb.release
    movq	56(%rsp), %rbx                  ## 8-byte Reload
    jmp	LBB2_258
LBB2_214:
    xorl	%ebx, %ebx
    jmp	LBB2_258
LBB2_221:                               ## %next.1361
    movq	72(%rcx), %rax
    orq	64(%rcx), %rax
    jne	LBB2_257
## %bb.222:                             ## %next.1361
    testq	%rbp, %rbp
    jne	LBB2_257
## %bb.223:                             ## %next.1361
    cmpq	$2, %r15
    jne	LBB2_257
## %bb.224:                             ## %next.1376
    cmpq	$0, 8(%rcx)
    jne	LBB2_257
## %bb.228:                             ## %bb.seen_externals.preheader
    movq	16(%rcx), %rax
    testq	%rax, %rax
    movq	208(%rsp), %rcx                 ## 8-byte Reload
    movq	48(%rsp), %rdx                  ## 8-byte Reload
    je	LBB2_231
LBB2_229:                               ## %next.1384
                                        ## =>This Inner Loop Header: Depth=1
    cmpq	$3, 8(%rax)
    je	LBB2_257
## %bb.230:                             ## %next.1390
                                        ##   in Loop: Header=BB2_229 Depth=1
    movq	32(%rax), %rax
    testq	%rax, %rax
    jne	LBB2_229
LBB2_231:                               ## %bb.verify
    movq	16(%rcx), %rsi
    movq	96(%rcx), %rcx
    addq	$8256, %r12                     ## imm = 0x2040
    movq	168(%rsp), %rax                 ## 8-byte Reload
    movq	%rax, (%rsp)
    movq	192(%rsp), %rdi                 ## 8-byte Reload
    movq	%r12, %r8
    movq	200(%rsp), %r9                  ## 8-byte Reload
    callq	_asmx_verify_native
    testl	%eax, %eax
    jne	LBB2_257
## %bb.241:                             ## %next.1415
    movq	64(%rsp), %rdi                  ## 8-byte Reload
    xorl	%esi, %esi
    xorl	%edx, %edx
    callq	_fseek
    testl	%eax, %eax
    jne	LBB2_257
## %bb.251:                             ## %next.1422
    movq	%r13, %rdi
    callq	_free
    movq	64(%rsp), %rax                  ## 8-byte Reload
    jmp	LBB2_260
    .cfi_endproc
    .p2align	2
    .data_region jt32
L2_0_set_149 = LBB2_149-LJTI2_0
L2_0_set_163 = LBB2_163-LJTI2_0
L2_0_set_114 = LBB2_114-LJTI2_0
L2_0_set_140 = LBB2_140-LJTI2_0
L2_0_set_155 = LBB2_155-LJTI2_0
L2_0_set_156 = LBB2_156-LJTI2_0
L2_0_set_138 = LBB2_138-LJTI2_0
L2_0_set_157 = LBB2_157-LJTI2_0
LJTI2_0:
    .long	L2_0_set_149
    .long	L2_0_set_163
    .long	L2_0_set_114
    .long	L2_0_set_140
    .long	L2_0_set_140
    .long	L2_0_set_155
    .long	L2_0_set_155
    .long	L2_0_set_155
    .long	L2_0_set_155
    .long	L2_0_set_156
    .long	L2_0_set_114
    .long	L2_0_set_155
    .long	L2_0_set_155
    .long	L2_0_set_138
    .long	L2_0_set_138
    .long	L2_0_set_157
    .end_data_region
                                        ## -- End function
    .section	__TEXT,__const
    .globl	_lift_globl                     ## @lift_globl
_lift_globl:
    .asciz	".globl"

    .globl	_lift_global                    ## @lift_global
_lift_global:
    .asciz	".global"

    .globl	_lift_end                       ## @lift_end
_lift_end:
    .asciz	".Lfunc_end"

    .globl	_lift_section                   ## @lift_section
_lift_section:
    .asciz	".section"

    .globl	_lift_gnu_stack                 ## @lift_gnu_stack
_lift_gnu_stack:
    .asciz	".note.GNU-stack"

    .globl	_lift_quoted_stack              ## @lift_quoted_stack
_lift_quoted_stack:
    .asciz	"\".note.GNU-stack\""

    .globl	_lift_nop                       ## @lift_nop
_lift_nop:
    .asciz	"nop"

    .globl	_lift_block                     ## @lift_block
_lift_block:
    .asciz	"asmx_bb_#s:\n"

    .globl	_lift_void_return               ## @lift_void_return
_lift_void_return:
    .asciz	"    ret\n"

    .globl	_lift_typed_return              ## @lift_typed_return
_lift_typed_return:
    .asciz	"    ret #s\n"

    .globl	_lift_rv32_return               ## @lift_rv32_return
_lift_rv32_return:
    .asciz	"    mov32 __asmx_rv32_low, x10\n    shl __asmx_rv32_high, x11, 32\n    or __asmx_rv32_low, __asmx_rv32_low, __asmx_rv32_high\n    ret __asmx_rv32_low\n"

    .globl	_lift_sparc_return              ## @lift_sparc_return
_lift_sparc_return:
    .asciz	"    ret o0\n"

    .globl	_lift_unsaved                   ## @lift_unsaved
_lift_unsaved:
    .asciz	"asmx: line #0 modified callee-saved registers without saving them\n"

.subsections_via_symbols
