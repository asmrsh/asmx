    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_configure_vectors;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_configure_vectors:                 # @asmx_configure_vectors
.seh_proc asmx_configure_vectors
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbp
    .seh_pushreg %rbp
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$0, (%rdx)
    je	.LBB0_26
# %bb.1:                                # %next.6
    movq	8(%rcx), %rsi
    movl	$1, %eax
    testq	%rsi, %rsi
    je	.LBB0_27
# %bb.2:                                # %next.14
    movq	%r8, %r14
    movzbl	1(%rdx), %ebp
    movq	%rcx, %rdi
    movq	24(%rcx), %rbx
    leaq	transfer_linux(%rip), %rdx
    movq	%rsi, %rcx
    callq	strstr
    testq	%rax, %rax
    je	.LBB0_11
# %bb.3:                                # %next.22
    leaq	transfer_x64(%rip), %rdx
    movl	$7, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB0_12
# %bb.4:                                # %next.31
    leaq	transfer_arm(%rip), %rdx
    movl	$8, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB0_16
# %bb.5:                                # %next.40
    leaq	transfer_riscv(%rip), %rdx
    movl	$8, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB0_15
# %bb.6:                                # %next.49
    leaq	transfer_loong(%rip), %rdx
    movl	$12, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    je	.LBB0_15
# %bb.7:                                # %next.58
    movzbl	104(%rdi), %eax
    cmpl	$1, %eax
    je	.LBB0_18
# %bb.8:                                # %next.58
    cmpl	$2, %eax
    jne	.LBB0_20
# %bb.9:                                # %bb.n64
    testb	%bpl, %bpl
    movl	$1, %eax
    jne	.LBB0_27
# %bb.10:                               # %next.113
    cmpb	$45, 6(%rsi)
    sete	1(%r14)
    movb	$3, (%r14)
    jmp	.LBB0_26
.LBB0_12:                               # %bb.x64
    testb	%bpl, %bpl
    je	.LBB0_26
# %bb.13:                               # %next.130
    testq	%rbx, %rbx
    je	.LBB0_17
.LBB0_11:
    movl	$1, %eax
    jmp	.LBB0_27
.LBB0_15:                               # %bb.integer
    movb	$1, (%r14)
    movb	$32, 3(%r14)
    jmp	.LBB0_26
.LBB0_16:                               # %bb.arm
    movb	$16, 3(%r14)
    jmp	.LBB0_26
.LBB0_17:                               # %next.132
    leaq	transfer_avx_cpu(%rip), %rcx
    jmp	.LBB0_23
.LBB0_18:                               # %bb.powerpc
    movb	$32, 3(%r14)
    leaq	transfer_power_le(%rip), %rdx
    movl	$12, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    setne	%al
    addb	%al, %al
    movb	%al, (%r14)
    testq	%rbx, %rbx
    jne	.LBB0_26
# %bb.19:                               # %next.106
    leaq	transfer_power_cpu(%rip), %rcx
    movl	$1, %edx
    jmp	.LBB0_24
.LBB0_20:                               # %next.68
    leaq	transfer_s390(%rip), %rdx
    movl	$6, %r8d
    movq	%rsi, %rcx
    callq	strncmp
    testl	%eax, %eax
    setne	%al
    testq	%rbx, %rbx
    setne	%cl
    orb	%al, %cl
    jne	.LBB0_11
# %bb.22:                               # %next.79
    movb	$2, (%r14)
    movb	$8, 3(%r14)
    leaq	transfer_s390_cpu(%rip), %rcx
.LBB0_23:                               # %bb.architecture
    xorl	%edx, %edx
.LBB0_24:                               # %bb.architecture
    callq	asmx_host_arch_flag
    movq	%rax, %rcx
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB0_27
# %bb.25:                               # %next.139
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
    movq	%xmm0, 88(%rdi)
.LBB0_26:                               # %common.ret
    xorl	%eax, %eax
.LBB0_27:                               # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	vector_transfer_type;
    .scl	2;
    .type	32;
    .endef
    .globl	vector_transfer_type            # -- Begin function vector_transfer_type
    .p2align	4
vector_transfer_type:                   # @vector_transfer_type
# %bb.0:                                # %entry
    cmpq	$1, %rdx
    setne	%al
    cmpq	$13, %rcx
    setae	%dl
    orb	%al, %dl
    jne	asmx_llvm_type                  # TAILCALL
