    .att_syntax
    .file	"<stdin>"
    .text
    .globl	packed_operand                  # -- Begin function packed_operand
    .type	packed_operand,@function
packed_operand:                         # @packed_operand
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%r14
    .cfi_def_cfa_offset 16
    pushq	%rbx
    .cfi_def_cfa_offset 24
    pushq	%rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    cmpb	$37, (%rdi)
    jne	.LBB0_5
# %bb.1:                                # %next.7
    movzbl	1(%rdi), %ebx
    addq	$-120, %rbx
    cmpq	$1, %rbx
    ja	.LBB0_5
# %bb.2:                                # %next.15
    movzwl	2(%rdi), %eax
    cmpl	$28013, %eax                    # imm = 0x6D6D
    jne	.LBB0_5
# %bb.3:                                # %next.21
    movzbl	4(%rdi), %eax
    addb	$-58, %al
    cmpb	$-10, %al
    jb	.LBB0_5
# %bb.4:                                # %next.31
    addq	$4, %rdi
    movq	%rsi, %r14
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB0_5
# %bb.7:                                # %next.38
    movq	(%r14), %rdi
    movb	%bl, 64(%r14)
    callq	asmx_x86_packed_name@PLT
    jmp	.LBB0_6
.LBB0_5:
    xorl	%eax, %eax
.LBB0_6:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	packed_operand, .Lfunc_end0-packed_operand
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function packed_copy
.LCPI1_0:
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
    .globl	packed_copy
    .type	packed_copy,@function
packed_copy:                            # @packed_copy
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
    subq	$16, %rsp
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %rbx
    movq	%rsi, %r14
    movq	%rdi, %rax
    xorl	%edx, %edx
    testq	%r8, %r8
    setne	%dl
    movd	%ebx, %xmm6
    movq	%rbx, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI1_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm1
    andpd	%xmm2, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movd	%ecx, %xmm0
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm3               # xmm3 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm3, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm0            # xmm0 = xmm0[0],xmm5[0],xmm0[1],xmm5[1]
    testq	%rcx, %rcx
    jne	.LBB1_1
# %bb.2:                                # %entry
    movq	packed_zero_word@GOTPCREL(%rip), %r15
    jmp	.LBB1_3
.LBB1_1:
    movq	packed_copy_word@GOTPCREL(%rip), %r15
.LBB1_3:                                # %entry
    leaq	2(,%rdx,2), %r12
    xorl	%r13d, %r13d
    punpcklqdq	%xmm0, %xmm6            # xmm6 = xmm6[0],xmm0[0]
    movdqa	%xmm6, (%rsp)                   # 16-byte Spill
    .p2align	4
.LBB1_4:                                # %next.61
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%r13b, %ecx
    movq	%rcx, (%r14)
    movdqu	%xmm6, 8(%r14)
    movq	%rax, %rdi
    movq	%r15, %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movdqa	(%rsp), %xmm6                   # 16-byte Reload
    incq	%r13
    cmpq	%r13, %r12
    jne	.LBB1_4
# %bb.5:                                # %bb.complete
    movl	$1, %eax
    addq	$16, %rsp
    .cfi_def_cfa_offset 48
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
.Lfunc_end1:
    .size	packed_copy, .Lfunc_end1-packed_copy
    .cfi_endproc
                                        # -- End function
    .globl	packed_access                   # -- Begin function packed_access
    .type	packed_access,@function
packed_access:                          # @packed_access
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
    movq	%r9, %r15
    movq	%r8, %rbx
    movq	%rsi, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdx
    movq	%r14, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB2_1
# %bb.3:                                # %next.104
    movq	16(%r14), %r9
    movq	24(%r14), %rsi
    movq	packed_shapes@GOTPCREL(%rip), %rcx
    leaq	(%rcx,%r15,8), %rcx
    addq	$48, %rcx
    cmpq	$0, 32(%rsp)
    jne	.LBB2_4
# %bb.5:                                # %next.104
    movq	packed_vload@GOTPCREL(%rip), %rdx
    movq	%rbx, %r8
    movq	%rsi, %rbx
    jmp	.LBB2_6
.LBB2_1:                                # %common.ret
    xorl	%eax, %eax
    jmp	.LBB2_2
.LBB2_4:
    movq	packed_vstore@GOTPCREL(%rip), %rdx
    movq	%r9, %r8
    movq	%rsi, %r9
.LBB2_6:                                # %next.104
    movq	%rax, %rdi
    movq	%r14, %rsi
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    callq	asmx_expand_native_vector@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
.LBB2_2:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	packed_access, .Lfunc_end2-packed_access
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_x86_packed           # -- Begin function asmx_lower_x86_packed
    .type	asmx_lower_x86_packed,@function
