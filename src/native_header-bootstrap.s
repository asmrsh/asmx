    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_native_fp_register         # -- Begin function asmx_native_fp_register
    .type	asmx_native_fp_register,@function
asmx_native_fp_register:                # @asmx_native_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$1, %rdi
    je	.LBB0_4
# %bb.1:                                # %entry
    cmpq	$3, %rdi
    je	.LBB0_6
# %bb.2:                                # %entry
    cmpq	$16, %rdi
    jne	.LBB0_3
# %bb.7:                                # %bb.sparc_fp
    movq	%rsi, %rdi
    movq	%rdx, %rsi
    jmp	asmx_sparc_fp_argument@PLT      # TAILCALL
.LBB0_6:                                # %bb.riscv
    addq	$10, %rsi
    movq	%rsi, %rdi
    jmp	asmx_rv_fp_name@PLT             # TAILCALL
.LBB0_4:                                # %bb.sse
    movq	%rsi, %rdi
    cmpq	$6, %rdx
    jbe	.LBB0_8
# %bb.5:                                # %bb.packed
    jmp	asmx_x86_packed_name@PLT        # TAILCALL
.LBB0_3:                                # %next.14
    movq	%rsi, %rdi
    jmp	asmx_arm_fp_name@PLT            # TAILCALL
.LBB0_8:                                # %next.23
    movq	%rdx, %rsi
    jmp	asmx_x86_fp_name@PLT            # TAILCALL
.Lfunc_end0:
    .size	asmx_native_fp_register, .Lfunc_end0-asmx_native_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_parameter           # -- Begin function asmx_native_parameter
    .type	asmx_native_parameter,@function
asmx_native_parameter:                  # @asmx_native_parameter
# %bb.0:                                # %entry
    movq	%rsi, %rax
    cmpq	$16, %rdi
    jne	.LBB1_1
# %bb.8:                                # %bb.sparc_out
    cmpq	$5, %rax
    ja	.LBB1_10
# %bb.9:                                # %next.105
    shlq	$2, %rax
    addq	native_out_parameters@GOTPCREL(%rip), %rax
    retq
.LBB1_1:                                # %next.55
    movq	%rdi, %rcx
    andq	$-2, %rcx
    cmpq	$14, %rcx
    jne	.LBB1_2
# %bb.6:                                # %bb.mips_o32
    cmpq	$3, %rax
    ja	.LBB1_10
# %bb.7:                                # %next.93
    shlq	$2, %rax
    addq	native_o32_parameters@GOTPCREL(%rip), %rax
    retq
.LBB1_2:                                # %next.61
    decq	%rdi
    cmpq	$13, %rdi
    setae	%cl
    cmpq	$8, %rax
    setae	%dl
    orb	%cl, %dl
    jne	.LBB1_10
# %bb.3:                                # %next.72
    shlq	$5, %rdi
    shlq	$2, %rax
    addq	native_arguments@GOTPCREL(%rip), %rax
    cmpb	$0, (%rdi,%rax)
    je	.LBB1_10
# %bb.4:
    addq	%rdi, %rax
    retq
.LBB1_10:                               # %bb.missing
    xorl	%eax, %eax
    retq
.Lfunc_end1:
    .size	asmx_native_parameter, .Lfunc_end1-asmx_native_parameter
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_native_header
.LCPI2_0:
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .text
    .globl	asmx_native_header
    .type	asmx_native_header,@function
asmx_native_header:                     # @asmx_native_header
    .cfi_startproc
# %bb.0:                                # %entry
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
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rdx, %rbx
    movq	%rsi, %rcx
    movq	%rdi, 64(%rsp)                  # 8-byte Spill
    movq	%r9, 48(%rsp)                   # 8-byte Spill
    leaq	8192(%r9), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    testq	%r8, %r8
    je	.LBB2_2
# %bb.1:                                # %next.128
    movq	16(%r8), %r13
    jmp	.LBB2_3
.LBB2_2:
    xorl	%r13d, %r13d