# %bb.1:                                # %common.ret
    leaq	transfer_i128(%rip), %rax
    retq
                                        # -- End function
    .def	vector_reverse_indices;
    .scl	2;
    .type	32;
    .endef
    .globl	vector_reverse_indices          # -- Begin function vector_reverse_indices
    .p2align	4
vector_reverse_indices:                 # @vector_reverse_indices
# %bb.0:                                # %entry
    addq	$-7, %rcx
    cmpq	$11, %rcx
    ja	.LBB2_8
# %bb.1:                                # %entry
    leaq	.LJTI2_0(%rip), %rax
    movslq	(%rax,%rcx,4), %rcx
    addq	%rax, %rcx
    jmpq	*%rcx
.LBB2_4:                                # %bb.lanes4
    leaq	transfer_reverse4(%rip), %rax
    retq
.LBB2_5:                                # %bb.lanes8
    leaq	transfer_reverse8(%rip), %rax
    retq
.LBB2_6:                                # %bb.lanes16
    leaq	transfer_reverse16(%rip), %rax
    retq
.LBB2_2:
    leaq	transfer_reverse2(%rip), %rax
    retq
.LBB2_7:                                # %bb.lanes32
    leaq	transfer_reverse32(%rip), %rax
    retq
.LBB2_8:                                # %bb.invalid
    xorl	%eax, %eax
    retq
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI2_0:
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_5-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_2-.LJTI2_0
    .long	.LBB2_7-.LJTI2_0
    .long	.LBB2_6-.LJTI2_0
    .long	.LBB2_5-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
    .long	.LBB2_5-.LJTI2_0
    .long	.LBB2_4-.LJTI2_0
                                        # -- End function
    .def	vector_transfer_width;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	vector_transfer_width           # -- Begin function vector_transfer_width
    .p2align	4
vector_transfer_width:                  # @vector_transfer_width
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$13, %rcx
    setae	%al
    shll	$7, %eax
    subq	$-128, %rax
    retq
                                        # -- End function
    .def	asmx_receive_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_receive_vector:                    # @asmx_receive_vector
.seh_proc asmx_receive_vector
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
    movdqa	%xmm9, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 112
    movdqa	%xmm8, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm8, 96
    movapd	%xmm7, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 80
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%r8, %rbp
    movq	%rcx, %rbx
    movq	256(%rsp), %rsi
    movzbl	(%rsi), %r13d
    cmpb	$3, %r13b
    jne	.LBB4_2
# %bb.1:                                # %bb.n64_receive
    movq	%rbx, %rcx
    movq	%rbp, %r8
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    movaps	80(%rsp), %xmm7                 # 16-byte Reload
    movaps	96(%rsp), %xmm8                 # 16-byte Reload
    movaps	112(%rsp), %xmm9                # 16-byte Reload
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
    jmp	asmx_receive_n64_vector         # TAILCALL
.LBB4_2:                                # %next.202
    movq	%r9, %r15
    movq	272(%rsp), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	264(%rsp), %r14
    movq	248(%rsp), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	%rdx, %rdi
    movq	%rdx, %rcx
    callq	asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB4_30
# %bb.3:                                # %next.207
    cmpb	$1, %r13b
    setne	%al
    cmpq	$13, %rbx
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    jne	.LBB4_5
# %bb.4:                                # %bb.native.i
    movq	%rbx, %rcx
    callq	asmx_llvm_type
    movq	%rax, %rdi
    jmp	.LBB4_6
.LBB4_5:
    leaq	transfer_i128(%rip), %rdi
.LBB4_6:                                # %vector_transfer_type.exit
    movq	%r15, %rax
    xorl	%r15d, %r15d
    cmpq	$13, %rbx
    setae	%r15b
    shll	$7, %r15d
    leaq	8192(%r14), %r12
    movq	40(%rsp), %rcx                  # 8-byte Reload
    movq	8(%rcx), %rcx
    movq	%rcx, 32(%rsp)                  # 8-byte Spill
    movd	%eax, %xmm6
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
    movapd	.LCPI4_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movq	%xmm6, 8192(%r14)
    cmpq	$13, %rbx
    jb	.LBB4_9
