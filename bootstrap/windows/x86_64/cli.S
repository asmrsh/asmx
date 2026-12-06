    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_cli_lookup;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_cli_lookup                 # -- Begin function asmx_cli_lookup
    .p2align	4
asmx_cli_lookup:                        # @asmx_cli_lookup
.seh_proc asmx_cli_lookup
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	cli_extern(%rip), %rdx
    callq	asmx_streq
    movl	$100, %edi
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.1:                                # %next.8
    leaq	cli_extern_data(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$101, %edi
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.2:                                # %next.16
    leaq	cli_indirect(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$102, %edi
    testq	%rax, %rax
    jne	.LBB0_6
# %bb.3:                                # %next.29.preheader
    leaq	cli_options(%rip), %rbx
    xorl	%edi, %edi
    .p2align	4
.LBB0_4:                                # %next.29
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_7
# %bb.5:                                # %next.36
                                        #   in Loop: Header=BB0_4 Depth=1
    cmpb	$0, 24(%rbx)
    leaq	24(%rbx), %rbx
    jne	.LBB0_4
    jmp	.LBB0_6
.LBB0_7:                                # %bb.found
    movzbl	16(%rbx), %edi
.LBB0_6:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_cli_architecture;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_cli_architecture           # -- Begin function asmx_cli_architecture
    .p2align	4
asmx_cli_architecture:                  # @asmx_cli_architecture
.seh_proc asmx_cli_architecture
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rdi
    leaq	cli_architectures(%rip), %rbx
    xorl	%esi, %esi
    .p2align	4
.LBB1_1:                                # %next.52
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.59
                                        #   in Loop: Header=BB1_1 Depth=1
    incq	%rsi
    cmpb	$0, 16(%rbx)
    leaq	16(%rbx), %rbx
    jne	.LBB1_1
# %bb.3:
    movq	$-1, %rsi
.LBB1_4:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_native_triple;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_native_triple              # -- Begin function asmx_native_triple
    .p2align	4
asmx_native_triple:                     # @asmx_native_triple
# %bb.0:                                # %entry
    leaq	-1(%rcx), %rax
    cmpq	$15, %rax
    ja	.LBB2_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_target_triple(%rip), %rax
    movq	-8(%rax,%rcx,8), %rax
    retq
.LBB2_1:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_target_triple;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_target_triple              # -- Begin function asmx_target_triple
    .p2align	4
asmx_target_triple:                     # @asmx_target_triple
.seh_proc asmx_target_triple
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    leaq	cli_architectures(%rip), %rdi
    movq	$-1, %rbx
    .p2align	4
.LBB3_1:                                # %next.52.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_3
# %bb.2:                                # %next.59.i
                                        #   in Loop: Header=BB3_1 Depth=1
    incq	%rbx
    cmpb	$0, 16(%rdi)
    leaq	16(%rdi), %rdi
    jne	.LBB3_1
    jmp	.LBB3_5
.LBB3_3:                                # %asmx_cli_architecture.exit
    cmpq	$15, %rbx
    ja	.LBB3_5
# %bb.4:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_target_triple(%rip), %rax
    movq	(%rax,%rbx,8), %rsi
.LBB3_5:                                # %asmx_native_triple.exit
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	cli_has_prefix;
    .scl	2;
    .type	32;
    .endef
    .globl	cli_has_prefix                  # -- Begin function cli_has_prefix
    .p2align	4
cli_has_prefix:                         # @cli_has_prefix
# %bb.0:                                # %entry
    movzbl	(%rdx), %r8d
    movl	$1, %eax
    testb	%r8b, %r8b
    je	.LBB4_5
# %bb.1:                                # %next.136.preheader
    incq	%rdx
    .p2align	4
.LBB4_2:                                # %next.136
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%r8b, (%rcx)
    jne	.LBB4_3
# %bb.4:                                # %next.143
                                        #   in Loop: Header=BB4_2 Depth=1
    incq	%rcx
    movzbl	(%rdx), %r8d
    incq	%rdx
    testb	%r8b, %r8b
    jne	.LBB4_2
.LBB4_5:                                # %common.ret
    retq
.LBB4_3:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_target_class;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_target_class               # -- Begin function asmx_target_class
    .p2align	4
asmx_target_class:                      # @asmx_target_class
# %bb.0:                                # %entry
    movb	$112, %r8b
    leaq	prefix_powerpc+1(%rip), %rax
    movq	%rcx, %rdx
    .p2align	4
.LBB5_1:                                # %next.136.i
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%r8b, (%rdx)
    jne	.LBB5_2
# %bb.9:                                # %next.143.i
                                        #   in Loop: Header=BB5_1 Depth=1
    incq	%rdx
    movzbl	(%rax), %r8d
    incq	%rax
    testb	%r8b, %r8b
    jne	.LBB5_1
# %bb.10:
    movl	$1, %eax
    retq
.LBB5_2:                                # %next.136.i10.preheader
    movb	$109, %r8b
    leaq	prefix_mips64+1(%rip), %rax
    movq	%rcx, %rdx
    .p2align	4
.LBB5_3:                                # %next.136.i10
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%r8b, (%rdx)
    jne	.LBB5_4
# %bb.11:                               # %next.143.i19
                                        #   in Loop: Header=BB5_3 Depth=1
    incq	%rdx
    movzbl	(%rax), %r8d
    incq	%rax
    testb	%r8b, %r8b
    jne	.LBB5_3
# %bb.12:
    movl	$2, %eax
    retq
.LBB5_4:                                # %next.136.i27.preheader
    movb	$116, %r8b
    leaq	prefix_thumb+1(%rip), %rax
    movq	%rcx, %rdx
    .p2align	4
.LBB5_5:                                # %next.136.i27
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%r8b, (%rdx)
    jne	.LBB5_6
# %bb.13:                               # %next.143.i36
                                        #   in Loop: Header=BB5_5 Depth=1
    incq	%rdx
    movzbl	(%rax), %r8d
    incq	%rax
    testb	%r8b, %r8b
    jne	.LBB5_5
# %bb.14:
    movl	$3, %eax
    retq
.LBB5_6:                                # %next.136.i44.preheader
    movb	$115, %dl
    leaq	prefix_sparc+1(%rip), %rax
    .p2align	4
.LBB5_7:                                # %next.136.i44
                                        # =>This Inner Loop Header: Depth=1
    cmpb	%dl, (%rcx)
    jne	.LBB5_8
# %bb.15:                               # %next.143.i53
                                        #   in Loop: Header=BB5_7 Depth=1
    incq	%rcx
    movzbl	(%rax), %edx
    incq	%rax
    testb	%dl, %dl
    jne	.LBB5_7
# %bb.16:
    movl	$4, %eax
    retq
.LBB5_8:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_cli;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_cli:                               # @asmx_cli
.seh_proc asmx_cli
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movl	%ecx, %ebp
    movq	176(%rsp), %r14
    leaq	cli_clang_default(%rip), %rax
    movq	%rax, %xmm0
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
    movapd	.LCPI6_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 16(%r8)
    leaq	cli_emit_default(%rip), %rax
    movq	%rax, %xmm0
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 56(%r8)
    cmpl	$2, %ecx
    jne	.LBB6_4
# %bb.1:                                # %next.204
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	%rax, %r15
    leaq	cli_help(%rip), %rdx
    movq	%rax, %rcx
    callq	asmx_streq
    movl	$2, %r13d
    testq	%rax, %rax
    jne	.LBB6_57
# %bb.2:                                # %next.221
    movq	%r14, %r12
    leaq	cli_help_short(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_57
# %bb.3:                                # %next.229
    leaq	cli_version(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$3, %r13d
    testq	%rax, %rax
    jne	.LBB6_57
    jmp	.LBB6_5
.LBB6_4:                                # %bb.argument.preheader
    movq	%r14, %r12
    movl	$1, %r13d
    jb	.LBB6_57
.LBB6_5:                                # %next.242.lr.ph
    movl	%ebp, %r13d
    movl	$1, %r14d
    leaq	cli_stop(%rip), %rax
    movq	%r12, %r15
    movq	%rax, %r12
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    .p2align	4
.LBB6_6:                                # %next.242
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_16 Depth 2
                                        #     Child Loop BB6_30 Depth 2
                                        #     Child Loop BB6_27 Depth 2
                                        #     Child Loop BB6_43 Depth 2
    movq	%r14, %rdx
    imulq	%rsi, %rdx
    movq	%rbx, %rcx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_elf_word
    movq	%rax, %rbp
    cmpb	$45, (%rax)
    jne	.LBB6_10
# %bb.7:                                # %next.260
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r12, %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_14
# %bb.8:                                # %bb.last_input
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	2(%r14), %rax
    cmpq	%r13, %rax
    jne	.LBB6_56
# %bb.9:                                # %next.429
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r14
    movq	%r14, %rdx
    imulq	%rsi, %rdx
    movq	%rbx, %rcx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_elf_word
    movq	%rax, %rbp
.LBB6_10:                               # %bb.input
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$0, (%rdi)
    jne	.LBB6_56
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rdi)
.LBB6_12:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r14
    cmpq	%r13, %r14
    jb	.LBB6_6
    jmp	.LBB6_13
.LBB6_14:                               # %next.268
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpb	$0, 1(%rbp)
    je	.LBB6_10
# %bb.15:                               # %bb.split.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %r15
    .p2align	4
.LBB6_16:                               # %bb.split
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movzbl	(%r15), %eax
    testl	%eax, %eax
    je	.LBB6_23
# %bb.17:                               # %bb.split
                                        #   in Loop: Header=BB6_16 Depth=2
    cmpl	$61, %eax
    je	.LBB6_19
# %bb.18:                               # %next.281
                                        #   in Loop: Header=BB6_16 Depth=2
    incq	%r15
    jmp	.LBB6_16
.LBB6_19:                               # %bb.attached
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$0, (%r15)
    movq	%rbp, %rcx
    leaq	cli_extern(%rip), %rdx
    callq	asmx_streq
    movl	$100, %r12d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.20:                               # %next.8.i
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rcx
    leaq	cli_extern_data(%rip), %rdx
    callq	asmx_streq
    movl	$101, %r12d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.21:                               # %next.16.i
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rcx
    leaq	cli_indirect(%rip), %rdx
    callq	asmx_streq
    movl	$102, %r12d
    testq	%rax, %rax
    je	.LBB6_29
.LBB6_22:                               # %asmx_cli_lookup.exit.thread
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$61, (%r15)
    incq	%r15
    jmp	.LBB6_39
.LBB6_23:                               # %bb.separate
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rcx
    leaq	cli_extern(%rip), %rdx
    callq	asmx_streq
    movl	$100, %r12d
    testq	%rax, %rax
    jne	.LBB6_36
# %bb.24:                               # %next.8.i90
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rcx
    leaq	cli_extern_data(%rip), %rdx
    callq	asmx_streq
    movl	$101, %r12d
    testq	%rax, %rax
    jne	.LBB6_36
# %bb.25:                               # %next.16.i93
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rbp, %rcx
    leaq	cli_indirect(%rip), %rdx
    callq	asmx_streq
    movl	$102, %r12d
    testq	%rax, %rax
    jne	.LBB6_36
# %bb.26:                               # %next.29.i96.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	cli_options(%rip), %r15
.LBB6_27:                               # %next.29.i96
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_35
# %bb.28:                               # %next.36.i106
                                        #   in Loop: Header=BB6_27 Depth=2
    cmpb	$0, 24(%r15)
    leaq	24(%r15), %r15
    movl	$0, %r12d
    jne	.LBB6_27
    jmp	.LBB6_36
.LBB6_29:                               # %next.29.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	cli_options(%rip), %r13
.LBB6_30:                               # %next.29.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%rbp, %rcx
    movq	%r13, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_33
# %bb.31:                               # %next.36.i
                                        #   in Loop: Header=BB6_30 Depth=2
    cmpb	$0, 24(%r13)
    leaq	24(%r13), %r13
    jne	.LBB6_30
    jmp	.LBB6_32
.LBB6_33:                               # %asmx_cli_lookup.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%r13), %r12d
    movb	$61, (%r15)
    testq	%r12, %r12
    je	.LBB6_56
# %bb.34:                               #   in Loop: Header=BB6_6 Depth=1
    incq	%r15
    jmp	.LBB6_39
.LBB6_35:                               # %bb.found.i100
                                        #   in Loop: Header=BB6_6 Depth=1
    movzbl	16(%r15), %r12d
.LBB6_36:                               # %asmx_cli_lookup.exit112
                                        #   in Loop: Header=BB6_6 Depth=1
    incq	%r14
    cmpq	%r13, %r14
    jae	.LBB6_56
# %bb.37:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r14, %rdx
    imulq	%rsi, %rdx
    movq	%rbx, %rcx
    movq	%rsi, %r8
    movq	176(%rsp), %r9
    callq	asmx_elf_word
    cmpb	$45, (%rax)
    je	.LBB6_56
# %bb.38:                               # %next.302
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%rax, %r15
    movl	$0, %r13d
    testq	%r12, %r12
    je	.LBB6_57
.LBB6_39:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	-96(%r12), %rax
    cmpq	$6, %rax
    ja	.LBB6_41
# %bb.40:                               # %next.322
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	.LJTI6_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    movq	40(%rsp), %r13                  # 8-byte Reload
    jmpq	*%rax
.LBB6_58:                               # %bb.source_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    xorl	%edx, %edx
    cmpl	$100, %r12d
    sete	%dl
    movq	%r15, %rcx
    callq	asmx_native_signature_cli
    jmp	.LBB6_61
.LBB6_41:                               # %next.350
                                        #   in Loop: Header=BB6_6 Depth=1
    movd	%r15d, %xmm0
    movq	%r15, %xmm1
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
    movq	%xmm0, (%r12,%rdi)
    jmp	.LBB6_53
.LBB6_42:                               # %next.52.i.preheader
                                        #   in Loop: Header=BB6_6 Depth=1
    xorl	%r12d, %r12d
    leaq	cli_architectures(%rip), %rbp
    .p2align	4
.LBB6_43:                               # %next.52.i
                                        #   Parent Loop BB6_6 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    movq	%r15, %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB6_51
# %bb.44:                               # %next.59.i
                                        #   in Loop: Header=BB6_43 Depth=2
    decq	%r12
    cmpb	$0, 16(%rbp)
    leaq	16(%rbp), %rbp
    movl	$0, %r13d
    jne	.LBB6_43
    jmp	.LBB6_57
.LBB6_45:                               # %bb.source_arity
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r15, %rcx
    leaq	64(%rdi), %r15
    movq	%r15, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_56
# %bb.46:                               # %next.373
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$8, (%r15)
    ja	.LBB6_56
# %bb.47:                               # %next.379
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$1, 73(%rdi)
    jmp	.LBB6_50
.LBB6_60:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r15, %rcx
    callq	asmx_native_external_data_cli
    jmp	.LBB6_61
.LBB6_59:                               # %bb.indirect_signature
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	%r15, %rcx
    callq	asmx_native_indirect_cli
.LBB6_61:                               # %bb.source_data
                                        #   in Loop: Header=BB6_6 Depth=1
    testl	%eax, %eax
    movq	176(%rsp), %r15
    leaq	cli_stop(%rip), %r12
    je	.LBB6_12
    jmp	.LBB6_56
.LBB6_48:                               # %bb.os_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	cli_system(%rip), %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB6_54
# %bb.49:                               # %bb.system_runtime
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$0, 74(%rdi)
.LBB6_50:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	176(%rsp), %r15
    leaq	cli_stop(%rip), %r12
    jmp	.LBB6_12
.LBB6_51:                               # %asmx_cli_architecture.exit
                                        #   in Loop: Header=BB6_6 Depth=1
    cmpq	$1, %r12
    je	.LBB6_56
# %bb.52:                               # %next.361
                                        #   in Loop: Header=BB6_6 Depth=1
    negb	%r12b
    movb	%r12b, 72(%rdi)
.LBB6_53:                               # %bb.next
                                        #   in Loop: Header=BB6_6 Depth=1
    movq	176(%rsp), %r15
    movq	40(%rsp), %r13                  # 8-byte Reload
    leaq	cli_stop(%rip), %r12
    jmp	.LBB6_12
.LBB6_54:                               # %next.408
                                        #   in Loop: Header=BB6_6 Depth=1
    leaq	cli_external(%rip), %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    movq	176(%rsp), %r15
    leaq	cli_stop(%rip), %r12
    je	.LBB6_56
# %bb.55:                               # %next.416
                                        #   in Loop: Header=BB6_6 Depth=1
    movb	$1, 74(%rdi)
    jmp	.LBB6_12
.LBB6_13:
    movl	$1, %r13d
    jmp	.LBB6_57
.LBB6_32:                               # %asmx_cli_lookup.exit.thread117
    movb	$61, (%r15)
.LBB6_56:
    xorl	%r13d, %r13d
.LBB6_57:                               # %common.ret
    movq	%r13, %rax
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_42-.LJTI6_0
    .long	.LBB6_45-.LJTI6_0
    .long	.LBB6_58-.LJTI6_0
    .long	.LBB6_48-.LJTI6_0
    .long	.LBB6_58-.LJTI6_0
    .long	.LBB6_60-.LJTI6_0
    .long	.LBB6_59-.LJTI6_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	cli_options                     # @cli_options
cli_options:
    .asciz	"--target\000\000\000\000\000\000\000\000\b\000\000\000\000\000\000\000--clang\000\000\000\000\000\000\000\000\000\020\000\000\000\000\000\000\000--march\000\000\000\000\000\000\000\000\000\030\000\000\000\000\000\000\000--source-march\000\000 \000\000\000\000\000\000\000--os-sysroot\000\000\000\000(\000\000\000\000\000\000\000-o\000\000\000\000\000\000\000\000\000\000\000\000\000\0000\000\000\000\000\000\000\000--emit\000\000\000\000\000\000\000\000\000\0008\000\000\000\000\000\000\000--from\000\000\000\000\000\000\000\000\000\000`\000\000\000\000\000\000\000--args\000\000\000\000\000\000\000\000\000\000a\000\000\000\000\000\000\000--signature\000\000\000\000\000b\000\000\000\000\000\000\000--os-runtime\000\000\000\000c\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	cli_architectures               # @cli_architectures
cli_architectures:
    .asciz	"portable\000\000\000\000\000\000\000\000x86_64\000\000\000\000\000\000\000\000\000\000aarch64\000\000\000\000\000\000\000\000\000riscv64\000\000\000\000\000\000\000\000\000armv7\000\000\000\000\000\000\000\000\000\000\000thumbv7\000\000\000\000\000\000\000\000\000powerpc64le\000\000\000\000\000powerpc64\000\000\000\000\000\000\000s390x\000\000\000\000\000\000\000\000\000\000\000loongarch64\000\000\000\000\000i386\000\000\000\000\000\000\000\000\000\000\000\000riscv32\000\000\000\000\000\000\000\000\000mips64\000\000\000\000\000\000\000\000\000\000mips64el\000\000\000\000\000\000\000\000mips\000\000\000\000\000\000\000\000\000\000\000\000mipsel\000\000\000\000\000\000\000\000\000\000sparcv9\000\000\000\000\000\000\000\000\000"

    .globl	cli_help                        # @cli_help
cli_help:
    .asciz	"--help"

    .globl	cli_help_short                  # @cli_help_short
cli_help_short:
    .asciz	"-h"

    .globl	cli_version                     # @cli_version
cli_version:
    .asciz	"--version"

    .globl	cli_stop                        # @cli_stop
cli_stop:
    .asciz	"--"

    .globl	cli_clang_default               # @cli_clang_default
cli_clang_default:
    .asciz	"clang"

    .globl	cli_emit_default                # @cli_emit_default
cli_emit_default:
    .asciz	"asm"

    .globl	cli_system                      # @cli_system
cli_system:
    .asciz	"system"

    .globl	cli_external                    # @cli_external
cli_external:
    .asciz	"external"

    .globl	cli_extern                      # @cli_extern
cli_extern:
    .asciz	"--extern"

    .globl	cli_extern_data                 # @cli_extern_data
cli_extern_data:
    .asciz	"--extern-data"

    .globl	cli_indirect                    # @cli_indirect
cli_indirect:
    .asciz	"--indirect"

    .globl	triple_x86_64                   # @triple_x86_64
triple_x86_64:
    .asciz	"x86_64-linux-gnu"

    .globl	triple_aarch64                  # @triple_aarch64
triple_aarch64:
    .asciz	"aarch64-linux-gnu"

    .globl	triple_riscv64                  # @triple_riscv64
triple_riscv64:
    .asciz	"riscv64-linux-gnu"

    .globl	triple_armv7                    # @triple_armv7
triple_armv7:
    .asciz	"armv7-linux-gnueabihf"

    .globl	triple_thumbv7                  # @triple_thumbv7
triple_thumbv7:
    .asciz	"thumbv7-linux-gnueabihf"

    .globl	triple_powerpc64le              # @triple_powerpc64le
triple_powerpc64le:
    .asciz	"powerpc64le-linux-gnu"

    .globl	triple_powerpc64                # @triple_powerpc64
triple_powerpc64:
    .asciz	"powerpc64-linux-gnu"

    .globl	triple_s390x                    # @triple_s390x
triple_s390x:
    .asciz	"s390x-linux-gnu"

    .globl	triple_loongarch64              # @triple_loongarch64
triple_loongarch64:
    .asciz	"loongarch64-linux-gnu"

    .globl	triple_i386                     # @triple_i386
triple_i386:
    .asciz	"i386-linux-gnu"

    .globl	triple_riscv32                  # @triple_riscv32
triple_riscv32:
    .asciz	"riscv32-linux-gnu"

    .globl	triple_mips64                   # @triple_mips64
triple_mips64:
    .asciz	"mips64-linux-gnuabi64"

    .globl	triple_mips64el                 # @triple_mips64el
triple_mips64el:
    .asciz	"mips64el-linux-gnuabi64"

    .globl	triple_mips                     # @triple_mips
triple_mips:
    .asciz	"mips-linux-gnu"

    .globl	triple_mipsel                   # @triple_mipsel
triple_mipsel:
    .asciz	"mipsel-linux-gnu"

    .globl	triple_sparc                    # @triple_sparc
triple_sparc:
    .asciz	"sparcv9-linux-gnu"

    .globl	prefix_powerpc                  # @prefix_powerpc
prefix_powerpc:
    .asciz	"powerpc64"

    .globl	prefix_mips64                   # @prefix_mips64
prefix_mips64:
    .asciz	"mips64"

    .globl	prefix_thumb                    # @prefix_thumb
prefix_thumb:
    .asciz	"thumb"

    .globl	prefix_sparc                    # @prefix_sparc
prefix_sparc:
    .asciz	"sparc"

    .p2align	3, 0x0                          # @switch.table.asmx_target_triple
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