asmx_lower_x86_packed:                  # @asmx_lower_x86_packed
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
    movq	%rcx, %r13
    movq	%rdx, %rbp
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r15
    movq	packed_vzero@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB3_4
# %bb.1:                                # %bb.zero_all_upper
    cmpq	$1, %r13
    jne	.LBB3_6
# %bb.2:                                # %next.635.preheader
    xorl	%edi, %edi
    callq	asmx_x86_packed_name@PLT
    movq	packed_zero_upper@GOTPCREL(%rip), %r15
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$1, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$2, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$3, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$4, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$5, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$6, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$7, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$8, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$9, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$10, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$11, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$12, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$13, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$14, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movl	$15, %edi
    callq	asmx_x86_packed_name@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    movq	%rbx, %rdx
    movq	%rax, %rcx
.LBB3_3:                                # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB3_7
.LBB3_4:                                # %next.167
    cmpq	$4, %r13
    jb	.LBB3_6
# %bb.8:                                # %next.171
    movzbl	(%r15), %r12d
    xorl	%edi, %edi
    cmpb	$118, %r12b
    sete	%dil
    addq	%r15, %rdi
    movq	packed_operations@GOTPCREL(%rip), %rsi
    movl	$10, %edx
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.9:                                # %next.187
    movzbl	8(%rax), %edx
    testq	%rdx, %rdx
    je	.LBB3_13
# %bb.10:                               # %next.193
    movb	%r12b, 22(%rsp)                 # 1-byte Spill
    cmpb	$118, %r12b
    sete	%cl
    cmpq	$9, %rdx
    setne	%r12b
    sete	%sil
    andb	%cl, %r12b
    movl	%r12d, %ecx
    xorb	$1, %cl
    movzbl	%cl, %ecx
    leaq	-6(,%rcx,2), %r15
    addq	%r13, %r15
    cmpq	$7, %r15
    ja	.LBB3_6
