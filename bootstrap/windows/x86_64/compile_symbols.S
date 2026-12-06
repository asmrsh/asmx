    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_find_contract;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_find_contract              # -- Begin function asmx_find_contract
    .p2align	4
asmx_find_contract:                     # @asmx_find_contract
.seh_proc asmx_find_contract
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB0_1
# %bb.3:                                # %next.8
    movq	(%rax), %rax
    movq	-8(%rax), %rax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
.LBB0_1:
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	compiler_note_type;
    .scl	2;
    .type	32;
    .endef
    .globl	compiler_note_type              # -- Begin function compiler_note_type
    .p2align	4
compiler_note_type:                     # @compiler_note_type
# %bb.0:                                # %entry
    cmpq	$7, %rcx
    jb	.LBB1_3
# %bb.1:                                # %next.23
    movb	$1, (%rdx)
    cmpq	$13, %rcx
    jb	.LBB1_3
# %bb.2:                                # %next.29
    movb	$1, 1(%rdx)
.LBB1_3:                                # %bb.done
    retq
                                        # -- End function
    .def	compiler_remember_contract;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function compiler_remember_contract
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
.LCPI2_3:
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
    .text
    .globl	compiler_remember_contract
    .p2align	4
compiler_remember_contract:             # @compiler_remember_contract
.seh_proc compiler_remember_contract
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
    subq	$96, %rsp
    .seh_stackalloc 96
    movdqa	%xmm8, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 80
    movapd	%xmm7, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 64
    movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %r12
    movq	16(%rcx), %rdi
    movq	%rdi, %rcx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %asmx_find_contract.exit
    movq	(%rax), %rcx
    movl	$1, %eax
    cmpq	$0, -8(%rcx)
    jne	.LBB2_14
.LBB2_2:                                # %next.43
    movq	(%r12), %r13
    movq	%rdi, %rcx
    callq	strlen
    movq	%rax, %r14
    leaq	(%rax,%r13,8), %rcx
    addq	$25, %rcx
    callq	malloc
    movq	%rax, %rbx
    movl	$1, %eax
    testq	%rbx, %rbx
    je	.LBB2_14
