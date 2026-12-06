    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_choose_os_pack;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_choose_os_pack             # -- Begin function asmx_choose_os_pack
    .p2align	4
asmx_choose_os_pack:                    # @asmx_choose_os_pack
.seh_proc asmx_choose_os_pack
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rsi
    movq	%rdx, %rbx
    movq	%rcx, %r15
    xorl	%r14d, %r14d
    movl	$4, %r8d
    movq	%rdx, %rcx
    xorl	%edx, %edx
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB0_4
# %bb.1:                                # %next.12.preheader
    xorl	%r14d, %r14d
    .p2align	4
.LBB0_2:                                # %next.12
                                        # =>This Inner Loop Header: Depth=1
    addq	%rsi, %rax
    movq	%r15, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.22
                                        #   in Loop: Header=BB0_2 Depth=1
    addq	$8, %rbx
    movl	$4, %r8d
    movq	%rbx, %rcx
    xorl	%edx, %edx
    movq	%rdi, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    jne	.LBB0_2
    jmp	.LBB0_4
.LBB0_5:                                # %bb.found
    movl	$4, %edx
    movl	$4, %r8d
    movq	%rbx, %rcx
    movq	%rdi, %r9
    callq	asmx_elf_word
    movq	%rax, %r14
    addq	%rsi, %r14
.LBB0_4:                                # %common.ret
    movq	%r14, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	codegen_os_literal;
    .scl	2;
    .type	32;
    .endef
    .globl	codegen_os_literal              # -- Begin function codegen_os_literal
    .p2align	4
codegen_os_literal:                     # @codegen_os_literal
.seh_proc codegen_os_literal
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
    shlq	$2, %rdx
    leaq	(%rdx,%rdx,8), %rdi
    leaq	os_codegen_literals(%rip), %rbx
    leaq	(%rbx,%rdi), %rdx
    addq	$-36, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:
    xorl	%ecx, %ecx
    jmp	.LBB1_2
.LBB1_3:                                # %next.54
    leaq	(%rdi,%rbx), %rdx
    addq	$-24, %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$2, %ecx
    testq	%rax, %rax
    jne	.LBB1_2
# %bb.4:                                # %next.54.1
    leaq	(%rdi,%rbx), %rdx
    addq	$-12, %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movl	$4, %ecx
    testq	%rax, %rax
    je	.LBB1_5
.LBB1_2:                                # %bb.found
    leaq	os_codegen_digits(%rip), %rax
    addq	%rcx, %rax
.LBB1_6:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
.LBB1_5:
    xorl	%eax, %eax
    jmp	.LBB1_6
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_os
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
.LCPI2_1:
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
.LCPI2_2:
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
.LCPI2_3:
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
.LCPI2_4:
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
.LCPI2_5:
    .quad	1                               # 0x1
    .quad	1                               # 0x1
.LCPI2_6:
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
    .globl	asmx_emit_os
    .p2align	4