.LBB2_3:                                # %bb.header
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	native_open@GOTPCREL(%rip), %rsi
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %r15
    movq	%rbx, %rax
    andq	$-6, %rax
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    movq	%rbx, 56(%rsp)                  # 8-byte Spill
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    je	.LBB2_36
# %bb.4:                                # %next.156.lr.ph
    xorl	%ecx, %ecx
    cmpq	$10, %rax
    sete	%cl
    movq	%rbx, %rax
    leaq	-1(%rbx), %rdx
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    shlq	$5, %rdx
    addq	native_arguments@GOTPCREL(%rip), %rdx
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    andq	$-2, %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    orq	%r13, %rcx
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movq	native_rv32_pair_names@GOTPCREL(%rip), %rbp
    xorl	%r14d, %r14d
    xorl	%r12d, %r12d
    movq	$0, 32(%rsp)                    # 8-byte Folded Spill
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    jmp	.LBB2_8
.LBB2_5:                                # %next.198
                                        #   in Loop: Header=BB2_8 Depth=1
    addq	$2, %r12
    movl	$1, %r13d
    movq	%rbp, %rbx
    .p2align	4
.LBB2_6:                                # %bb.typed_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r13, %rdi
    callq	asmx_type_name@PLT
    movd	%ebx, %xmm0
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	%xmm0, 8200(%rcx)
    movq	%r15, %rdi
    movq	native_typed_parameter@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rax, %rcx
.LBB2_7:                                # %bb.advance
                                        #   in Loop: Header=BB2_8 Depth=1
    callq	asmx_render@PLT
    movq	%rax, %r15
    incq	%r14
    addq	$10, %rbp
    cmpq	%r14, 16(%rsp)                  # 8-byte Folded Reload
    movq	56(%rsp), %rbx                  # 8-byte Reload
    movq	40(%rsp), %r13                  # 8-byte Reload
    je	.LBB2_36
.LBB2_8:                                # %next.156
                                        # =>This Inner Loop Header: Depth=1
    testq	%r14, %r14
    je	.LBB2_10
# %bb.9:                                # %next.158
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r15, %rdi
    movq	native_separator@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r15
.LBB2_10:                               # %bb.parameter_name
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	24(%rsp), %rcx                  # 8-byte Reload
    testq	%r13, %r13
    je	.LBB2_16
# %bb.11:                               # %bb.explicit_type
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	(%rsp), %rax                    # 8-byte Reload
    movzbl	24(%rax,%r14), %r13d
    cmpq	$3, %r13
    jbe	.LBB2_17
# %bb.12:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$1, %rbx
    je	.LBB2_30
# %bb.13:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$3, %rbx
    je	.LBB2_29
# %bb.14:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %rbx
    jne	.LBB2_32
# %bb.15:                               # %bb.sparc_fp.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r14, %rdi
    movq	%r13, %rsi
    callq	asmx_sparc_fp_argument@PLT
    jmp	.LBB2_34
    .p2align	4
.LBB2_16:                               #   in Loop: Header=BB2_8 Depth=1
    movl	$2, %r13d
.LBB2_17:                               # %bb.integer_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %rbx
    jne	.LBB2_19
# %bb.18:                               # %bb.sparc_out.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r14, %rbx
    movq	native_out_parameters@GOTPCREL(%rip), %rax
    cmpq	$5, %r14
    jbe	.LBB2_21
    jmp	.LBB2_103
    .p2align	4
.LBB2_19:                               # %next.55.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$14, 88(%rsp)                   # 8-byte Folded Reload
    jne	.LBB2_24
# %bb.20:                               # %bb.mips_o32.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r12, %rbx
    movq	native_o32_parameters@GOTPCREL(%rip), %rax
    cmpq	$3, %r12
    ja	.LBB2_103
.LBB2_21:                               # %asmx_native_parameter.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    shlq	$2, %rbx
    addq	%rax, %rbx
    je	.LBB2_103
