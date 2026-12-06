    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_vector_table               # -- Begin function asmx_vector_table
    .type	asmx_vector_table,@function
asmx_vector_table:                      # @asmx_vector_table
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
    cmpb	$0, (%rdi)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %r15
    movq	%rdi, %rbx
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rbx,%r14)
    leaq	(%rbx,%r14), %rbx
    jne	.LBB0_2
.LBB0_4:
    xorl	%ebx, %ebx
.LBB0_5:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end0:
    .size	asmx_vector_table, .Lfunc_end0-asmx_vector_table
    .cfi_endproc
                                        # -- End function
    .globl	asmx_vector_short               # -- Begin function asmx_vector_short
    .type	asmx_vector_short,@function
asmx_vector_short:                      # @asmx_vector_short
# %bb.0:                                # %entry
    movl	$96, %ecx
    movl	$1, %eax
    cmpb	$0, (%rdi)
    je	.LBB1_4
    .p2align	4
.LBB1_2:                                # %next.25
                                        # =>This Inner Loop Header: Depth=1
    testq	%rcx, %rcx
    je	.LBB1_3
# %bb.5:                                # %bb.next.1
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 1(%rdi)
    je	.LBB1_4
# %bb.6:                                # %next.25.1
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 2(%rdi)
    je	.LBB1_4
# %bb.7:                                # %next.25.2
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 3(%rdi)
    je	.LBB1_4
# %bb.8:                                # %next.25.3
                                        #   in Loop: Header=BB1_2 Depth=1
    addq	$4, %rdi
    addq	$-4, %rcx
    cmpb	$0, (%rdi)
    jne	.LBB1_2
.LBB1_4:                                # %common.ret
    retq
.LBB1_3:
    xorl	%eax, %eax
    retq
.Lfunc_end1:
    .size	asmx_vector_short, .Lfunc_end1-asmx_vector_short
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_expand_native_vector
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
    .globl	asmx_expand_native_vector
    .type	asmx_expand_native_vector,@function
asmx_expand_native_vector:              # @asmx_expand_native_vector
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
    movq	%r9, %r12
    movq	%r8, %r13
    movq	%rsi, %rbx
    movq	%rdi, %r15
    leaq	80(%rsi), %r14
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rsi)
    leaq	144(%rsi), %rbp
    movq	vector_native_token@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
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
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r13d, %xmm1
    movq	%r13, %xmm2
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
    movdqu	%xmm0, 80(%rbx)
    movq	vector_native_comma@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    movd	%r12d, %xmm1
    movq	%r12, %xmm2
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
    movdqa	%xmm0, %xmm2
    punpcklqdq	%xmm1, %xmm2            # xmm2 = xmm2[0],xmm1[0]
    movdqu	%xmm2, 96(%rbx)
    movd	64(%rsp), %xmm1                 # xmm1 = mem[0],zero,zero,zero
    movq	64(%rsp), %xmm2                 # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 112(%rbx)
    xorl	%eax, %eax
    cmpq	$0, 72(%rsp)
    sete	%al
    leaq	4(,%rax,2), %rcx
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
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
    jmp	asmx_vector_expand@PLT          # TAILCALL
.Lfunc_end2:
    .size	asmx_expand_native_vector, .Lfunc_end2-asmx_expand_native_vector
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_vector_expand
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
    .globl	asmx_vector_expand
    .type	asmx_vector_expand,@function
asmx_vector_expand:                     # @asmx_vector_expand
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
    subq	$376, %rsp                      # imm = 0x178
    .cfi_def_cfa_offset 432
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	(%rdx), %r13
    cmpb	$118, (%r13)
    jne	.LBB3_3
# %bb.1:                                # %next.102
    movq	%rcx, %rbp
    cmpq	$4, %rcx
    jae	.LBB3_5
.LBB3_3:
    xorl	%ecx, %ecx
.LBB3_4:                                # %common.ret
    movq	%rcx, %rax
    addq	$376, %rsp                      # imm = 0x178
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
.LBB3_5:                                # %next.117.preheader
    .cfi_def_cfa_offset 432
    movq	8(%rdx), %rax
    movq	%rax, 128(%rsp)                 # 8-byte Spill
    leaq	1(%r13), %r15
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    .p2align	4
.LBB3_6:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%r15), %ebx
    testb	%bl, %bl
    je	.LBB3_12
# %bb.7:                                # %next.113
                                        #   in Loop: Header=BB3_6 Depth=1
    movq	%r15, %rax
    incq	%r15
    cmpb	$46, %bl
    jne	.LBB3_6
# %bb.8:                                # %bb.get_shape
    movq	%rdx, %r14
    movb	$0, (%rax)
    movq	vector_shapes@GOTPCREL(%rip), %r12
    addq	$8, %r12
    .p2align	4
.LBB3_9:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-8(%r12), %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_20
# %bb.10:                               # %next.13.i
                                        #   in Loop: Header=BB3_9 Depth=1
    cmpb	$0, 4(%r12)
    leaq	12(%r12), %r12
    jne	.LBB3_9
    jmp	.LBB3_3
.LBB3_12:
    movq	$0, 104(%rsp)                   # 8-byte Folded Spill
    movq	%rdx, %r14
    movl	$2, %r15d
    movq	$0, 72(%rsp)                    # 8-byte Folded Spill
    movq	$0, 80(%rsp)                    # 8-byte Folded Spill
    movq	$0, 16(%rsp)                    # 8-byte Folded Spill
.LBB3_13:                               # %bb.get_operation
    movq	vector_operations@GOTPCREL(%rip), %r12
    .p2align	4
