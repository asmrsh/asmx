    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_choose_os_pack             # -- Begin function asmx_choose_os_pack
    .type	asmx_choose_os_pack,@function
asmx_choose_os_pack:                    # @asmx_choose_os_pack
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%r13
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rcx, %r14
    movq	%rdx, %rbx
    movq	%rsi, %r15
    movq	%rdi, %r13
    xorl	%r12d, %r12d
    movl	$4, %edx
    movq	%rsi, %rdi
    xorl	%esi, %esi
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB0_4
# %bb.1:                                # %next.12.preheader
    xorl	%r12d, %r12d
    .p2align	4
.LBB0_2:                                # %next.12
                                        # =>This Inner Loop Header: Depth=1
    addq	%rbx, %rax
    movq	%r13, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.22
                                        #   in Loop: Header=BB0_2 Depth=1
    addq	$8, %r15
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    jne	.LBB0_2
    jmp	.LBB0_4
.LBB0_5:                                # %bb.found
    movl	$4, %esi
    movl	$4, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r12
    addq	%rbx, %r12
.LBB0_4:                                # %common.ret
    movq	%r12, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r13
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_choose_os_pack, .Lfunc_end0-asmx_choose_os_pack
    .cfi_endproc
                                        # -- End function
    .globl	codegen_os_literal              # -- Begin function codegen_os_literal
    .type	codegen_os_literal,@function
codegen_os_literal:                     # @codegen_os_literal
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
    shlq	$2, %rsi
    leaq	(%rsi,%rsi,8), %r14
    movq	os_codegen_literals@GOTPCREL(%rip), %r15
    leaq	(%r15,%r14), %rsi
    addq	$-36, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:
    xorl	%eax, %eax
    jmp	.LBB1_2
.LBB1_3:                                # %next.54
    leaq	(%r15,%r14), %rsi
    addq	$-24, %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB1_2
# %bb.4:                                # %next.54.1
    leaq	(%r15,%r14), %rsi
    addq	$-12, %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$4, %eax
    testq	%rcx, %rcx
    je	.LBB1_5
.LBB1_2:                                # %bb.found
    addq	os_codegen_digits@GOTPCREL(%rip), %rax
.LBB1_6:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.LBB1_5:
    .cfi_def_cfa_offset 32
    xorl	%eax, %eax
    jmp	.LBB1_6
.Lfunc_end1:
    .size	codegen_os_literal, .Lfunc_end1-codegen_os_literal
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_emit_os,@function
asmx_emit_os:                           # @asmx_emit_os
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 40(%rsp)                   # 8-byte Spill
    movq	%r8, 48(%rsp)                   # 8-byte Spill
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rsi, 56(%rsp)                  # 8-byte Spill
    movq	160(%rsp), %rax
    movzbl	40(%rax), %r14d
    movq	24(%rax), %r12
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	(%rdi), %r13
    movl	$4, %edx
    movq	%r12, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB2_13
# %bb.1:                                # %next.97.preheader
    xorl	%ebx, %ebx
    movq	%r12, %r15
    xorl	%ebp, %ebp
    .p2align	4
.LBB2_2:                                # %next.97
                                        # =>This Inner Loop Header: Depth=1
    addq	%r12, %rax
    movq	%r13, %rdi
    movq	%rax, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_4
# %bb.3:                                # %next.107
                                        #   in Loop: Header=BB2_2 Depth=1
    addq	$16, %r15
    incq	%rbp
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    addq	$12, %rbx
    testq	%rax, %rax
    jne	.LBB2_2
    jmp	.LBB2_13
.LBB2_4:                                # %bb.found
    movl	$4, %esi
    movl	$4, %edx
    movq	%r15, %rdi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    addq	%r12, %rax
    movq	8(%rsp), %r12                   # 8-byte Reload
    leaq	112(%r12), %rsi
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	%rax, %rdi
    callq	asmx_find_contract@PLT
    movq	os_codegen_conflict@GOTPCREL(%rip), %rcx
    testq	%rax, %rax
    je	.LBB2_6
# %bb.5:
    movq	24(%rsp), %r12                  # 8-byte Reload
    jmp	.LBB2_12