.LBB2_22:                               # %bb.ordinary_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    incq	%r12
    cmpq	$0, 96(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_6
# %bb.23:                               # %next.208
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r15, %rdi
    movq	native_parameter@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbx, %rcx
    jmp	.LBB2_7
.LBB2_24:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movl	$1, %eax
    cmpq	$12, 80(%rsp)                   # 8-byte Folded Reload
    ja	.LBB2_101
# %bb.25:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$7, %r12
    ja	.LBB2_101
# %bb.26:                               # %next.72.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpb	$0, (%rcx,%r12,4)
    je	.LBB2_101
# %bb.27:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rbx, %rax
    leaq	(%rcx,%r12,4), %rbx
    cmpq	$11, %rax
    jne	.LBB2_22
# %bb.28:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpl	$1, %r13d
    je	.LBB2_5
    jmp	.LBB2_22
.LBB2_29:                               # %bb.riscv.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rax                  # 8-byte Reload
    leaq	10(%rax), %rdi
    callq	asmx_rv_fp_name@PLT
    jmp	.LBB2_34
.LBB2_30:                               # %bb.sse.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpb	$6, %r13b
    jbe	.LBB2_33
# %bb.31:                               # %bb.packed.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_x86_packed_name@PLT
    jmp	.LBB2_34
.LBB2_32:                               # %next.14.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  # 8-byte Reload
    cmoveq	%r14, %rdi
    callq	asmx_arm_fp_name@PLT
    jmp	.LBB2_34
.LBB2_33:                               # %next.23.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%r13, %rsi
    callq	asmx_x86_fp_name@PLT
    .p2align	4
.LBB2_34:                               # %asmx_native_fp_register.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rax, %rbx
    testq	%rax, %rax
    je	.LBB2_103
# %bb.35:                               # %next.231
                                        #   in Loop: Header=BB2_8 Depth=1
    incq	32(%rsp)                        # 8-byte Folded Spill
    jmp	.LBB2_6
.LBB2_36:                               # %bb.return_type
    cmpq	$10, 72(%rsp)                   # 8-byte Folded Reload
    sete	%al
    testq	%r13, %r13
    setne	%cl
    orb	%al, %cl
    je	.LBB2_43
# %bb.37:                               # %bb.prologue
    testq	%r13, %r13
    movl	$2, %edi
    cmovneq	%r13, %rdi
    callq	asmx_type_name@PLT
    movq	native_result@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    cmpq	$16, %rbx
    jne	.LBB2_73
# %bb.38:                               # %bb.sparc_argument.preheader
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB2_100
# %bb.39:                               # %next.498.lr.ph
    xorl	%ebx, %ebx
    xorl	%r14d, %r14d
    jmp	.LBB2_41
    .p2align	4
.LBB2_40:                               # %bb.next_sparc
                                        #   in Loop: Header=BB2_41 Depth=1
    incq	%r14
    addq	$2, %rbx
    cmpq	%r14, 16(%rsp)                  # 8-byte Folded Reload
    je	.LBB2_100
.LBB2_41:                               # %next.498
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsp), %rax                    # 8-byte Reload
    cmpb	$5, 24(%rax,%r14)
    jne	.LBB2_40
# %bb.42:                               # %next.507
                                        #   in Loop: Header=BB2_41 Depth=1
    movl	$5, %esi
    movq	%rdi, %r15
    movq	%r14, %rdi
    callq	asmx_sparc_fp_argument@PLT
    movl	$64, %ecx
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	asmx_sparc_float_write@PLT
    movq	%rax, %rdi
    jmp	.LBB2_40
.LBB2_103:
    movl	$1, %eax
    jmp	.LBB2_101
.LBB2_43:                               # %next.291.thread
    movq	native_close@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    cmpq	$0, (%rsp)                      # 8-byte Folded Reload
    setne	%al
.LBB2_44:                               # %next.305
    movq	%rbx, %r14
    andq	$-2, %r14
    cmpq	$4, %r14
    sete	%cl
    cmpq	$3, %rbx
    sete	%dl
    andb	%al, %dl
    orb	%cl, %dl
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    setne	%al
    andb	%dl, %al
    cmpb	$1, %al
    jne	.LBB2_100
# %bb.45:                               # %next.326.lr.ph
    movq	56(%rsp), %rax                  # 8-byte Reload
    shlq	$5, %rax
    movq	native_arguments@GOTPCREL(%rip), %rcx
    leaq	(%rcx,%rax), %r12
    addq	$-32, %r12
    xorl	%ebx, %ebx
    movq	native_narrow@GOTPCREL(%rip), %r13
    movq	%r12, 40(%rsp)                  # 8-byte Spill
    xorl	%ebp, %ebp
    xorl	%edx, %edx
    jmp	.LBB2_50
    .p2align	4
.LBB2_46:                               # %bb.missing.i217
                                        #   in Loop: Header=BB2_50 Depth=1
    xorl	%ecx, %ecx
.LBB2_47:                               # %bb.expand
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%r13, %rsi
.LBB2_48:                               # %bb.expand
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%rdx, %r15
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r15, %rdx
    movq	%rax, %rdi
.LBB2_49:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_50 Depth=1
    incq	%rbp
    addq	$4, %r12
    cmpq	%rbp, 16(%rsp)                  # 8-byte Folded Reload
    je	.LBB2_100
