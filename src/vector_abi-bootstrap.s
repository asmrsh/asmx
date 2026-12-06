    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_configure_vectors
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
    .globl	asmx_configure_vectors
    .type	asmx_configure_vectors,@function
asmx_configure_vectors:                 # @asmx_configure_vectors
    .cfi_startproc
# %bb.0:                                # %entry
    cmpb	$0, (%rsi)
    je	.LBB0_11
# %bb.1:                                # %next.6
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	8(%rdi), %rbx
    movl	$1, %eax
    testq	%rbx, %rbx
    je	.LBB0_28
# %bb.2:                                # %next.14
    movq	%rdx, %r12
    movzbl	1(%rsi), %ebp
    movq	%rdi, %r14
    movq	24(%rdi), %r15
    movq	transfer_linux@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	strstr@PLT
    testq	%rax, %rax
    je	.LBB0_12
# %bb.3:                                # %next.22
    movq	transfer_x64@GOTPCREL(%rip), %rsi
    movl	$7, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB0_13
# %bb.4:                                # %next.31
    movq	transfer_arm@GOTPCREL(%rip), %rsi
    movl	$8, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB0_17
# %bb.5:                                # %next.40
    movq	transfer_riscv@GOTPCREL(%rip), %rsi
    movl	$8, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB0_16
# %bb.6:                                # %next.49
    movq	transfer_loong@GOTPCREL(%rip), %rsi
    movl	$12, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB0_16
# %bb.7:                                # %next.58
    movzbl	104(%r14), %eax
    cmpl	$1, %eax
    je	.LBB0_19
# %bb.8:                                # %next.58
    cmpl	$2, %eax
    jne	.LBB0_21
# %bb.9:                                # %bb.n64
    testb	%bpl, %bpl
    movl	$1, %eax
    jne	.LBB0_28
# %bb.10:                               # %next.113
    cmpb	$45, 6(%rbx)
    sete	1(%r12)
    movb	$3, (%r12)
    jmp	.LBB0_27
.LBB0_11:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB0_13:                               # %bb.x64
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    testb	%bpl, %bpl
    je	.LBB0_27
# %bb.14:                               # %next.130
    testq	%r15, %r15
    je	.LBB0_18
.LBB0_12:
    movl	$1, %eax
    jmp	.LBB0_28
.LBB0_16:                               # %bb.integer
    movb	$1, (%r12)
    movb	$32, 3(%r12)
    jmp	.LBB0_27
.LBB0_17:                               # %bb.arm
    movb	$16, 3(%r12)
    jmp	.LBB0_27
.LBB0_18:                               # %next.132
    movq	transfer_avx_cpu@GOTPCREL(%rip), %rdi
    jmp	.LBB0_24
.LBB0_19:                               # %bb.powerpc
    movb	$32, 3(%r12)
    movq	transfer_power_le@GOTPCREL(%rip), %rsi
    movl	$12, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    setne	%al
    addb	%al, %al
    movb	%al, (%r12)
    testq	%r15, %r15
    jne	.LBB0_27
# %bb.20:                               # %next.106
    movq	transfer_power_cpu@GOTPCREL(%rip), %rdi
    movl	$1, %esi
    jmp	.LBB0_25
.LBB0_21:                               # %next.68
    movq	transfer_s390@GOTPCREL(%rip), %rsi
    movl	$6, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    setne	%al
    testq	%r15, %r15
    setne	%cl
    orb	%al, %cl
    jne	.LBB0_12
# %bb.23:                               # %next.79
    movb	$2, (%r12)
    movb	$8, 3(%r12)
    movq	transfer_s390_cpu@GOTPCREL(%rip), %rdi
.LBB0_24:                               # %bb.architecture
    xorl	%esi, %esi
.LBB0_25:                               # %bb.architecture
    callq	asmx_host_arch_flag@PLT
    movq	%rax, %rcx
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB0_28
# %bb.26:                               # %next.139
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
    movq	%xmm0, 88(%r14)
.LBB0_27:
    xorl	%eax, %eax
.LBB0_28:
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.Lfunc_end0:
    .size	asmx_configure_vectors, .Lfunc_end0-asmx_configure_vectors
    .cfi_endproc
                                        # -- End function
    .globl	vector_transfer_type            # -- Begin function vector_transfer_type
    .type	vector_transfer_type,@function
