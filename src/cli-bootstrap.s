    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_cli_lookup                 # -- Begin function asmx_cli_lookup
    .type	asmx_cli_lookup,@function
asmx_cli_lookup:                        # @asmx_cli_lookup
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    movq	cli_extern@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$100, %r14d
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.1:                                # %next.8
    movq	cli_extern_data@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$101, %r14d
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.2:                                # %next.16
    movq	cli_indirect@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$102, %r14d
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.3:                                # %next.29.preheader
    movq	cli_options@GOTPCREL(%rip), %r15
    xorl	%r14d, %r14d
    .p2align	4
.LBB0_4:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.5:                                # %next.36
                                        #   in Loop: Header=BB0_4 Depth=1
    cmpb	$0, 24(%r15)
    leaq	24(%r15), %r15
    jne	.LBB0_4
    jmp	.LBB0_6
.LBB0_7:                                # %bb.found
    movzbl	16(%r15), %r14d
.LBB0_6:                                # %common.ret
    movq	%r14, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_cli_lookup, .Lfunc_end0-asmx_cli_lookup
    .cfi_endproc
                                        # -- End function
    .globl	asmx_cli_architecture           # -- Begin function asmx_cli_architecture
    .type	asmx_cli_architecture,@function
asmx_cli_architecture:                  # @asmx_cli_architecture
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %r14
    movq	cli_architectures@GOTPCREL(%rip), %r15
    xorl	%ebx, %ebx
    .p2align	4
.LBB1_1:                                # %next.52
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.59
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%rbx
    cmpb	$0, 16(%r15)
    leaq	16(%r15), %r15
    jne	.LBB1_1
# %bb.3:
    movq	$-1, %rbx
.LBB1_4:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_cli_architecture, .Lfunc_end1-asmx_cli_architecture
    .cfi_endproc
                                        # -- End function
    .globl	asmx_native_triple              # -- Begin function asmx_native_triple
    .type	asmx_native_triple,@function