# %bb.19:                               # %next.209
    movq	16(%rbp,%r15,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.20:                               # %next.226
    movb	%sil, 23(%rsp)                  # 1-byte Spill
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movzbl	9(%rax), %eax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	-8(%rbp,%r13,8), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB3_6
# %bb.21:                               # %next.240
    movzbl	64(%rbx), %esi
    movzbl	%sil, %r9d
    cmpb	$118, 22(%rsp)                  # 1-byte Folded Reload
    je	.LBB3_34
# %bb.22:                               # %next.240
    movl	%r9d, %eax
    andl	$1, %eax
    jne	.LBB3_6
.LBB3_34:                               # %next.249
    leaq	8(%rbp), %rdx
    testq	%r15, %r15
    movq	%r9, 24(%rsp)                   # 8-byte Spill
    je	.LBB3_50
# %bb.35:
    movq	packed_memory_input@GOTPCREL(%rip), %r8
.LBB3_36:                               # %bb.second_operand
    movq	32(%rsp), %rcx                  # 8-byte Reload
    cmpl	$9, %ecx
    movq	48(%rsp), %rax                  # 8-byte Reload
    cmoveq	%r8, %rax
    testb	%r12b, %r12b
    je	.LBB3_40
# %bb.37:                               # %next.274
    movq	-16(%rbp,%r13,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_6
# %bb.38:                               # %next.287
    movl	%esi, %r12d
    movq	%rdx, 64(%rsp)                  # 8-byte Spill
    movq	%r8, 40(%rsp)                   # 8-byte Spill
    movq	-24(%rbp,%r13,8), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.39:                               # %next.299
    cmpb	%r12b, 64(%rbx)
    movq	24(%rsp), %r9                   # 8-byte Reload
    movq	32(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	64(%rsp), %rdx                  # 8-byte Reload
    jne	.LBB3_6
.LBB3_40:                               # %bb.arithmetic
    cmpl	$5, %ecx
    jne	.LBB3_57
# %bb.41:                               # %bb.arithmetic
    cmpq	%r8, %rax
    jne	.LBB3_57
# %bb.42:                               # %bb.zero_vector
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	48(%rsp), %rbp                  # 8-byte Reload
    movq	%rbp, %rdx
    xorl	%ecx, %ecx
    movq	%r9, %r8
    jmp	.LBB3_43
.LBB3_13:                               # %bb.move
    cmpq	$4, %r13
    jne	.LBB3_24
# %bb.14:                               # %bb.move_register
    movq	16(%rbp), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_6
# %bb.15:                               # %next.544
    movq	8(%rbp), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.16:                               # %next.553
    movq	%rax, %r15
    movb	%r12b, 22(%rsp)                 # 1-byte Spill
    movzbl	64(%rbx), %r12d
    movq	24(%rbp), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    movq	%rax, %rbp
    xorl	%eax, %eax
    testq	%rbp, %rbp
    je	.LBB3_7
# %bb.17:                               # %next.564
    movzbl	%r12b, %r12d
    cmpb	%r12b, 64(%rbx)
    setne	%cl
    movl	%r12d, %edx
    andl	$1, %edx
    cmpb	$118, 22(%rsp)                  # 1-byte Folded Reload
    cmovel	%eax, %edx
    orb	%cl, %dl
    jne	.LBB3_7
# %bb.18:                               # %next.579
    movl	$2, %ecx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    callq	asmx_x86_sync_low@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rdx
    movq	%r15, %rcx
    movq	%r12, 24(%rsp)                  # 8-byte Spill
    movq	%r12, %r8
.LBB3_43:                               # %bb.updated
    callq	packed_copy@PLT
    jmp	.LBB3_70
.LBB3_24:                               # %next.438
    leaq	-12(%r13), %rax
    cmpq	$-6, %rax
    jb	.LBB3_6
# %bb.28:                               # %next.444
    movq	8(%rbp), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    testq	%rax, %rax
    je	.LBB3_45
# %bb.29:                               # %bb.store
    movq	16(%rbp), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.30:                               # %bb.memory.thread
    movzbl	64(%rbx), %edx
    cmpb	$118, %r12b
    je	.LBB3_54
# %bb.31:                               # %bb.memory.thread
    movl	%edx, %ecx
    andl	$1, %ecx
    jne	.LBB3_6
.LBB3_54:                               # %next.509
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movb	%r12b, 22(%rsp)                 # 1-byte Spill
    addq	$24, %rbp
    addq	$-3, %r13
    movl	$2, %ecx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%rax, %rdx
    movq	%rax, %r15
    callq	asmx_x86_sync_low@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    movq	%r15, %r12
    movq	%r15, %rcx
    movq	%rbp, %r15
    movq	%rcx, %rbp
.LBB3_55:                               # %bb.transferred
    movq	%rax, (%rsp)
    movq	%rbx, %rsi
    movq	%r15, %rdx
    movq	%r13, %rcx
    movq	%rbp, %r8
    movq	24(%rsp), %r9                   # 8-byte Reload
    callq	packed_access@PLT
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    testq	%r12, %r12
    jne	.LBB3_7
# %bb.56:                               # %bb.transferred
    testq	%rcx, %rcx
    jne	.LBB3_70
    jmp	.LBB3_7
.LBB3_45:                               # %next.453
    leaq	8(%rbp), %r15
    movq	-24(%r15,%r13,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.46:                               # %next.468
    movb	%r12b, 22(%rsp)                 # 1-byte Spill
    movq	%rax, %r12
    movq	-8(%rbp,%r13,8), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.47:                               # %bb.memory
    movq	%rax, %rbp
    addq	$-3, %r13
    movzbl	64(%rbx), %ecx
    xorl	%eax, %eax
    cmpb	$118, 22(%rsp)                  # 1-byte Folded Reload
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    je	.LBB3_76
# %bb.48:                               # %bb.memory
                                        # kill: def $ecx killed $ecx killed $rcx
    movq	%r14, %rdi
    andl	$1, %ecx
    jne	.LBB3_7
    jmp	.LBB3_55
.LBB3_50:                               # %next.252
    movb	%sil, 40(%rsp)                  # 1-byte Spill
    movq	(%rdx), %rdi
    movq	%rbx, %rsi
    callq	packed_operand@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.51:                               # %next.261
    movq	%rax, %r8
    movzbl	40(%rsp), %esi                  # 1-byte Folded Reload
    cmpb	%sil, 64(%rbx)
    movq	24(%rsp), %r9                   # 8-byte Reload
    leaq	8(%rbp), %rdx
    jne	.LBB3_6
    jmp	.LBB3_36
.LBB3_57:                               # %next.316
    cmpq	$6, %rcx
    sete	%sil
    cmpq	$15, %rcx
    sete	%cl
    orb	%sil, %cl
    movq	%rax, %r13
    cmovneq	%r8, %r13
    movq	%r8, %rbp
    cmovneq	%rax, %rbp
    testq	%r15, %r15
    je	.LBB3_66
# %bb.58:                               # %next.351
    incq	%r15
    movq	$0, (%rsp)
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rcx
    callq	packed_access@PLT
    testq	%rax, %rax
    je	.LBB3_6
# %bb.59:                               # %next.369
    movq	%r14, %rdi
    callq	strlen@PLT
    addq	%r14, %rax
    movq	32(%rsp), %rcx                  # 8-byte Reload
    cmpl	$9, %ecx
    movq	56(%rsp), %r15                  # 8-byte Reload
    je	.LBB3_69
# %bb.60:                               # %next.377
    cmpq	$6, %rcx
    je	.LBB3_67
# %bb.61:                               # %next.377
    cmpl	$15, %ecx
    je	.LBB3_67
# %bb.62:                               # %next.379
    movl	$2, %ecx
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    jmp	.LBB3_68
.LBB3_66:                               # %bb.join_first
    movl	$2, %ecx
    movq	%rax, %r12
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	%r8, %r15
    callq	asmx_x86_sync_low@PLT
    cmpq	%r15, %r12
    movq	56(%rsp), %r15                  # 8-byte Reload
    je	.LBB3_69
.LBB3_67:                               # %bb.join_second
    movl	$2, %ecx
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rdx
.LBB3_68:                               # %bb.expanded
    callq	asmx_x86_sync_low@PLT
.LBB3_69:                               # %bb.expanded
    xorl	%esi, %esi
    movzbl	23(%rsp), %ecx                  # 1-byte Folded Reload
    movb	%cl, %sil
    movq	32(%rsp), %rcx                  # 8-byte Reload
    leaq	(%rcx,%rcx,2), %rdx
    shll	$2, %edx
    addq	packed_portable@GOTPCREL(%rip), %rdx
    shll	$4, %r15d
    addq	packed_shapes@GOTPCREL(%rip), %r15
    movq	24(%rsp), %rcx                  # 8-byte Reload
    leaq	(%r15,%rcx,8), %rcx
    movq	%rsi, 8(%rsp)
    movq	%rbp, (%rsp)
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	48(%rsp), %rbp                  # 8-byte Reload
    movq	%rbp, %r8
    movq	%r13, %r9
    callq	asmx_expand_native_vector@PLT
    testq	%rax, %rax
    je	.LBB3_6
.LBB3_70:                               # %bb.updated
    movq	%r14, %rdi
    callq	strlen@PLT
    addq	%rax, %r14
    movl	$3, %ecx
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%rbp, %rdx
    callq	asmx_x86_sync_low@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$118, 22(%rsp)                  # 1-byte Folded Reload
    jne	.LBB3_7
# %bb.71:                               # %bb.updated
    cmpq	$0, 24(%rsp)                    # 8-byte Folded Reload
    jne	.LBB3_7
# %bb.72:                               # %next.616
    movq	packed_zero_upper@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    jmp	.LBB3_3
.LBB3_6:
    xorl	%eax, %eax
.LBB3_7:                                # %common.ret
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
.LBB3_76:
    .cfi_def_cfa_offset 128
    movq	%r14, %rdi
    jmp	.LBB3_55
.Lfunc_end3:
    .size	asmx_lower_x86_packed, .Lfunc_end3-asmx_lower_x86_packed
    .cfi_endproc
                                        # -- End function
    .type	packed_operations,@object       # @packed_operations
    .section	.rodata,"a",@progbits
    .globl	packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"
    .size	packed_operations, 541

    .type	packed_portable,@object         # @packed_portable
    .globl	packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"
    .size	packed_portable, 192

    .type	packed_shapes,@object           # @packed_shapes
    .globl	packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"
    .size	packed_shapes, 96

    .type	packed_vzero,@object            # @packed_vzero
    .globl	packed_vzero
packed_vzero:
    .asciz	"vzeroupper"
    .size	packed_vzero, 11

    .type	packed_vload,@object            # @packed_vload
    .globl	packed_vload
packed_vload:
    .asciz	"vload"
    .size	packed_vload, 6

    .type	packed_vstore,@object           # @packed_vstore
    .globl	packed_vstore
packed_vstore:
    .asciz	"vstore"
    .size	packed_vstore, 7

    .type	packed_memory_input,@object     # @packed_memory_input
    .globl	packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"
    .size	packed_memory_input, 15

    .type	packed_copy_word,@object        # @packed_copy_word
    .globl	packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"
    .size	packed_copy_word, 40

    .type	packed_zero_word,@object        # @packed_zero_word
    .globl	packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"
    .size	packed_zero_word, 27

    .type	packed_zero_upper,@object       # @packed_zero_upper
    .globl	packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"
    .size	packed_zero_upper, 51

    .section	".note.GNU-stack","",@progbits