vector_transfer_type:                   # @vector_transfer_type
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$1, %rsi
    setne	%al
    cmpq	$13, %rdi
    setae	%cl
    orb	%al, %cl
    jne	asmx_llvm_type@PLT              # TAILCALL
# %bb.1:                                # %common.ret
    movq	transfer_i128@GOTPCREL(%rip), %rax
    retq
.Lfunc_end1:
    .size	vector_transfer_type, .Lfunc_end1-vector_transfer_type
    .cfi_endproc
                                        # -- End function
    .globl	vector_reverse_indices          # -- Begin function vector_reverse_indices
    .type	vector_reverse_indices,@function
vector_reverse_indices:                 # @vector_reverse_indices
# %bb.0:                                # %entry
    addq	$-7, %rdi
    cmpq	$11, %rdi
    ja	.LBB2_6
# %bb.1:                                # %entry
    leaq	.LJTI2_0(%rip), %rax
    movslq	(%rax,%rdi,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB2_2:                                # %bb.lanes4
    movq	transfer_reverse4@GOTPCREL(%rip), %rax
    retq
.LBB2_3:                                # %bb.lanes8
    movq	transfer_reverse8@GOTPCREL(%rip), %rax
    retq
.LBB2_4:                                # %bb.lanes16
    movq	transfer_reverse16@GOTPCREL(%rip), %rax
    retq
.LBB2_8:
    movq	transfer_reverse2@GOTPCREL(%rip), %rax
    retq
.LBB2_5:                                # %bb.lanes32
    movq	transfer_reverse32@GOTPCREL(%rip), %rax
    retq
.LBB2_6:                                # %bb.invalid
    xorl	%eax, %eax
    retq
.Lfunc_end2:
    .size	vector_reverse_indices, .Lfunc_end2-vector_reverse_indices
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_8-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_8-.LJTI2_0
    .long	.LBB2_5-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_3-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
                                        # -- End function
    .text
    .globl	vector_transfer_width           # -- Begin function vector_transfer_width
    .type	vector_transfer_width,@function
vector_transfer_width:                  # @vector_transfer_width
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$13, %rdi
    setae	%al
    shll	$7, %eax
    subq	$-128, %rax
    retq
.Lfunc_end3:
    .size	vector_transfer_width, .Lfunc_end3-vector_transfer_width
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_receive_vector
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
    .globl	asmx_receive_vector
    .type	asmx_receive_vector,@function
asmx_receive_vector:                    # @asmx_receive_vector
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
    movq	%rdi, %rbp
    movq	144(%rsp), %r15
    movzbl	(%r15), %eax
    cmpb	$3, %al
    jne	.LBB4_2
# %bb.1:                                # %bb.n64_receive
    movq	%rbp, %rdi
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
    jmp	asmx_receive_n64_vector@PLT     # TAILCALL
.LBB4_2:                                # %next.202
    .cfi_def_cfa_offset 144
    movb	%al, (%rsp)                     # 1-byte Spill
    movq	%rdx, %r14
    movq	%r9, %r13
    movq	%rcx, %rbx
    movq	160(%rsp), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	152(%rsp), %r12
    movq	%rsi, 56(%rsp)                  # 8-byte Spill
    movq	%rsi, %rdi
    callq	asmx_is_identifier@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB4_30
# %bb.3:                                # %next.207
    movzbl	(%rsp), %edi                    # 1-byte Folded Reload
    cmpb	$1, %dil
    setne	%al
    cmpq	$13, %rbp
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movq	%r13, 24(%rsp)                  # 8-byte Spill
    jne	.LBB4_5
# %bb.4:                                # %bb.native.i
    movq	%rbp, %rdi
    callq	asmx_llvm_type@PLT
    movzbl	(%rsp), %edi                    # 1-byte Folded Reload
    jmp	.LBB4_6
.LBB4_5:
    movq	transfer_i128@GOTPCREL(%rip), %rax
.LBB4_6:                                # %vector_transfer_type.exit
    movq	%rbx, %rsi
    movq	%r14, %rdx
    xorl	%ebx, %ebx
    cmpq	$13, %rbp
    setae	%bl
    shll	$7, %ebx
    leaq	8192(%r12), %r13
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	8(%rcx), %rcx
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movd	%esi, %xmm4
    movq	%rsi, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, 64(%rsp)                 # 16-byte Spill
    movq	%xmm4, 8192(%r12)
    cmpq	$13, %rbp
    jb	.LBB4_9
# %bb.7:                                # %next.231
    movzbl	3(%r15), %ecx
    testb	%cl, %cl
    je	.LBB4_9
# %bb.8:                                # %next.235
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
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%r12)
    movzbl	%cl, %ecx
    movq	%rcx, 8216(%r12)
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	transfer_load@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movq	transfer_loaded@GOTPCREL(%rip), %rsi
    leaq	12320(%r12), %r15
    movq	%r15, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movzbl	(%rsp), %edi                    # 1-byte Folded Reload
    movq	32(%rsp), %rax                  # 8-byte Reload
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%r15, %rdx
    jmp	.LBB4_10
