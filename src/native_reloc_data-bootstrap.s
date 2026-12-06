    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	native_reloc_target,@function
native_reloc_target:                    # @native_reloc_target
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
    movq	136(%rdi), %rax
    movq	8(%rax), %r12
    movl	$1, %eax
    testq	%r12, %r12
    je	.LBB0_13
# %bb.1:                                # %next.8
    movq	%rdx, %r15
    movq	%rdi, %rbx
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	reloc_x32@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	strstr@PLT
    testq	%rax, %rax
    jne	.LBB0_14
# %bb.2:                                # %next.18
    movq	reloc_ilp32@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	strstr@PLT
    testq	%rax, %rax
    je	.LBB0_3
.LBB0_14:                               # %bb.incompatible
    testq	%r15, %r15
    movq	reloc_wrong_target32_be@GOTPCREL(%rip), %rax
    cmoveq	reloc_wrong_target32_le@GOTPCREL(%rip), %rax
    movq	reloc_wrong_target_be@GOTPCREL(%rip), %rcx
    cmoveq	reloc_wrong_target@GOTPCREL(%rip), %rcx
    cmpq	$8, (%rsp)                      # 8-byte Folded Reload
    cmovneq	%rax, %rcx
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 152(%rbx)
.LBB0_12:
    xorl	%eax, %eax
.LBB0_13:                               # %common.ret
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
.LBB0_3:                                # %next.26
    .cfi_def_cfa_offset 64
    testq	%r15, %r15
    movq	reloc_targets32_be@GOTPCREL(%rip), %rax
    cmoveq	reloc_targets32_le@GOTPCREL(%rip), %rax
    movq	reloc_targets64_be@GOTPCREL(%rip), %r14
    cmoveq	reloc_targets64_le@GOTPCREL(%rip), %r14
    cmpq	$8, (%rsp)                      # 8-byte Folded Reload
    cmovneq	%rax, %r14
    cmpb	$0, (%r14)
    je	.LBB0_9
# %bb.4:                                # %next.46.preheader
    movq	%r14, %r13
    jmp	.LBB0_5
    .p2align	4
.LBB0_8:                                # %bb.advance
                                        #   in Loop: Header=BB0_5 Depth=1
    leaq	(%r14,%rbp), %r13
    incq	%r13
    cmpb	$0, 1(%r14,%rbp)
    movq	%r13, %r14
    je	.LBB0_9
.LBB0_5:                                # %next.46
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB0_8
# %bb.6:                                # %next.58
                                        #   in Loop: Header=BB0_5 Depth=1
    cmpb	$45, (%r12,%rbp)
    jne	.LBB0_8
# %bb.7:
    movl	$1, %eax
    jmp	.LBB0_13
.LBB0_9:                                # %next.75.preheader
    movq	reloc_other_targets@GOTPCREL(%rip), %r13
    movq	%r13, %r14
    .p2align	4
.LBB0_10:                               # %next.75
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    movq	%r12, %rdi
    movq	%r13, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB0_14
# %bb.11:                               # %next.87
                                        #   in Loop: Header=BB0_10 Depth=1
    leaq	(%r14,%rbp), %r13
    incq	%r13
    cmpb	$0, 1(%r14,%rbp)
    movq	%r13, %r14
    jne	.LBB0_10
    jmp	.LBB0_12
.Lfunc_end0:
    .size	native_reloc_target, .Lfunc_end0-native_reloc_target
    .cfi_endproc
                                        # -- End function
    .globl	native_reloc_write              # -- Begin function native_reloc_write
    .type	native_reloc_write,@function
native_reloc_write:                     # @native_reloc_write
# %bb.0:                                # %entry
    pushq	%rax
    movq	%rdi, %rax
    movq	%rsi, %rdi
    movq	%rax, %rsi
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
    movq	%rcx, %rax
    popq	%rcx
    retq
.Lfunc_end1:
    .size	native_reloc_write, .Lfunc_end1-native_reloc_write
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	native_reloc_symbol,@function
native_reloc_symbol:                    # @native_reloc_symbol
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
    movq	88(%rsp), %r14
    xorl	%eax, %eax
    cmpq	$8, %r14
    setne	%al
    movzbl	4(%rdi,%rax,8), %r12d
    andb	$15, %r12b
    movl	$1, %ebx
    cmpb	$6, %r12b
    je	.LBB2_15