asmx_native_triple:                     # @asmx_native_triple
# %bb.0:                                # %entry
    leaq	-1(%rdi), %rax
    cmpq	$15, %rax
    ja	.LBB2_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_target_triple(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
.LBB2_1:
    xorl	%eax, %eax
    retq
.Lfunc_end2:
    .size	asmx_native_triple, .Lfunc_end2-asmx_native_triple
                                        # -- End function
    .globl	asmx_target_triple              # -- Begin function asmx_target_triple
    .type	asmx_target_triple,@function
asmx_target_triple:                     # @asmx_target_triple
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdi, %rbx
    movq	cli_architectures@GOTPCREL(%rip), %r14
    movq	$-1, %r15
    .p2align	4
.LBB3_1:                                # %next.52.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_3
# %bb.2:                                # %next.59.i
                                        #   in Loop: Header=BB3_1 Depth=1
    incq	%r15
    cmpb	$0, 16(%r14)
    leaq	16(%r14), %r14
    jne	.LBB3_1
    jmp	.LBB3_5
.LBB3_3:                                # %asmx_cli_architecture.exit
    cmpq	$15, %r15
    ja	.LBB3_5
# %bb.4:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_target_triple(%rip), %rax
    movq	(%rax,%r15,8), %rbx
.LBB3_5:                                # %asmx_native_triple.exit
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	asmx_target_triple, .Lfunc_end3-asmx_target_triple
    .cfi_endproc
                                        # -- End function
    .globl	cli_has_prefix                  # -- Begin function cli_has_prefix
    .type	cli_has_prefix,@function
cli_has_prefix:                         # @cli_has_prefix
# %bb.0:                                # %entry
    movzbl	(%rsi), %ecx
    movl	$1, %eax
    testb	%cl, %cl
    je	.LBB4_5
# %bb.1:                                # %next.136.preheader
    incq	%rsi
    .p2align	4
.LBB4_2:                                # %next.136
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%cl, (%rdi)
    jne	.LBB4_3
# %bb.4:                                # %next.143
                                        #   in Loop: Header=BB4_2 Depth=1
    incq	%rdi
    movzbl	(%rsi), %ecx
    incq	%rsi
    testb	%cl, %cl
    jne	.LBB4_2
.LBB4_5:                                # %common.ret
    retq
.LBB4_3:
    xorl	%eax, %eax
    retq
.Lfunc_end4:
    .size	cli_has_prefix, .Lfunc_end4-cli_has_prefix
                                        # -- End function
    .globl	asmx_target_class               # -- Begin function asmx_target_class
    .type	asmx_target_class,@function
asmx_target_class:                      # @asmx_target_class
# %bb.0:                                # %entry
    movq	prefix_powerpc@GOTPCREL(%rip), %rax
    incq	%rax
    movb	$112, %dl
    movq	%rdi, %rcx
    .p2align	4
.LBB5_1:                                # %next.136.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	.LBB5_2
# %bb.9:                                # %next.143.i
                                        #   in Loop: Header=BB5_1 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB5_1
# %bb.10:
    movl	$1, %eax
    retq
.LBB5_2:                                # %next.136.i10.preheader
    movq	prefix_mips64@GOTPCREL(%rip), %rax
    incq	%rax
    movb	$109, %dl
    movq	%rdi, %rcx
    .p2align	4
.LBB5_3:                                # %next.136.i10
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	.LBB5_4
# %bb.11:                               # %next.143.i19
                                        #   in Loop: Header=BB5_3 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB5_3
# %bb.12:
    movl	$2, %eax
    retq
.LBB5_4:                                # %next.136.i27.preheader
    movq	prefix_thumb@GOTPCREL(%rip), %rax
    incq	%rax
    movb	$116, %dl
    movq	%rdi, %rcx
    .p2align	4
.LBB5_5:                                # %next.136.i27
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	.LBB5_6
# %bb.13:                               # %next.143.i36
                                        #   in Loop: Header=BB5_5 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB5_5
# %bb.14:
    movl	$3, %eax
    retq
.LBB5_6:                                # %next.136.i44.preheader
    movq	prefix_sparc@GOTPCREL(%rip), %rax
    incq	%rax
    movb	$115, %cl
    .p2align	4
.LBB5_7:                                # %next.136.i44
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%cl, (%rdi)
    jne	.LBB5_8
# %bb.15:                               # %next.143.i53
                                        #   in Loop: Header=BB5_7 Depth=1
    incq	%rdi
    movzbl	(%rax), %ecx
    incq	%rax
    testb	%cl, %cl
    jne	.LBB5_7
# %bb.16:
    movl	$4, %eax
    retq
.LBB5_8:
    xorl	%eax, %eax
    retq
.Lfunc_end5:
    .size	asmx_target_class, .Lfunc_end5-asmx_target_class
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_cli
.LCPI6_0:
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
    .globl	asmx_cli
    .type	asmx_cli,@function
asmx_cli:                               # @asmx_cli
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
    subq	$40, %rsp
    .cfi_def_cfa_offset 96
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r14
    movl	%edi, %ebp
    movq	cli_clang_default@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
    movdqa	%xmm0, %xmm1
    psrlq	$32, %xmm1
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movdqa	%xmm0, %xmm1
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI6_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm2
    andpd	%xmm4, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 16(%rdx)
    movq	cli_emit_default@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
    movdqa	%xmm0, %xmm1
    psrlq	$32, %xmm1
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    movdqa	%xmm0, %xmm1
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm4, %xmm2
    andpd	%xmm4, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%xmm0, 56(%rdx)
    cmpl	$2, %edi
    movq	%rsi, (%rsp)                    # 8-byte Spill
    jne	.LBB6_4
# %bb.1:                                # %next.204
    movq	%rsi, %rdi
    movq	%r14, %rsi
    movq	%r14, %rdx
    movq	%r8, %r15
    movq	%r8, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r13
    movq	cli_help@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    callq	asmx_streq@PLT
    movl	$2, %ebx
    testq	%rax, %rax
    jne	.LBB6_55
# %bb.2:                                # %next.221
    movq	cli_help_short@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB6_55
# %bb.3:                                # %next.229
    movq	cli_version@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$3, %ebx
    testq	%rax, %rax
    jne	.LBB6_55
    jmp	.LBB6_5
.LBB6_4:                                # %bb.argument.preheader
    movq	%r8, %r15
    movl	$1, %ebx
    jb	.LBB6_55
.LBB6_5:                                # %next.242.lr.ph
    movl	%ebp, %eax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	8(%rsp), %rbx                   # 8-byte Reload
    leaq	64(%rbx), %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movl	$1, %r12d
    movq	(%rsp), %r13                    # 8-byte Reload
    .p2align	4
.LBB6_6:                                # %next.242
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_16 Depth 2
                                        #     Child Loop BB6_30 Depth 2
                                        #     Child Loop BB6_27 Depth 2
                                        #     Child Loop BB6_43 Depth 2
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
    cmpb	$45, (%rax)
    jne	.LBB6_10
# %bb.7:                                # %next.260
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	cli_stop@GOTPCREL(%rip), %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_14
# %bb.8:                                # %bb.last_input
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	2(%r12), %rax
    cmpq	16(%rsp), %rax                  # 8-byte Folded Reload
    jne	.LBB6_54
# %bb.9:                                # %next.429
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %rbp
.LBB6_10:                               # %bb.input
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$0, (%rbx)
    jne	.LBB6_54
# %bb.11:                               # %next.445
                                        #   in Loop: Header=BB6_6 Depth=1
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rbx)
.LBB6_12:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    cmpq	16(%rsp), %r12                  # 8-byte Folded Reload
    jb	.LBB6_6
    jmp	.LBB6_13