.LBB2_6:                                # %next.130
    leaq	104(%r12), %rsi
    movq	24(%rsp), %r12                  # 8-byte Reload
    movq	%r12, %rdi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB2_8
# %bb.7:
    movq	os_codegen_conflict@GOTPCREL(%rip), %rcx
.LBB2_12:                               # %bb.diagnostic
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r13, %xmm3
    pshufd	$68, %xmm3, %xmm2               # xmm2 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm4
    psrlq	$16, %xmm4
    movdqa	%xmm2, %xmm5
    psrlq	$24, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movapd	%xmm5, 64(%rsp)
    movzwl	%r13w, %eax
    movzbl	64(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	72(%rsp), %eax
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
    movq	160(%rsp), %rax
    movq	%xmm4, 120(%rax)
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
    movdqu	%xmm2, 104(%rax)
.LBB2_13:                               # %bb.invalid
    movl	$1, %eax
.LBB2_30:                               # %common.ret
    addq	$88, %rsp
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
.LBB2_8:                                # %next.139
    .cfi_def_cfa_offset 144
    cmpq	$0, 152(%rsp)
    sete	%al
    cmpq	$0, 168(%rsp)
    setne	%cl
    orb	%al, %cl
    jne	.LBB2_19
# %bb.9:                                # %next.143
    movq	160(%rsp), %rax
    movq	8(%rax), %rdi
    testq	%rdi, %rdi
    je	.LBB2_10
# %bb.14:                               # %next.147
    movl	$4, %edx
    movq	%rbx, %rsi
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB2_15
.LBB2_19:                               # %bb.contract
    movq	160(%rsp), %rdx
    movq	(%rdx), %rax
    btsq	%rbp, %rax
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
    movq	%xmm1, (%rdx)
    leaq	48(%rdx), %rsi
    movzbl	11(%r15), %ecx
    movd	%ecx, %xmm1
    movzbl	8(%r15), %eax
    movd	%eax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    pand	.LCPI2_0(%rip), %xmm1
    movdqu	%xmm1, 48(%rdx)
    movapd	.LCPI2_5(%rip), %xmm1           # xmm1 = [1,1]
    movupd	%xmm1, 64(%rdx)
    movupd	%xmm1, 80(%rdx)
    cmpb	$6, %cl
    jne	.LBB2_20
# %bb.27:                               # %bb.exit_call
    cmpq	$2, 56(%rsp)                    # 8-byte Folded Reload
    jne	.LBB2_13
# %bb.28:                               # %bb.emit.thread
    movq	160(%rsp), %rcx
    leaq	96(%rcx), %rdi
    movq	os_codegen_comma@GOTPCREL(%rip), %xmm1 # xmm1 = mem[0],zero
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
    movq	%xmm1, 96(%rcx)
    movq	16(%rsp), %rax                  # 8-byte Reload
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
    movq	%xmm0, 104(%rcx)
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	32(%rsp), %r9                   # 8-byte Reload
    pushq	152(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	152(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	56(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	72(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_bound_call@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    testl	%eax, %eax
    jne	.LBB2_13
# %bb.29:                               # %next.297
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	8(%rax), %rsi
    movq	os_codegen_unreachable@GOTPCREL(%rip), %rdi
    callq	fputs@PLT
    movl	%eax, %ecx
    movl	$2, %eax
    cmpl	$-1, %ecx
    jne	.LBB2_30
    jmp	.LBB2_13
.LBB2_20:                               # %next.214
    movzbl	%al, %eax
    leaq	2(,%rax,2), %rax
    cmpq	%rax, 56(%rsp)                  # 8-byte Folded Reload
    jne	.LBB2_13
# %bb.21:                               # %next.223
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	8(%rdx), %rcx
    movzbl	9(%r15), %eax
    testq	%rax, %rax
    je	.LBB2_25
# %bb.22:                               # %next.231
    movzbl	10(%r15), %ebx
    shll	$4, %ebx
    movq	24(%rdx,%rbx), %rdi
    cmpb	$64, (%rdi)
    jne	.LBB2_25
# %bb.23:                               # %next.246
    movq	%rcx, %r14
    movq	%rsi, %r15
    movq	%rax, %rsi
    callq	codegen_os_literal@PLT
    movapd	.LCPI2_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    testq	%rax, %rax
    je	.LBB2_13
# %bb.24:                               # %next.253
    movq	%r15, %rsi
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
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	16(%rsp), %rdx                  # 8-byte Reload
    movq	%xmm0, 24(%rdx,%rbx)
    movq	%r14, %rcx
.LBB2_25:                               # %bb.emit
    addq	$16, %rdx
    movq	%rdx, %rdi
    movq	%r12, %rdx
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	32(%rsp), %r9                   # 8-byte Reload
    pushq	152(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	152(%rsp)
    .cfi_adjust_cfa_offset 8
    pushq	56(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	72(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_bound_call@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    testl	%eax, %eax
    jne	.LBB2_13
# %bb.26:
    xorl	%eax, %eax
    jmp	.LBB2_30
.LBB2_10:
    movq	os_codegen_missing@GOTPCREL(%rip), %rcx
.LBB2_11:                               # %bb.diagnostic
    movq	152(%rsp), %r12
    jmp	.LBB2_12
.LBB2_15:                               # %next.159
    movq	os_codegen_unavailable@GOTPCREL(%rip), %rcx
    movl	$67100672, %eax                 # imm = 0x3FFE000
    btq	%rbp, %rax
    jae	.LBB2_11
# %bb.16:                               # %next.165
    leaq	-16(%rbp), %rax
    cmpq	$-3, %rax
    jb	.LBB2_19
# %bb.17:                               # %next.171
    movq	os_codegen_wasm@GOTPCREL(%rip), %rsi
    movl	$4, %edx
    movq	152(%rsp), %rdi
    movq	%rcx, %rbx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB2_19
# %bb.18:
    movq	%rbx, %rcx
    jmp	.LBB2_11
.Lfunc_end2:
    .size	asmx_emit_os, .Lfunc_end2-asmx_emit_os
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	emit_os_declaration,@function
emit_os_declaration:                    # @emit_os_declaration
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
    movq	%r8, %r14
    movq	%rcx, (%rsp)                    # 8-byte Spill
    movq	%rdx, %r13
    movq	%rsi, %r12
    movq	%rdi, %rbp
    leaq	8192(%r8), %r15
    movq	%rsi, %rdi
    callq	asmx_llvm_type@PLT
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
    movq	%xmm0, 8200(%r14)
    movq	os_codegen_declare@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    testq	%r13, %r13
    je	.LBB3_4
# %bb.1:                                # %bb.parameter_type.peel
    movq	os_codegen_i64@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$1, %r13
    je	.LBB3_4
# %bb.2:                                # %bb.parameter_type.preheader
    decq	%r13
    movq	os_codegen_separator@GOTPCREL(%rip), %rbp
    movq	os_codegen_i64@GOTPCREL(%rip), %rbx
    .p2align	4
.LBB3_3:                                # %bb.parameter_type
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rdi
    movq	%rbp, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    decq	%r13
    jne	.LBB3_3
.LBB3_4:                                # %bb.close
    cmpq	$6, %r12
    jne	.LBB3_5
# %bb.6:                                # %bb.close
    movq	os_codegen_exit@GOTPCREL(%rip), %rsi
    jmp	.LBB3_7
.LBB3_5:
    movq	os_codegen_close@GOTPCREL(%rip), %rsi
.LBB3_7:                                # %bb.close
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	(%rsp), %rsi                    # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movl	%ecx, %eax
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
.Lfunc_end3:
    .size	emit_os_declaration, .Lfunc_end3-emit_os_declaration
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_declare_os,@function
asmx_declare_os:                        # @asmx_declare_os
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
    subq	$88, %rsp
    .cfi_def_cfa_offset 144
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    movq	(%rsi), %rbp
    testq	%rbp, %rbp
    je	.LBB4_19
# %bb.1:                                # %next.422.lr.ph
    movq	8(%rsi), %r13
    movq	24(%rsi), %r14
    movq	32(%rsi), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movzbl	40(%rsi), %r12d
    movq	(%rdi), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, 32(%rsp)                  # 8-byte Spill
    leaq	16(%rsi), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    addq	$104, %rdi
    movq	%rdi, 80(%rsp)                  # 8-byte Spill
    xorl	%ebx, %ebx
    movq	%r14, 64(%rsp)                  # 8-byte Spill
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    jmp	.LBB4_4
    .p2align	4
.LBB4_2:                                # %bb.declaration
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$4, %esi
    movl	$4, %edx
    movq	%r14, %rdi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	64(%rsp), %rcx                  # 8-byte Reload
    leaq	(%rax,%rcx), %rdi
    movzbl	8(%r14), %edx
    movzbl	11(%r14), %esi
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	emit_os_declaration@PLT
    testl	%eax, %eax
    jne	.LBB4_22
.LBB4_3:                                # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    addq	$16, %r14
    incq	%rbx
    shrq	%rbp
    je	.LBB4_19
.LBB4_4:                                # %next.422
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_11 Depth 2
    testb	$1, %bpl
    je	.LBB4_3
# %bb.5:                                # %next.426
                                        #   in Loop: Header=BB4_4 Depth=1
    testq	%r13, %r13
    je	.LBB4_2
# %bb.6:                                # %next.428
                                        #   in Loop: Header=BB4_4 Depth=1
    leaq	(%rbx,%rbx,2), %rax
    leaq	(,%rax,4), %r15
    addq	%r13, %r15
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB4_2
# %bb.7:                                # %next.442
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movl	$8, %esi
    movl	$4, %edx
    movq	%r15, 56(%rsp)                  # 8-byte Spill
    movq	%r15, %rdi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB4_15
# %bb.8:                                # %next.451
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r13
    addq	8(%rsp), %r13                   # 8-byte Folded Reload
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB4_15
# %bb.9:                                # %next.463.preheader
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rax, %r15
    jmp	.LBB4_11
    .p2align	4
.LBB4_10:                               # %bb.next_dependency
                                        #   in Loop: Header=BB4_11 Depth=2
    addq	$8, %r13
    movl	$4, %edx
    movq	%r13, %rdi
    xorl	%esi, %esi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    testq	%rax, %rax
    je	.LBB4_15
.LBB4_11:                               # %next.463
                                        #   Parent Loop BB4_4 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    addq	8(%rsp), %r15                   # 8-byte Folded Reload
    movq	%r15, %rdi
    movq	80(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    jne	.LBB4_20
# %bb.12:                               # %next.473
                                        #   in Loop: Header=BB4_11 Depth=2
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    jne	.LBB4_10
# %bb.13:                               # %next.480
                                        #   in Loop: Header=BB4_11 Depth=2
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    callq	asmx_symbols_insert@PLT
    movl	$1, %r15d
    testq	%rax, %rax
    je	.LBB4_23
# %bb.14:                               # %next.487
                                        #   in Loop: Header=BB4_11 Depth=2
    movl	$4, %esi
    movl	$4, %edx
    movq	%r13, %rdi
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    movq	8(%rsp), %rcx                   # 8-byte Reload
    leaq	(%rax,%rcx), %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    jne	.LBB4_10
    jmp	.LBB4_23
.LBB4_15:                               # %bb.globals
                                        #   in Loop: Header=BB4_4 Depth=1
    movl	$4, %esi
    movl	$4, %edx
    movq	56(%rsp), %rdi                  # 8-byte Reload
    movq	%r12, %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    movq	8(%rsp), %r15                   # 8-byte Reload
    movq	16(%rsp), %r13                  # 8-byte Reload
    je	.LBB4_17
# %bb.16:                               # %next.517
                                        #   in Loop: Header=BB4_4 Depth=1
    addq	%r15, %rax
    movq	%rax, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB4_22
.LBB4_17:                               # %bb.definition
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	48(%rsp), %rdi                  # 8-byte Reload
    addq	%r15, %rdi
    movq	%r13, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    movq	40(%rsp), %r13                  # 8-byte Reload
    jne	.LBB4_3
    jmp	.LBB4_22
.LBB4_19:
    xorl	%r15d, %r15d
    jmp	.LBB4_23
.LBB4_20:                               # %bb.diagnostic
    movq	os_codegen_import_conflict@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movd	%r15d, %xmm2
    movq	%r15, %xmm3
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
    movq	32(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm2, 104(%rax)
.LBB4_22:
    movl	$1, %r15d
.LBB4_23:                               # %common.ret
    movl	%r15d, %eax
    addq	$88, %rsp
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
.Lfunc_end4:
    .size	asmx_declare_os, .Lfunc_end4-asmx_declare_os
    .cfi_endproc
                                        # -- End function
    .type	os_codegen_literals,@object     # @os_codegen_literals
    .section	.rodata,"a",@progbits
    .globl	os_codegen_literals
os_codegen_literals:
    .asciz	"@stdin\000\000\000\000\000\000@stdout\000\000\000\000\000@stderr\000\000\000\000\000@read\000\000\000\000\000\000\000@truncate\000\000\000@append\000\000\000\000\000@start\000\000\000\000\000\000@current\000\000\000\000@end\000\000\000\000\000\000\000"
    .size	os_codegen_literals, 108

    .type	os_codegen_digits,@object       # @os_codegen_digits
    .globl	os_codegen_digits
os_codegen_digits:
    .asciz	"0\0001\0002"
    .size	os_codegen_digits, 6

    .type	os_codegen_comma,@object        # @os_codegen_comma
    .globl	os_codegen_comma
os_codegen_comma:
    .asciz	","
    .size	os_codegen_comma, 2

    .type	os_codegen_separator,@object    # @os_codegen_separator
    .globl	os_codegen_separator
os_codegen_separator:
    .asciz	", "
    .size	os_codegen_separator, 3

    .type	os_codegen_wasm,@object         # @os_codegen_wasm
    .globl	os_codegen_wasm
os_codegen_wasm:
    .asciz	"wasm"
    .size	os_codegen_wasm, 5

    .type	os_codegen_unreachable,@object  # @os_codegen_unreachable
    .globl	os_codegen_unreachable
os_codegen_unreachable:
    .asciz	"  unreachable\n"
    .size	os_codegen_unreachable, 15

    .type	os_codegen_declare,@object      # @os_codegen_declare
    .globl	os_codegen_declare
os_codegen_declare:
    .asciz	"declare #b @#s("
    .size	os_codegen_declare, 16

    .type	os_codegen_i64,@object          # @os_codegen_i64
    .globl	os_codegen_i64
os_codegen_i64:
    .asciz	"i64"
    .size	os_codegen_i64, 4

    .type	os_codegen_close,@object        # @os_codegen_close
    .globl	os_codegen_close
os_codegen_close:
    .asciz	")\n"
    .size	os_codegen_close, 3

    .type	os_codegen_exit,@object         # @os_codegen_exit
    .globl	os_codegen_exit
os_codegen_exit:
    .asciz	") noreturn\n"
    .size	os_codegen_exit, 12

    .type	os_codegen_missing,@object      # @os_codegen_missing
    .globl	os_codegen_missing
os_codegen_missing:
    .asciz	"asmx: no OS backend for target #s\n"
    .size	os_codegen_missing, 35

    .type	os_codegen_unavailable,@object  # @os_codegen_unavailable
    .globl	os_codegen_unavailable
os_codegen_unavailable:
    .asciz	"asmx: #b is unavailable on #s\n"
    .size	os_codegen_unavailable, 31

    .type	os_codegen_conflict,@object     # @os_codegen_conflict
    .globl	os_codegen_conflict
os_codegen_conflict:
    .asciz	"asmx: #s conflicts with the portable OS ABI\n"
    .size	os_codegen_conflict, 45

    .type	os_codegen_import_conflict,@object # @os_codegen_import_conflict
    .globl	os_codegen_import_conflict
os_codegen_import_conflict:
    .asciz	"asmx: #s conflicts with an OS API\n"
    .size	os_codegen_import_conflict, 35

    .section	".note.GNU-stack","",@progbits
