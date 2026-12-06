    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	native_reloc_target;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_reloc_target
.LCPI0_0:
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
    .globl	native_reloc_target
    .p2align	4
native_reloc_target:                    # @native_reloc_target
.seh_proc native_reloc_target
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	136(%rcx), %rax
    movq	8(%rax), %r14
    movl	$1, %eax
    testq	%r14, %r14
    je	.LBB0_13
# %bb.1:                                # %next.8
    movq	%r8, %rbx
    movq	%rdx, %rdi
    movq	%rcx, %rsi
    leaq	reloc_x32(%rip), %rdx
    movq	%r14, %rcx
    callq	strstr
    testq	%rax, %rax
    jne	.LBB0_14
# %bb.2:                                # %next.18
    leaq	reloc_ilp32(%rip), %rdx
    movq	%r14, %rcx
    callq	strstr
    testq	%rax, %rax
    je	.LBB0_3
.LBB0_14:                               # %bb.incompatible
    testq	%rbx, %rbx
    leaq	reloc_wrong_target32_le(%rip), %rax
    leaq	reloc_wrong_target32_be(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	reloc_wrong_target(%rip), %rax
    leaq	reloc_wrong_target_be(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpq	$8, %rdi
    cmovneq	%rcx, %rdx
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 152(%rsi)
.LBB0_12:
    xorl	%eax, %eax
.LBB0_13:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB0_3:                                # %next.26
    testq	%rbx, %rbx
    leaq	reloc_targets32_le(%rip), %rax
    leaq	reloc_targets32_be(%rip), %rcx
    cmoveq	%rax, %rcx
    leaq	reloc_targets64_le(%rip), %rax
    leaq	reloc_targets64_be(%rip), %r13
    cmoveq	%rax, %r13
    cmpq	$8, %rdi
    cmovneq	%rcx, %r13
    cmpb	$0, (%r13)
    je	.LBB0_9
# %bb.4:                                # %next.46.preheader
    movq	%r13, %r15
    jmp	.LBB0_5
    .p2align	4
.LBB0_8:                                # %bb.advance
                                        #   in Loop: Header=BB0_5 Depth=1
    leaq	(%r12,%r13), %r15
    incq	%r15
    cmpb	$0, 1(%r13,%r12)
    movq	%r15, %r13
    je	.LBB0_9
.LBB0_5:                                # %next.46
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    callq	strlen
    movq	%rax, %r12
    movq	%r14, %rcx
    movq	%r15, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB0_8
# %bb.6:                                # %next.58
                                        #   in Loop: Header=BB0_5 Depth=1
    cmpb	$45, (%r14,%r12)
    jne	.LBB0_8
# %bb.7:
    movl	$1, %eax
    jmp	.LBB0_13
.LBB0_9:                                # %next.75.preheader
    leaq	reloc_other_targets(%rip), %r15
    movq	%r15, %r13
    .p2align	4
.LBB0_10:                               # %next.75
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    callq	strlen
    movq	%rax, %r12
    movq	%r14, %rcx
    movq	%r15, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    je	.LBB0_14
# %bb.11:                               # %next.87
                                        #   in Loop: Header=BB0_10 Depth=1
    leaq	(%r12,%r13), %r15
    incq	%r15
    cmpb	$0, 1(%r13,%r12)
    movq	%r15, %r13
    jne	.LBB0_10
    jmp	.LBB0_12
    .seh_endproc
                                        # -- End function
    .def	native_reloc_write;
    .scl	2;
    .type	32;
    .endef
    .globl	native_reloc_write              # -- Begin function native_reloc_write
    .p2align	4
native_reloc_write:                     # @native_reloc_write
# %bb.0:                                # %entry
    subq	$40, %rsp
    movq	%rcx, %rax
    movq	%rdx, %rcx
    movq	%rax, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    addq	$40, %rsp
    retq
                                        # -- End function
    .def	native_reloc_symbol;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_reloc_symbol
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
    .globl	native_reloc_symbol
    .p2align	4
native_reloc_symbol:                    # @native_reloc_symbol
.seh_proc native_reloc_symbol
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
    subq	$56, %rsp
    .seh_stackalloc 56
    .seh_endprologue
    movq	184(%rsp), %rdi
    xorl	%eax, %eax
    cmpq	$8, %rdi
    setne	%al
    movzbl	4(%rcx,%rax,8), %ebp
    andb	$15, %bpl
    movl	$1, %esi
    cmpb	$6, %bpl
    je	.LBB2_15
# %bb.1:                                # %next.146
    movq	%rdx, %r15
    movq	%r8, %r14
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	192(%rsp), %rbx
    movq	160(%rsp), %r13
    xorl	%eax, %eax
    cmpq	$8, %rdi
    setne	%al
    leaq	6(,%rax,8), %rdx
    movl	$2, %r8d
    movq	%rcx, %r12
    movq	%rbx, %r9
    callq	asmx_elf_word
    cmpq	%r13, %rax
    jae	.LBB2_15
# %bb.2:                                # %next.161
    movq	176(%rsp), %r13
    cmpb	$3, %bpl
    jne	.LBB2_3
# %bb.18:                               # %bb.anonymous
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movzbl	(%rax,%rcx), %edx
    testl	%edx, %edx
    je	.LBB2_15
# %bb.19:                               # %bb.anonymous
    cmpl	$3, %edx
    je	.LBB2_15
# %bb.20:                               # %next.249
    leaq	24(%r13), %rsi
    movq	24(%r13), %r14
    movq	%r12, %rcx
    movq	%rdi, %rdx
    movq	%rdi, %r8
    movq	%rbx, %r9
    movq	%rax, %rbx
    callq	asmx_elf_word
    movq	%rax, %rdi
    addq	%r14, %rdi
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
    movq	%xmm0, 16(%r13)
    movq	%rsi, %r13
    jmp	.LBB2_14
.LBB2_3:                                # %next.165
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movl	$4, %r8d
    movq	%r12, %rcx
    xorl	%edx, %edx
    movq	%rbx, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB2_15
# %bb.4:                                # %next.174
    movq	%r15, %rcx
    movq	%r14, %rdx
    movq	%rax, %r8
    callq	asmx_elf_string
    testq	%rax, %rax
    je	.LBB2_15
# %bb.5:                                # %next.183
    movq	%rax, %rdi
    movq	%rax, %rcx
    callq	asmx_is_data_name
    testq	%rax, %rax
    je	.LBB2_15
# %bb.6:                                # %next.188
    movq	168(%rsp), %rax
    movq	48(%rsp), %rcx                  # 8-byte Reload
    testq	%rcx, %rcx
    je	.LBB2_12
# %bb.7:                                # %next.190
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movzbl	(%rcx,%rdx), %ecx
    cmpl	$3, %ecx
    je	.LBB2_15
# %bb.8:                                # %next.190
    testl	%ecx, %ecx
    jne	.LBB2_16
# %bb.9:                                # %next.195
    movq	144(%rax), %rdx
    movq	%rdi, %rcx
    jmp	.LBB2_10
.LBB2_12:                               # %bb.external
    movq	144(%rax), %rbx
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_find_native_external_data
    testq	%rax, %rax
    jne	.LBB2_17
# %bb.13:                               # %next.217
    movq	%rdi, %rcx
    movq	%rbx, %rdx
.LBB2_10:                               # %next.195
    callq	asmx_get_native_signature
    testq	%rax, %rax
    je	.LBB2_15
# %bb.11:                               # %next.204
    cmpq	$0, 24(%r13)
    jne	.LBB2_15
    jmp	.LBB2_17
.LBB2_16:                               # %next.232
    cmpb	$1, %bpl
    ja	.LBB2_15
.LBB2_17:                               # %bb.named
    addq	$8, %r13
.LBB2_14:                               # %common.ret.sink.split
    movd	%edi, %xmm0
    movq	%rdi, %xmm1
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
    movq	%xmm0, (%r13)
    xorl	%esi, %esi
.LBB2_15:                               # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$56, %rsp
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
    .def	native_reloc_unpack;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_reloc_unpack
.LCPI3_0:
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
    .globl	native_reloc_unpack
    .p2align	4
native_reloc_unpack:                    # @native_reloc_unpack
.seh_proc native_reloc_unpack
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
    subq	$200, %rsp
    .seh_stackalloc 200
    movapd	%xmm6, 176(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 176
    .seh_endprologue
    movq	%r9, 152(%rsp)                  # 8-byte Spill
    movq	%r8, 144(%rsp)                  # 8-byte Spill
    movq	%rcx, %rbx
    movq	328(%rsp), %r14
    movq	120(%rdx), %r9
    xorl	%eax, %eax
    cmpq	$8, %r14
    sete	%cl
    movl	$4294967295, %r8d               # imm = 0xFFFFFFFF
    movl	$255, %r10d
    cmoveq	%r8, %r10
    movq	%r10, 80(%rsp)                  # 8-byte Spill
    movl	$32, %r8d
    movl	$8, %r10d
    cmoveq	%r8, %r10
    movq	%r10, 72(%rsp)                  # 8-byte Spill
    movq	%r9, 136(%rsp)                  # 8-byte Spill
    testq	%r9, %r9
    je	.LBB3_12
# %bb.1:                                # %next.339.lr.ph
    movq	312(%rsp), %rbp
    movq	200(%rdx), %r8
    movq	%r8, 128(%rsp)                  # 8-byte Spill
    movq	192(%rdx), %r8
    addq	%rbx, %r8
    movq	%r8, 120(%rsp)                  # 8-byte Spill
    movq	280(%rdx), %r8
    movq	%r8, 112(%rsp)                  # 8-byte Spill
    movq	272(%rdx), %r8
    addq	%rbx, %r8
    movq	%r8, 104(%rsp)                  # 8-byte Spill
    movq	152(%rdx), %r8
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    movq	40(%rdx), %r8
    movq	%r8, 168(%rsp)                  # 8-byte Spill
    movq	112(%rdx), %r8
    addq	%rbx, %r8
    movq	%r8, 160(%rsp)                  # 8-byte Spill
    addq	32(%rdx), %rbx
    movq	88(%rdx), %rdx
    movq	%rdx, 96(%rsp)                  # 8-byte Spill
    movb	%cl, %al
    leaq	16(,%rax,8), %r13
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    xorl	%r12d, %r12d
    xorl	%esi, %esi
    .p2align	4
.LBB3_2:                                # %next.339
                                        # =>This Inner Loop Header: Depth=1
    movq	160(%rsp), %rax                 # 8-byte Reload
    leaq	(%rax,%r12), %rdi
    movq	%rdi, %rcx
    xorl	%edx, %edx
    movq	%r14, %r8
    movq	336(%rsp), %r9
    callq	asmx_elf_word
    movq	%rax, %r15
    movq	168(%rsp), %rax                 # 8-byte Reload
    subq	%r15, %rax
    setb	%cl
    cmpq	%rsi, %r15
    jb	.LBB3_19
# %bb.3:                                # %next.339
                                        #   in Loop: Header=BB3_2 Depth=1
    testb	%cl, %cl
    jne	.LBB3_19
# %bb.4:                                # %next.339
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	%r14, %rax
    jb	.LBB3_19
# %bb.5:                                # %next.365
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	$0, 344(%rsp)
    je	.LBB3_7
# %bb.6:                                # %bb.reversed_info
                                        #   in Loop: Header=BB3_2 Depth=1
    movl	$8, %edx
    movl	$4, %r8d
    movq	%rdi, %rcx
    xorl	%r9d, %r9d
    callq	asmx_elf_word
    movq	%rax, %rsi
    movl	$12, %edx
    movl	$4, %r8d
    movl	$1, %r9d
    movq	%rdi, %rcx
    callq	asmx_elf_word
    cmpq	320(%rsp), %rax
    je	.LBB3_8
    jmp	.LBB3_19
    .p2align	4
.LBB3_7:                                # %next.367
                                        #   in Loop: Header=BB3_2 Depth=1
    movq	%rdi, %rcx
    movq	%r14, %rdx
    movq	%r14, %r8
    movq	336(%rsp), %r9
    callq	asmx_elf_word
    movq	%rax, %rsi
    andl	80(%rsp), %eax                  # 4-byte Folded Reload
    movq	72(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $cl killed $cl killed $rcx
    shrq	%cl, %rsi
    cmpq	320(%rsp), %rax
    jne	.LBB3_19
.LBB3_8:                                # %next.399
                                        #   in Loop: Header=BB3_2 Depth=1
    imulq	%r13, %rsi
    movq	128(%rsp), %rax                 # 8-byte Reload
    subq	%rsi, %rax
    jbe	.LBB3_19
# %bb.9:                                # %next.399
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	%r13, %rax
    jb	.LBB3_19
# %bb.10:                               # %next.415
                                        #   in Loop: Header=BB3_2 Depth=1
    addq	120(%rsp), %rsi                 # 8-byte Folded Reload
    cmpq	$9, 96(%rsp)                    # 8-byte Folded Reload
    cmoveq	%rbx, %rdi
    leaq	(%r14,%r14), %rdx
    cmoveq	%r15, %rdx
    movq	%rdi, %rcx
    movq	%r14, %r8
    movq	336(%rsp), %rdi
    movq	%rdi, %r9
    callq	asmx_elf_word
    cmpq	$8, %r14
    movslq	%eax, %rcx
    cmoveq	%rax, %rcx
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
    movq	%xmm0, (%rbp)
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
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
    movq	%xmm0, 24(%rbp)
    movq	%rdi, 64(%rsp)
    movq	%r14, 56(%rsp)
    movq	%rbp, 48(%rsp)
    movq	304(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	144(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rsi, %rcx
    movq	104(%rsp), %rdx                 # 8-byte Reload
    movq	112(%rsp), %r8                  # 8-byte Reload
    movq	152(%rsp), %r9                  # 8-byte Reload
    callq	native_reloc_symbol
    testq	%rax, %rax
    jne	.LBB3_19
# %bb.11:                               # %next.468
                                        #   in Loop: Header=BB3_2 Depth=1
    addq	%r14, %r15
    addq	$32, %rbp
    addq	88(%rsp), %r12                  # 8-byte Folded Reload
    movq	%r15, %rsi
    cmpq	%r12, 136(%rsp)                 # 8-byte Folded Reload
    jne	.LBB3_2
.LBB3_12:
    xorl	%eax, %eax
    jmp	.LBB3_20
.LBB3_19:
    movl	$1, %eax
.LBB3_20:                               # %common.ret
    movaps	176(%rsp), %xmm6                # 16-byte Reload
    .seh_startepilogue
    addq	$200, %rsp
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
    .def	native_reloc_list;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function native_reloc_list
.LCPI4_0:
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
.LCPI4_1:
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI4_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI4_3:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI4_4:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI4_5:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	native_reloc_list
    .p2align	4
native_reloc_list:                      # @native_reloc_list
.seh_proc native_reloc_list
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
    movaps	%xmm11, 128(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 128
    movaps	%xmm10, 112(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 112
    movaps	%xmm9, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm9, 96
    movaps	%xmm8, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 80
    movaps	%xmm7, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 64
    movaps	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rcx, %r14
    movq	264(%rsp), %r15
    movq	256(%rsp), %r13
    cmpq	$0, 272(%rsp)
    leaq	reloc_bytes_type(%rip), %rax
    leaq	reloc_bytes_value(%rip), %r12
    cmoveq	%rax, %r12
    xorl	%ebp, %ebp
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI4_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI4_2(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI4_3(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI4_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI4_5(%rip), %xmm11          # xmm11 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movq	%r13, %rbx
    .p2align	4
.LBB4_1:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	40(%rsp), %rdi                  # 8-byte Reload
    subq	$1, %rbx
    jb	.LBB4_3
# %bb.2:                                # %next.493
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	(%rsi), %rdi
.LBB4_3:                                # %bb.chunk
                                        #   in Loop: Header=BB4_1 Depth=1
    subq	%rbp, %rdi
    movq	%rdi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rdi, %rax
    shrq	$40, %rax
    pand	%xmm8, %xmm0
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm8, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rdi, %rax
    shrq	$48, %rax
    pand	%xmm9, %xmm2
    movd	%eax, %xmm0
    psllq	$48, %xmm0
    movdqa	%xmm9, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rdi, %rax
    shrq	$56, %rax
    pand	%xmm10, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8192(%r15)
    movq	%r15, %rcx
    movq	%r12, %rdx
    leaq	8192(%r15), %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	fputs
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	.LBB4_12
# %bb.4:                                # %next.525
                                        #   in Loop: Header=BB4_1 Depth=1
    cmpq	$0, 272(%rsp)
    je	.LBB4_10
# %bb.5:                                # %next.527
                                        #   in Loop: Header=BB4_1 Depth=1
    addq	32(%rsp), %rbp                  # 8-byte Folded Reload
    movq	%r14, %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	%r15, %r9
    callq	asmx_emit_native_hex
    testq	%r13, %r13
    je	.LBB4_12
# %bb.6:                                # %next.527
                                        #   in Loop: Header=BB4_1 Depth=1
    testq	%rax, %rax
    jne	.LBB4_12
# %bb.7:                                # %bb.pointer_value
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	24(%rsi), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm7, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    pand	%xmm11, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm11, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm10, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8192(%r15)
    movq	16(%rsi), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm7, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    pand	%xmm11, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm11, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm10, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8200(%r15)
    movq	8(%rsi), %r9
    testq	%r9, %r9
    leaq	reloc_pointer_named(%rip), %rdx
    leaq	reloc_pointer_section(%rip), %rax
    cmoveq	%rax, %rdx
    movq	%r15, %rcx
    leaq	8192(%r15), %r8
    callq	asmx_render
    movq	%r15, %rcx
    jmp	.LBB4_8
    .p2align	4
.LBB4_10:                               # %bb.pointer
                                        #   in Loop: Header=BB4_1 Depth=1
    leaq	reloc_pointer_type(%rip), %rcx
    testq	%r13, %r13
    je	.LBB4_11
.LBB4_8:                                # %bb.advance
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	%r14, %rdx
    callq	fputs
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	.LBB4_12
# %bb.9:                                # %next.585
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	(%rsi), %rbp
    addq	280(%rsp), %rbp
    addq	$32, %rsi
    movq	%rbx, %r13
    jmp	.LBB4_1
.LBB4_11:
    xorl	%eax, %eax
.LBB4_12:                               # %bb.done
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    movaps	64(%rsp), %xmm7                 # 16-byte Reload
    movaps	80(%rsp), %xmm8                 # 16-byte Reload
    movaps	96(%rsp), %xmm9                 # 16-byte Reload
    movaps	112(%rsp), %xmm10               # 16-byte Reload
    movaps	128(%rsp), %xmm11               # 16-byte Reload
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
    .def	asmx_emit_native_relocated;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_native_relocated
.LCPI5_0:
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
    .globl	asmx_emit_native_relocated
    .p2align	4
asmx_emit_native_relocated:             # @asmx_emit_native_relocated
.seh_proc asmx_emit_native_relocated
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
    movq	%r8, %r15
    movq	%rdx, %r13
    movq	%rcx, %r14
    movq	(%r8), %rbx
    movq	8(%r8), %r11
    xorl	%r12d, %r12d
    cmpq	$2, %r11
    sete	%bpl
    xorl	%eax, %eax
    movq	24(%r8), %r8
    cmpq	$2, %rbx
    sete	%dl
    movl	$1, %edi
    jne	.LBB5_5
# %bb.1:                                # %bb.wide_machine
    cmpq	$61, %r8
    jg	.LBB5_8
# %bb.2:                                # %bb.wide_machine
    addq	$-8, %r8
    cmpq	$35, %r8
    ja	.LBB5_37
# %bb.3:                                # %bb.wide_machine
    leaq	.LJTI5_0(%rip), %r10
    movslq	(%r10,%r8,4), %r8
    addq	%r10, %r8
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    jmpq	*%r8
.LBB5_4:                                # %bb.mips64
    xorl	%esi, %esi
    cmpq	$2, %r11
    setne	%sil
    movl	$18, %r8d
    jmp	.LBB5_24
.LBB5_5:                                # %next.619
    xorl	%esi, %esi
    cmpq	$39, %r8
    jg	.LBB5_12
# %bb.6:                                # %next.619
    cmpq	$3, %r8
    je	.LBB5_14
# %bb.7:                                # %next.619
    cmpq	$8, %r8
    je	.LBB5_17
    jmp	.LBB5_37
.LBB5_8:                                # %bb.wide_machine
    cmpq	$242, %r8
    jg	.LBB5_15
# %bb.9:                                # %bb.wide_machine
    cmpq	$62, %r8
    je	.LBB5_22
# %bb.10:                               # %bb.wide_machine
    cmpq	$183, %r8
    jne	.LBB5_37
# %bb.11:                               # %bb.arm64
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    movl	$257, %r8d                      # imm = 0x101
    jmp	.LBB5_18
.LBB5_12:                               # %next.619
    cmpq	$243, %r8
    je	.LBB5_14
# %bb.13:                               # %next.619
    cmpq	$40, %r8
    je	.LBB5_17
    jmp	.LBB5_37
.LBB5_14:
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    jmp	.LBB5_23
.LBB5_15:                               # %bb.wide_machine
    cmpq	$243, %r8
    je	.LBB5_17
# %bb.16:                               # %bb.wide_machine
    cmpq	$258, %r8                       # imm = 0x102
    jne	.LBB5_37
.LBB5_17:                               # %bb.arm_or_mips
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    movl	$2, %r8d
.LBB5_18:                               # %bb.check_target
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    xorl	%esi, %esi
    jmp	.LBB5_25
.LBB5_19:                               # %bb.sparc
    movl	$32, %r8d
    jmp	.LBB5_18
.LBB5_20:                               # %bb.powerpc
    movl	$38, %r8d
    jmp	.LBB5_18
.LBB5_21:                               # %bb.s390x
    movl	$22, %r8d
    jmp	.LBB5_18
.LBB5_22:
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    xorl	%esi, %esi
.LBB5_23:                               # %bb.check_target
    movl	$1, %r8d
.LBB5_24:                               # %bb.check_target
    movq	%r8, 88(%rsp)                   # 8-byte Spill
.LBB5_25:                               # %bb.check_target
    movq	272(%rsp), %rcx
    movb	%bpl, %r12b
    movb	%dl, %al
    leaq	4(,%rax,4), %rbp
    movq	%rbp, %rdx
    movq	%r12, %r8
    callq	native_reloc_target
    movl	$1, %edi
    testq	%rax, %rax
    je	.LBB5_37
# %bb.26:                               # %next.632
    movq	%rsi, 120(%rsp)                 # 8-byte Spill
    movq	280(%rsp), %rsi
    movq	256(%rsp), %r9
    leaq	8408(%rsi), %rax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%r13, %rdx
    movq	%r15, %r8
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB5_37
# %bb.27:                               # %next.653
    cmpq	$1, 8416(%rsi)
    jne	.LBB5_37
# %bb.28:                               # %next.659
    movq	264(%rsp), %r9
    leaq	8488(%rsi), %rax
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%r13, %rdx
    movq	%r15, %r8
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB5_37
# %bb.29:                               # %next.672
    movq	8496(%rsi), %rax
    cmpq	$9, %rax
    je	.LBB5_31
# %bb.30:                               # %next.672
    cmpq	$4, %rax
    jne	.LBB5_37
.LBB5_31:                               # %next.683
    movq	%rbx, %rcx
    xorq	$2, %rcx
    movq	%rax, %rdx
    xorq	$9, %rdx
    orq	%rcx, %rdx
    je	.LBB5_37
# %bb.32:                               # %next.688
    xorl	%ecx, %ecx
    cmpq	$4, %rax
    cmoveq	%rbp, %rcx
    leaq	(%rcx,%rbp,2), %rcx
    cmpq	%rcx, 8560(%rsi)
    jne	.LBB5_37
# %bb.33:                               # %next.703
    movq	8528(%rsi), %rax
    movq	%rax, %rdx
    shrq	$32, %rdx
    je	.LBB5_35
# %bb.34:
    xorl	%edx, %edx
    divq	%rcx
    jmp	.LBB5_36
.LBB5_35:
                                        # kill: def $eax killed $eax killed $rax
    xorl	%edx, %edx
    divl	%ecx
                                        # kill: def $edx killed $edx def $rdx
                                        # kill: def $eax killed $eax def $rax
.LBB5_36:                               # %next.703.split
    movq	%r14, %rcx
    testq	%rdx, %rdx
    je	.LBB5_38
.LBB5_37:                               # %common.ret
    movq	%rdi, %rax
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
.LBB5_38:                               # %next.710
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    leaq	8568(%rsi), %rax
    movq	8536(%rsi), %r9
    movq	%rax, 32(%rsp)
    movq	%rcx, %r14
    movq	%r13, %rdx
    movq	%r15, %r8
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB5_37
# %bb.39:                               # %next.728
    cmpq	$2, 8576(%rsi)
    jne	.LBB5_37
# %bb.40:                               # %next.734
    xorl	%eax, %eax
    cmpq	$2, %rbx
    sete	%al
    leaq	16(,%rax,8), %rax
    cmpq	%rax, 8640(%rsi)
    jne	.LBB5_37
# %bb.41:                               # %next.743
    leaq	8648(%rsi), %rax
    movq	8616(%rsi), %r9
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%r13, %rdx
    movq	%r15, %r8
    callq	asmx_elf_section
    testq	%rax, %rax
    je	.LBB5_37
# %bb.42:                               # %next.758
    cmpq	$3, 8656(%rsi)
    jne	.LBB5_37
# %bb.43:                               # %next.764
    movl	$32, %edx
    movq	104(%rsp), %rcx                 # 8-byte Reload
    callq	calloc
    testq	%rax, %rax
    movq	96(%rsp), %r9                   # 8-byte Reload
    je	.LBB5_37
# %bb.44:                               # %next.770
    movq	%rax, %r13
    movq	56(%r15), %r8
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 72(%rsp)
    movq	%r12, 64(%rsp)
    movq	%rbp, 56(%rsp)
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	%r13, 40(%rsp)
    movq	272(%rsp), %rbx
    movq	%rbx, 32(%rsp)
    movq	%r14, %rcx
    movq	112(%rsp), %rdx                 # 8-byte Reload
    callq	native_reloc_unpack
    movl	$1, %edi
    testq	%rax, %rax
    jne	.LBB5_45
# %bb.46:                               # %next.795
    movq	280(%rsp), %r12
    leaq	8192(%r12), %r15
    movq	(%rbx), %rbx
    addq	8440(%r12), %r14
    movq	%r14, %rsi
    cmpq	$0, 288(%rsp)
    leaq	reloc_constant(%rip), %rax
    leaq	reloc_global(%rip), %r9
    cmoveq	%rax, %r9
    movq	8448(%r12), %r14
    movq	256(%rsp), %rax
    movd	%eax, %xmm0
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%r12)
    leaq	reloc_section_header(%rip), %rdx
    movq	%r12, %rcx
    movq	%r15, %r8
    callq	asmx_render
    movq	%r12, %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_45
# %bb.47:                               # %next.832
    movq	%rbp, 56(%rsp)
    movq	280(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$0, 48(%rsp)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    movq	%r13, %r9
    callq	native_reloc_list
    testq	%rax, %rax
    je	.LBB5_49
.LBB5_48:
    movq	%rax, %rdi
.LBB5_45:                               # %bb.release
    movq	%r13, %rcx
    callq	free
    jmp	.LBB5_37
.LBB5_49:                               # %next.850
    leaq	reloc_list_bridge(%rip), %rcx
    movq	%rbx, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_45
# %bb.50:                               # %next.858
    movq	%rbp, 56(%rsp)
    movq	280(%rsp), %rax
    movq	%rax, 40(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$1, 48(%rsp)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    movq	%r13, %r9
    callq	native_reloc_list
    testq	%rax, %rax
    jne	.LBB5_48
# %bb.52:                               # %next.876
    movq	280(%rsp), %rax
    movq	8472(%rax), %rax
    cmpq	$1, %rax
    adcq	$0, %rax
    leaq	-1(%rax), %rcx
    testq	%rcx, %rax
    jne	.LBB5_45
# %bb.53:                               # %next.888
    movd	%eax, %xmm0
    movq	%rax, %xmm1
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
    movq	280(%rsp), %rsi
    movq	%xmm0, 8192(%rsi)
    leaq	reloc_list_finish(%rip), %rdx
    movq	%rsi, %rcx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rcx
    movq	%rbx, %rdx
    callq	fputs
    xorl	%edi, %edi
    cmpl	$-1, %eax
    sete	%dil
    jmp	.LBB5_45
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_4-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_20-.LJTI5_0
    .long	.LBB5_21-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_37-.LJTI5_0
    .long	.LBB5_19-.LJTI5_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	reloc_targets64_le              # @reloc_targets64_le
reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"

    .globl	reloc_targets64_be              # @reloc_targets64_be
reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"

    .globl	reloc_targets32_le              # @reloc_targets32_le
reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"

    .globl	reloc_targets32_be              # @reloc_targets32_be
reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"

    .globl	reloc_other_targets             # @reloc_other_targets
reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"

    .globl	reloc_wrong_target              # @reloc_wrong_target
reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"

    .globl	reloc_wrong_target_be           # @reloc_wrong_target_be
reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"

    .globl	reloc_wrong_target32_le         # @reloc_wrong_target32_le
reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"

    .globl	reloc_wrong_target32_be         # @reloc_wrong_target32_be
reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"

    .globl	reloc_x32                       # @reloc_x32
reloc_x32:
    .asciz	"x32"

    .globl	reloc_ilp32                     # @reloc_ilp32
reloc_ilp32:
    .asciz	"ilp32"

    .globl	reloc_section_header            # @reloc_section_header
reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "

    .globl	reloc_global                    # @reloc_global
reloc_global:
    .asciz	"global"

    .globl	reloc_constant                  # @reloc_constant
reloc_constant:
    .asciz	"constant"

    .globl	reloc_bytes_type                # @reloc_bytes_type
reloc_bytes_type:
    .asciz	"[#0 x i8]"

    .globl	reloc_bytes_value               # @reloc_bytes_value
reloc_bytes_value:
    .asciz	"[#0 x i8] "

    .globl	reloc_pointer_type              # @reloc_pointer_type
reloc_pointer_type:
    .asciz	", ptr, "

    .globl	reloc_pointer_named             # @reloc_pointer_named
reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "

    .globl	reloc_pointer_section           # @reloc_pointer_section
reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "

    .globl	reloc_list_bridge               # @reloc_list_bridge
reloc_list_bridge:
    .asciz	" }> <{ "

    .globl	reloc_list_finish               # @reloc_list_finish
reloc_list_finish:
    .asciz	" }>, align #0\n"

