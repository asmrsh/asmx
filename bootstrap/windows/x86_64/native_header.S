    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_native_fp_register;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_native_fp_register         # -- Begin function asmx_native_fp_register
    .p2align	4
asmx_native_fp_register:                # @asmx_native_fp_register
# %bb.0:                                # %entry
    cmpq	$1, %rcx
    je	.LBB0_4
# %bb.1:                                # %entry
    cmpq	$3, %rcx
    je	.LBB0_6
# %bb.2:                                # %entry
    cmpq	$16, %rcx
    jne	.LBB0_3
# %bb.7:                                # %bb.sparc_fp
    movq	%rdx, %rcx
    movq	%r8, %rdx
    jmp	asmx_sparc_fp_argument          # TAILCALL
.LBB0_6:                                # %bb.riscv
    addq	$10, %rdx
    movq	%rdx, %rcx
    jmp	asmx_rv_fp_name                 # TAILCALL
.LBB0_4:                                # %bb.sse
    movq	%rdx, %rcx
    cmpq	$6, %r8
    jbe	.LBB0_8
# %bb.5:                                # %bb.packed
    jmp	asmx_x86_packed_name            # TAILCALL
.LBB0_3:                                # %next.14
    movq	%rdx, %rcx
    jmp	asmx_arm_fp_name                # TAILCALL
.LBB0_8:                                # %next.23
    movq	%r8, %rdx
    jmp	asmx_x86_fp_name                # TAILCALL
                                        # -- End function
    .def	asmx_native_parameter;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_parameter           # -- Begin function asmx_native_parameter
    .p2align	4
asmx_native_parameter:                  # @asmx_native_parameter
# %bb.0:                                # %entry
    cmpq	$16, %rcx
    jne	.LBB1_1
# %bb.8:                                # %bb.sparc_out
    cmpq	$5, %rdx
    ja	.LBB1_10
# %bb.9:                                # %next.105
    leaq	native_out_parameters(%rip), %rax
    leaq	(%rax,%rdx,4), %rax
    retq
.LBB1_1:                                # %next.55
    movq	%rcx, %rax
    andq	$-2, %rax
    cmpq	$14, %rax
    jne	.LBB1_2
# %bb.6:                                # %bb.mips_o32
    cmpq	$3, %rdx
    ja	.LBB1_10
# %bb.7:                                # %next.93
    leaq	native_o32_parameters(%rip), %rax
    leaq	(%rax,%rdx,4), %rax
    retq
.LBB1_2:                                # %next.61
    decq	%rcx
    cmpq	$13, %rcx
    setae	%al
    cmpq	$8, %rdx
    setae	%r8b
    orb	%al, %r8b
    jne	.LBB1_10
# %bb.3:                                # %next.72
    shlq	$5, %rcx
    leaq	native_arguments(%rip), %rax
    leaq	(%rax,%rdx,4), %rax
    cmpb	$0, (%rcx,%rax)
    je	.LBB1_10
# %bb.4:
    addq	%rcx, %rax
    retq