.LBB2_50:                               # %next.326
                                        # =>This Inner Loop Header: Depth=1
    cmpq	$4, %r14
    jne	.LBB2_54
# %bb.51:                               # %next.61.i204
                                        #   in Loop: Header=BB2_50 Depth=1
    cmpq	$7, %rbp
    ja	.LBB2_46
# %bb.52:                               # %next.72.i209
                                        #   in Loop: Header=BB2_50 Depth=1
    cmpb	$0, (%r12)
    je	.LBB2_46
# %bb.53:                               #   in Loop: Header=BB2_50 Depth=1
    movq	%r12, %rcx
    jmp	.LBB2_47
    .p2align	4
.LBB2_54:                               # %next.328
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%rbx, %r15
    movq	(%rsp), %rax                    # 8-byte Reload
    movzbl	24(%rax,%rbp), %ebx
    cmpb	$3, %bl
    jbe	.LBB2_59
# %bb.55:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_50 Depth=1
    movzbl	%bl, %esi
    movq	56(%rsp), %rax                  # 8-byte Reload
    cmpq	$1, %rax
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movq	%rdi, %r13
    je	.LBB2_65
# %bb.56:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_50 Depth=1
    cmpq	$3, %rax
    je	.LBB2_64
# %bb.57:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rdi
    cmpq	$16, %rax
    jne	.LBB2_67
# %bb.58:                               # %bb.sparc_fp.i196
                                        #   in Loop: Header=BB2_50 Depth=1
    callq	asmx_sparc_fp_argument@PLT
    jmp	.LBB2_69
    .p2align	4
.LBB2_59:                               # %next.61.i159
                                        #   in Loop: Header=BB2_50 Depth=1
    cmpq	$7, %rdx
    ja	.LBB2_62
# %bb.60:                               # %next.72.i164
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	40(%rsp), %rax                  # 8-byte Reload
    cmpb	$0, (%rax,%rdx,4)
    je	.LBB2_62
# %bb.61:                               #   in Loop: Header=BB2_50 Depth=1
    movq	40(%rsp), %rax                  # 8-byte Reload
    leaq	(%rax,%rdx,4), %rcx
    jmp	.LBB2_63
.LBB2_62:                               # %bb.missing.i172
                                        #   in Loop: Header=BB2_50 Depth=1
    xorl	%ecx, %ecx
.LBB2_63:                               # %asmx_native_parameter.exit185
                                        #   in Loop: Header=BB2_50 Depth=1
    incq	%rdx
    movq	native_sign_extend@GOTPCREL(%rip), %rsi
    cmpb	$2, %bl
    movq	%r15, %rbx
    je	.LBB2_48
    jmp	.LBB2_49
.LBB2_64:                               # %bb.riscv.i186
                                        #   in Loop: Header=BB2_50 Depth=1
    leaq	10(%r15), %rdi
    callq	asmx_rv_fp_name@PLT
    jmp	.LBB2_69
.LBB2_65:                               # %bb.sse.i190
                                        #   in Loop: Header=BB2_50 Depth=1
    cmpb	$6, %bl
    jbe	.LBB2_68
# %bb.66:                               # %asmx_native_fp_register.exit200.thread
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rbx
    movq	%r15, %rdi
    callq	asmx_x86_packed_name@PLT
    incq	%rbx
    movq	%r13, %rdi
    jmp	.LBB2_72
.LBB2_67:                               # %next.14.i198
                                        #   in Loop: Header=BB2_50 Depth=1
    callq	asmx_arm_fp_name@PLT
    jmp	.LBB2_69
.LBB2_68:                               # %next.23.i192
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rdi
    callq	asmx_x86_fp_name@PLT
    .p2align	4
.LBB2_69:                               # %asmx_native_fp_register.exit200
                                        #   in Loop: Header=BB2_50 Depth=1
    incq	%r15
    cmpb	$4, %bl
    movq	%r13, %rdi
    jne	.LBB2_71
# %bb.70:                               # %next.362
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%rax, %rdx
    callq	asmx_rv_box_float@PLT
    movq	%rax, %rdi
.LBB2_71:                               #   in Loop: Header=BB2_50 Depth=1
    movq	%r15, %rbx
.LBB2_72:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_50 Depth=1
    movq	native_narrow@GOTPCREL(%rip), %r13
    movq	24(%rsp), %rdx                  # 8-byte Reload
    jmp	.LBB2_49