# %bb.7:                                # %next.231
    movzbl	3(%rsi), %eax
    testb	%al, %al
    je	.LBB4_9
# %bb.8:                                # %next.235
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ebp, %xmm1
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
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8200(%r14)
    movzbl	%al, %eax
    movq	%rax, 8216(%r14)
    leaq	transfer_load(%rip), %rdx
    movq	%r14, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rbp
    leaq	transfer_loaded(%rip), %rdx
    leaq	12320(%r14), %rsi
    movq	%rsi, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rbp, %rcx
    movq	%rsi, %rbp
    jmp	.LBB4_10
.LBB4_9:
    movq	%r14, %rcx
    leaq	12320(%r14), %rsi
.LBB4_10:                               # %bb.order
    subq	$-128, %r15
    cmpb	$2, %r13b
    jne	.LBB4_14
# %bb.11:                               # %next.267
    addq	$-7, %rbx
    cmpq	$11, %rbx
    ja	.LBB4_19
# %bb.12:                               # %next.267
    leaq	.LJTI4_0(%rip), %rax
    movslq	(%rax,%rbx,4), %rdx
    addq	%rax, %rdx
    jmpq	*%rdx
.LBB4_13:                               # %bb.lanes4.i
    leaq	transfer_reverse4(%rip), %rax
    jmp	.LBB4_20
.LBB4_14:                               # %bb.order.bb.unpack_crit_edge
    movd	%edi, %xmm8
    movq	%rdi, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm8            # xmm8 = xmm8[0],xmm3[0],xmm8[1],xmm3[1]
    movq	%rbp, %rsi
    jmp	.LBB4_21
.LBB4_15:                               # %bb.lanes8.i
    leaq	transfer_reverse8(%rip), %rax
    jmp	.LBB4_20
.LBB4_16:                               # %bb.lanes16.i
    leaq	transfer_reverse16(%rip), %rax
    jmp	.LBB4_20
.LBB4_17:
    leaq	transfer_reverse2(%rip), %rax
    jmp	.LBB4_20
.LBB4_18:                               # %bb.lanes32.i
    leaq	transfer_reverse32(%rip), %rax
    jmp	.LBB4_20
.LBB4_19:                               # %bb.invalid.i
    xorl	%eax, %eax
.LBB4_20:                               # %vector_reverse_indices.exit
    movd	%edi, %xmm8
    movq	%rdi, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm8            # xmm8 = xmm8[0],xmm3[0],xmm8[1],xmm3[1]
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	%xmm8, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8200(%r14)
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%r14)
    leaq	transfer_shuffle(%rip), %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rdi
    leaq	transfer_shuffled(%rip), %rdx
    movq	%rsi, %rcx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rdi, %rcx
.LBB4_21:                               # %bb.unpack
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    punpcklqdq	%xmm0, %xmm8            # xmm8 = xmm8[0],xmm0[0]
    movdqu	%xmm8, 8200(%r14)
    movq	%r15, 8216(%r14)
    leaq	transfer_unpack(%rip), %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r14, %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB4_29
# %bb.22:                               # %next.325
    leaq	8224(%r14), %rdi
    movd	%r15d, %xmm8
    shrl	$6, %r15d
    xorl	%esi, %esi
    leaq	transfer_slot(%rip), %rbx
    leaq	transfer_save(%rip), %r13
    xorl	%ebp, %ebp
    .p2align	4
