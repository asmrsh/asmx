    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_find_contract              # -- Begin function asmx_find_contract
    .type	asmx_find_contract,@function
asmx_find_contract:                     # @asmx_find_contract
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rax
    .cfi_def_cfa_offset 16
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB0_1
# %bb.3:                                # %next.8
    movq	(%rax), %rax
    movq	-8(%rax), %rax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.LBB0_1:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rcx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_find_contract, .Lfunc_end0-asmx_find_contract
    .cfi_endproc
                                        # -- End function
    .globl	compiler_note_type              # -- Begin function compiler_note_type
    .type	compiler_note_type,@function
compiler_note_type:                     # @compiler_note_type
# %bb.0:                                # %entry
    cmpq	$7, %rdi
    jb	.LBB1_3
# %bb.1:                                # %next.23
    movb	$1, (%rsi)
    cmpq	$13, %rdi
    jb	.LBB1_3
# %bb.2:                                # %next.29
    movb	$1, 1(%rsi)
.LBB1_3:                                # %bb.done
    retq
.Lfunc_end1:
    .size	compiler_note_type, .Lfunc_end1-compiler_note_type
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	compiler_remember_contract,@function
compiler_remember_contract:             # @compiler_remember_contract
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
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, %rbp
    movq	16(%rdi), %r14
    movq	%r14, %rdi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %asmx_find_contract.exit
    movq	(%rax), %rcx
    movl	$1, %eax
    cmpq	$0, -8(%rcx)
    jne	.LBB2_14
.LBB2_2:                                # %next.43
    movq	%rbx, 8(%rsp)                   # 8-byte Spill
    movq	(%rbp), %rbx
    movq	%r14, %rdi
    callq	strlen@PLT
    movq	%rax, %r12
    leaq	(%rax,%rbx,8), %rdi
    addq	$25, %rdi
    callq	malloc@PLT
    movq	%rax, %r15
    movl	$1, %eax
    testq	%r15, %r15
    je	.LBB2_14