asmx_emit_os:                           # @asmx_emit_os
.seh_proc asmx_emit_os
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
    movaps	%xmm6, 128(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 128
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, 80(%rsp)                   # 8-byte Spill
    movq	%rdx, %r15
    movq	288(%rsp), %rax
    movzbl	40(%rax), %r14d
    movq	24(%rax), %rdi
    movq	%rcx, 88(%rsp)                  # 8-byte Spill
    movq	(%rcx), %rbp
    movl	$4, %r8d
    movq	%rdi, %rcx
    xorl	%edx, %edx
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB2_11
# %bb.1:                                # %next.97.preheader
    xorl	%ebx, %ebx
    movq	%rdi, %r13
    xorl	%r12d, %r12d
    .p2align	4
.LBB2_2:                                # %next.97
                                        # =>This Inner Loop Header: Depth=1
    addq	%rdi, %rax
    movq	%rbp, %rcx
    movq	%rax, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_4
# %bb.3:                                # %next.107
                                        #   in Loop: Header=BB2_2 Depth=1
    addq	$16, %r13
    incq	%r12
    movl	$4, %r8d
    movq	%r13, %rcx
    xorl	%edx, %edx
    movq	%r14, %r9
    callq	asmx_elf_word
    addq	$12, %rbx
    testq	%rax, %rax
    jne	.LBB2_2
    jmp	.LBB2_11
.LBB2_4:                                # %bb.found
    movq	%r15, 96(%rsp)                  # 8-byte Spill
    movq	%rsi, 104(%rsp)                 # 8-byte Spill
    movl	$4, %edx
    movl	$4, %r8d
    movq	%r13, %rcx
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	%rax, %rsi
    addq	%rdi, %rsi
    movq	80(%rsp), %r15                  # 8-byte Reload
    leaq	112(%r15), %rdx
    movq	%rsi, %rcx
    callq	asmx_find_contract
    leaq	os_codegen_conflict(%rip), %rdi
    testq	%rax, %rax
    jne	.LBB2_10
# %bb.5:                                # %next.130
    leaq	104(%r15), %rdx
    movq	%rsi, %rcx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB2_6
.LBB2_10:                               # %bb.diagnostic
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
    movq	%rbp, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$16, %xmm4
    movdqa	%xmm2, %xmm5
    psrlq	$24, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movapd	%xmm5, 112(%rsp)
    movzwl	%bp, %eax
    movzbl	112(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	120(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm2, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm2
    movsd	%xmm3, %xmm2                    # xmm2 = xmm3[0],xmm2[1]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm6
    packuswb	%xmm2, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm4            # xmm4 = xmm4[0],xmm6[0],xmm4[1],xmm6[1]
    movq	288(%rsp), %rax
    movq	%xmm4, 120(%rax)
    movd	%esi, %xmm2
    movq	%rsi, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm0, %xmm2            # xmm2 = xmm2[0],xmm0[0]
    movdqu	%xmm2, 104(%rax)
.LBB2_11:                               # %bb.invalid
    movl	$1, %eax
.LBB2_27:                               # %common.ret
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
.LBB2_6:                                # %next.139
    cmpq	$0, 280(%rsp)
    sete	%al
    cmpq	$0, 296(%rsp)
    setne	%cl
    orb	%al, %cl
    movq	104(%rsp), %r15                 # 8-byte Reload
    jne	.LBB2_16
# %bb.7:                                # %next.143
    movq	288(%rsp), %rax
    movq	8(%rax), %rcx
    testq	%rcx, %rcx
    je	.LBB2_8
# %bb.12:                               # %next.147
    movl	$4, %r8d
    movq	%rbx, %rdx
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB2_13
.LBB2_16:                               # %bb.contract
    movq	288(%rsp), %r8
    movq	(%r8), %rax
    btsq	%r12, %rax
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm0           # xmm0 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm0, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$8, %xmm2
    movdqa	%xmm1, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm2, %xmm5                    # xmm5 = xmm2[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm1
    movsd	%xmm3, %xmm1                    # xmm1 = xmm3[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI2_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm4
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm4, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI2_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, (%r8)
    leaq	48(%r8), %rdx
    movzbl	11(%r13), %ecx
    movd	%ecx, %xmm1
    movzbl	8(%r13), %eax
    movd	%eax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    pand	.LCPI2_0(%rip), %xmm1
    movdqu	%xmm1, 48(%r8)
    movapd	.LCPI2_5(%rip), %xmm1           # xmm1 = [1,1]
    movupd	%xmm1, 64(%r8)
    movupd	%xmm1, 80(%r8)
    cmpb	$6, %cl
    jne	.LBB2_17
# %bb.24:                               # %bb.exit_call
    cmpq	$2, 96(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_11
# %bb.25:                               # %bb.emit.thread
    leaq	96(%r8), %rcx
    leaq	os_codegen_comma(%rip), %rax
    movq	%rax, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    pshufd	$68, %xmm1, %xmm3               # xmm3 = xmm1[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    movdqa	%xmm1, %xmm2
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm4
    packuswb	%xmm3, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movq	%xmm1, 96(%r8)
    movq	88(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, %xmm2
    movdqa	%xmm2, %xmm3
    psrlq	$8, %xmm3
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm1, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movdqa	%xmm2, %xmm3
    psrlq	$24, %xmm3
    movdqa	%xmm1, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm3, %xmm5                    # xmm5 = xmm3[0],xmm5[1]
    andpd	%xmm6, %xmm5
    andpd	%xmm6, %xmm4
    packuswb	%xmm5, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    pandn	%xmm2, %xmm0
    por	%xmm4, %xmm0
    psrlq	$40, %xmm2
    psrlq	$48, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movdqa	.LCPI2_6(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 104(%r8)
    movq	280(%rsp), %rax
    movq	%rax, 72(%rsp)
    movq	272(%rsp), %rax
    movq	%rax, 64(%rsp)
    movq	264(%rsp), %rax
    movq	%rax, 56(%rsp)
    movq	256(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	%r15, 40(%rsp)
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_emit_bound_call
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.26:                               # %next.297
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rdx
    leaq	os_codegen_unreachable(%rip), %rcx
    callq	fputs
    movl	%eax, %ecx
    movl	$2, %eax
    cmpl	$-1, %ecx
    jne	.LBB2_27
    jmp	.LBB2_11
.LBB2_17:                               # %next.214
    movzbl	%al, %eax
    leaq	2(,%rax,2), %rax
    cmpq	%rax, 96(%rsp)                  # 8-byte Folded Reload
    jne	.LBB2_11
# %bb.18:                               # %next.223
    movq	88(%rsp), %r8                   # 8-byte Reload
    movq	8(%r8), %r9
    movzbl	9(%r13), %eax
    testq	%rax, %rax
    je	.LBB2_22
# %bb.19:                               # %next.231
    movzbl	10(%r13), %edi
    shll	$4, %edi
    movq	24(%r8,%rdi), %rcx
    cmpb	$64, (%rcx)
    jne	.LBB2_22
# %bb.20:                               # %next.246
    movq	%r9, %rbx
    movq	%rdx, %r14
    movq	%rax, %rdx
    callq	codegen_os_literal
    testq	%rax, %rax
    je	.LBB2_11
# %bb.21:                               # %next.253
    movq	%r14, %rdx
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
    movq	88(%rsp), %r8                   # 8-byte Reload
    movq	%xmm0, 24(%r8,%rdi)
    movq	%rbx, %r9
.LBB2_22:                               # %bb.emit
    addq	$16, %r8
    movq	280(%rsp), %rax
    movq	%rax, 72(%rsp)
    movq	272(%rsp), %rax
    movq	%rax, 64(%rsp)
    movq	264(%rsp), %rax
    movq	%rax, 56(%rsp)
    movq	256(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	%r15, 40(%rsp)
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%r8, %rcx
    movq	%rsi, %r8
    callq	asmx_emit_bound_call
    testl	%eax, %eax
    jne	.LBB2_11
# %bb.23:
    xorl	%eax, %eax
    jmp	.LBB2_27
.LBB2_8:
    leaq	os_codegen_missing(%rip), %rdi
.LBB2_9:                                # %bb.diagnostic
    movq	280(%rsp), %rsi
    jmp	.LBB2_10
.LBB2_13:                               # %next.159
    leaq	os_codegen_unavailable(%rip), %rdi
    movl	$67100672, %eax                 # imm = 0x3FFE000
    btq	%r12, %rax
    jae	.LBB2_9
# %bb.14:                               # %next.165
    leaq	-16(%r12), %rax
    cmpq	$-3, %rax
    jb	.LBB2_16
# %bb.15:                               # %next.171
    leaq	os_codegen_wasm(%rip), %rdx
    movl	$4, %r8d
    movq	280(%rsp), %rcx
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB2_16
    jmp	.LBB2_9
    .seh_endproc
                                        # -- End function
    .def	emit_os_declaration;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function emit_os_declaration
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
    .globl	emit_os_declaration
    .p2align	4
emit_os_declaration:                    # @emit_os_declaration
.seh_proc emit_os_declaration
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
    movq	%r9, %rsi
    movq	%r8, %r15
    movq	%rdx, %r14
    movq	%rcx, %r12
    movq	128(%rsp), %rdi
    leaq	8192(%rdi), %rbx
    movq	%rdx, %rcx
    callq	asmx_llvm_type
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8200(%rdi)
    leaq	os_codegen_declare(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rbx, %r8
    movq	%r12, %r9
    callq	asmx_render
    testq	%r15, %r15
    je	.LBB3_4
# %bb.1:                                # %bb.parameter_type.peel
    leaq	os_codegen_i64(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, %r15
    je	.LBB3_4
# %bb.2:                                # %bb.parameter_type.preheader
    decq	%r15
    leaq	os_codegen_separator(%rip), %r12
    leaq	os_codegen_i64(%rip), %r13
    .p2align	4
.LBB3_3:                                # %bb.parameter_type
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    decq	%r15
    jne	.LBB3_3
.LBB3_4:                                # %bb.close
    cmpq	$6, %r14
    leaq	os_codegen_exit(%rip), %rcx
    leaq	os_codegen_close(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
    .seh_endproc
                                        # -- End function
    .def	asmx_declare_os;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_declare_os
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
    .text
    .globl	asmx_declare_os
    .p2align	4
asmx_declare_os:                        # @asmx_declare_os
.seh_proc asmx_declare_os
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
    subq	$136, %rsp
    .seh_stackalloc 136
    movdqa	%xmm6, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 112
    .seh_endprologue
    movq	(%rdx), %r15
    testq	%r15, %r15
    je	.LBB4_19
# %bb.1:                                # %next.422.lr.ph
    movq	%r8, %rsi
    movq	8(%rdx), %r12
    movq	24(%rdx), %r13
    movq	32(%rdx), %rbx
    movzbl	40(%rdx), %r14d
    movq	(%rcx), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    leaq	16(%rdx), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    addq	$104, %rcx
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    xorl	%edi, %edi
    movq	%r13, 96(%rsp)                  # 8-byte Spill
    movq	%r8, 72(%rsp)                   # 8-byte Spill
    movq	%r12, 64(%rsp)                  # 8-byte Spill
    jmp	.LBB4_4
    .p2align	4
.LBB4_2:                                # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$4, %edx
    movl	$4, %r8d
    movq	%r13, %rcx
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	96(%rsp), %rcx                  # 8-byte Reload
    addq	%rax, %rcx
    movzbl	8(%r13), %r8d
    movzbl	11(%r13), %edx
    movq	%rsi, 32(%rsp)
    movq	40(%rsp), %r9                   # 8-byte Reload
    callq	emit_os_declaration
    testl	%eax, %eax
    jne	.LBB4_22
.LBB4_3:                                # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    addq	$16, %r13
    incq	%rdi
    shrq	%r15
    je	.LBB4_19
.LBB4_4:                                # %next.422
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_11 Depth 2
    testb	$1, %r15b
    je	.LBB4_3
# %bb.5:                                # %next.426
                                        #   in Loop: Header=BB4_4 Depth=1
    testq	%r12, %r12
    je	.LBB4_2
# %bb.6:                                # %next.428
                                        #   in Loop: Header=BB4_4 Depth=1
    leaq	(%rdi,%rdi,2), %rax
    leaq	(%r12,%rax,4), %rbp
    movl	$4, %r8d
    movq	%rbp, %rcx
    xorl	%edx, %edx
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB4_2
# %bb.7:                                # %next.442
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movl	$8, %edx
    movl	$4, %r8d
    movq	%rbp, 88(%rsp)                  # 8-byte Spill
    movq	%rbp, %rcx
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB4_15
# %bb.8:                                # %next.451
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %rsi
    addq	%rbx, %rsi
    movl	$4, %r8d
    movq	%rsi, %rcx
    xorl	%edx, %edx
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    je	.LBB4_15
# %bb.9:                                # %next.463.preheader
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r12
    jmp	.LBB4_11
    .p2align	4
.LBB4_10:                               # %bb.next_dependency
                                        #   in Loop: Header=BB4_11 Depth=2
    addq	$8, %rsi
    movl	$4, %r8d
    movq	%rsi, %rcx
    xorl	%edx, %edx
    movq	%r14, %r9
    callq	asmx_elf_word
    movq	%rax, %r12
    testq	%rax, %rax
    je	.LBB4_15
.LBB4_11:                               # %next.463
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    addq	%rbx, %r12
    movq	%r12, %rcx
    movq	104(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_symbols_find
    testq	%rax, %rax
    jne	.LBB4_20
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB4_11 Depth=2
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_symbols_find
    testq	%rax, %rax
    jne	.LBB4_10
# %bb.13:                               # %next.480
                                        #   in Loop: Header=BB4_11 Depth=2
    movq	%r12, %rcx
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_symbols_insert
    movl	$1, %r12d
    testq	%rax, %rax
    je	.LBB4_23
# %bb.14:                               # %next.487
                                        #   in Loop: Header=BB4_11 Depth=2
    movl	$4, %edx
    movl	$4, %r8d
    movq	%rsi, %rcx
    movq	%r14, %r9
    callq	asmx_elf_word
    leaq	(%rax,%rbx), %rcx
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    jne	.LBB4_10
    jmp	.LBB4_23
.LBB4_15:                               # %bb.globals
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$4, %edx
    movl	$4, %r8d
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%r14, %r9
    callq	asmx_elf_word
    testq	%rax, %rax
    movq	40(%rsp), %rsi                  # 8-byte Reload
    je	.LBB4_17
# %bb.16:                               # %next.517
                                        #   in Loop: Header=BB4_4 Depth=1
    addq	%rbx, %rax
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB4_22
.LBB4_17:                               # %bb.definition
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	80(%rsp), %rcx                  # 8-byte Reload
    addq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	fputs
    cmpl	$-1, %eax
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	64(%rsp), %r12                  # 8-byte Reload
    jne	.LBB4_3
    jmp	.LBB4_22
.LBB4_19:
    xorl	%r12d, %r12d
    jmp	.LBB4_23
.LBB4_20:                               # %bb.diagnostic
    leaq	os_codegen_import_conflict(%rip), %rax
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movd	%r12d, %xmm2
    movq	%r12, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm0, %xmm2            # xmm2 = xmm2[0],xmm0[0]
    movq	56(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm2, 104(%rax)
.LBB4_22:
    movl	$1, %r12d
.LBB4_23:                               # %common.ret
    movl	%r12d, %eax
    movaps	112(%rsp), %xmm6                # 16-byte Reload
    .seh_startepilogue
    addq	$136, %rsp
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
    .section	.rdata,"dr"
    .globl	os_codegen_literals             # @os_codegen_literals
os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"

    .globl	os_codegen_digits               # @os_codegen_digits
os_codegen_digits:
    .asciz	"0\0001\0002"

    .globl	os_codegen_comma                # @os_codegen_comma
os_codegen_comma:
    .asciz	","

    .globl	os_codegen_separator            # @os_codegen_separator
os_codegen_separator:
    .asciz	", "

    .globl	os_codegen_wasm                 # @os_codegen_wasm
os_codegen_wasm:
    .asciz	"wasm"

    .globl	os_codegen_unreachable          # @os_codegen_unreachable
os_codegen_unreachable:
    .asciz	"  unreachable\n"

    .globl	os_codegen_declare              # @os_codegen_declare
os_codegen_declare:
    .asciz	"declare #b @#s("

    .globl	os_codegen_i64                  # @os_codegen_i64
os_codegen_i64:
    .asciz	"i64"

    .globl	os_codegen_close                # @os_codegen_close
os_codegen_close:
    .asciz	")\n"

    .globl	os_codegen_exit                 # @os_codegen_exit
os_codegen_exit:
    .asciz	") noreturn\n"

    .globl	os_codegen_missing              # @os_codegen_missing
os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"

    .globl	os_codegen_unavailable          # @os_codegen_unavailable
os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"

    .globl	os_codegen_conflict             # @os_codegen_conflict
os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"

    .globl	os_codegen_import_conflict      # @os_codegen_import_conflict
os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"