.LBB4_9:
    movq	%r12, %r14
    leaq	12320(%r12), %r15
.LBB4_10:                               # %bb.order
    subq	$-128, %rbx
    cmpb	$2, %dil
    jne	.LBB4_14
# %bb.11:                               # %next.267
    addq	$-7, %rbp
    cmpq	$11, %rbp
    ja	.LBB4_19
# %bb.12:                               # %next.267
    leaq	.LJTI4_0(%rip), %rsi
    movslq	(%rsi,%rbp,4), %rcx
    addq	%rsi, %rcx
    jmpq	*%rcx
.LBB4_13:                               # %bb.lanes4.i
    movq	transfer_reverse4@GOTPCREL(%rip), %rcx
    jmp	.LBB4_20
.LBB4_14:                               # %bb.order.bb.unpack_crit_edge
    movd	%eax, %xmm5
    movq	%rax, %xmm0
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
    punpckldq	%xmm3, %xmm5            # xmm5 = xmm5[0],xmm3[0],xmm5[1],xmm3[1]
    movq	%rdx, %r15
    jmp	.LBB4_21
.LBB4_15:                               # %bb.lanes8.i
    movq	transfer_reverse8@GOTPCREL(%rip), %rcx
    jmp	.LBB4_20
.LBB4_16:                               # %bb.lanes16.i
    movq	transfer_reverse16@GOTPCREL(%rip), %rcx
    jmp	.LBB4_20
.LBB4_17:
    movq	transfer_reverse2@GOTPCREL(%rip), %rcx
    jmp	.LBB4_20
.LBB4_18:                               # %bb.lanes32.i
    movq	transfer_reverse32@GOTPCREL(%rip), %rcx
    jmp	.LBB4_20
.LBB4_19:                               # %bb.invalid.i
    xorl	%ecx, %ecx
.LBB4_20:                               # %vector_reverse_indices.exit
    movd	%eax, %xmm4
    movq	%rax, %xmm0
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
    movdqa	%xmm4, %xmm5
    movdqa	%xmm4, (%rsp)                   # 16-byte Spill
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	%xmm5, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8200(%r12)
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
    movq	%xmm0, 8216(%r12)
    movq	transfer_shuffle@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %r14
    movq	transfer_shuffled@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movdqa	(%rsp), %xmm5                   # 16-byte Reload
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
.LBB4_21:                               # %bb.unpack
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
    punpcklqdq	%xmm0, %xmm5            # xmm5 = xmm5[0],xmm0[0]
    movdqu	%xmm5, 8200(%r12)
    movq	%rbx, 8216(%r12)
    movq	transfer_unpack@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB4_29
# %bb.22:                               # %next.325
    leaq	8224(%r12), %r15
    movd	%ebx, %xmm0
    movdqa	%xmm0, 32(%rsp)                 # 16-byte Spill
    shrl	$6, %ebx
    xorl	%r14d, %r14d
    xorl	%ebp, %ebp
    .p2align	4