.LBB3_14:                               # %next.6.i465
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_16
# %bb.15:                               # %next.13.i470
                                        #   in Loop: Header=BB3_14 Depth=1
    cmpb	$0, 48(%r12)
    leaq	48(%r12), %r12
    jne	.LBB3_14
    jmp	.LBB3_17
.LBB3_16:                               # %asmx_vector_table.exit476
    testq	%r12, %r12
    jne	.LBB3_28
.LBB3_17:                               # %next.6.i477.preheader
    movq	vector_extended@GOTPCREL(%rip), %r12
    .p2align	4
.LBB3_18:                               # %next.6.i477
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_22
# %bb.19:                               # %next.13.i482
                                        #   in Loop: Header=BB3_18 Depth=1
    cmpb	$0, 48(%r12)
    leaq	48(%r12), %r12
    jne	.LBB3_18
    jmp	.LBB3_23
.LBB3_20:                               # %asmx_vector_table.exit
    cmpq	$8, %r12
    je	.LBB3_3
# %bb.77:                               # %next.132
    movzbl	(%r12), %eax
    movzbl	1(%r12), %r15d
    xorl	%ecx, %ecx
    cmpb	$102, 2(%r12)
    sete	%cl
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    movq	%r15, 80(%rsp)                  # 8-byte Spill
                                        # kill: def $r15d killed $r15d killed $r15 def $r15
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    imull	%eax, %r15d
    shrl	$6, %r15d
    movq	%r15, 72(%rsp)                  # 8-byte Spill
    jmp	.LBB3_13
.LBB3_22:                               # %asmx_vector_table.exit488
    testq	%r12, %r12
    jne	.LBB3_28
.LBB3_23:                               # %next.6.i489.preheader
    movq	vector_arithmetic@GOTPCREL(%rip), %r12
    .p2align	4
.LBB3_24:                               # %next.6.i489
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB3_27
# %bb.25:                               # %next.13.i494
                                        #   in Loop: Header=BB3_24 Depth=1
    cmpb	$0, 48(%r12)
    leaq	48(%r12), %r12
    jne	.LBB3_24
    jmp	.LBB3_3
.LBB3_27:                               # %asmx_vector_table.exit500
    testq	%r12, %r12
    je	.LBB3_3
.LBB3_28:                               # %bb.classify
    movzbl	44(%r12), %r13d
    cmpl	$108, %r13d
    je	.LBB3_30
# %bb.29:                               # %bb.classify
    cmpl	$115, %r13d
    jne	.LBB3_55
.LBB3_30:                               # %bb.memory
    cmpq	$6, %rbp
    jne	.LBB3_3
# %bb.31:                               # %next.1019
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.32:                               # %next.1027
    movq	32(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.33:                               # %next.1035
    cmpb	$108, %r13b
    movq	24(%r14), %rax
    movq	40(%r14), %r12
    movq	%rax, %rbx
    cmoveq	%r12, %rbx
    movq	128(%rsp), %r14                 # 8-byte Reload
    cmoveq	%r14, %r12
    cmoveq	%rax, %r14
    movq	%r12, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.34:                               # %bb.next.i562.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%r12, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	48(%rsp), %rdi                  # 8-byte Reload
    cmpb	$0, (%rsi)
    je	.LBB3_40
.LBB3_35:                               # %next.25.i569
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_4
# %bb.36:                               # %bb.next.i562.1
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 1(%rsi)
    je	.LBB3_40
# %bb.37:                               # %next.25.i569.1
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 2(%rsi)
    je	.LBB3_40
# %bb.38:                               # %next.25.i569.2
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 3(%rsi)
    je	.LBB3_40
# %bb.39:                               # %next.25.i569.3
                                        #   in Loop: Header=BB3_35 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	.LBB3_35
.LBB3_40:                               # %bb.next.i574.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%r14, %rsi
    cmpb	$0, (%rsi)
    je	.LBB3_46
.LBB3_41:                               # %next.25.i581
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_4
# %bb.42:                               # %bb.next.i574.1
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 1(%rsi)
    je	.LBB3_46
# %bb.43:                               # %next.25.i581.1
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 2(%rsi)
    je	.LBB3_46
# %bb.44:                               # %next.25.i581.2
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 3(%rsi)
    je	.LBB3_46
# %bb.45:                               # %next.25.i581.3
                                        #   in Loop: Header=BB3_41 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	.LBB3_41
.LBB3_46:                               # %bb.next.i586.preheader
    movl	$96, %eax
    xorl	%ecx, %ecx
    movq	%rbx, %rsi
    cmpb	$0, (%rsi)
    je	.LBB3_52
.LBB3_47:                               # %next.25.i593
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_4
# %bb.48:                               # %bb.next.i586.1
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 1(%rsi)
    je	.LBB3_52
# %bb.49:                               # %next.25.i593.1
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 2(%rsi)
    je	.LBB3_52
# %bb.50:                               # %next.25.i593.2
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 3(%rsi)
    je	.LBB3_52
# %bb.51:                               # %next.25.i593.3
                                        #   in Loop: Header=BB3_47 Depth=1
    addq	$4, %rsi
    addq	$-4, %rax
    cmpb	$0, (%rsi)
    jne	.LBB3_47
.LBB3_52:                               # %next.1067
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
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rdx)
    movq	vector_pointer@GOTPCREL(%rip), %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpb	$108, %r13b
    jne	.LBB3_127
# %bb.53:                               # %next.1067
    movq	vector_load@GOTPCREL(%rip), %r14
    jmp	.LBB3_128
.LBB3_55:                               # %next.182
    testb	%bl, %bl
    je	.LBB3_3