.LBB1_10:                               # %bb.missing
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_native_header;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_native_header:                     # @asmx_native_header
.seh_proc asmx_native_header
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r13
    .seh_pushreg %r13
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$152, %rsp
    .seh_stackalloc 152
    movapd	%xmm6, 128(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 128
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %r13
    movq	%rdx, %r9
    movq	%rcx, 88(%rsp)                  # 8-byte Spill
    movq	264(%rsp), %rax
    movq	256(%rsp), %rcx
    addq	$8192, %rax                     # imm = 0x2000
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    testq	%rcx, %rcx
    je	.LBB2_2
# %bb.1:                                # %next.128
    movq	16(%rcx), %rbx
    jmp	.LBB2_3
.LBB2_2:
    xorl	%ebx, %ebx
.LBB2_3:                                # %bb.header
    movq	%rcx, 56(%rsp)                  # 8-byte Spill
    leaq	native_open(%rip), %rdx
    movq	264(%rsp), %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    callq	asmx_render
    movq	%rax, %r12
    movq	%r13, %rax
    andq	$-6, %rax
    testq	%rdi, %rdi
    movq	%r13, 80(%rsp)                  # 8-byte Spill
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    je	.LBB2_36
# %bb.4:                                # %next.156.lr.ph
    xorl	%ecx, %ecx
    cmpq	$10, %rax
    sete	%cl
    movq	%r13, %rax
    andq	$-2, %rax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    leaq	-1(%r13), %rax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    shlq	$5, %rax
    leaq	native_arguments(%rip), %rdx
    addq	%rax, %rdx
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    orq	%rbx, %rcx
    movq	%rcx, 120(%rsp)                 # 8-byte Spill
    leaq	native_rv32_pair_names(%rip), %r14
    xorl	%esi, %esi
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    xorl	%r15d, %r15d
    movq	$0, 64(%rsp)                    # 8-byte Folded Spill
    jmp	.LBB2_8
.LBB2_5:                                # %next.198
                                        #   in Loop: Header=BB2_8 Depth=1
    addq	$2, %r15
    movl	$1, %ebp
    movq	%r14, %r13
    .p2align	4
.LBB2_6:                                # %bb.typed_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rbp, %rcx
    callq	asmx_type_name
    movd	%r13d, %xmm0
    movq	%r13, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	264(%rsp), %rcx
    movq	%xmm0, 8200(%rcx)
    movq	%r12, %rcx
    leaq	native_typed_parameter(%rip), %rdx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%rax, %r9
.LBB2_7:                                # %bb.advance
                                        #   in Loop: Header=BB2_8 Depth=1
    callq	asmx_render
    movq	%rax, %r12
    incq	%rsi
    addq	$10, %r14
    cmpq	%rsi, %rdi
    movq	80(%rsp), %r13                  # 8-byte Reload
    je	.LBB2_36
.LBB2_8:                                # %next.156
                                        # =>This Inner Loop Header: Depth=1
    testq	%rsi, %rsi
    je	.LBB2_10
# %bb.9:                                # %next.158
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r12, %rcx
    leaq	native_separator(%rip), %rdx
    movq	48(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
.LBB2_10:                               # %bb.parameter_name
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	72(%rsp), %rcx                  # 8-byte Reload
    testq	%rbx, %rbx
    je	.LBB2_16
# %bb.11:                               # %bb.explicit_type
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	256(%rsp), %rax
    movzbl	24(%rax,%rsi), %ebp
    cmpq	$3, %rbp
    jbe	.LBB2_17
# %bb.12:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$1, %r13
    je	.LBB2_30
# %bb.13:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$3, %r13
    je	.LBB2_29
# %bb.14:                               # %bb.floating_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %r13
    jne	.LBB2_32
# %bb.15:                               # %bb.sparc_fp.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rsi, %rcx
    movq	%rbp, %rdx
    callq	asmx_sparc_fp_argument
    jmp	.LBB2_34
    .p2align	4
.LBB2_16:                               #   in Loop: Header=BB2_8 Depth=1
    movl	$2, %ebp
.LBB2_17:                               # %bb.integer_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$16, %r13
    jne	.LBB2_19
# %bb.18:                               # %bb.sparc_out.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rsi, %r13
    leaq	native_out_parameters(%rip), %rax
    cmpq	$5, %rsi
    jbe	.LBB2_21
    jmp	.LBB2_102
    .p2align	4
.LBB2_19:                               # %next.55.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$14, 112(%rsp)                  # 8-byte Folded Reload
    jne	.LBB2_24
# %bb.20:                               # %bb.mips_o32.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r15, %r13
    leaq	native_o32_parameters(%rip), %rax
    cmpq	$3, %r15
    ja	.LBB2_102
.LBB2_21:                               # %asmx_native_parameter.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    shlq	$2, %r13
    addq	%rax, %r13
    je	.LBB2_102
.LBB2_22:                               # %bb.ordinary_parameter
                                        #   in Loop: Header=BB2_8 Depth=1
    incq	%r15
    cmpq	$0, 120(%rsp)                   # 8-byte Folded Reload
    jne	.LBB2_6
# %bb.23:                               # %next.208
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r12, %rcx
    leaq	native_parameter(%rip), %rdx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%r13, %r9
    jmp	.LBB2_7
.LBB2_24:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movl	$1, %eax
    cmpq	$12, 104(%rsp)                  # 8-byte Folded Reload
    ja	.LBB2_100
# %bb.25:                               # %next.61.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpq	$7, %r15
    ja	.LBB2_100
# %bb.26:                               # %next.72.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpb	$0, (%rcx,%r15,4)
    je	.LBB2_100
# %bb.27:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%r13, %rax
    leaq	(%rcx,%r15,4), %r13
    cmpq	$11, %rax
    jne	.LBB2_22
# %bb.28:                               # %next.189
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpl	$1, %ebp
    je	.LBB2_5
    jmp	.LBB2_22
.LBB2_29:                               # %bb.riscv.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	64(%rsp), %rax                  # 8-byte Reload
    leaq	10(%rax), %rcx
    callq	asmx_rv_fp_name
    jmp	.LBB2_34
.LBB2_30:                               # %bb.sse.i
                                        #   in Loop: Header=BB2_8 Depth=1
    cmpb	$6, %bpl
    jbe	.LBB2_33
# %bb.31:                               # %bb.packed.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	64(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_x86_packed_name
    jmp	.LBB2_34
.LBB2_32:                               # %next.14.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	64(%rsp), %rcx                  # 8-byte Reload
    cmoveq	%rsi, %rcx
    callq	asmx_arm_fp_name
    jmp	.LBB2_34
.LBB2_33:                               # %next.23.i
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	64(%rsp), %rcx                  # 8-byte Reload
    movq	%rbp, %rdx
    callq	asmx_x86_fp_name
    .p2align	4
.LBB2_34:                               # %asmx_native_fp_register.exit
                                        #   in Loop: Header=BB2_8 Depth=1
    movq	%rax, %r13
    testq	%rax, %rax
    je	.LBB2_102
# %bb.35:                               # %next.231
                                        #   in Loop: Header=BB2_8 Depth=1
    incq	64(%rsp)                        # 8-byte Folded Spill
    jmp	.LBB2_6
.LBB2_36:                               # %bb.return_type
    cmpq	$10, 96(%rsp)                   # 8-byte Folded Reload
    sete	%al
    testq	%rbx, %rbx
    setne	%cl
    orb	%al, %cl
    je	.LBB2_43
# %bb.37:                               # %bb.prologue
    testq	%rbx, %rbx
    movl	$2, %ecx
    cmovneq	%rbx, %rcx
    callq	asmx_type_name
    leaq	native_result(%rip), %rdx
    movq	%r12, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %r12
    cmpq	$16, %r13
    jne	.LBB2_72
# %bb.38:                               # %bb.sparc_argument.preheader
    testq	%rdi, %rdi
    je	.LBB2_99
# %bb.39:                               # %next.498.lr.ph
    xorl	%esi, %esi
    xorl	%ebx, %ebx
    jmp	.LBB2_41
    .p2align	4
.LBB2_40:                               # %bb.next_sparc
                                        #   in Loop: Header=BB2_41 Depth=1
    incq	%rbx
    addq	$2, %rsi
    cmpq	%rbx, %rdi
    je	.LBB2_99
.LBB2_41:                               # %next.498
                                        # =>This Inner Loop Header: Depth=1
    movq	256(%rsp), %rax
    cmpb	$5, 24(%rax,%rbx)
    jne	.LBB2_40
# %bb.42:                               # %next.507
                                        #   in Loop: Header=BB2_41 Depth=1
    movl	$5, %edx
    movq	%rbx, %rcx
    callq	asmx_sparc_fp_argument
    movq	%rax, 32(%rsp)
    movl	$64, %r9d
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rsi, %r8
    callq	asmx_sparc_float_write
    movq	%rax, %r12
    jmp	.LBB2_40
.LBB2_102:
    movl	$1, %eax
    jmp	.LBB2_100
.LBB2_43:                               # %next.291.thread
    leaq	native_close(%rip), %rdx
    movq	%r12, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
    cmpq	$0, 256(%rsp)
    setne	%al
.LBB2_44:                               # %next.305
    movq	%r13, %rbx
    andq	$-2, %rbx
    cmpq	$4, %rbx
    sete	%cl
    cmpq	$3, %r13
    sete	%dl
    andb	%al, %dl
    orb	%cl, %dl
    testq	%rdi, %rdi
    setne	%al
    andb	%dl, %al
    cmpb	$1, %al
    jne	.LBB2_99
# %bb.45:                               # %next.326.lr.ph
    movq	80(%rsp), %rax                  # 8-byte Reload
    shlq	$5, %rax
    leaq	native_arguments(%rip), %rcx
    leaq	(%rax,%rcx), %rbp
    addq	$-32, %rbp
    xorl	%esi, %esi
    movq	%rbp, 72(%rsp)                  # 8-byte Spill
    xorl	%r13d, %r13d
    xorl	%r14d, %r14d
    jmp	.LBB2_51
    .p2align	4
.LBB2_46:                               # %bb.missing.i217
                                        #   in Loop: Header=BB2_51 Depth=1
    xorl	%r9d, %r9d
.LBB2_47:                               # %bb.expand
                                        #   in Loop: Header=BB2_51 Depth=1
    leaq	native_narrow(%rip), %rdx
.LBB2_48:                               # %bb.expand
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	%r12, %rcx
    movq	48(%rsp), %r8                   # 8-byte Reload
    callq	asmx_render
.LBB2_49:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	%rax, %r12
.LBB2_50:                               # %bb.next_parameter
                                        #   in Loop: Header=BB2_51 Depth=1
    incq	%r13
    addq	$4, %rbp
    cmpq	%r13, %rdi
    je	.LBB2_99
.LBB2_51:                               # %next.326
                                        # =>This Inner Loop Header: Depth=1
    cmpq	$4, %rbx
    jne	.LBB2_55
# %bb.52:                               # %next.61.i204
                                        #   in Loop: Header=BB2_51 Depth=1
    cmpq	$7, %r13
    ja	.LBB2_46
# %bb.53:                               # %next.72.i209
                                        #   in Loop: Header=BB2_51 Depth=1
    cmpb	$0, (%rbp)
    je	.LBB2_46
# %bb.54:                               #   in Loop: Header=BB2_51 Depth=1
    movq	%rbp, %r9
    jmp	.LBB2_47
    .p2align	4
.LBB2_55:                               # %next.328
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	256(%rsp), %rax
    movzbl	24(%rax,%r13), %r15d
    cmpb	$3, %r15b
    jbe	.LBB2_60
# %bb.56:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_51 Depth=1
    movzbl	%r15b, %edx
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpq	$1, %rax
    je	.LBB2_66
# %bb.57:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_51 Depth=1
    cmpq	$3, %rax
    je	.LBB2_65
# %bb.58:                               # %bb.normalize_float
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	%rsi, %rcx
    cmpq	$16, %rax
    jne	.LBB2_68
# %bb.59:                               # %bb.sparc_fp.i196
                                        #   in Loop: Header=BB2_51 Depth=1
    callq	asmx_sparc_fp_argument
    jmp	.LBB2_70
    .p2align	4
.LBB2_60:                               # %next.61.i159
                                        #   in Loop: Header=BB2_51 Depth=1
    cmpq	$7, %r14
    ja	.LBB2_63
# %bb.61:                               # %next.72.i164
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	72(%rsp), %rax                  # 8-byte Reload
    cmpb	$0, (%rax,%r14,4)
    je	.LBB2_63
# %bb.62:                               #   in Loop: Header=BB2_51 Depth=1
    movq	72(%rsp), %rax                  # 8-byte Reload
    leaq	(%rax,%r14,4), %r9
    jmp	.LBB2_64
.LBB2_63:                               # %bb.missing.i172
                                        #   in Loop: Header=BB2_51 Depth=1
    xorl	%r9d, %r9d
.LBB2_64:                               # %asmx_native_parameter.exit185
                                        #   in Loop: Header=BB2_51 Depth=1
    incq	%r14
    leaq	native_sign_extend(%rip), %rdx
    cmpb	$2, %r15b
    je	.LBB2_48
    jmp	.LBB2_50
.LBB2_65:                               # %bb.riscv.i186
                                        #   in Loop: Header=BB2_51 Depth=1
    leaq	10(%rsi), %rcx
    callq	asmx_rv_fp_name
    jmp	.LBB2_70
.LBB2_66:                               # %bb.sse.i190
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	%rsi, %rcx
    cmpb	$6, %r15b
    jbe	.LBB2_69
# %bb.67:                               # %asmx_native_fp_register.exit200.thread
                                        #   in Loop: Header=BB2_51 Depth=1
    callq	asmx_x86_packed_name
    incq	%rsi
    jmp	.LBB2_50
.LBB2_68:                               # %next.14.i198
                                        #   in Loop: Header=BB2_51 Depth=1
    callq	asmx_arm_fp_name
    jmp	.LBB2_70
.LBB2_69:                               # %next.23.i192
                                        #   in Loop: Header=BB2_51 Depth=1
    callq	asmx_x86_fp_name
    .p2align	4
.LBB2_70:                               # %asmx_native_fp_register.exit200
                                        #   in Loop: Header=BB2_51 Depth=1
    incq	%rsi
    cmpb	$4, %r15b
    jne	.LBB2_50
# %bb.71:                               # %next.362
                                        #   in Loop: Header=BB2_51 Depth=1
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    callq	asmx_rv_box_float
    jmp	.LBB2_49
.LBB2_72:                               # %next.284
    cmpq	$11, %r13
    setne	%cl
    cmpq	$0, 256(%rsp)
    setne	%al
    sete	%dl
    orb	%cl, %dl
    jne	.LBB2_87
# %bb.73:                               # %bb.rv32_argument.preheader
    testq	%rdi, %rdi
    je	.LBB2_99
# %bb.74:                               # %next.446.lr.ph
    addq	$24, 56(%rsp)                   # 8-byte Folded Spill
    leaq	native_rv32_pair_names(%rip), %rsi
    xorl	%r14d, %r14d
    leaq	native_arguments(%rip), %r15
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    leaq	native_rv32_split(%rip), %rbx
    jmp	.LBB2_77
    .p2align	4
.LBB2_75:                               #   in Loop: Header=BB2_77 Depth=1
    movq	%rcx, %r14
.LBB2_76:                               # %bb.next_rv32
                                        #   in Loop: Header=BB2_77 Depth=1
    addq	$10, %rsi
    incq	56(%rsp)                        # 8-byte Folded Spill
    decq	%rdi
    je	.LBB2_99
.LBB2_77:                               # %next.446
                                        # =>This Inner Loop Header: Depth=1
    leaq	1(%r14), %rcx
    movq	56(%rsp), %rax                  # 8-byte Reload
    cmpb	$1, (%rax)
    jne	.LBB2_75
# %bb.78:                               # %next.61.i234
                                        #   in Loop: Header=BB2_77 Depth=1
    cmpq	$7, %r14
    ja	.LBB2_81
# %bb.79:                               # %next.72.i239
                                        #   in Loop: Header=BB2_77 Depth=1
    cmpb	$0, 320(%r15,%r14,4)
    je	.LBB2_81
# %bb.80:                               #   in Loop: Header=BB2_77 Depth=1
    leaq	(%r15,%r14,4), %rdx
    addq	$320, %rdx                      # imm = 0x140
    jmp	.LBB2_82
    .p2align	4
.LBB2_81:                               # %asmx_native_parameter.exit260.thread335
                                        #   in Loop: Header=BB2_77 Depth=1
    xorl	%edx, %edx
.LBB2_82:                               # %next.61.i264
                                        #   in Loop: Header=BB2_77 Depth=1
    movl	$1, %eax
    cmpq	$7, %rcx
    ja	.LBB2_100
# %bb.83:                               # %next.72.i269
                                        #   in Loop: Header=BB2_77 Depth=1
    cmpb	$0, 320(%r15,%rcx,4)
    je	.LBB2_100
# %bb.84:                               # %next.469
                                        #   in Loop: Header=BB2_77 Depth=1
    leaq	(%r15,%rcx,4), %rax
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
    movq	264(%rsp), %rax
    movdqu	%xmm0, 8200(%rax)
    movq	%r12, %rcx
    movq	%rbx, %rdx
    movq	48(%rsp), %r8                   # 8-byte Reload
    movq	%rsi, %r9
    callq	asmx_render
    movq	%rax, %r12
    addq	$2, %r14
    jmp	.LBB2_76
.LBB2_87:                               # %next.291
    leaq	-3(%r13), %rcx
    cmpq	$-2, %rcx
    jb	.LBB2_44
# %bb.88:                               # %bb.alias_parameter.preheader
    testq	%rdi, %rdi
    je	.LBB2_99
# %bb.89:                               # %next.391.lr.ph
    addq	$24, 56(%rsp)                   # 8-byte Folded Spill
    xorl	%esi, %esi
    jmp	.LBB2_93
.LBB2_90:                               # %bb.next_float
                                        #   in Loop: Header=BB2_93 Depth=1
    movq	%rax, %r12
.LBB2_91:                               # %bb.next_float
                                        #   in Loop: Header=BB2_93 Depth=1
    incq	%rsi
.LBB2_92:                               # %bb.next_alias
                                        #   in Loop: Header=BB2_93 Depth=1
    incq	%r14
    movq	%r14, 56(%rsp)                  # 8-byte Spill
    decq	%rdi
    je	.LBB2_99
.LBB2_93:                               # %next.391
                                        # =>This Inner Loop Header: Depth=1
    movq	56(%rsp), %r14                  # 8-byte Reload
    movzbl	(%r14), %eax
    cmpb	$4, %al
    jb	.LBB2_92
# %bb.94:                               # %next.400
                                        #   in Loop: Header=BB2_93 Depth=1
    cmpq	$2, 80(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_97
# %bb.95:                               # %bb.arm_alias
                                        #   in Loop: Header=BB2_93 Depth=1
    cmpb	$7, %al
    jb	.LBB2_91
# %bb.96:                               # %next.426
                                        #   in Loop: Header=BB2_93 Depth=1
    movq	%rsi, %rcx
    callq	asmx_arm_fp_name
    movl	$1, %r9d
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    callq	asmx_arm_vector_low
    jmp	.LBB2_90
.LBB2_97:                               # %next.402
                                        #   in Loop: Header=BB2_93 Depth=1
    cmpb	$4, %al
    je	.LBB2_91
# %bb.98:                               # %next.406
                                        #   in Loop: Header=BB2_93 Depth=1
    xorl	%ecx, %ecx
    cmpb	$7, %al
    setae	%cl
    leaq	1(,%rcx,2), %rbx
    movq	%rsi, %rcx
    callq	asmx_x86_packed_name
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %r8
    movq	%rbx, %r9
    callq	asmx_x86_sync_low
    jmp	.LBB2_90
.LBB2_99:                               # %bb.emit
    movq	264(%rsp), %rcx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
.LBB2_100:                              # %common.ret
    movaps	128(%rsp), %xmm6                # 16-byte Reload
    .seh_startepilogue
    addq	$152, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	native_rv32_pair;
    .scl	2;
    .type	32;
    .endef
    .globl	native_rv32_pair                # -- Begin function native_rv32_pair
    .p2align	4
native_rv32_pair:                       # @native_rv32_pair
# %bb.0:                                # %entry
    leaq	(%rcx,%rcx,4), %rax
    leaq	native_rv32_pair_names(%rip), %rcx
    leaq	(%rcx,%rax,2), %rax
    retq
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_arguments                # @native_arguments
native_arguments:
    .asciz	"rdi\000rsi\000rdx\000rcx\000r8\000\000r9\000\000\000\000\000\000\000\000\000\000x0\000\000x1\000\000x2\000\000x3\000\000x4\000\000x5\000\000x6\000\000x7\000\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r0\000\000r1\000\000r2\000\000r3\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r3\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r2\000\000r3\000\000r4\000\000r5\000\000r6\000\000\000\000\000\000\000\000\000\000\000\000\000\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000ia0\000ia1\000ia2\000ia3\000ia4\000ia5\000ia6\000ia7\000x10\000x11\000x12\000x13\000x14\000x15\000x16\000x17\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11\000r4\000\000r5\000\000r6\000\000r7\000\000r8\000\000r9\000\000r10\000r11"

    .globl	native_open                     # @native_open
native_open:
    .asciz	".func #s("

    .globl	native_o32_parameters           # @native_o32_parameters
native_o32_parameters:
    .asciz	"r4\000\000r5\000\000r6\000\000r7\000"

    .globl	native_out_parameters           # @native_out_parameters
native_out_parameters:
    .asciz	"o0\000\000o1\000\000o2\000\000o3\000\000o4\000\000o5\000"

    .globl	native_rv32_pair_names          # @native_rv32_pair_names
native_rv32_pair_names:
    .asciz	"rv_pair_0\000rv_pair_1\000rv_pair_2\000rv_pair_3\000rv_pair_4\000rv_pair_5\000rv_pair_6\000rv_pair_7"

    .globl	native_rv32_split               # @native_rv32_split
native_rv32_split:
    .asciz	"    mov32 #b, #s\n    lshr #c, #s, 32\n"

    .globl	native_separator                # @native_separator
native_separator:
    .asciz	", "

    .globl	native_parameter                # @native_parameter
native_parameter:
    .asciz	"#s"

    .globl	native_typed_parameter          # @native_typed_parameter
native_typed_parameter:
    .asciz	"#b:#s"

    .globl	native_result                   # @native_result
native_result:
    .asciz	") -> #s\n"

    .globl	native_close                    # @native_close
native_close:
    .asciz	")\n"

    .globl	native_narrow                   # @native_narrow
native_narrow:
    .asciz	"    mov32 #s, #s\n"

    .globl	native_sign_extend              # @native_sign_extend
native_sign_extend:
    .asciz	"    mov32s #s, #s\n"