# %bb.3:                                # %next.62
    movq	8(%r12), %rax
    movq	%rax, %xmm2
    movdqa	%xmm2, %xmm0
    psrlq	$8, %xmm0
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movdqa	%xmm2, %xmm0
    psrlq	$24, %xmm0
    movdqa	%xmm3, %xmm1
    psrlq	$32, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI2_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm2, %xmm5
    por	%xmm4, %xmm5
    psrlq	$40, %xmm2
    psrlq	$48, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	.LCPI2_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm5
    shufps	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
    pshuflw	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm3, %xmm3            # xmm3 = xmm3[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm3, %xmm3              # xmm3 = xmm3[0,1,0,2,4,5,6,7]
    movdqa	%xmm2, %xmm4
    pandn	%xmm3, %xmm4
    por	%xmm5, %xmm4
    movq	%rax, %rcx
    shrq	$56, %rcx
    pand	.LCPI2_3(%rip), %xmm4
    movd	%ecx, %xmm3
    psllq	$56, %xmm3
    por	%xmm4, %xmm3
    movq	%r13, %xmm5
    pshufd	$68, %xmm5, %xmm4               # xmm4 = xmm5[0,1,0,1]
    movdqa	%xmm5, %xmm6
    psrlq	$16, %xmm6
    movdqa	%xmm4, %xmm7
    psrlq	$24, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movapd	%xmm7, 32(%rsp)
    movzwl	%r13w, %ecx
    movzbl	32(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	40(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm6
    movdqa	%xmm5, %xmm7
    psrlq	$32, %xmm7
    movdqa	%xmm4, %xmm8
    psrlq	$40, %xmm8
    movsd	%xmm7, %xmm8                    # xmm8 = xmm7[0],xmm8[1]
    psrlq	$48, %xmm5
    psrlq	$56, %xmm4
    movsd	%xmm5, %xmm4                    # xmm4 = xmm5[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm8
    packuswb	%xmm4, %xmm8
    packuswb	%xmm8, %xmm8
    packuswb	%xmm8, %xmm8
    punpckldq	%xmm8, %xmm6            # xmm6 = xmm6[0],xmm8[0],xmm6[1],xmm8[1]
    punpcklqdq	%xmm6, %xmm3            # xmm3 = xmm3[0],xmm6[0]
    movdqu	%xmm3, (%rbx)
    cmpq	$7, %rax
    jb	.LBB2_6
# %bb.4:                                # %next.23.i
    movb	$1, (%r15)
    cmpq	$13, %rax
    jb	.LBB2_6
# %bb.5:                                # %next.29.i
    movb	$1, 1(%r15)
.LBB2_6:                                # %compiler_note_type.exit
    incq	%r14
    leaq	24(,%r13,8), %rax
    testq	%r13, %r13
    je	.LBB2_12
# %bb.7:                                # %next.79.lr.ph
    addq	$32, %r12
    leaq	16(%rbx), %rcx
    movdqa	.LCPI2_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB2_8
    .p2align	4
.LBB2_11:                               # %compiler_note_type.exit44
                                        #   in Loop: Header=BB2_8 Depth=1
    addq	$8, %rcx
    addq	$16, %r12
    decq	%r13
    je	.LBB2_12
.LBB2_8:                                # %next.79
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r12), %rdx
    movq	%rdx, %xmm5
    movdqa	%xmm5, %xmm6
    psrlq	$8, %xmm6
    pshufd	$68, %xmm5, %xmm4               # xmm4 = xmm5[0,1,0,1]
    movdqa	%xmm4, %xmm7
    psrlq	$16, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movdqa	%xmm5, %xmm6
    psrlq	$24, %xmm6
    movdqa	%xmm4, %xmm8
    psrlq	$32, %xmm8
    movsd	%xmm6, %xmm8                    # xmm8 = xmm6[0],xmm8[1]
    andpd	%xmm0, %xmm8
    andpd	%xmm0, %xmm7
    packuswb	%xmm8, %xmm7
    packuswb	%xmm7, %xmm7
    packuswb	%xmm7, %xmm7
    psllq	$8, %xmm7
    movdqa	%xmm1, %xmm6
    pandn	%xmm5, %xmm6
    por	%xmm7, %xmm6
    psrlq	$40, %xmm5
    psrlq	$48, %xmm4
    movsd	%xmm5, %xmm4                    # xmm4 = xmm5[0],xmm4[1]
    pand	%xmm2, %xmm6
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm4, %xmm4            # xmm4 = xmm4[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm4, %xmm4              # xmm4 = xmm4[0,1,0,2,4,5,6,7]
    movdqa	%xmm2, %xmm5
    pandn	%xmm4, %xmm5
    por	%xmm6, %xmm5
    pand	%xmm3, %xmm5
    movq	%rdx, %r8
    shrq	$56, %r8
    movd	%r8d, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    movq	%xmm4, (%rcx)
    cmpq	$7, %rdx
    jb	.LBB2_11
# %bb.9:                                # %next.23.i38
                                        #   in Loop: Header=BB2_8 Depth=1
    movb	$1, (%r15)
    cmpq	$13, %rdx
    jb	.LBB2_11
# %bb.10:                               # %next.29.i41
                                        #   in Loop: Header=BB2_8 Depth=1
    movb	$1, 1(%r15)
    jmp	.LBB2_11
.LBB2_12:                               # %bb.insert
    leaq	(%rax,%rbx), %r15
    movd	%ebx, %xmm1
    movq	%rbx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, -8(%rax,%rbx)
    movq	%r15, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
    callq	memcpy
    movq	%r15, %rcx
    movq	%rsi, %rdx
    callq	asmx_symbols_insert
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    jne	.LBB2_14
# %bb.13:                               # %next.122
    movq	%rbx, %rcx
    callq	free
    movl	$1, %eax
.LBB2_14:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    movaps	64(%rsp), %xmm7                 # 16-byte Reload
    movaps	80(%rsp), %xmm8                 # 16-byte Reload
    .seh_startepilogue
    addq	$96, %rsp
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
    .def	asmx_collect_contracts;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_collect_contracts          # -- Begin function asmx_collect_contracts
    .p2align	4
asmx_collect_contracts:                 # @asmx_collect_contracts
.seh_proc asmx_collect_contracts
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %rdi
    movq	%r8, %rbx
    movq	%rdx, %r14
    movq	%rcx, %rsi
    movq	160(%rsp), %rbp
    movq	152(%rsp), %r15
    movq	144(%rsp), %r12
    leaq	24(%rdx), %r13
    .p2align	4
.LBB3_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbp, 32(%rsp)
    movq	%rsi, %rcx
    movq	%r14, %rdx
    xorl	%r8d, %r8d
    movq	%r15, %r9
    callq	asmx_host_tokenize
    cmpq	$-1, %rax
    je	.LBB3_6
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB3_1 Depth=1
    testq	%rax, %rax
    je	.LBB3_7
# %bb.3:                                # %next.151
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	(%r13), %rcx
    callq	asmx_directive_kind
    addq	$-3, %rax
    cmpq	$-2, %rax
    jb	.LBB3_1
# %bb.4:                                # %bb.parse
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	792(%r14), %rdx
    movq	%r13, %rcx
    movq	%rbx, %r8
    callq	asmx_signature
    testq	%rax, %rax
    je	.LBB3_6
# %bb.5:                                # %next.173
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%r12, %r8
    callq	compiler_remember_contract
    testl	%eax, %eax
    je	.LBB3_1
.LBB3_6:                                # %common.ret
    movl	$1, %eax
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB3_7:                                # %bb.rewind
    movq	%rsi, %rcx
    xorl	%edx, %edx
    xorl	%r8d, %r8d
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	fseek                           # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_reference_label;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_reference_label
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
    .text
    .globl	asmx_reference_label
    .p2align	4
asmx_reference_label:                   # @asmx_reference_label
.seh_proc asmx_reference_label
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rbx
    movl	%edx, %edi
    movq	%rcx, %r14
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB4_9
# %bb.1:                                # %next.200
    movq	%r14, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB4_2
# %bb.7:                                # %bb.found
    movq	(%rax), %rcx
    movq	-8(%rcx), %rax
    testl	%edi, %edi
    je	.LBB4_10
# %bb.8:                                # %next.263
    cmpq	$0, -16(%rcx)
    jne	.LBB4_9
# %bb.14:                               # %next.267
    movq	$1, -16(%rcx)
    movq	$-1, %rcx
.LBB4_12:                               # %bb.success.sink.split
    addq	(%rsi), %rcx
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI4_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI4_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%edx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI4_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	.LCPI4_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rsi)
    jmp	.LBB4_10