.LBB4_23:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movd	%ebp, %xmm4
    movq	%rbp, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm4            # xmm4 = xmm4[0],xmm3[0],xmm4[1],xmm3[1]
    movdqa	%xmm4, (%rsp)                   # 16-byte Spill
    movq	%xmm4, (%r13)
    movq	%r15, %rdi
    movq	transfer_slot@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r15, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	48(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_write_register@PLT
    testq	%rax, %rax
    je	.LBB4_29
# %bb.24:                               # %next.349
                                        #   in Loop: Header=BB4_23 Depth=1
    movaps	64(%rsp), %xmm0                 # 16-byte Reload
    unpcklpd	(%rsp), %xmm0                   # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movups	%xmm0, 8192(%r12)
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
    movapd	.LCPI4_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	32(%rsp), %xmm1                 # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8208(%r12)
    movq	%r12, %rdi
    movq	transfer_extract@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	transfer_save@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	16(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB4_29
# %bb.25:                               # %next.391
                                        #   in Loop: Header=BB4_23 Depth=1
    incq	%rbp
    addq	$64, %r14
    cmpq	%rbp, %rbx
    jne	.LBB4_23
# %bb.26:
    xorl	%ecx, %ecx
    jmp	.LBB4_30
.LBB4_29:
    movl	$1, %ecx
.LBB4_30:                               # %common.ret
    movl	%ecx, %eax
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
    .size	asmx_receive_vector, .Lfunc_end4-asmx_receive_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI4_0:
    .long	.LBB4_16-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_13-.LJTI4_0
    .long	.LBB4_17-.LJTI4_0
    .long	.LBB4_13-.LJTI4_0
    .long	.LBB4_17-.LJTI4_0
    .long	.LBB4_18-.LJTI4_0
    .long	.LBB4_16-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_13-.LJTI4_0
    .long	.LBB4_15-.LJTI4_0
    .long	.LBB4_13-.LJTI4_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_send_vector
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
    .globl	asmx_send_vector
    .type	asmx_send_vector,@function
asmx_send_vector:                       # @asmx_send_vector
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
    subq	$120, %rsp
    .cfi_def_cfa_offset 176
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, %rbx
    movq	%rdx, %r13
    movzbl	(%r8), %ebp
    cmpb	$3, %bpl
    jne	.LBB5_2
# %bb.1:                                # %bb.n64_send
    movq	%r13, %rdx
    movq	%rbx, %r9
    addq	$120, %rsp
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
    jmp	asmx_send_n64_vector@PLT        # TAILCALL
.LBB5_2:                                # %next.434
    .cfi_def_cfa_offset 176
    movq	%rcx, %r15
    movq	%rdi, %r14
    movq	176(%rsp), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	%rsi, %r12
    movq	%rsi, %rdi
    callq	asmx_is_identifier@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB5_28
# %bb.3:                                # %next.439
    cmpb	$1, %bpl
    setne	%al
    cmpq	$13, %r14
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movb	%bpl, 7(%rsp)                   # 1-byte Spill
    movq	%r12, 40(%rsp)                  # 8-byte Spill
    jne	.LBB5_5
# %bb.4:                                # %bb.native.i
    movq	%r14, %rdi
    callq	asmx_llvm_type@PLT
    movq	%r14, %rdx
    jmp	.LBB5_6
.LBB5_5:
    movq	%r14, %rdx
    movq	transfer_i128@GOTPCREL(%rip), %rax
.LBB5_6:                                # %vector_transfer_type.exit
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    xorl	%eax, %eax
    movq	%rdx, 16(%rsp)                  # 8-byte Spill
    cmpq	$13, %rdx
    setae	%al
    shll	$7, %eax
    subl	$-128, %eax
    movq	%r15, 48(%rsp)                  # 8-byte Spill
    movq	8(%r15), %rcx
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    leaq	8192(%rbx), %r15
    leaq	12320(%rbx), %r14
    movd	%eax, %xmm0
    movdqa	%xmm0, 80(%rsp)                 # 16-byte Spill
                                        # kill: def $eax killed $eax def $rax
    shrl	$6, %eax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	%r13, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movd	%r13d, %xmm2
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI5_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm4, %xmm1
    andpd	%xmm4, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm2            # xmm2 = xmm2[0],xmm3[0],xmm2[1],xmm3[1]
    movdqa	%xmm2, 64(%rsp)                 # 16-byte Spill
    xorl	%r13d, %r13d
    xorl	%ebp, %ebp
    .p2align	4
.LBB5_7:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movd	%ebp, %xmm5
    movq	%rbp, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    andpd	%xmm4, %xmm1
    andpd	%xmm4, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm5            # xmm5 = xmm5[0],xmm3[0],xmm5[1],xmm3[1]
    movdqa	%xmm5, 96(%rsp)                 # 16-byte Spill
    movq	%xmm5, (%r15)
    leaq	8224(%rbx), %r12
    movq	%r12, %rdi
    movq	transfer_slot@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	40(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%r12, %rdi
    movq	%r14, %rsi
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_read_operand@PLT
    testl	%eax, %eax
    jne	.LBB5_15
# %bb.8:                                # %next.481
                                        #   in Loop: Header=BB5_7 Depth=1
    movaps	64(%rsp), %xmm0                 # 16-byte Reload
    unpcklpd	96(%rsp), %xmm0                 # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movups	%xmm0, 8192(%rbx)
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	80(%rsp), %xmm1                 # 16-byte Reload
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8208(%rbx)
    movq	%rbx, %rdi
    movq	transfer_place@GOTPCREL(%rip), %rsi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	transfer_merge@GOTPCREL(%rip), %rsi
    subq	$1, %rbp
    jae	.LBB5_10
# %bb.9:                                # %next.481
                                        #   in Loop: Header=BB5_7 Depth=1
    movq	transfer_first@GOTPCREL(%rip), %rsi
.LBB5_10:                               # %next.481
                                        #   in Loop: Header=BB5_7 Depth=1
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%rbx)
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB5_15
# %bb.11:                               # %next.533
                                        #   in Loop: Header=BB5_7 Depth=1
    addq	$64, %r13
    addq	$2, %rbp
    cmpq	24(%rsp), %rbp                  # 8-byte Folded Reload
    movapd	.LCPI5_0(%rip), %xmm4           # xmm4 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    jne	.LBB5_7
# %bb.12:                               # %next.540
    movdqa	64(%rsp), %xmm0                 # 16-byte Reload
    punpcklqdq	80(%rsp), %xmm0         # 16-byte Folded Reload
                                        # xmm0 = xmm0[0],mem[0]
    movdqu	%xmm0, 8192(%rbx)
    movq	24(%rsp), %rax                  # 8-byte Reload
    decb	%al
    movzbl	%al, %eax
    movq	%rax, 8208(%rbx)
    movzbl	7(%rsp), %ebp                   # 1-byte Folded Reload
    cmpb	$2, %bpl
    jne	.LBB5_16
# %bb.13:                               # %next.540
    movq	transfer_out_raw@GOTPCREL(%rip), %rsi
    jmp	.LBB5_17
.LBB5_15:
    movl	$1, %ecx
    jmp	.LBB5_28
.LBB5_16:
    movq	transfer_out@GOTPCREL(%rip), %rsi
.LBB5_17:                               # %next.540
    movq	8(%rsp), %r14                   # 8-byte Reload
    movq	16(%rsp), %r12                  # 8-byte Reload
    movq	%rbx, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    cmpb	$2, %bpl
    jne	.LBB5_27
# %bb.18:                               # %next.570
    addq	$-7, %r12
    cmpq	$11, %r12
    ja	.LBB5_25
# %bb.19:                               # %next.570
    leaq	.LJTI5_0(%rip), %rcx
    movslq	(%rcx,%r12,4), %rdx
    addq	%rcx, %rdx
    jmpq	*%rdx
.LBB5_20:                               # %bb.lanes4.i
    movq	transfer_reverse4@GOTPCREL(%rip), %rcx
    jmp	.LBB5_26
.LBB5_21:                               # %bb.lanes8.i
    movq	transfer_reverse8@GOTPCREL(%rip), %rcx
    jmp	.LBB5_26
.LBB5_22:                               # %bb.lanes16.i
    movq	transfer_reverse16@GOTPCREL(%rip), %rcx
    jmp	.LBB5_26
.LBB5_23:
    movq	transfer_reverse2@GOTPCREL(%rip), %rcx
    jmp	.LBB5_26
.LBB5_24:                               # %bb.lanes32.i
    movq	transfer_reverse32@GOTPCREL(%rip), %rcx
    jmp	.LBB5_26
.LBB5_25:                               # %bb.invalid.i
    xorl	%ecx, %ecx
.LBB5_26:                               # %vector_reverse_indices.exit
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
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ecx, %xmm1
    movq	%rcx, %xmm2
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
    movdqu	%xmm0, 8200(%rbx)
    movq	transfer_out_shuffle@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
.LBB5_27:                               # %bb.complete
    movq	%rbx, %rdi
    movq	32(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
.LBB5_28:                               # %common.ret
    movl	%ecx, %eax
    addq	$120, %rsp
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
    .size	asmx_send_vector, .Lfunc_end5-asmx_send_vector
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_22-.LJTI5_0
    .long	.LBB5_21-.LJTI5_0
    .long	.LBB5_20-.LJTI5_0
    .long	.LBB5_23-.LJTI5_0
    .long	.LBB5_20-.LJTI5_0
    .long	.LBB5_23-.LJTI5_0
    .long	.LBB5_24-.LJTI5_0
    .long	.LBB5_22-.LJTI5_0
    .long	.LBB5_21-.LJTI5_0
    .long	.LBB5_20-.LJTI5_0
    .long	.LBB5_21-.LJTI5_0
    .long	.LBB5_20-.LJTI5_0
                                        # -- End function
    .type	transfer_i128,@object           # @transfer_i128
    .globl	transfer_i128
transfer_i128:
    .asciz	"i128"
    .size	transfer_i128, 5

    .type	transfer_linux,@object          # @transfer_linux
    .globl	transfer_linux
transfer_linux:
    .asciz	"linux-"
    .size	transfer_linux, 7

    .type	transfer_x64,@object            # @transfer_x64
    .globl	transfer_x64
transfer_x64:
    .asciz	"x86_64-"
    .size	transfer_x64, 8

    .type	transfer_arm,@object            # @transfer_arm
    .globl	transfer_arm
transfer_arm:
    .asciz	"aarch64-"
    .size	transfer_arm, 9

    .type	transfer_riscv,@object          # @transfer_riscv
    .globl	transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"
    .size	transfer_riscv, 9

    .type	transfer_loong,@object          # @transfer_loong
    .globl	transfer_loong
transfer_loong:
    .asciz	"loongarch64-"
    .size	transfer_loong, 13

    .type	transfer_s390,@object           # @transfer_s390
    .globl	transfer_s390
transfer_s390:
    .asciz	"s390x-"
    .size	transfer_s390, 7

    .type	transfer_power_le,@object       # @transfer_power_le
    .globl	transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"
    .size	transfer_power_le, 13

    .type	transfer_avx_cpu,@object        # @transfer_avx_cpu
    .globl	transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"
    .size	transfer_avx_cpu, 8

    .type	transfer_s390_cpu,@object       # @transfer_s390_cpu
    .globl	transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"
    .size	transfer_s390_cpu, 4

    .type	transfer_power_cpu,@object      # @transfer_power_cpu
    .globl	transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"
    .size	transfer_power_cpu, 5

    .type	transfer_reverse2,@object       # @transfer_reverse2
    .globl	transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"
    .size	transfer_reverse2, 25

    .type	transfer_reverse4,@object       # @transfer_reverse4
    .globl	transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse4, 39

    .type	transfer_reverse8,@object       # @transfer_reverse8
    .globl	transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse8, 67

    .type	transfer_reverse16,@object      # @transfer_reverse16
    .globl	transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse16, 130

    .type	transfer_reverse32,@object      # @transfer_reverse32
    .globl	transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"
    .size	transfer_reverse32, 258

    .type	transfer_slot,@object           # @transfer_slot
    .globl	transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"
    .size	transfer_slot, 15

    .type	transfer_load,@object           # @transfer_load
    .globl	transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"
    .size	transfer_load, 43

    .type	transfer_loaded,@object         # @transfer_loaded
    .globl	transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"
    .size	transfer_loaded, 12

    .type	transfer_shuffle,@object        # @transfer_shuffle
    .globl	transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"
    .size	transfer_shuffle, 51

    .type	transfer_shuffled,@object       # @transfer_shuffled
    .globl	transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"
    .size	transfer_shuffled, 11

    .type	transfer_unpack,@object         # @transfer_unpack
    .globl	transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"
    .size	transfer_unpack, 36

    .type	transfer_extract,@object        # @transfer_extract
    .globl	transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"
    .size	transfer_extract, 96

    .type	transfer_save,@object           # @transfer_save
    .globl	transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"
    .size	transfer_save, 39

    .type	transfer_place,@object          # @transfer_place
    .globl	transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"
    .size	transfer_place, 86

    .type	transfer_first,@object          # @transfer_first
    .globl	transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"
    .size	transfer_first, 44

    .type	transfer_merge,@object          # @transfer_merge
    .globl	transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"
    .size	transfer_merge, 57

    .type	transfer_out,@object            # @transfer_out
    .globl	transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out, 45

    .type	transfer_out_raw,@object        # @transfer_out_raw
    .globl	transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"
    .size	transfer_out_raw, 45

    .type	transfer_out_shuffle,@object    # @transfer_out_shuffle
    .globl	transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"
    .size	transfer_out_shuffle, 53

    .section	".note.GNU-stack","",@progbits