.LBB4_23:                               # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movd	%ebp, %xmm9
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
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm9            # xmm9 = xmm9[0],xmm3[0],xmm9[1],xmm3[1]
    movq	%xmm9, (%r12)
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r12, %r8
    movq	48(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rdi, %rcx
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	56(%rsp), %r8                   # 8-byte Reload
    callq	asmx_write_register
    testq	%rax, %rax
    je	.LBB4_29
# %bb.24:                               # %next.349
                                        #   in Loop: Header=BB4_23 Depth=1
    movdqa	%xmm6, %xmm0
    punpcklqdq	%xmm9, %xmm0            # xmm0 = xmm0[0],xmm9[0]
    movdqu	%xmm0, 8192(%r14)
    movd	%esi, %xmm0
    movq	%rsi, %xmm1
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	%xmm8, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8208(%r14)
    movq	%r14, %rcx
    leaq	transfer_extract(%rip), %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movq	%r14, %rcx
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB4_29
# %bb.25:                               # %next.391
                                        #   in Loop: Header=BB4_23 Depth=1
    incq	%rbp
    addq	$64, %rsi
    cmpq	%rbp, %r15
    jne	.LBB4_23
# %bb.26:
    xorl	%ecx, %ecx
    jmp	.LBB4_30
.LBB4_29:
    movl	$1, %ecx
.LBB4_30:                               # %common.ret
    movl	%ecx, %eax
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    movaps	80(%rsp), %xmm7                 # 16-byte Reload
    movaps	96(%rsp), %xmm8                 # 16-byte Reload
    movaps	112(%rsp), %xmm9                # 16-byte Reload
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
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_send_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_send_vector:                       # @asmx_send_vector
.seh_proc asmx_send_vector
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
    movdqa	%xmm9, 128(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 128
    movdqa	%xmm8, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 112
    movdqa	%xmm7, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 96
    movapd	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%r9, %r12
    movq	%rdx, %r13
    movq	%rcx, %rbx
    movq	256(%rsp), %rax
    movzbl	(%rax), %ebp
    cmpb	$3, %bpl
    jne	.LBB5_2
# %bb.1:                                # %bb.n64_send
    movq	%rbx, %rcx
    movq	%r13, %rdx
    movq	%r12, %r9
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
    movaps	112(%rsp), %xmm8                # 16-byte Reload
    movaps	128(%rsp), %xmm9                # 16-byte Reload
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
    jmp	asmx_send_n64_vector            # TAILCALL
.LBB5_2:                                # %next.434
    movq	%r8, %rdi
    movq	272(%rsp), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	264(%rsp), %rsi
    movq	%r13, %rcx
    callq	asmx_is_identifier
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB5_23
# %bb.3:                                # %next.439
    cmpb	$1, %bpl
    setne	%al
    cmpq	$13, %rbx
    setae	%cl
    orb	%al, %cl
    cmpb	$1, %cl
    movb	%bpl, 47(%rsp)                  # 1-byte Spill
    jne	.LBB5_5
# %bb.4:                                # %bb.native.i
    movq	%rbx, %rcx
    callq	asmx_llvm_type
    jmp	.LBB5_6
.LBB5_5:
    leaq	transfer_i128(%rip), %rax
.LBB5_6:                                # %vector_transfer_type.exit
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	%rdi, %rax
    xorl	%ecx, %ecx
    movq	%rbx, 64(%rsp)                  # 8-byte Spill
    cmpq	$13, %rbx
    setae	%cl
    shll	$7, %ecx
    subl	$-128, %ecx
    movq	8(%r12), %rdx
    movq	%rdx, 56(%rsp)                  # 8-byte Spill
    leaq	8192(%rsi), %rbx
    movd	%ecx, %xmm7
    movl	%ecx, %edi
    shrl	$6, %edi
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movd	%eax, %xmm8
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI5_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm8            # xmm8 = xmm8[0],xmm3[0],xmm8[1],xmm3[1]
    xorl	%r15d, %r15d
    xorl	%r14d, %r14d
    .p2align	4
.LBB5_7:                                # %bb.word
                                        # =>This Inner Loop Header: Depth=1
    movd	%r14d, %xmm9
    movq	%r14, %xmm0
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
    punpckldq	%xmm3, %xmm9            # xmm9 = xmm9[0],xmm3[0],xmm9[1],xmm3[1]
    movq	%xmm9, (%rbx)
    leaq	8224(%rsi), %rbp
    movq	%rbp, %rcx
    leaq	transfer_slot(%rip), %rdx
    movq	%rbx, %r8
    movq	%r13, %r9
    callq	asmx_render
    movq	%rbp, %rcx
    leaq	12320(%rsi), %rbp
    movq	%rbp, %rdx
    movq	%r12, %r8
    movq	72(%rsp), %r9                   # 8-byte Reload
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB5_15
# %bb.8:                                # %next.481
                                        #   in Loop: Header=BB5_7 Depth=1
    movdqa	%xmm8, %xmm0
    punpcklqdq	%xmm9, %xmm0            # xmm0 = xmm0[0],xmm9[0]
    movdqu	%xmm0, 8192(%rsi)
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
    movdqa	%xmm7, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, 8208(%rsi)
    movq	%rsi, %rcx
    leaq	transfer_place(%rip), %rdx
    movq	%rbx, %r8
    movq	%rbp, %r9
    callq	asmx_render
    subq	$1, %r14
    leaq	transfer_merge(%rip), %rdx
    leaq	transfer_first(%rip), %rcx
    cmovbq	%rcx, %rdx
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8216(%rsi)
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rsi, %rcx
    movq	56(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB5_15
# %bb.9:                                # %next.533
                                        #   in Loop: Header=BB5_7 Depth=1
    addq	$64, %r15
    addq	$2, %r14
    cmpq	%rdi, %r14
    jne	.LBB5_7
# %bb.10:                               # %next.540
    punpcklqdq	%xmm7, %xmm8            # xmm8 = xmm8[0],xmm7[0]
    movdqu	%xmm8, 8192(%rsi)
    decb	%dil
    movzbl	%dil, %eax
    movq	%rax, 8208(%rsi)
    movzbl	47(%rsp), %ebp                  # 1-byte Folded Reload
    cmpb	$2, %bpl
    leaq	transfer_out_raw(%rip), %rax
    leaq	transfer_out(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rsi, %rcx
    movq	%rbx, %r8
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	%rdi, %r9
    callq	asmx_render
    cmpb	$2, %bpl
    jne	.LBB5_22
# %bb.11:                               # %next.570
    movq	64(%rsp), %rdx                  # 8-byte Reload
    addq	$-7, %rdx
    cmpq	$11, %rdx
    ja	.LBB5_20
# %bb.12:                               # %next.570
    leaq	.LJTI5_0(%rip), %rcx
    movslq	(%rcx,%rdx,4), %rdx
    addq	%rcx, %rdx
    jmpq	*%rdx
.LBB5_13:                               # %bb.lanes4.i
    leaq	transfer_reverse4(%rip), %rcx
    jmp	.LBB5_21
.LBB5_15:
    movl	$1, %ecx
    jmp	.LBB5_23
.LBB5_16:                               # %bb.lanes8.i
    leaq	transfer_reverse8(%rip), %rcx
    jmp	.LBB5_21
.LBB5_17:                               # %bb.lanes16.i
    leaq	transfer_reverse16(%rip), %rcx
    jmp	.LBB5_21
.LBB5_18:
    leaq	transfer_reverse2(%rip), %rcx
    jmp	.LBB5_21
.LBB5_19:                               # %bb.lanes32.i
    leaq	transfer_reverse32(%rip), %rcx
    jmp	.LBB5_21
.LBB5_20:                               # %bb.invalid.i
    xorl	%ecx, %ecx
.LBB5_21:                               # %vector_reverse_indices.exit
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
    movdqu	%xmm0, 8200(%rsi)
    leaq	transfer_out_shuffle(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB5_22:                               # %bb.complete
    movq	%rsi, %rcx
    movq	56(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
.LBB5_23:                               # %common.ret
    movl	%ecx, %eax
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
    movaps	112(%rsp), %xmm8                # 16-byte Reload
    movaps	128(%rsp), %xmm9                # 16-byte Reload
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
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI5_0:
    .long	.LBB5_17-.LJTI5_0
    .long	.LBB5_16-.LJTI5_0
    .long	.LBB5_13-.LJTI5_0
    .long	.LBB5_18-.LJTI5_0
    .long	.LBB5_13-.LJTI5_0
    .long	.LBB5_18-.LJTI5_0
    .long	.LBB5_19-.LJTI5_0
    .long	.LBB5_17-.LJTI5_0
    .long	.LBB5_16-.LJTI5_0
    .long	.LBB5_13-.LJTI5_0
    .long	.LBB5_16-.LJTI5_0
    .long	.LBB5_13-.LJTI5_0
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	transfer_i128                   # @transfer_i128
transfer_i128:
    .asciz	"i128"

    .globl	transfer_linux                  # @transfer_linux
transfer_linux:
    .asciz	"linux-"

    .globl	transfer_x64                    # @transfer_x64
transfer_x64:
    .asciz	"x86_64-"

    .globl	transfer_arm                    # @transfer_arm
transfer_arm:
    .asciz	"aarch64-"

    .globl	transfer_riscv                  # @transfer_riscv
transfer_riscv:
    .asciz	"riscv64-"

    .globl	transfer_loong                  # @transfer_loong
transfer_loong:
    .asciz	"loongarch64-"

    .globl	transfer_s390                   # @transfer_s390
transfer_s390:
    .asciz	"s390x-"

    .globl	transfer_power_le               # @transfer_power_le
transfer_power_le:
    .asciz	"powerpc64le-"

    .globl	transfer_avx_cpu                # @transfer_avx_cpu
transfer_avx_cpu:
    .asciz	"haswell"

    .globl	transfer_s390_cpu               # @transfer_s390_cpu
transfer_s390_cpu:
    .asciz	"z13"

    .globl	transfer_power_cpu              # @transfer_power_cpu
transfer_power_cpu:
    .asciz	"pwr8"

    .globl	transfer_reverse2               # @transfer_reverse2
transfer_reverse2:
    .asciz	"<2 x i32> <i32 1, i32 0>"

    .globl	transfer_reverse4               # @transfer_reverse4
transfer_reverse4:
    .asciz	"<4 x i32> <i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse8               # @transfer_reverse8
transfer_reverse8:
    .asciz	"<8 x i32> <i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse16              # @transfer_reverse16
transfer_reverse16:
    .asciz	"<16 x i32> <i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_reverse32              # @transfer_reverse32
transfer_reverse32:
    .asciz	"<32 x i32> <i32 31, i32 30, i32 29, i32 28, i32 27, i32 26, i32 25, i32 24, i32 23, i32 22, i32 21, i32 20, i32 19, i32 18, i32 17, i32 16, i32 15, i32 14, i32 13, i32 12, i32 11, i32 10, i32 9, i32 8, i32 7, i32 6, i32 5, i32 4, i32 3, i32 2, i32 1, i32 0>"

    .globl	transfer_slot                   # @transfer_slot
transfer_slot:
    .asciz	"__asmx_v_#s_#0"

    .globl	transfer_load                   # @transfer_load
transfer_load:
    .asciz	"  %vecload.#0 = load #b, ptr #c, align #3\n"

    .globl	transfer_loaded                 # @transfer_loaded
transfer_loaded:
    .asciz	"%vecload.#0"

    .globl	transfer_shuffle                # @transfer_shuffle
transfer_shuffle:
    .asciz	"  %vecrev.#0 = shufflevector #b #c, #b poison, #d\n"

    .globl	transfer_shuffled               # @transfer_shuffled
transfer_shuffled:
    .asciz	"%vecrev.#0"

    .globl	transfer_unpack                 # @transfer_unpack
transfer_unpack:
    .asciz	"  %vecin.#0 = bitcast #b #c to i#3\n"

    .globl	transfer_extract                # @transfer_extract
transfer_extract:
    .asciz	"  %vecshift.#0.#1 = lshr i#2 %vecin.#0, #3\n  %vecpart.#0.#1 = trunc i#2 %vecshift.#0.#1 to i64\n"

    .globl	transfer_save                   # @transfer_save
transfer_save:
    .asciz	"  store i64 %vecpart.#0.#1, ptr %v.#s\n"

    .globl	transfer_place                  # @transfer_place
transfer_place:
    .asciz	"  %vecwide.#0.#1 = zext i64 #s to i#2\n  %vecplace.#0.#1 = shl i#2 %vecwide.#0.#1, #3\n"

    .globl	transfer_first                  # @transfer_first
transfer_first:
    .asciz	"  %vecall.#0.0 = add i#2 %vecplace.#0.0, 0\n"

    .globl	transfer_merge                  # @transfer_merge
transfer_merge:
    .asciz	"  %vecall.#0.#1 = or i#2 %vecall.#0.#3, %vecplace.#0.#1\n"

    .globl	transfer_out                    # @transfer_out
transfer_out:
    .asciz	"  %out.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	transfer_out_raw                # @transfer_out_raw
transfer_out_raw:
    .asciz	"  %raw.#0 = bitcast i#1 %vecall.#0.#2 to #s\n"

    .globl	transfer_out_shuffle            # @transfer_out_shuffle
transfer_out_shuffle:
    .asciz	"  %out.#0 = shufflevector #b %raw.#0, #b poison, #c\n"