# %bb.1:                                # %next.146
    movq	%r8, %rbp
    movq	%rsi, %r13
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    movq	%r9, (%rsp)                     # 8-byte Spill
    movq	96(%rsp), %rcx
    xorl	%eax, %eax
    cmpq	$8, %r14
    setne	%al
    leaq	6(,%rax,8), %rsi
    movl	$2, %edx
    movq	%rdi, %r15
    callq	asmx_elf_word@PLT
    cmpq	%rbp, %rax
    jae	.LBB2_15
# %bb.2:                                # %next.161
    movq	80(%rsp), %rbp
    cmpb	$3, %r12b
    jne	.LBB2_3
# %bb.18:                               # %bb.anonymous
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movzbl	(%rax,%rcx), %ecx
    testl	%ecx, %ecx
    je	.LBB2_15
# %bb.19:                               # %bb.anonymous
    cmpl	$3, %ecx
    je	.LBB2_15
# %bb.20:                               # %next.249
    movq	%r15, %rdi
    leaq	24(%rbp), %r13
    movq	24(%rbp), %r15
    movq	%r14, %rsi
    movq	%r14, %rdx
    movq	96(%rsp), %rcx
    movq	%rax, %r12
    callq	asmx_elf_word@PLT
    movq	%rax, %r14
    addq	%r15, %r14
    movd	%r12d, %xmm0
    movq	%r12, %xmm1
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
    movq	%xmm0, 16(%rbp)
    jmp	.LBB2_14
.LBB2_3:                                # %next.165
    movq	%rax, %rbp
    movl	$4, %edx
    movq	%r15, %rdi
    xorl	%esi, %esi
    movq	96(%rsp), %rcx
    callq	asmx_elf_word@PLT
    testq	%rax, %rax
    je	.LBB2_15
# %bb.4:                                # %next.174
    movq	%r13, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%rax, %rdx
    callq	asmx_elf_string@PLT
    testq	%rax, %rax
    je	.LBB2_15
# %bb.5:                                # %next.183
    movq	%rax, %r14
    movq	%rax, %rdi
    callq	asmx_is_data_name@PLT
    testq	%rax, %rax
    je	.LBB2_15
# %bb.6:                                # %next.188
    testq	%rbp, %rbp
    je	.LBB2_12
# %bb.7:                                # %next.190
    movq	8(%rsp), %rax                   # 8-byte Reload
    movzbl	(%rbp,%rax), %ecx
    cmpl	$3, %ecx
    movq	(%rsp), %rax                    # 8-byte Reload
    je	.LBB2_15
# %bb.8:                                # %next.190
    testl	%ecx, %ecx
    movq	80(%rsp), %r13
    jne	.LBB2_16
# %bb.9:                                # %next.195
    movq	144(%rax), %rsi
    movq	%r14, %rdi
    jmp	.LBB2_10
.LBB2_12:                               # %bb.external
    movq	(%rsp), %rax                    # 8-byte Reload
    movq	144(%rax), %r15
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_find_native_external_data@PLT
    testq	%rax, %rax
    movq	80(%rsp), %r13
    jne	.LBB2_17
# %bb.13:                               # %next.217
    movq	%r14, %rdi
    movq	%r15, %rsi
.LBB2_10:                               # %next.195
    callq	asmx_get_native_signature@PLT
    testq	%rax, %rax
    je	.LBB2_15
# %bb.11:                               # %next.204
    cmpq	$0, 24(%r13)
    jne	.LBB2_15
    jmp	.LBB2_17
.LBB2_16:                               # %next.232
    cmpb	$1, %r12b
    ja	.LBB2_15
.LBB2_17:                               # %bb.named
    addq	$8, %r13
.LBB2_14:                               # %common.ret.sink.split
    movd	%r14d, %xmm0
    movq	%r14, %xmm1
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
    xorl	%ebx, %ebx
.LBB2_15:                               # %common.ret
    movq	%rbx, %rax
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
.Lfunc_end2:
    .size	native_reloc_symbol, .Lfunc_end2-native_reloc_symbol
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	native_reloc_unpack,@function
native_reloc_unpack:                    # @native_reloc_unpack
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
    subq	$136, %rsp
    .cfi_def_cfa_offset 192
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%r8, 112(%rsp)                  # 8-byte Spill
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    movq	%rdx, 96(%rsp)                  # 8-byte Spill
    movq	200(%rsp), %rbp
    movq	120(%rsi), %r8
    xorl	%eax, %eax
    cmpq	$8, %rbp
    sete	%cl
    movl	$4294967295, %edx               # imm = 0xFFFFFFFF
    movl	$255, %r9d
    cmoveq	%rdx, %r9
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movl	$32, %edx
    movl	$8, %r9d
    cmoveq	%rdx, %r9
    movq	%r9, 8(%rsp)                    # 8-byte Spill
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    testq	%r8, %r8
    je	.LBB3_13