# %bb.56:                               # %next.184
    movq	128(%rsp), %rbx                 # 8-byte Reload
    movq	%rbx, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.57:                               # %bb.next.i.preheader
    movl	$96, %edx
    xorl	%ecx, %ecx
    movq	48(%rsp), %rax                  # 8-byte Reload
    cmpb	$0, (%rbx)
    je	.LBB3_63
.LBB3_58:                               # %next.25.i
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB3_4
# %bb.59:                               # %bb.next.i.1
                                        #   in Loop: Header=BB3_58 Depth=1
    cmpb	$0, 1(%rbx)
    je	.LBB3_63
# %bb.60:                               # %next.25.i.1
                                        #   in Loop: Header=BB3_58 Depth=1
    cmpb	$0, 2(%rbx)
    je	.LBB3_63
# %bb.61:                               # %next.25.i.2
                                        #   in Loop: Header=BB3_58 Depth=1
    cmpb	$0, 3(%rbx)
    je	.LBB3_63
# %bb.62:                               # %next.25.i.3
                                        #   in Loop: Header=BB3_58 Depth=1
    addq	$4, %rbx
    addq	$-4, %rdx
    cmpb	$0, (%rbx)
    jne	.LBB3_58
.LBB3_63:                               # %next.194
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_3
# %bb.64:                               # %next.202
    movq	24(%r14), %rbx
    movl	$96, %edx
    xorl	%ecx, %ecx
    movq	%rbx, %rsi
    cmpb	$0, (%rsi)
    je	.LBB3_70
.LBB3_65:                               # %next.25.i509
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB3_4
# %bb.66:                               # %bb.next.i502.1
                                        #   in Loop: Header=BB3_65 Depth=1
    cmpb	$0, 1(%rsi)
    je	.LBB3_70
# %bb.67:                               # %next.25.i509.1
                                        #   in Loop: Header=BB3_65 Depth=1
    cmpb	$0, 2(%rsi)
    je	.LBB3_70
# %bb.68:                               # %next.25.i509.2
                                        #   in Loop: Header=BB3_65 Depth=1
    cmpb	$0, 3(%rsi)
    je	.LBB3_70
# %bb.69:                               # %next.25.i509.3
                                        #   in Loop: Header=BB3_65 Depth=1
    addq	$4, %rsi
    addq	$-4, %rdx
    cmpb	$0, (%rsi)
    jne	.LBB3_65
.LBB3_70:                               # %next.209
    cmpb	$112, %r13b
    jne	.LBB3_122
# %bb.71:                               # %bb.splat
    xorl	%ecx, %ecx
    xorl	%edi, %edi
    xorl	%r15d, %r15d
    xorl	%r12d, %r12d
    xorl	%edx, %edx
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    cmpq	$4, %rbp
    jne	.LBB3_4