.LBB2_73:                               # %next.284
    cmpq	$11, %rbx
    setne	%cl
    cmpq	$0, (%rsp)                      # 8-byte Folded Reload
    setne	%al
    sete	%dl
    orb	%cl, %dl
    jne	.LBB2_88
# %bb.74:                               # %bb.rv32_argument.preheader
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB2_100
# %bb.75:                               # %next.446.lr.ph
    addq	$24, (%rsp)                     # 8-byte Folded Spill
    movq	native_rv32_pair_names@GOTPCREL(%rip), %rbx
    xorl	%r14d, %r14d
    movq	native_arguments@GOTPCREL(%rip), %r12
    movq	native_rv32_split@GOTPCREL(%rip), %r13
    jmp	.LBB2_78
    .p2align	4
.LBB2_76:                               #   in Loop: Header=BB2_78 Depth=1
    movq	%rcx, %r14
.LBB2_77:                               # %bb.next_rv32
                                        #   in Loop: Header=BB2_78 Depth=1
    addq	$10, %rbx
    incq	%rax
    movq	%rax, (%rsp)                    # 8-byte Spill
    decq	16(%rsp)                        # 8-byte Folded Spill
    je	.LBB2_100
.LBB2_78:                               # %next.446
                                        # =>This Inner Loop Header: Depth=1
    leaq	1(%r14), %rcx
    movq	(%rsp), %rax                    # 8-byte Reload
    cmpb	$1, (%rax)
    jne	.LBB2_76
# %bb.79:                               # %next.61.i234
                                        #   in Loop: Header=BB2_78 Depth=1
    cmpq	$7, %r14
    ja	.LBB2_82
# %bb.80:                               # %next.72.i239
                                        #   in Loop: Header=BB2_78 Depth=1
    cmpb	$0, 320(%r12,%r14,4)
    je	.LBB2_82
# %bb.81:                               #   in Loop: Header=BB2_78 Depth=1
    leaq	(%r12,%r14,4), %rdx
    addq	$320, %rdx                      # imm = 0x140
    jmp	.LBB2_83
    .p2align	4
.LBB2_82:                               # %asmx_native_parameter.exit260.thread335
                                        #   in Loop: Header=BB2_78 Depth=1
    xorl	%edx, %edx
.LBB2_83:                               # %next.61.i264
                                        #   in Loop: Header=BB2_78 Depth=1
    movl	$1, %eax
    cmpq	$7, %rcx
    ja	.LBB2_101
# %bb.84:                               # %next.72.i269
                                        #   in Loop: Header=BB2_78 Depth=1
    cmpb	$0, 320(%r12,%rcx,4)
    je	.LBB2_101
# %bb.85:                               # %next.469
                                        #   in Loop: Header=BB2_78 Depth=1
    leaq	(%r12,%rcx,4), %rax
    addq	$320, %rax                      # imm = 0x140
    movd	%edx, %xmm0
    movq	%rdx, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%eax, %xmm1
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movq	48(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm0, 8200(%rax)
    movq	%r13, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    addq	$2, %r14
    movq	(%rsp), %rax                    # 8-byte Reload
    jmp	.LBB2_77
.LBB2_88:                               # %next.291
    leaq	-3(%rbx), %rcx
    cmpq	$-2, %rcx
    jb	.LBB2_44
# %bb.89:                               # %bb.alias_parameter.preheader
    cmpq	$0, 16(%rsp)                    # 8-byte Folded Reload
    je	.LBB2_100
# %bb.90:                               # %next.391.lr.ph
    addq	$24, (%rsp)                     # 8-byte Folded Spill
    xorl	%ebx, %ebx
    jmp	.LBB2_94
.LBB2_91:                               # %bb.next_float
                                        #   in Loop: Header=BB2_94 Depth=1
    movq	%rax, %rdi
.LBB2_92:                               # %bb.next_float
                                        #   in Loop: Header=BB2_94 Depth=1
    incq	%rbx
.LBB2_93:                               # %bb.next_alias
                                        #   in Loop: Header=BB2_94 Depth=1
    incq	%r12
    movq	%r12, (%rsp)                    # 8-byte Spill
    decq	16(%rsp)                        # 8-byte Folded Spill
    je	.LBB2_100
.LBB2_94:                               # %next.391
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rsp), %r12                    # 8-byte Reload
    movzbl	(%r12), %eax
    cmpb	$4, %al
    jb	.LBB2_93