.LBB4_2:                                # %next.207
    movq	144(%rsp), %rcx
    callq	asmx_host_graph_block
    testq	%rax, %rax
    je	.LBB4_9
# %bb.3:                                # %next.212
    movq	%rax, %rbp
    movq	%r14, %rcx
    callq	strlen
    movq	%rax, %r12
    leaq	17(%rax), %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB4_9
# %bb.4:                                # %next.224
    movq	%rax, %r15
    incq	%r12
    movd	%edi, %xmm0
    movq	%rbp, %rax
    movd	%eax, %xmm1
    movq	%rbp, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	.LCPI4_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%r15)
    movq	%r15, %r13
    addq	$16, %r13
    movq	%r13, %rcx
    movq	%r14, %rdx
    movq	%r12, %r8
    callq	memcpy
    movq	%r13, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB4_13
# %bb.5:                                # %next.246
    testl	%edi, %edi
    je	.LBB4_11
# %bb.6:
    movq	%rbp, %rax
    jmp	.LBB4_10
.LBB4_13:                               # %bb.release
    movq	%r15, %rcx
    callq	free
.LBB4_9:
    xorl	%eax, %eax
.LBB4_10:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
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
.LBB4_11:
    movl	$1, %ecx
    movq	%rbp, %rax
    jmp	.LBB4_12
    .seh_endproc
                                        # -- End function
    .def	asmx_reference_function;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_reference_function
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
.LCPI5_1:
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
.LCPI5_2:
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
.LCPI5_3:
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
.LCPI5_4:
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
    .text
    .globl	asmx_reference_function
    .p2align	4
asmx_reference_function:                # @asmx_reference_function
.seh_proc asmx_reference_function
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r9, %rbx
    movl	%r8d, %edi
    movl	%edx, %ebp
    movq	%rcx, %r14
    cmpl	$-3, %edx
    jbe	.LBB5_1
# %bb.2:                                # %bb.data_symbol
    callq	asmx_is_data_name
    jmp	.LBB5_3
.LBB5_1:                                # %next.290
    callq	asmx_is_identifier
.LBB5_3:                                # %bb.lookup
    xorl	%esi, %esi
    testq	%rax, %rax
    je	.LBB5_14
# %bb.4:                                # %next.298
    movq	144(%rsp), %r15
    movq	%r14, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB5_5
# %bb.9:                                # %bb.found
    movl	%ebp, %ecx
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	%edx, %ecx
    jne	.LBB5_14
# %bb.10:                               # %next.359
    testl	%edi, %edi
    je	.LBB5_13
# %bb.11:                               # %next.361
    movd	-4(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    testq	%rcx, %rcx
    jne	.LBB5_14
# %bb.12:                               # %next.365
    movl	$1, -4(%rax)
    movq	(%r15), %rax
    decq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI5_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI5_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI5_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI5_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%r15)
.LBB5_13:                               # %common.ret
    movl	$1, %esi
    jmp	.LBB5_14
.LBB5_5:                                # %next.305
    movq	%r14, %rcx
    callq	strlen
    movq	%rax, %r12
    leaq	9(%rax), %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB5_14
# %bb.6:                                # %next.317
    movq	%rax, %r15
    incq	%r12
    movl	%ebp, (%rax)
    movl	%edi, 4(%rax)
    movq	%rax, %r13
    addq	$8, %r13
    movq	%r13, %rcx
    movq	%r14, %rdx
    movq	%r12, %r8
    callq	memcpy
    movq	%r13, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB5_15
# %bb.7:                                # %next.339
    movl	$1, %esi
    testl	%edi, %edi
    jne	.LBB5_14
# %bb.8:                                # %next.341
    movq	144(%rsp), %rdx
    movq	(%rdx), %rax
    incq	%rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI5_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI5_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI5_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    pand	.LCPI5_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rdx)
    jmp	.LBB5_14
.LBB5_15:                               # %bb.release
    movq	%r15, %rcx
    callq	free
.LBB5_14:                               # %common.ret
    movl	%esi, %eax
    .seh_startepilogue
    addq	$40, %rsp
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