.LBB6_14:                               # %next.268
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpb	$0, 1(%rbp)
    je	.LBB6_10
# %bb.15:                               # %bb.split.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %r13
    .p2align	4
.LBB6_16:                               # %bb.split
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%r13), %eax
    testl	%eax, %eax
    je	.LBB6_23
# %bb.17:                               # %bb.split
                                        #   in Loop: Header=BB6_16 Depth=2
    cmpl	$61, %eax
    je	.LBB6_19
# %bb.18:                               # %next.281
                                        #   in Loop: Header=BB6_16 Depth=2
    incq	%r13
    jmp	.LBB6_16
.LBB6_19:                               # %bb.attached
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$0, (%r13)
    movq	%rbp, %rdi
    movq	cli_extern@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$100, %edx
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.20:                               # %next.8.i
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    movq	cli_extern_data@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$101, %edx
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.21:                               # %next.16.i
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    movq	cli_indirect@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$102, %edx
    testq	%rax, %rax
    je	.LBB6_29
.LBB6_22:                               # %asmx_cli_lookup.exit.thread
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$61, (%r13)
    incq	%r13
    jmp	.LBB6_39
.LBB6_23:                               # %bb.separate
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    movq	cli_extern@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$100, %ecx
    testq	%rax, %rax
    movq	(%rsp), %r13                    # 8-byte Reload
    jne	.LBB6_36
# %bb.24:                               # %next.8.i90
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    movq	cli_extern_data@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$101, %ecx
    testq	%rax, %rax
    jne	.LBB6_36
# %bb.25:                               # %next.16.i93
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rdi
    movq	cli_indirect@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movl	$102, %ecx
    testq	%rax, %rax
    jne	.LBB6_36
# %bb.26:                               # %next.29.i96.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	cli_options@GOTPCREL(%rip), %rbx
.LBB6_27:                               # %next.29.i96
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB6_35
# %bb.28:                               # %next.36.i106
                                        #   in Loop: Header=BB6_27 Depth=2
    cmpb	$0, 24(%rbx)
    leaq	24(%rbx), %rbx
    movl	$0, %ecx
    jne	.LBB6_27
    jmp	.LBB6_36
.LBB6_29:                               # %next.29.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	cli_options@GOTPCREL(%rip), %rbx
.LBB6_30:                               # %next.29.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB6_33
# %bb.31:                               # %next.36.i
                                        #   in Loop: Header=BB6_30 Depth=2
    cmpb	$0, 24(%rbx)
    leaq	24(%rbx), %rbx
    jne	.LBB6_30
    jmp	.LBB6_32
.LBB6_33:                               # %asmx_cli_lookup.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%rbx), %edx
    movb	$61, (%r13)
    testq	%rdx, %rdx
    je	.LBB6_54
# %bb.34:                               #   in Loop: Header=BB6_6 Depth=1
    incq	%r13
    jmp	.LBB6_39
.LBB6_35:                               # %bb.found.i100
                                        #   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%rbx), %ecx
.LBB6_36:                               # %asmx_cli_lookup.exit112
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r12
    cmpq	16(%rsp), %r12                  # 8-byte Folded Reload
    jae	.LBB6_54
# %bb.37:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rcx, %rbp
    movq	%r12, %rsi
    imulq	%r14, %rsi
    movq	%r13, %rdi
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_elf_word@PLT
    cmpb	$45, (%rax)
    je	.LBB6_54
# %bb.38:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rax, %r13
    xorl  %ebx, %ebx
    movq	%rbp, %rdx
    testq	%rbp, %rbp
    je	.LBB6_55
.LBB6_39:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	-96(%rdx), %rax
    cmpq	$6, %rax
    ja	.LBB6_41