# %bb.95:                               # %next.400
                                        #   in Loop: Header=BB2_94 Depth=1
    cmpq	$2, 56(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_98
# %bb.96:                               # %bb.arm_alias
                                        #   in Loop: Header=BB2_94 Depth=1
    cmpb	$7, %al
    jb	.LBB2_92
# %bb.97:                               # %next.426
                                        #   in Loop: Header=BB2_94 Depth=1
    movq	%rdi, %r14
    movq	%rbx, %rdi
    callq	asmx_arm_fp_name@PLT
    movl	$1, %ecx
    movq	%r14, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%rax, %rdx
    callq	asmx_arm_vector_low@PLT
    jmp	.LBB2_91
.LBB2_98:                               # %next.402
                                        #   in Loop: Header=BB2_94 Depth=1
    cmpb	$4, %al
    je	.LBB2_92
# %bb.99:                               # %next.406
                                        #   in Loop: Header=BB2_94 Depth=1
    xorl	%ecx, %ecx
    cmpb	$7, %al
    setae	%cl
    leaq	1(,%rcx,2), %r14
    movq	%rdi, %r15
    movq	%rbx, %rdi
    callq	asmx_x86_packed_name@PLT
    movq	%r15, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%rax, %rdx
    movq	%r14, %rcx
    callq	asmx_x86_sync_low@PLT
    jmp	.LBB2_91
.LBB2_100:                              # %bb.emit
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	64(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
.LBB2_101:                              # %common.ret
    addq	$104, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_native_header, .Lfunc_end2-asmx_native_header
    .cfi_endproc
                                        # -- End function
    .globl	native_rv32_pair                # -- Begin function native_rv32_pair
    .type	native_rv32_pair,@function
native_rv32_pair:                       # @native_rv32_pair
# %bb.0:                                # %entry
    leaq	(%rdi,%rdi,4), %rax
    addq	%rax, %rax
    addq	native_rv32_pair_names@GOTPCREL(%rip), %rax
    retq
.Lfunc_end3:
    .size	native_rv32_pair, .Lfunc_end3-native_rv32_pair
                                        # -- End function
    .type	native_arguments,@object        # @native_arguments
    .section	.rodata,"a",@progbits
    .globl	native_arguments
native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"
    .size	native_arguments, 416

    .type	native_open,@object             # @native_open
    .globl	native_open
native_open:
    .asciz	".func #s("
    .size	native_open, 10

    .type	native_o32_parameters,@object   # @native_o32_parameters
    .globl	native_o32_parameters
native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"
    .size	native_o32_parameters, 16

    .type	native_out_parameters,@object   # @native_out_parameters
    .globl	native_out_parameters
native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"
    .size	native_out_parameters, 24

    .type	native_rv32_pair_names,@object  # @native_rv32_pair_names
    .globl	native_rv32_pair_names
native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"
    .size	native_rv32_pair_names, 80

    .type	native_rv32_split,@object       # @native_rv32_split
    .globl	native_rv32_split
native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"
    .size	native_rv32_split, 38

    .type	native_separator,@object        # @native_separator
    .globl	native_separator
native_separator:
    .asciz	", "
    .size	native_separator, 3

    .type	native_parameter,@object        # @native_parameter
    .globl	native_parameter
native_parameter:
    .asciz	"#s"
    .size	native_parameter, 3

    .type	native_typed_parameter,@object  # @native_typed_parameter
    .globl	native_typed_parameter
native_typed_parameter:
    .asciz	"#b:#s"
    .size	native_typed_parameter, 6

    .type	native_result,@object           # @native_result
    .globl	native_result
native_result:
    .asciz	") -> #s\n"
    .size	native_result, 9

    .type	native_close,@object            # @native_close
    .globl	native_close
native_close:
    .asciz	")\n"
    .size	native_close, 3

    .type	native_narrow,@object           # @native_narrow
    .globl	native_narrow
native_narrow:
    .asciz	"    mov32 #s, #s\n"
    .size	native_narrow, 18

    .type	native_sign_extend,@object      # @native_sign_extend
    .globl	native_sign_extend
native_sign_extend:
    .asciz	"    mov32s #s, #s\n"
    .size	native_sign_extend, 19

    .section	".note.GNU-stack","",@progbits