# %bb.1:                                # %next.339.lr.ph
    movq	200(%rsi), %rdx
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    movq	192(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    movq	280(%rsi), %rdx
    movq	%rdx, 48(%rsp)                  # 8-byte Spill
    movq	272(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    movq	152(%rsi), %rdx
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movq	40(%rsi), %rdx
    movq	%rdx, 128(%rsp)                 # 8-byte Spill
    movq	112(%rsi), %rdx
    addq	%rdi, %rdx
    movq	%rdx, 120(%rsp)                 # 8-byte Spill
    addq	32(%rsi), %rdi
    movq	%rdi, 64(%rsp)                  # 8-byte Spill
    movq	88(%rsi), %rdx
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movb	%cl, %al
    leaq	16(,%rax,8), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    xorl	%r13d, %r13d
    xorl	%r12d, %r12d
    .p2align	4
.LBB3_2:                                # %next.339
                                        # =>This Inner Loop Header: Depth=1
    movq	120(%rsp), %rax                 # 8-byte Reload
    leaq	(%rax,%r13), %r14
    movq	%r14, %rdi
    xorl	%esi, %esi
    movq	%rbp, %rdx
    movq	208(%rsp), %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r15
    movq	128(%rsp), %rax                 # 8-byte Reload
    subq	%r15, %rax
    setb	%cl
    cmpq	%r12, %r15
    jb	.LBB3_20
# %bb.3:                                # %next.339
                                        #   in Loop: Header=BB3_2 Depth=1
    testb	%cl, %cl
    jne	.LBB3_20
# %bb.4:                                # %next.339
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	%rbp, %rax
    jb	.LBB3_20
# %bb.5:                                # %next.365
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	$0, 216(%rsp)
    je	.LBB3_7
# %bb.6:                                # %bb.reversed_info
                                        #   in Loop: Header=BB3_2 Depth=1
    movl	$8, %esi
    movl	$4, %edx
    movq	%r14, %rdi
    xorl	%ecx, %ecx
    callq	asmx_elf_word@PLT
    movq	%rax, %r12
    movl	$12, %esi
    movl	$4, %edx
    movl	$1, %ecx
    movq	%r14, %rdi
    callq	asmx_elf_word@PLT
    jmp	.LBB3_8
    .p2align	4
.LBB3_7:                                # %next.367
                                        #   in Loop: Header=BB3_2 Depth=1
    movq	%r14, %rdi
    movq	%rbp, %rsi
    movq	%rbp, %rdx
    movq	208(%rsp), %rcx
    callq	asmx_elf_word@PLT
    movq	%rax, %r12
    andl	16(%rsp), %eax                  # 4-byte Folded Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
                                        # kill: def $cl killed $cl killed $rcx
    shrq	%cl, %r12
.LBB3_8:                                # %bb.validate
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	192(%rsp), %rax
    movq	80(%rsp), %rcx                  # 8-byte Reload
    jne	.LBB3_20
# %bb.9:                                # %next.399
                                        #   in Loop: Header=BB3_2 Depth=1
    imulq	%rcx, %r12
    movq	72(%rsp), %rax                  # 8-byte Reload
    subq	%r12, %rax
    jbe	.LBB3_20
# %bb.10:                               # %next.399
                                        #   in Loop: Header=BB3_2 Depth=1
    cmpq	%rcx, %rax
    jb	.LBB3_20
# %bb.11:                               # %next.415
                                        #   in Loop: Header=BB3_2 Depth=1
    addq	56(%rsp), %r12                  # 8-byte Folded Reload
    cmpq	$9, 32(%rsp)                    # 8-byte Folded Reload
    cmoveq	64(%rsp), %r14                  # 8-byte Folded Reload
    leaq	(%rbp,%rbp), %rsi
    cmoveq	%r15, %rsi
    movq	%r14, %rdi
    movq	%rbp, %rdx
    movq	208(%rsp), %r14
    movq	%r14, %rcx
    callq	asmx_elf_word@PLT
    cmpq	$8, %rbp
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
    movapd	.LCPI3_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rbx)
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
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 24(%rbx)
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	%r12, %rdi
    movq	48(%rsp), %rsi                  # 8-byte Reload
    movq	56(%rsp), %rdx                  # 8-byte Reload
    movq	112(%rsp), %rcx                 # 8-byte Reload
    movq	104(%rsp), %r8                  # 8-byte Reload
    movq	120(%rsp), %r9                  # 8-byte Reload
    pushq	%r14
    .cfi_adjust_cfa_offset 8
    pushq	%rbp
    .cfi_adjust_cfa_offset 8
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    callq	native_reloc_symbol@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    testq	%rax, %rax
    jne	.LBB3_20
# %bb.12:                               # %next.468
                                        #   in Loop: Header=BB3_2 Depth=1
    addq	%rbp, %r15
    addq	$32, %rbx
    addq	24(%rsp), %r13                  # 8-byte Folded Reload
    movq	%r15, %r12
    cmpq	%r13, 88(%rsp)                  # 8-byte Folded Reload
    jne	.LBB3_2
.LBB3_13:
    xorl	%eax, %eax
    jmp	.LBB3_21
.LBB3_20:
    movl	$1, %eax
.LBB3_21:                               # %common.ret
    addq	$136, %rsp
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
    .size	native_reloc_unpack, .Lfunc_end3-native_reloc_unpack
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	native_reloc_list,@function
native_reloc_list:                      # @native_reloc_list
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
    movq	%r9, %rbx
    movq	%r8, %r12
    movq	%rcx, %r14
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    cmpq	$0, 96(%rsp)
    jne	.LBB4_1
# %bb.2:                                # %entry
    movq	reloc_bytes_type@GOTPCREL(%rip), %rax
    jmp	.LBB4_3
.LBB4_1:
    movq	reloc_bytes_value@GOTPCREL(%rip), %rax
.LBB4_3:                                # %entry
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    xorl	%r15d, %r15d
    movq	%r12, %r13
    .p2align	4
.LBB4_4:                                # %bb.next
                                        # =>This Inner Loop Header: Depth=1
    movq	32(%rsp), %rbp                  # 8-byte Reload
    subq	$1, %r13
    jb	.LBB4_6
# %bb.5:                                # %next.493
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	(%r14), %rbp
.LBB4_6:                                # %bb.chunk
                                        #   in Loop: Header=BB4_4 Depth=1
    subq	%r15, %rbp
    movq	%rbp, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$8, %xmm3
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI4_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm3
    psrlq	$24, %xmm1
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm0
    packuswb	%xmm2, %xmm0
    packuswb	%xmm0, %xmm0
    packuswb	%xmm0, %xmm0
    psllq	$8, %xmm0
    por	%xmm3, %xmm0
    movq	%rbp, %rax
    shrq	$40, %rax
    movdqa	.LCPI4_2(%rip), %xmm2           # xmm2 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm0
    movd	%eax, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm2
    por	%xmm0, %xmm2
    movq	%rbp, %rax
    shrq	$48, %rax
    movdqa	.LCPI4_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%eax, %xmm0
    psllq	$48, %xmm0
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rbp, %rax
    shrq	$56, %rax
    pand	.LCPI4_4(%rip), %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8192(%rbx)
    movq	%rbx, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    leaq	8192(%rbx), %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	.LBB4_17
# %bb.7:                                # %next.525
                                        #   in Loop: Header=BB4_4 Depth=1
    cmpq	$0, 96(%rsp)
    je	.LBB4_15
# %bb.8:                                # %next.527
                                        #   in Loop: Header=BB4_4 Depth=1
    addq	24(%rsp), %r15                  # 8-byte Folded Reload
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	%r15, %rsi
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    callq	asmx_emit_native_hex@PLT
    testq	%r12, %r12
    je	.LBB4_17
# %bb.9:                                # %next.527
                                        #   in Loop: Header=BB4_4 Depth=1
    testq	%rax, %rax
    jne	.LBB4_17
# %bb.10:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	24(%r14), %rax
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
    movapd	.LCPI4_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm4
    andpd	%xmm5, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI4_1(%rip), %xmm6           # xmm6 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm6, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movdqa	.LCPI4_5(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm8, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    movdqa	.LCPI4_4(%rip), %xmm7           # xmm7 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm7, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8192(%rbx)
    movq	16(%r14), %rax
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
    andpd	%xmm5, %xmm4
    andpd	%xmm5, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm6, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    pand	%xmm8, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm8, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rax
    pand	%xmm7, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 8200(%rbx)
    movq	8(%r14), %rcx
    movq	reloc_pointer_named@GOTPCREL(%rip), %rsi
    testq	%rcx, %rcx
    jne	.LBB4_12
# %bb.11:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	reloc_pointer_section@GOTPCREL(%rip), %rsi
.LBB4_12:                               # %bb.pointer_value
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	%rbx, %rdi
    leaq	8192(%rbx), %rdx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    jmp	.LBB4_13
    .p2align	4
.LBB4_15:                               # %bb.pointer
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	reloc_pointer_type@GOTPCREL(%rip), %rdi
    testq	%r12, %r12
    je	.LBB4_16
.LBB4_13:                               # %bb.advance
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	fputs@PLT
    movl	%eax, %ecx
    movl	$1, %eax
    cmpl	$-1, %ecx
    je	.LBB4_17
# %bb.14:                               # %next.585
                                        #   in Loop: Header=BB4_4 Depth=1
    movq	(%r14), %r15
    addq	104(%rsp), %r15
    addq	$32, %r14
    movq	%r13, %r12
    jmp	.LBB4_4
.LBB4_16:
    xorl	%eax, %eax
.LBB4_17:                               # %bb.done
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
.Lfunc_end4:
    .size	native_reloc_list, .Lfunc_end4-native_reloc_list
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_emit_native_relocated,@function
asmx_emit_native_relocated:             # @asmx_emit_native_relocated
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 48(%rsp)                   # 8-byte Spill
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	(%rdx), %rbx
    movq	8(%rdx), %rdi
    xorl	%ebp, %ebp
    cmpq	$2, %rdi
    sete	%cl
    xorl	%eax, %eax
    movq	24(%rdx), %rsi
    cmpq	$2, %rbx
    sete	%dl
    movl	$1, %r14d
    jne	.LBB5_5
# %bb.1:                                # %bb.wide_machine
    cmpq	$61, %rsi
    jg	.LBB5_8
# %bb.2:                                # %bb.wide_machine
    addq	$-8, %rsi
    cmpq	$35, %rsi
    ja	.LBB5_35
# %bb.3:                                # %bb.wide_machine
    leaq	.LJTI5_0(%rip), %r8
    movslq	(%r8,%rsi,4), %rsi
    addq	%r8, %rsi
    jmpq	*%rsi
.LBB5_4:                                # %bb.mips64
    movq	%r9, %r13
    xorl	%esi, %esi
    cmpq	$2, %rdi
    setne	%sil
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movl	$18, %esi
    jmp	.LBB5_15
.LBB5_5:                                # %next.619
    cmpq	$39, %rsi
    jg	.LBB5_12
# %bb.6:                                # %next.619
    cmpq	$3, %rsi
    je	.LBB5_14
# %bb.7:                                # %next.619
    cmpq	$8, %rsi
    je	.LBB5_18
    jmp	.LBB5_35
.LBB5_8:                                # %bb.wide_machine
    cmpq	$242, %rsi
    jg	.LBB5_16
# %bb.9:                                # %bb.wide_machine
    cmpq	$62, %rsi
    je	.LBB5_14
# %bb.10:                               # %bb.wide_machine
    cmpq	$183, %rsi
    jne	.LBB5_35
# %bb.11:                               # %bb.arm64
    movq	%r9, %r13
    movl	$257, %esi                      # imm = 0x101
    jmp	.LBB5_19
.LBB5_12:                               # %next.619
    cmpq	$243, %rsi
    je	.LBB5_14
# %bb.13:                               # %next.619
    cmpq	$40, %rsi
    je	.LBB5_18
    jmp	.LBB5_35
.LBB5_14:
    movq	%r9, %r13
    movq	$0, 8(%rsp)                     # 8-byte Folded Spill
    movl	$1, %esi
.LBB5_15:                               # %bb.check_target
    movq	%rsi, (%rsp)                    # 8-byte Spill
    jmp	.LBB5_20
.LBB5_16:                               # %bb.wide_machine
    cmpq	$243, %rsi
    je	.LBB5_18
# %bb.17:                               # %bb.wide_machine
    cmpq	$258, %rsi                      # imm = 0x102
    jne	.LBB5_35
.LBB5_18:                               # %bb.arm_or_mips
    movq	%r9, %r13
    movl	$2, %esi
.LBB5_19:                               # %bb.check_target
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	$0, 8(%rsp)                     # 8-byte Folded Spill
.LBB5_20:                               # %bb.check_target
    movq	128(%rsp), %rdi
    movb	%cl, %bpl
    movb	%dl, %al
    leaq	4(,%rax,4), %rsi
    movq	%rsi, 40(%rsp)                  # 8-byte Spill
    movq	%rbp, %rdx
    callq	native_reloc_target@PLT
    movl	$1, %r14d
    testq	%rax, %rax
    je	.LBB5_35
# %bb.21:                               # %next.632
    movq	%r15, 64(%rsp)                  # 8-byte Spill
    movq	136(%rsp), %r15
    leaq	8408(%r15), %r8
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%r12, %rdx
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	%r8, 56(%rsp)                   # 8-byte Spill
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB5_35
# %bb.22:                               # %next.653
    cmpq	$1, 8416(%r15)
    jne	.LBB5_35
# %bb.23:                               # %next.659
    leaq	8488(%r15), %r8
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%r12, %rdx
    movq	%r13, %rcx
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB5_35
# %bb.24:                               # %next.672
    movq	8496(%r15), %rax
    cmpq	$9, %rax
    je	.LBB5_26
# %bb.25:                               # %next.672
    cmpq	$4, %rax
    jne	.LBB5_35
.LBB5_26:                               # %next.683
    movq	%rbx, %rcx
    xorq	$2, %rcx
    movq	%rax, %rdx
    xorq	$9, %rdx
    orq	%rcx, %rdx
    je	.LBB5_35
# %bb.27:                               # %next.688
    xorl	%ecx, %ecx
    cmpq	$4, %rax
    movq	40(%rsp), %r13                  # 8-byte Reload
    cmoveq	%r13, %rcx
    leaq	(%rcx,%r13,2), %rcx
    cmpq	%rcx, 8560(%r15)
    jne	.LBB5_35
# %bb.28:                               # %next.703
    movq	8528(%r15), %rax
    movq	%rax, %rdx
    shrq	$32, %rdx
    je	.LBB5_33
# %bb.29:
    xorl	%edx, %edx
    divq	%rcx
    jmp	.LBB5_34
.LBB5_30:                               # %bb.sparc
    movq	%r9, %r13
    movl	$32, %esi
    jmp	.LBB5_19
.LBB5_31:                               # %bb.powerpc
    movq	%r9, %r13
    movl	$38, %esi
    jmp	.LBB5_19
.LBB5_32:                               # %bb.s390x
    movq	%r9, %r13
    movl	$22, %esi
    jmp	.LBB5_19
.LBB5_33:
                                        # kill: def $eax killed $eax killed $rax
    xorl	%edx, %edx
    divl	%ecx
                                        # kill: def $edx killed $edx def $rdx
                                        # kill: def $eax killed $eax def $rax
.LBB5_34:                               # %next.703.split
    testq	%rdx, %rdx
    je	.LBB5_36
.LBB5_35:                               # %common.ret
    movq	%r14, %rax
    addq	$72, %rsp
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
.LBB5_36:                               # %next.710
    .cfi_def_cfa_offset 128
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    leaq	8568(%r15), %r8
    movq	8536(%r15), %rcx
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%r12, %rdx
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB5_35
# %bb.37:                               # %next.728
    cmpq	$2, 8576(%r15)
    jne	.LBB5_35
# %bb.38:                               # %next.734
    xorl	%eax, %eax
    cmpq	$2, %rbx
    sete	%al
    leaq	16(,%rax,8), %rax
    cmpq	%rax, 8640(%r15)
    jne	.LBB5_35
# %bb.39:                               # %next.743
    leaq	8648(%r15), %r8
    movq	8616(%r15), %rcx
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	%r12, %rdx
    callq	asmx_elf_section@PLT
    testq	%rax, %rax
    je	.LBB5_35
# %bb.40:                               # %next.758
    cmpq	$3, 8656(%r15)
    jne	.LBB5_35
# %bb.41:                               # %next.764
    movl	$32, %esi
    movq	32(%rsp), %rdi                  # 8-byte Reload
    callq	calloc@PLT
    testq	%rax, %rax
    movq	64(%rsp), %rcx                  # 8-byte Reload
    je	.LBB5_35
# %bb.42:                               # %next.770
    movq	%rax, %rbx
    movq	56(%r12), %rdx
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	56(%rsp), %rsi                  # 8-byte Reload
    movq	128(%rsp), %r15
    movq	%r15, %r8
    movq	%rax, %r9
    pushq	8(%rsp)                         # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	%rbp
    .cfi_adjust_cfa_offset 8
    pushq	%r13
    .cfi_adjust_cfa_offset 8
    pushq	24(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	native_reloc_unpack@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movl	$1, %r14d
    testq	%rax, %rax
    jne	.LBB5_43
# %bb.44:                               # %next.795
    movq	136(%rsp), %rax
    leaq	8192(%rax), %r13
    movq	(%r15), %r12
    cmpq	$0, 144(%rsp)
    jne	.LBB5_46
# %bb.45:                               # %next.795
    movq	reloc_constant@GOTPCREL(%rip), %rcx
    jmp	.LBB5_47
.LBB5_46:
    movq	reloc_global@GOTPCREL(%rip), %rcx
.LBB5_47:                               # %next.795
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	136(%rsp), %r15
    addq	8440(%r15), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	8448(%r15), %rbp
    movq	48(%rsp), %rax                  # 8-byte Reload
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8192(%r15)
    movq	reloc_section_header@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r13, %rdx
    callq	asmx_render@PLT
    movq	%r15, %rdi
    movq	%r12, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_43
# %bb.48:                               # %next.832
    movq	%r12, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	136(%rsp), %r9
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	$0
    .cfi_adjust_cfa_offset 8
    callq	native_reloc_list@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testq	%rax, %rax
    je	.LBB5_50
.LBB5_49:
    movq	%rax, %r14
.LBB5_43:                               # %bb.release
    movq	%rbx, %rdi
    callq	free@PLT
    jmp	.LBB5_35
.LBB5_50:                               # %next.850
    movq	reloc_list_bridge@GOTPCREL(%rip), %rdi
    movq	%r12, %rsi
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_43
# %bb.51:                               # %next.858
    movq	%r12, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    movq	%rbp, %rdx
    movq	%rbx, %rcx
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	136(%rsp), %r9
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	$1
    .cfi_adjust_cfa_offset 8
    callq	native_reloc_list@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testq	%rax, %rax
    jne	.LBB5_49
# %bb.53:                               # %next.876
    movq	136(%rsp), %rax
    movq	8472(%rax), %rax
    cmpq	$1, %rax
    adcq	$0, %rax
    leaq	-1(%rax), %rcx
    testq	%rcx, %rax
    jne	.LBB5_43
# %bb.54:                               # %next.888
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	136(%rsp), %r14
    movq	%xmm0, 8192(%r14)
    movq	reloc_list_finish@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r14, %rdi
    movq	%r12, %rsi
    callq	fputs@PLT
    xorl	%r14d, %r14d
    cmpl	$-1, %eax
    sete	%r14b
    jmp	.LBB5_43
.Lfunc_end5:
    .size	asmx_emit_native_relocated, .Lfunc_end5-asmx_emit_native_relocated
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_4-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_31-.LJTI5_0
    .long	.LBB5_32-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_35-.LJTI5_0
    .long	.LBB5_30-.LJTI5_0
                                        # -- End function
    .type	reloc_targets64_le,@object      # @reloc_targets64_le
    .globl	reloc_targets64_le
reloc_targets64_le:
    .asciz	"x86_64\000aarch64\000arm64\000riscv64\000loongarch64\000powerpc64le\000mips64el\000"
    .size	reloc_targets64_le, 63

    .type	reloc_targets64_be,@object      # @reloc_targets64_be
    .globl	reloc_targets64_be
reloc_targets64_be:
    .asciz	"powerpc64\000s390x\000mips64\000sparc64\000sparcv9\000aarch64_be\000"
    .size	reloc_targets64_be, 51

    .type	reloc_targets32_le,@object      # @reloc_targets32_le
    .globl	reloc_targets32_le
reloc_targets32_le:
    .asciz	"i386\000i486\000i586\000i686\000arm\000armv7\000thumb\000thumbv7\000riscv32\000mipsel\000wasm32\000"
    .size	reloc_targets32_le, 67

    .type	reloc_targets32_be,@object      # @reloc_targets32_be
    .globl	reloc_targets32_be
reloc_targets32_be:
    .asciz	"mips\000armeb\000armebv7\000thumbeb\000powerpc\000sparc\000"
    .size	reloc_targets32_be, 42

    .type	reloc_other_targets,@object     # @reloc_other_targets
    .globl	reloc_other_targets
reloc_other_targets:
    .asciz	"x86_64-\000aarch64-\000arm64-\000riscv64-\000loongarch64-\000s390x-\000powerpc64-\000powerpc64le-\000mips64-\000mips64el-\000sparcv9-\000sparc64-\000i386-\000i686-\000armv7-\000thumbv7-\000riscv32-\000wasm32-\000mips-\000mipsel-\000"
    .size	reloc_other_targets, 173

    .type	reloc_wrong_target,@object      # @reloc_wrong_target
    .globl	reloc_wrong_target
reloc_wrong_target:
    .asciz	"asmx: source data pointer relocations require a 64-bit little-endian target\n"
    .size	reloc_wrong_target, 77

    .type	reloc_wrong_target_be,@object   # @reloc_wrong_target_be
    .globl	reloc_wrong_target_be
reloc_wrong_target_be:
    .asciz	"asmx: source data pointer relocations require a 64-bit big-endian target\n"
    .size	reloc_wrong_target_be, 74

    .type	reloc_wrong_target32_le,@object # @reloc_wrong_target32_le
    .globl	reloc_wrong_target32_le
reloc_wrong_target32_le:
    .asciz	"asmx: source data pointer relocations require a 32-bit little-endian target\n"
    .size	reloc_wrong_target32_le, 77

    .type	reloc_wrong_target32_be,@object # @reloc_wrong_target32_be
    .globl	reloc_wrong_target32_be
reloc_wrong_target32_be:
    .asciz	"asmx: source data pointer relocations require a 32-bit big-endian target\n"
    .size	reloc_wrong_target32_be, 74

    .type	reloc_x32,@object               # @reloc_x32
    .globl	reloc_x32
reloc_x32:
    .asciz	"x32"
    .size	reloc_x32, 4

    .type	reloc_ilp32,@object             # @reloc_ilp32
    .globl	reloc_ilp32
reloc_ilp32:
    .asciz	"ilp32"
    .size	reloc_ilp32, 6

    .type	reloc_section_header,@object    # @reloc_section_header
    .globl	reloc_section_header
reloc_section_header:
    .asciz	"@asmx.data.#0 = private #s <{ "
    .size	reloc_section_header, 31

    .type	reloc_global,@object            # @reloc_global
    .globl	reloc_global
reloc_global:
    .asciz	"global"
    .size	reloc_global, 7

    .type	reloc_constant,@object          # @reloc_constant
    .globl	reloc_constant
reloc_constant:
    .asciz	"constant"
    .size	reloc_constant, 9

    .type	reloc_bytes_type,@object        # @reloc_bytes_type
    .globl	reloc_bytes_type
reloc_bytes_type:
    .asciz	"[#0 x i8]"
    .size	reloc_bytes_type, 10

    .type	reloc_bytes_value,@object       # @reloc_bytes_value
    .globl	reloc_bytes_value
reloc_bytes_value:
    .asciz	"[#0 x i8] "
    .size	reloc_bytes_value, 11

    .type	reloc_pointer_type,@object      # @reloc_pointer_type
    .globl	reloc_pointer_type
reloc_pointer_type:
    .asciz	", ptr, "
    .size	reloc_pointer_type, 8

    .type	reloc_pointer_named,@object     # @reloc_pointer_named
    .globl	reloc_pointer_named
reloc_pointer_named:
    .asciz	", ptr getelementptr (i8, ptr @#s, i64 #0), "
    .size	reloc_pointer_named, 44

    .type	reloc_pointer_section,@object   # @reloc_pointer_section
    .globl	reloc_pointer_section
reloc_pointer_section:
    .asciz	", ptr getelementptr (i8, ptr @asmx.data.#1, i64 #0), "
    .size	reloc_pointer_section, 54

    .type	reloc_list_bridge,@object       # @reloc_list_bridge
    .globl	reloc_list_bridge
reloc_list_bridge:
    .asciz	" }> <{ "
    .size	reloc_list_bridge, 8

    .type	reloc_list_finish,@object       # @reloc_list_finish
    .globl	reloc_list_finish
reloc_list_finish:
    .asciz	" }>, align #0\n"
    .size	reloc_list_finish, 15

    .section	".note.GNU-stack","",@progbits