# %bb.40:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	.LJTI6_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB6_56:                               # %bb.source_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    xorl	%esi, %esi
    cmpl	$100, %edx
    sete	%sil
    movq	%r13, %rdi
    callq	asmx_native_signature_cli@PLT
    jmp	.LBB6_59
.LBB6_41:                               # %next.350
                                        #   in Loop: Header=BB6_6 Depth=1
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movq	%xmm0, (%rdx,%rbx)
    movq	(%rsp), %r13                    # 8-byte Reload
    jmp	.LBB6_12
.LBB6_42:                               # %next.52.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    xorl	%r15d, %r15d
    movq	cli_architectures@GOTPCREL(%rip), %rbp
    .p2align	4
.LBB6_43:                               # %next.52.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB6_50
# %bb.44:                               # %next.59.i
                                        #   in Loop: Header=BB6_43 Depth=2
    decq	%r15
    cmpb	$0, 16(%rbp)
    leaq	16(%rbp), %rbp
    movl	$0, %ebx
    jne	.LBB6_43
    jmp	.LBB6_55
.LBB6_45:                               # %bb.source_arity
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    movq	32(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_54
# %bb.46:                               # %next.373
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$8, (%rbx)
    ja	.LBB6_54
# %bb.47:                               # %next.379
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movb	$1, 73(%rbx)
    movq	(%rsp), %r13                    # 8-byte Reload
    jmp	.LBB6_12
.LBB6_58:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    callq	asmx_native_external_data_cli@PLT
    jmp	.LBB6_59
.LBB6_57:                               # %bb.indirect_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r13, %rdi
    callq	asmx_native_indirect_cli@PLT
.LBB6_59:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    testl	%eax, %eax
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movq	(%rsp), %r13                    # 8-byte Reload
    je	.LBB6_12
    jmp	.LBB6_54
.LBB6_48:                               # %bb.os_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	cli_system@GOTPCREL(%rip), %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_52
# %bb.49:                               # %bb.system_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movb	$0, 74(%rbx)
    movq	(%rsp), %r13                    # 8-byte Reload
    jmp	.LBB6_12
.LBB6_50:                               # %asmx_cli_architecture.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$1, %r15
    je	.LBB6_54
# %bb.51:                               # %next.361
                                        #   in Loop: Header=BB6_6 Depth=1
    negb	%r15b
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movb	%r15b, 72(%rbx)
    movq	24(%rsp), %r15                  # 8-byte Reload
    movq	(%rsp), %r13                    # 8-byte Reload
    jmp	.LBB6_12
.LBB6_52:                               # %next.408
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	cli_external@GOTPCREL(%rip), %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB6_54
# %bb.53:                               # %next.416
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movb	$1, 74(%rbx)
    movq	(%rsp), %r13                    # 8-byte Reload
    jmp	.LBB6_12
.LBB6_13:
    movl	$1, %ebx
    jmp	.LBB6_55
.LBB6_32:                               # %asmx_cli_lookup.exit.thread117
    movb	$61, (%r13)
.LBB6_54:
    xorl	%ebx, %ebx
.LBB6_55:                               # %common.ret
    movq	%rbx, %rax
    addq	$40, %rsp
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
.Lfunc_end6:
    .size	asmx_cli, .Lfunc_end6-asmx_cli
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_42-.LJTI6_0
    .long	.LBB6_45-.LJTI6_0
    .long	.LBB6_56-.LJTI6_0
    .long	.LBB6_48-.LJTI6_0
    .long	.LBB6_56-.LJTI6_0
    .long	.LBB6_58-.LJTI6_0
    .long	.LBB6_57-.LJTI6_0
                                        # -- End function
    .type	cli_options,@object             # @cli_options
    .globl	cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	cli_options, 288

    .type	cli_architectures,@object       # @cli_architectures
    .globl	cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"
    .size	cli_architectures, 273

    .type	cli_help,@object                # @cli_help
    .globl	cli_help
cli_help:
    .asciz	"--help"
    .size	cli_help, 7

    .type	cli_help_short,@object          # @cli_help_short
    .globl	cli_help_short
cli_help_short:
    .asciz	"-h"
    .size	cli_help_short, 3

    .type	cli_version,@object             # @cli_version
    .globl	cli_version
cli_version:
    .asciz	"--version"
    .size	cli_version, 10

    .type	cli_stop,@object                # @cli_stop
    .globl	cli_stop
cli_stop:
    .asciz	"--"
    .size	cli_stop, 3

    .type	cli_clang_default,@object       # @cli_clang_default
    .globl	cli_clang_default
cli_clang_default:
    .asciz	"clang"
    .size	cli_clang_default, 6

    .type	cli_emit_default,@object        # @cli_emit_default
    .globl	cli_emit_default
cli_emit_default:
    .asciz	"asm"
    .size	cli_emit_default, 4

    .type	cli_system,@object              # @cli_system
    .globl	cli_system
cli_system:
    .asciz	"system"
    .size	cli_system, 7

    .type	cli_external,@object            # @cli_external
    .globl	cli_external
cli_external:
    .asciz	"external"
    .size	cli_external, 9

    .type	cli_extern,@object              # @cli_extern
    .globl	cli_extern
cli_extern:
    .asciz	"--extern"
    .size	cli_extern, 9

    .type	cli_extern_data,@object         # @cli_extern_data
    .globl	cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"
    .size	cli_extern_data, 14

    .type	cli_indirect,@object            # @cli_indirect
    .globl	cli_indirect
cli_indirect:
    .asciz	"--indirect"
    .size	cli_indirect, 11

    .type	triple_x86_64,@object           # @triple_x86_64
    .globl	triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"
    .size	triple_x86_64, 17

    .type	triple_aarch64,@object          # @triple_aarch64
    .globl	triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"
    .size	triple_aarch64, 18

    .type	triple_riscv64,@object          # @triple_riscv64
    .globl	triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"
    .size	triple_riscv64, 18

    .type	triple_armv7,@object            # @triple_armv7
    .globl	triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"
    .size	triple_armv7, 22

    .type	triple_thumbv7,@object          # @triple_thumbv7
    .globl	triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"
    .size	triple_thumbv7, 24

    .type	triple_powerpc64le,@object      # @triple_powerpc64le
    .globl	triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"
    .size	triple_powerpc64le, 22

    .type	triple_powerpc64,@object        # @triple_powerpc64
    .globl	triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"
    .size	triple_powerpc64, 20

    .type	triple_s390x,@object            # @triple_s390x
    .globl	triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"
    .size	triple_s390x, 16

    .type	triple_loongarch64,@object      # @triple_loongarch64
    .globl	triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"
    .size	triple_loongarch64, 22

    .type	triple_i386,@object             # @triple_i386
    .globl	triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"
    .size	triple_i386, 15

    .type	triple_riscv32,@object          # @triple_riscv32
    .globl	triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"
    .size	triple_riscv32, 18

    .type	triple_mips64,@object           # @triple_mips64
    .globl	triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"
    .size	triple_mips64, 22

    .type	triple_mips64el,@object         # @triple_mips64el
    .globl	triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"
    .size	triple_mips64el, 24

    .type	triple_mips,@object             # @triple_mips
    .globl	triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"
    .size	triple_mips, 15

    .type	triple_mipsel,@object           # @triple_mipsel
    .globl	triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"
    .size	triple_mipsel, 17

    .type	triple_sparc,@object            # @triple_sparc
    .globl	triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"
    .size	triple_sparc, 18

    .type	prefix_powerpc,@object          # @prefix_powerpc
    .globl	prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"
    .size	prefix_powerpc, 10

    .type	prefix_mips64,@object           # @prefix_mips64
    .globl	prefix_mips64
prefix_mips64:
    .asciz	"mips64"
    .size	prefix_mips64, 7

    .type	prefix_thumb,@object            # @prefix_thumb
    .globl	prefix_thumb
prefix_thumb:
    .asciz	"thumb"
    .size	prefix_thumb, 6

    .type	prefix_sparc,@object            # @prefix_sparc
    .globl	prefix_sparc
prefix_sparc:
    .asciz	"sparc"
    .size	prefix_sparc, 6

    .type	.Lswitch.table.asmx_target_triple,@object # @switch.table.asmx_target_triple
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_target_triple:
    .quad	triple_x86_64
    .quad	triple_aarch64
    .quad	triple_riscv64
    .quad	triple_armv7
    .quad	triple_thumbv7
    .quad	triple_powerpc64le
    .quad	triple_powerpc64
    .quad	triple_s390x
    .quad	triple_loongarch64
    .quad	triple_i386
    .quad	triple_riscv32
    .quad	triple_mips64
    .quad	triple_mips64el
    .quad	triple_mips
    .quad	triple_mipsel
    .quad	triple_sparc
    .size	.Lswitch.table.asmx_target_triple, 128

    .section	".note.GNU-stack","",@progbits