# %bb.3:                                # %next.62
    movq	8(%rbp), %rax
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
    movq	%rbx, %xmm5
    pshufd	$68, %xmm5, %xmm4               # xmm4 = xmm5[0,1,0,1]
    movdqa	%xmm5, %xmm6
    psrlq	$16, %xmm6
    movdqa	%xmm4, %xmm7
    psrlq	$24, %xmm7
    movsd	%xmm6, %xmm7                    # xmm7 = xmm6[0],xmm7[1]
    movapd	%xmm7, 16(%rsp)
    movzwl	%bx, %ecx
    movzbl	16(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	24(%rsp), %ecx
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
    movdqu	%xmm3, (%r15)
    cmpq	$7, %rax
    jb	.LBB2_6
# %bb.4:                                # %next.23.i
    movb	$1, (%r13)
    cmpq	$13, %rax
    jb	.LBB2_6
# %bb.5:                                # %next.29.i
    movb	$1, 1(%r13)
.LBB2_6:                                # %compiler_note_type.exit
    incq	%r12
    leaq	24(,%rbx,8), %rax
    testq	%rbx, %rbx
    je	.LBB2_12
# %bb.7:                                # %next.79.lr.ph
    addq	$32, %rbp
    leaq	16(%r15), %rcx
    movdqa	.LCPI2_3(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    jmp	.LBB2_8
    .p2align	4
.LBB2_11:                               # %compiler_note_type.exit44
                                        #   in Loop: Header=BB2_8 Depth=1
    addq	$8, %rcx
    addq	$16, %rbp
    decq	%rbx
    je	.LBB2_12
.LBB2_8:                                # %next.79
                                        # =>This Inner Loop Header: Depth=1
    movq	(%rbp), %rdx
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
    movq	%rdx, %rsi
    shrq	$56, %rsi
    movd	%esi, %xmm4
    psllq	$56, %xmm4
    por	%xmm5, %xmm4
    movq	%xmm4, (%rcx)
    cmpq	$7, %rdx
    jb	.LBB2_11
# %bb.9:                                # %next.23.i38
                                        #   in Loop: Header=BB2_8 Depth=1
    movb	$1, (%r13)
    cmpq	$13, %rdx
    jb	.LBB2_11
# %bb.10:                               # %next.29.i41
                                        #   in Loop: Header=BB2_8 Depth=1
    movb	$1, 1(%r13)
    jmp	.LBB2_11
.LBB2_12:                               # %bb.insert
    leaq	(%rax,%r15), %r13
    movd	%r15d, %xmm1
    movq	%r15, %xmm2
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
    movq	%xmm1, -8(%rax,%r15)
    movq	%r13, %rdi
    movq	%r14, %rsi
    movq	%r12, %rdx
    callq	memcpy@PLT
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_symbols_insert@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    jne	.LBB2_14
# %bb.13:                               # %next.122
    movq	%r15, %rdi
    callq	free@PLT
    movl	$1, %eax
.LBB2_14:                               # %common.ret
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
.Lfunc_end2:
    .size	compiler_remember_contract, .Lfunc_end2-compiler_remember_contract
    .cfi_endproc
                                        # -- End function
    .globl	asmx_collect_contracts          # -- Begin function asmx_collect_contracts
    .type	asmx_collect_contracts,@function
asmx_collect_contracts:                 # @asmx_collect_contracts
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %rbp
    movq	%rdi, %r15
    movq	80(%rsp), %r14
    leaq	24(%rsi), %r12
    .p2align	4
.LBB3_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbp, %rsi
    xorl	%edx, %edx
    movq	%rbx, %rcx
    movq	%r14, %r8
    callq	asmx_host_tokenize@PLT
    cmpq	$-1, %rax
    je	.LBB3_6
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB3_1 Depth=1
    testq	%rax, %rax
    je	.LBB3_7
# %bb.3:                                # %next.151
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	(%r12), %rdi
    callq	asmx_directive_kind@PLT
    addq	$-3, %rax
    cmpq	$-2, %rax
    jb	.LBB3_1
# %bb.4:                                # %bb.parse
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	792(%rbp), %rsi
    movq	%r12, %rdi
    movq	%r13, %rdx
    callq	asmx_signature@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.5:                                # %next.173
                                        #   in Loop: Header=BB3_1 Depth=1
    movq	%r13, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	compiler_remember_contract@PLT
    testl	%eax, %eax
    je	.LBB3_1
.LBB3_6:                                # %common.ret
    movl	$1, %eax
    addq	$24, %rsp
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
.LBB3_7:                                # %bb.rewind
    .cfi_def_cfa_offset 80
    movq	%r15, %rdi
    xorl	%esi, %esi
    xorl	%edx, %edx
    addq	$24, %rsp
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
    jmp	fseek@PLT                       # TAILCALL
.Lfunc_end3:
    .size	asmx_collect_contracts, .Lfunc_end3-asmx_collect_contracts
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_reference_label,@function
asmx_reference_label:                   # @asmx_reference_label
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
    subq	$24, %rsp
    .cfi_def_cfa_offset 80
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %r12
    movq	%rcx, %rbx
    movq	%rdx, %r14
    movl	%esi, %ebp
    movq	%rdi, %r15
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB4_9
# %bb.1:                                # %next.200
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB4_2
# %bb.7:                                # %bb.found
    movq	(%rax), %rcx
    movq	-8(%rcx), %rax
    testl	%ebp, %ebp
    je	.LBB4_10
# %bb.8:                                # %next.263
    cmpq	$0, -16(%rcx)
    jne	.LBB4_9
# %bb.14:                               # %next.267
    movq	$1, -16(%rcx)
    movq	$-1, %rcx
.LBB4_12:                               # %bb.success.sink.split
    addq	(%rbx), %rcx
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
    movq	%xmm0, (%rbx)
    jmp	.LBB4_10
.LBB4_2:                                # %next.207
    movq	%r12, %rdi
    callq	asmx_host_graph_block@PLT
    testq	%rax, %rax
    je	.LBB4_9
# %bb.3:                                # %next.212
    movq	%rbx, 16(%rsp)                  # 8-byte Spill
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	%r15, %rdi
    callq	strlen@PLT
    movq	%rax, %r13
    leaq	17(%rax), %rdi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB4_9
# %bb.4:                                # %next.224
    movq	%rax, %rbx
    incq	%r13
    movd	%ebp, %xmm0
    movq	8(%rsp), %rax                   # 8-byte Reload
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
    movapd	.LCPI4_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rbx)
    movq	%rbx, %r12
    addq	$16, %r12
    movq	%r12, %rdi
    movq	%r15, %rsi
    movq	%r13, %rdx
    callq	memcpy@PLT
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB4_13
# %bb.5:                                # %next.246
    testl	%ebp, %ebp
    je	.LBB4_11
# %bb.6:
    movq	8(%rsp), %rax                   # 8-byte Reload
    jmp	.LBB4_10
.LBB4_13:                               # %bb.release
    movq	%rbx, %rdi
    callq	free@PLT
.LBB4_9:
    xorl	%eax, %eax
.LBB4_10:                               # %common.ret
    addq	$24, %rsp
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
.LBB4_11:
    .cfi_def_cfa_offset 80
    movl	$1, %ecx
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	16(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB4_12
.Lfunc_end4:
    .size	asmx_reference_label, .Lfunc_end4-asmx_reference_label
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_reference_function,@function
asmx_reference_function:                # @asmx_reference_function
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, %rbx
    movq	%rcx, %r15
    movl	%edx, %r14d
    movl	%esi, %r13d
    movq	%rdi, %r12
    cmpl	$-3, %esi
    jbe	.LBB5_2
# %bb.1:                                # %bb.data_symbol
    callq	asmx_is_data_name@PLT
    jmp	.LBB5_3
.LBB5_2:                                # %next.290
    callq	asmx_is_identifier@PLT
.LBB5_3:                                # %bb.lookup
    xorl	%ebp, %ebp
    testq	%rax, %rax
    je	.LBB5_17
# %bb.4:                                # %next.298
    movq	%r12, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB5_10
# %bb.5:                                # %bb.found
    movl	%r13d, %ecx
    movq	(%rax), %rax
    movd	-8(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	%edx, %ecx
    jne	.LBB5_17
# %bb.6:                                # %next.359
    testl	%r14d, %r14d
    je	.LBB5_9
# %bb.7:                                # %next.361
    movd	-4(%rax), %xmm0                 # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    testq	%rcx, %rcx
    jne	.LBB5_17
# %bb.8:                                # %next.365
    movl	$1, -4(%rax)
    movq	(%rbx), %rax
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
    movq	%xmm0, (%rbx)
.LBB5_9:                                # %common.ret
    movl	$1, %ebp
    jmp	.LBB5_17
.LBB5_10:                               # %next.305
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    leaq	9(%rax), %rdi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.11:                               # %next.317
    movq	%rax, %rbx
    incq	%rbp
    movl	%r13d, (%rax)
    movl	%r14d, 4(%rax)
    movq	%rax, %r13
    addq	$8, %r13
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%rbp, %rdx
    callq	memcpy@PLT
    movq	%r13, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB5_15
# %bb.12:                               # %next.339
    movl	$1, %ebp
    testl	%r14d, %r14d
    jne	.LBB5_17
# %bb.13:                               # %next.341
    movq	(%rsp), %rdx                    # 8-byte Reload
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
    jmp	.LBB5_17
.LBB5_15:                               # %bb.release
    movq	%rbx, %rdi
    callq	free@PLT
.LBB5_16:                               # %common.ret
    xorl	%ebp, %ebp
.LBB5_17:                               # %common.ret
    movl	%ebp, %eax
    addq	$8, %rsp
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
.Lfunc_end5:
    .size	asmx_reference_function, .Lfunc_end5-asmx_reference_function
    .cfi_endproc
                                        # -- End function
    .section	".note.GNU-stack","",@progbits