.LBB3_72:                               # %bb.initialize
    movq	%rdi, 176(%rsp)                 # 8-byte Spill
    movq	%r15, 112(%rsp)                 # 8-byte Spill
    movq	%rbx, 152(%rsp)                 # 8-byte Spill
    movq	%r14, 24(%rsp)                  # 8-byte Spill
    movq	%rcx, 144(%rsp)                 # 8-byte Spill
    movq	$-1, %rdx
    movq	$-1, %rbx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    shlq	%cl, %rbx
    cmpq	$64, %rcx
    notq	%rbx
    cmoveq	%rdx, %rbx
    cmpq	$0, 72(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_75
# %bb.73:                               # %next.566.lr.ph
    xorl	%r14d, %r14d
    movq	vector_init@GOTPCREL(%rip), %rbp
    movq	72(%rsp), %r15                  # 8-byte Reload
.LBB3_74:                               # %next.566
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%r14w, %ecx
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rcx, (%rdx)
    movq	%rax, %rdi
    movq	%rbp, %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    incq	%r14
    cmpq	%r14, %r15
    jne	.LBB3_74
.LBB3_75:                               # %bb.lane_loop.preheader
    movq	80(%rsp), %rsi                  # 8-byte Reload
    testq	%rsi, %rsi
    je	.LBB3_179
# %bb.76:                               # %next.585.lr.ph
    movq	152(%rsp), %rcx                 # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 240(%rsp)
    movzwl	%cx, %ecx
    movzbl	240(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	248(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm4
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm3
    packuswb	%xmm0, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 208(%rsp)                # 16-byte Spill
    movd	%ebx, %xmm4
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
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 160(%rsp)                # 16-byte Spill
    movl	$64, %ecx
    movq	16(%rsp), %rbx                  # 8-byte Reload
    subq	%rbx, %rcx
    movd	%ecx, %xmm4
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 192(%rsp)                # 16-byte Spill
    movd	%r12d, %xmm7
    movq	%r12, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm7            # xmm7 = xmm7[0],xmm3[0],xmm7[1],xmm3[1]
    movq	176(%rsp), %rcx                 # 8-byte Reload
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
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movd	%ecx, %xmm5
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
    punpckldq	%xmm4, %xmm5            # xmm5 = xmm5[0],xmm4[0],xmm5[1],xmm4[1]
    movdqa	%xmm5, 352(%rsp)                # 16-byte Spill
    cmpb	$113, %r13b
    setne	%cl
    cmpq	$0, 104(%rsp)                   # 8-byte Folded Reload
    setne	%dl
    orb	%cl, %dl
    movb	%dl, 39(%rsp)                   # 1-byte Spill
    movq	112(%rsp), %rcx                 # 8-byte Reload
    movd	%ecx, %xmm5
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
    punpckldq	%xmm4, %xmm5            # xmm5 = xmm5[0],xmm4[0],xmm5[1],xmm4[1]
    movdqa	%xmm5, 336(%rsp)                # 16-byte Spill
    leal	-1(%rbx), %ecx
    movl	$1, %edx
                                        # kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rdx
    movd	%edx, %xmm8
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
    punpckldq	%xmm4, %xmm8            # xmm8 = xmm8[0],xmm4[0],xmm8[1],xmm4[1]
    decq	%rdx
    movd	%edx, %xmm1
    movq	%rdx, %xmm2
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
    punpcklqdq	%xmm1, %xmm8            # xmm8 = xmm8[0],xmm1[0]
    movdqa	%xmm8, 320(%rsp)                # 16-byte Spill
    movq	24(%rsp), %rcx                  # 8-byte Reload
    addq	$56, %rcx
    leal	(%rsi,%rsi), %edx
    movq	%rdx, 104(%rsp)                 # 8-byte Spill
    movq	vector_pack@GOTPCREL(%rip), %r12
    movdqa	%xmm7, 112(%rsp)                # 16-byte Spill
    punpcklqdq	%xmm0, %xmm7            # xmm7 = xmm7[0],xmm0[0]
    movdqa	%xmm7, 176(%rsp)                # 16-byte Spill
    xorl	%r14d, %r14d
    xorl	%ebp, %ebp
    jmp	.LBB3_86
.LBB3_83:                               # %bb.make_splat
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqa	208(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	vector_broadcast@GOTPCREL(%rip), %rsi
.LBB3_84:                               # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB3_85:                               # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    movd	%r15d, %xmm0
    movdqa	160(%rsp), %xmm1                # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqu	%xmm1, (%rdx)
    movzbl	48(%rsp), %ecx                  # 1-byte Folded Reload
    movl	%r14d, %esi
    shrl	$6, %esi
    andl	$65280, %esi                    # imm = 0xFF00
    orl	%ecx, %esi
    movq	%rsi, 16(%rdx)
    movq	%rax, %rdi
    movq	%r12, %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    incq	%rbp
    movq	24(%rsp), %rcx                  # 8-byte Reload
    addq	$16, %rcx
    addq	%rbx, %r14
    cmpq	%rbp, 80(%rsp)                  # 8-byte Folded Reload
    je	.LBB3_179
.LBB3_86:                               # %next.585
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    shrq	$6, %rdi
    movl	%r14d, %r15d
    andl	$63, %r15d
    cmpb	$112, %r13b
    movq	%rcx, 24(%rsp)                  # 8-byte Spill
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    je	.LBB3_83
# %bb.87:                               # %next.596
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpb	$104, %r13b
    movq	8(%rsp), %rdx                   # 8-byte Reload
    jne	.LBB3_93
# %bb.88:                               # %bb.shuffle_lane
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	-8(%rcx), %rsi
    cmpb	$44, (%rsi)
    jne	.LBB3_3
# %bb.89:                               # %next.888
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rax, %rbx
    movq	(%rcx), %rdi
    movq	%rdx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.90:                               # %next.900
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	(%r12), %rcx
    cmpq	104(%rsp), %rcx                 # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.91:                               # %next.909
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rbx, %rdi
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpq	%rax, %rcx
    movq	40(%rsp), %rdx                  # 8-byte Reload
    cmovbq	152(%rsp), %rdx                 # 8-byte Folded Reload
    movl	$0, %esi
    cmovbq	%rsi, %rax
    subl	%eax, %ecx
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movl	%ebx, %eax
    imull	%ecx, %eax
    movl	%eax, %ecx
    shrl	$6, %ecx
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movzwl	%cx, %ecx
    movd	%ecx, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%r12)
    andl	$63, %eax
    movd	%eax, %xmm0
    punpcklqdq	160(%rsp), %xmm0        # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 16(%r12)
    movq	vector_left@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	vector_shuffle_value@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
.LBB3_92:                               # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	vector_pack@GOTPCREL(%rip), %r12
    jmp	.LBB3_85
.LBB3_93:                               # %next.600
                                        #   in Loop: Header=BB3_86 Depth=1
    movzbl	%dil, %ecx
    movl	%r14d, %esi
    shrl	$6, %esi
    andl	$65280, %esi                    # imm = 0xFF00
    orl	%ecx, %esi
    movd	%esi, %xmm0
    movdqa	208(%rsp), %xmm1                # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, (%rdx)
    movd	%r15d, %xmm0
    punpcklqdq	160(%rsp), %xmm0        # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 16(%rdx)
    movq	%rax, %rdi
    movq	vector_left@GOTPCREL(%rip), %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movzbl	%r13b, %ebx
    cmpl	$81, %ebx
    jg	.LBB3_96
# %bb.94:                               # %next.600
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpl	$65, %ebx
    movq	144(%rsp), %rcx                 # 8-byte Reload
    je	.LBB3_104
# %bb.95:                               # %next.600
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpl	$76, %ebx
    movq	8(%rsp), %rdx                   # 8-byte Reload
    je	.LBB3_99
    jmp	.LBB3_101
.LBB3_96:                               # %next.600
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpl	$82, %ebx
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	144(%rsp), %rcx                 # 8-byte Reload
    je	.LBB3_99
# %bb.97:                               # %next.600
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpl	$117, %ebx
    jne	.LBB3_101
# %bb.98:                               # %bb.unary_lane
                                        #   in Loop: Header=BB3_86 Depth=1
    movdqa	112(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	vector_unary@GOTPCREL(%rip), %rsi
    jmp	.LBB3_103
.LBB3_99:                               # %next.783
                                        #   in Loop: Header=BB3_86 Depth=1
    testq	%rcx, %rcx
    je	.LBB3_105
# %bb.100:                              # %bb.zero_lane
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rax, %rdi
    movq	vector_zero_lane@GOTPCREL(%rip), %rsi
    jmp	.LBB3_103
.LBB3_101:                              # %next.639
                                        #   in Loop: Header=BB3_86 Depth=1
    movaps	352(%rsp), %xmm0                # 16-byte Reload
    movlps	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	vector_right@GOTPCREL(%rip), %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpb	$110, %r13b
    jne	.LBB3_106
# %bb.102:                              # %next.697.thread
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rax, %rdi
    movq	vector_invert_right@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movdqa	112(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_binary@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    movq	vector_pack@GOTPCREL(%rip), %r12
.LBB3_103:                              # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	16(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB3_85
.LBB3_104:                              # %bb.arithmetic_shift
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	8(%rsp), %r12                   # 8-byte Reload
    movdqa	192(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_extend_left@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r12, %rdx
    movq	vector_pack@GOTPCREL(%rip), %r12
.LBB3_105:                              # %bb.bounded_shift
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movdqa	176(%rsp), %xmm0                # 16-byte Reload
    movdqu	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	vector_shift@GOTPCREL(%rip), %rsi
    jmp	.LBB3_84
.LBB3_106:                              # %next.655
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpb	$0, 39(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_109
# %bb.107:                              # %bb.binary_lane
                                        #   in Loop: Header=BB3_86 Depth=1
    cmpb	$102, %r13b
    movq	8(%rsp), %r12                   # 8-byte Reload
    jne	.LBB3_111
# %bb.108:                              # %bb.fused_lane
                                        #   in Loop: Header=BB3_86 Depth=1
    movaps	336(%rsp), %xmm0                # 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_third@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movdqa	112(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_fma_lane@GOTPCREL(%rip), %rsi
    jmp	.LBB3_115
.LBB3_109:                              # %next.697.thread701
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	8(%rsp), %r12                   # 8-byte Reload
    movaps	192(%rsp), %xmm0                # 16-byte Reload
    movlps	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_extend_left@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	vector_extend_right@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movdqa	112(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_binary@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB3_110:                              #   in Loop: Header=BB3_86 Depth=1
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rax, %rdi
    movq	vector_mask_lane@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    jmp	.LBB3_92
.LBB3_111:                              # %next.697
                                        #   in Loop: Header=BB3_86 Depth=1
    movdqa	112(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_binary@GOTPCREL(%rip), %rsi
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    addl	$-83, %ebx
    cmpl	$30, %ebx
    ja	.LBB3_117
# %bb.112:                              # %next.697
                                        #   in Loop: Header=BB3_86 Depth=1
    leaq	.LJTI3_1(%rip), %rdx
    movslq	(%rdx,%rbx,4), %rcx
    addq	%rdx, %rcx
    movq	vector_sadd_delta@GOTPCREL(%rip), %rsi
    jmpq	*%rcx
.LBB3_113:                              # %bb.saturate_ssub
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	vector_ssub_delta@GOTPCREL(%rip), %rsi
.LBB3_114:                              # %bb.saturate_signed
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rax, %rdi
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%r12, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movdqa	320(%rsp), %xmm0                # 16-byte Reload
    movdqu	%xmm0, (%r12)
    movq	%rax, %rdi
    movq	vector_signed_sat@GOTPCREL(%rip), %rsi
.LBB3_115:                              # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%r12, %rdx
.LBB3_116:                              # %bb.pack
                                        #   in Loop: Header=BB3_86 Depth=1
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB3_117:                              #   in Loop: Header=BB3_86 Depth=1
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	vector_pack@GOTPCREL(%rip), %r12
    jmp	.LBB3_85
.LBB3_118:                              # %bb.saturate_uadd
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqa	160(%rsp), %xmm0                # 16-byte Reload
    movq	%xmm0, (%rdx)
    movq	%rax, %rdi
    movq	vector_uadd_sat@GOTPCREL(%rip), %rsi
    jmp	.LBB3_116
.LBB3_119:                              # %bb.saturate_usub
                                        #   in Loop: Header=BB3_86 Depth=1
    movq	%rax, %rdi
    movq	vector_usub_sat@GOTPCREL(%rip), %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    jmp	.LBB3_116
.LBB3_122:                              # %next.213
    movq	%r14, 24(%rsp)                  # 8-byte Spill
    movq	%rbx, %rdi
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.123:                              # %next.218
    cmpb	$117, %r13b
    movq	48(%rsp), %rax                  # 8-byte Reload
    jne	.LBB3_132
# %bb.124:                              # %bb.unary_shape
    xorl	%ecx, %ecx
    xorl	%edi, %edi
    xorl	%r15d, %r15d
    xorl	%edx, %edx
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    cmpq	$4, %rbp
    movq	24(%rsp), %r14                  # 8-byte Reload
    jne	.LBB3_4
.LBB3_125:                              # %bb.find_operation
    cmpl	$32, 16(%rsp)                   # 4-byte Folded Reload
    movl	$20, %edx
    movl	$32, %esi
    cmoveq	%rdx, %rsi
    cmpq	$0, 104(%rsp)                   # 8-byte Folded Reload
    movl	$12, %edx
    cmovneq	%rsi, %rdx
    cmpb	$0, (%r12,%rdx)
    je	.LBB3_3
# %bb.126:
    addq	%rdx, %r12
    jmp	.LBB3_72
.LBB3_127:
    movq	vector_store@GOTPCREL(%rip), %r14
.LBB3_128:                              # %next.1067
    testq	%r15, %r15
    movq	8(%rsp), %rdx                   # 8-byte Reload
    je	.LBB3_187
# %bb.129:                              # %next.1095.lr.ph
    movd	%r12d, %xmm4
    movq	%r12, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 128(%rsp)                # 16-byte Spill
    xorl	%ebx, %ebx
    xorl	%ebp, %ebp
.LBB3_130:                              # %next.1095
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%bp, %ecx
    movd	%ecx, %xmm0
    movdqa	128(%rsp), %xmm1                # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, (%rdx)
    movzbl	%bl, %ebx
    movl	%ebp, %ecx
    andl	$8160, %ecx                     # imm = 0x1FE0
    leal	(%rbx,%rcx,8), %ecx
    movq	%rcx, 16(%rdx)
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	8(%rsp), %rdx                   # 8-byte Reload
    incq	%rbp
    addb	$8, %bl
    cmpq	%rbp, %r15
    jne	.LBB3_130
    jmp	.LBB3_183
.LBB3_132:                              # %next.222
    cmpq	$6, %rbp
    movq	24(%rsp), %rax                  # 8-byte Reload
    jb	.LBB3_3
# %bb.134:                              # %next.226
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_3
# %bb.135:                              # %next.234
    movq	40(%rax), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movzbl	%r13b, %eax
    leal	-101(%rax), %ecx
    cmpl	$4, %ecx
    ja	.LBB3_188
# %bb.136:                              # %next.234
    leaq	.LJTI3_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB3_137:                              # %bb.extract
    cmpq	$6, %rbp
    jne	.LBB3_3
# %bb.138:                              # %next.376
    movq	%rbx, %r14
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.139:                              # %next.383
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	(%rax), %rax
    cmpq	80(%rsp), %rax                  # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.140:                              # %next.390
    movq	16(%rsp), %rbx                  # 8-byte Reload
    imull	%ebx, %eax
    movl	%eax, %ecx
    shrl	$6, %ecx
    movq	128(%rsp), %rdx                 # 8-byte Reload
    movq	%rdx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 256(%rsp)
    movzwl	%dx, %edx
    movzbl	256(%rsp), %esi
    shll	$16, %esi
    orl	%edx, %esi
    movl	264(%rsp), %edx
    shll	$24, %edx
    orl	%esi, %edx
    movd	%edx, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%r14, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 272(%rsp)
    movzwl	%r14w, %edx
    movzbl	272(%rsp), %esi
    shll	$16, %esi
    orl	%edx, %esi
    movl	280(%rsp), %edx
    shll	$24, %edx
    orl	%esi, %edx
    movd	%edx, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm3            # xmm3 = xmm3[0],xmm5[0],xmm3[1],xmm5[1]
    punpcklqdq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0]
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqu	%xmm0, (%rdx)
    movzwl	%cx, %ecx
    movd	%ecx, %xmm0
    andl	$63, %eax
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%rdx)
    movq	vector_extract@GOTPCREL(%rip), %rsi
    movq	48(%rsp), %rdi                  # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$64, %rbx
    je	.LBB3_187
# %bb.141:                              # %next.422
    movq	$-1, %rdx
    movq	16(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $cl killed $cl killed $rcx
    shlq	%cl, %rdx
    notq	%rdx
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%xmm0, 8(%rdx)
    movq	vector_extract_mask@GOTPCREL(%rip), %rsi
    jmp	.LBB3_186
.LBB3_147:                              # %bb.shuffle
    movq	80(%rsp), %rax                  # 8-byte Reload
    leaq	6(,%rax,2), %rax
    cmpq	%rax, %rbp
    jne	.LBB3_3
# %bb.148:                              # %next.362
    movq	40(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.149:                              # %bb.next.i538.preheader
    movl	$96, %eax
    movq	40(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_155
.LBB3_150:                              # %next.25.i545
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.151:                              # %bb.next.i538.1
                                        #   in Loop: Header=BB3_150 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_155
# %bb.152:                              # %next.25.i545.1
                                        #   in Loop: Header=BB3_150 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_155
# %bb.153:                              # %next.25.i545.2
                                        #   in Loop: Header=BB3_150 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_155
# %bb.154:                              # %next.25.i545.3
                                        #   in Loop: Header=BB3_150 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_150
.LBB3_155:
    xorl	%edi, %edi
    xorl	%r15d, %r15d
    xorl	%r12d, %r12d
    movq	48(%rsp), %rax                  # 8-byte Reload
    xorl	%ecx, %ecx
    movq	24(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB3_72
.LBB3_156:                              # %bb.fma_shape
    cmpq	$8, %rbp
    jne	.LBB3_3
# %bb.157:                              # %next.278
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	48(%rax), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.158:                              # %next.286
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	56(%rax), %rdi
    movq	%rdi, %r15
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.159:                              # %bb.next.i514.preheader
    movl	$96, %eax
    movq	%r15, %rcx
    cmpb	$0, (%rcx)
    je	.LBB3_201
.LBB3_160:                              # %next.25.i521
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.161:                              # %bb.next.i514.1
                                        #   in Loop: Header=BB3_160 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_201
# %bb.162:                              # %next.25.i521.1
                                        #   in Loop: Header=BB3_160 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_201
# %bb.163:                              # %next.25.i521.2
                                        #   in Loop: Header=BB3_160 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_201
# %bb.164:                              # %next.25.i521.3
                                        #   in Loop: Header=BB3_160 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_160
    jmp	.LBB3_201
.LBB3_165:                              # %bb.insert
    cmpq	$8, %rbp
    jne	.LBB3_3
# %bb.166:                              # %bb.next.i550.preheader
    movl	$96, %eax
    movq	40(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_172
.LBB3_167:                              # %next.25.i557
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.168:                              # %bb.next.i550.1
                                        #   in Loop: Header=BB3_167 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_172
# %bb.169:                              # %next.25.i557.1
                                        #   in Loop: Header=BB3_167 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_172
# %bb.170:                              # %next.25.i557.2
                                        #   in Loop: Header=BB3_167 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_172
# %bb.171:                              # %next.25.i557.3
                                        #   in Loop: Header=BB3_167 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_167
.LBB3_172:                              # %next.447
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	48(%rax), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.173:                              # %next.455
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	56(%rax), %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.174:                              # %next.464
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	(%rax), %r12
    cmpq	80(%rsp), %r12                  # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.175:                              # %bb.insert_copy.preheader
    cmpq	$0, 72(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_178
# %bb.176:                              # %next.476.lr.ph
    movq	%rbx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 304(%rsp)
    movzwl	%bx, %eax
    movzbl	304(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	312(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm4
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm3
    packuswb	%xmm0, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 80(%rsp)                 # 16-byte Spill
    xorl	%ebx, %ebx
    movq	vector_insert_copy@GOTPCREL(%rip), %rbp
.LBB3_177:                              # %next.476
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%bx, %eax
    movd	%eax, %xmm0
    movdqa	80(%rsp), %xmm1                 # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqu	%xmm1, (%rdx)
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    incq	%rbx
    cmpq	%rbx, 72(%rsp)                  # 8-byte Folded Reload
    jne	.LBB3_177
.LBB3_178:                              # %bb.insert_lane
    movq	$-1, %rax
    movq	$-1, %rbx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    shlq	%cl, %rbx
    cmpq	$64, %rcx
    notq	%rbx
    cmoveq	%rax, %rbx
    imull	%ecx, %r12d
    movl	%r12d, %eax
    shrl	$6, %eax
    movq	%rbx, %rdx
    movl	%r12d, %ecx
    shlq	%cl, %rdx
    movzwl	%ax, %eax
    movd	%eax, %xmm5
    movdqa	%xmm5, 80(%rsp)                 # 16-byte Spill
    notq	%rdx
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	%xmm5, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	8(%rsp), %r15                   # 8-byte Reload
    movdqu	%xmm1, (%r15)
    movq	vector_insert_clear@GOTPCREL(%rip), %rsi
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 288(%rsp)
    movzwl	%cx, %ecx
    movzbl	288(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	296(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%r15)
    andl	$63, %r12d
    movd	%r12d, %xmm0
    punpcklqdq	80(%rsp), %xmm0         # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 16(%r15)
    movq	vector_insert_value@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB3_179:                              # %bb.result_start
    movq	72(%rsp), %r14                  # 8-byte Reload
    testq	%r14, %r14
    je	.LBB3_187
# %bb.180:                              # %next.998.lr.ph
    movq	128(%rsp), %rcx                 # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 224(%rsp)
    movzwl	%cx, %ecx
    movzbl	224(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	232(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm4
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm0
    andpd	%xmm1, %xmm3
    packuswb	%xmm0, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 48(%rsp)                 # 16-byte Spill
    xorl	%ebx, %ebx
    movq	vector_result@GOTPCREL(%rip), %r15
.LBB3_181:                              # %next.998
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%bx, %ecx
    movd	%ecx, %xmm0
    movdqa	48(%rsp), %xmm1                 # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movdqu	%xmm1, (%rdx)
    movq	%rax, %rdi
    movq	%r15, %rsi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    incq	%rbx
    cmpq	%rbx, %r14
    jne	.LBB3_181
# %bb.182:
    movq	128(%rsp), %r12                 # 8-byte Reload
    movq	%r14, %r15
    movq	8(%rsp), %rdx                   # 8-byte Reload
.LBB3_183:                              # %bb.clear_high
    movl	$1, %ecx
    cmpb	$115, %r13b
    je	.LBB3_4
# %bb.184:                              # %bb.clear_high
    cmpl	$1, %r15d
    jne	.LBB3_4
# %bb.185:                              # %next.1124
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%rdx)
    movq	vector_clear_high@GOTPCREL(%rip), %rsi
.LBB3_186:                              # %common.ret
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB3_187:                              # %common.ret
    movl	$1, %ecx
    jmp	.LBB3_4
.LBB3_188:                              # %next.252
    cmpq	$6, %rbp
    jne	.LBB3_3
# %bb.189:                              # %next.256
    xorl	%r15d, %r15d
    addl	$-65, %eax
    cmpl	$17, %eax
    ja	.LBB3_201
# %bb.190:                              # %next.256
    movl	$133121, %ecx                   # imm = 0x20801
    btl	%eax, %ecx
    jae	.LBB3_201
# %bb.191:                              # %bb.shift_shape
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.192:                              # %next.315
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	(%rax), %rax
    testq	%rax, %rax
    je	.LBB3_214
# %bb.193:                              # %next.315
    movq	40(%rsp), %rcx                  # 8-byte Reload
    cmpb	$45, (%rcx)
    je	.LBB3_3
.LBB3_214:                              # %next.328
    movq	16(%rsp), %rdx                  # 8-byte Reload
    leaq	-1(%rdx), %rdi
    xorl	%ecx, %ecx
    cmpq	%rdx, %rax
    setae	%cl
    cmovbq	%rax, %rdi
    xorl	%r15d, %r15d
    movq	48(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB3_215
.LBB3_201:                              # %bb.right_register
    movq	40(%rsp), %rdi                  # 8-byte Reload
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.202:                              # %bb.next.i526.preheader
    movl	$96, %eax
    movq	40(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_208
.LBB3_203:                              # %next.25.i533
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.204:                              # %bb.next.i526.1
                                        #   in Loop: Header=BB3_203 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_208
# %bb.205:                              # %next.25.i533.1
                                        #   in Loop: Header=BB3_203 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_208
# %bb.206:                              # %next.25.i533.2
                                        #   in Loop: Header=BB3_203 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_208
# %bb.207:                              # %next.25.i533.3
                                        #   in Loop: Header=BB3_203 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_203
.LBB3_208:
    xorl	%edi, %edi
    movq	48(%rsp), %rax                  # 8-byte Reload
    xorl	%ecx, %ecx
.LBB3_215:                              # %bb.find_operation
    movq	24(%rsp), %r14                  # 8-byte Reload
    jmp	.LBB3_125
.Lfunc_end3:
    .size	asmx_vector_expand, .Lfunc_end3-asmx_vector_expand
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_137-.LJTI3_0
    .long	.LBB3_156-.LJTI3_0
    .long	.LBB3_188-.LJTI3_0
    .long	.LBB3_147-.LJTI3_0
    .long	.LBB3_165-.LJTI3_0
.LJTI3_1:
    .long	.LBB3_113-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_114-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_118-.LJTI3_1
    .long	.LBB3_119-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_110-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_117-.LJTI3_1
    .long	.LBB3_110-.LJTI3_1
                                        # -- End function
    .type	vector_shapes,@object           # @vector_shapes
    .globl	vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_shapes, 228

    .type	vector_operations,@object       # @vector_operations
    .globl	vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_operations, 672

    .type	vector_extended,@object         # @vector_extended
    .globl	vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_extended, 528

    .type	vector_arithmetic,@object       # @vector_arithmetic
    .globl	vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	vector_arithmetic, 432

    .type	vector_pointer,@object          # @vector_pointer
    .globl	vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"
    .size	vector_pointer, 28

    .type	vector_load,@object             # @vector_load
    .globl	vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"
    .size	vector_load, 43

    .type	vector_store,@object            # @vector_store
    .globl	vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"
    .size	vector_store, 44

    .type	vector_clear_high,@object       # @vector_clear_high
    .globl	vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"
    .size	vector_clear_high, 26

    .type	vector_native_token,@object     # @vector_native_token
    .globl	vector_native_token
vector_native_token:
    .asciz	"#a.#s"
    .size	vector_native_token, 6

    .type	vector_native_comma,@object     # @vector_native_comma
    .globl	vector_native_comma
vector_native_comma:
    .asciz	","
    .size	vector_native_comma, 2

    .type	vector_init,@object             # @vector_init
    .globl	vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"
    .size	vector_init, 26

    .type	vector_left,@object             # @vector_left
    .globl	vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"
    .size	vector_left, 73

    .type	vector_right,@object            # @vector_right
    .globl	vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"
    .size	vector_right, 73

    .type	vector_binary,@object           # @vector_binary
    .globl	vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"
    .size	vector_binary, 42

    .type	vector_broadcast,@object        # @vector_broadcast
    .globl	vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"
    .size	vector_broadcast, 25

    .type	vector_pack,@object             # @vector_pack
    .globl	vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"
    .size	vector_pack, 124

    .type	vector_result,@object           # @vector_result
    .globl	vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"
    .size	vector_result, 39

    .type	vector_extract,@object          # @vector_extract
    .globl	vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"
    .size	vector_extract, 33

    .type	vector_extract_mask,@object     # @vector_extract_mask
    .globl	vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"
    .size	vector_extract_mask, 20

    .type	vector_insert_copy,@object      # @vector_insert_copy
    .globl	vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"
    .size	vector_insert_copy, 39

    .type	vector_insert_clear,@object     # @vector_insert_clear
    .globl	vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"
    .size	vector_insert_clear, 42

    .type	vector_insert_value,@object     # @vector_insert_value
    .globl	vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"
    .size	vector_insert_value, 115

    .type	vector_shuffle_value,@object    # @vector_shuffle_value
    .globl	vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"
    .size	vector_shuffle_value, 32

    .type	vector_unary,@object            # @vector_unary
    .globl	vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"
    .size	vector_unary, 31

    .type	vector_shift,@object            # @vector_shift
    .globl	vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"
    .size	vector_shift, 35

    .type	vector_zero_lane,@object        # @vector_zero_lane
    .globl	vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"
    .size	vector_zero_lane, 24

    .type	vector_fma_lane,@object         # @vector_fma_lane
    .globl	vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"
    .size	vector_fma_lane, 53

    .type	vector_third,@object            # @vector_third
    .globl	vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"
    .size	vector_third, 73

    .type	vector_invert_right,@object     # @vector_invert_right
    .globl	vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"
    .size	vector_invert_right, 34

    .type	vector_extend_left,@object      # @vector_extend_left
    .globl	vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"
    .size	vector_extend_left, 68

    .type	vector_extend_right,@object     # @vector_extend_right
    .globl	vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"
    .size	vector_extend_right, 68

    .type	vector_mask_lane,@object        # @vector_mask_lane
    .globl	vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"
    .size	vector_mask_lane, 37

    .type	vector_uadd_sat,@object         # @vector_uadd_sat
    .globl	vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"
    .size	vector_uadd_sat, 182

    .type	vector_usub_sat,@object         # @vector_usub_sat
    .globl	vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"
    .size	vector_usub_sat, 95

    .type	vector_sadd_delta,@object       # @vector_sadd_delta
    .globl	vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"
    .size	vector_sadd_delta, 85

    .type	vector_ssub_delta,@object       # @vector_ssub_delta
    .globl	vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"
    .size	vector_ssub_delta, 83

    .type	vector_signed_sat,@object       # @vector_signed_sat
    .globl	vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"
    .size	vector_signed_sat, 223

    .section	".note.GNU-stack","",@progbits
