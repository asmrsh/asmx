    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	neon_find;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	neon_find                       # -- Begin function neon_find
    .p2align	4
neon_find:                              # @neon_find
.seh_proc neon_find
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
    cmpb	$0, (%rdx)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%r8, %rdi
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_5
# %bb.3:                                # %next.13
                                        #   in Loop: Header=BB0_2 Depth=1
    cmpb	$0, (%rsi,%rdi)
    leaq	(%rsi,%rdi), %rsi
    jne	.LBB0_2
.LBB0_4:
    xorl	%esi, %esi
.LBB0_5:                                # %common.ret
    movq	%rsi, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	neon_character;
    .scl	2;
    .type	32;
    .endef
    .globl	neon_character                  # -- Begin function neon_character
    .p2align	4
neon_character:                         # @neon_character
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %eax
    retq
                                        # -- End function
    .def	neon_arranged_register;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function neon_arranged_register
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
    .globl	neon_arranged_register
    .p2align	4
neon_arranged_register:                 # @neon_arranged_register
.seh_proc neon_arranged_register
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
    cmpb	$118, (%rcx)
    jne	.LBB2_10
# %bb.1:                                # %next.38
    movzbl	1(%rcx), %r8d
    incq	%rcx
    movq	%rcx, %r14
    cmpb	$46, %r8b
    je	.LBB2_5
# %bb.2:                                # %next.47.preheader
    xorl	%eax, %eax
    movq	%rcx, %r14
    .p2align	4
.LBB2_3:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    addb	$-58, %r8b
    cmpb	$-10, %r8b
    jb	.LBB2_11
# %bb.4:                                # %next.53
                                        #   in Loop: Header=BB2_3 Depth=1
    movzbl	1(%r14), %r8d
    incq	%r14
    cmpb	$46, %r8b
    jne	.LBB2_3
.LBB2_5:                                # %bb.layout
    movq	%rcx, %r15
    movq	%rdx, %rsi
    movq	%r14, %rbx
    incq	%rbx
    leaq	neon_layouts(%rip), %rdi
    .p2align	4
.LBB2_6:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.7:                                # %next.13.i
                                        #   in Loop: Header=BB2_6 Depth=1
    cmpb	$0, 20(%rdi)
    leaq	20(%rdi), %rdi
    jne	.LBB2_6
    jmp	.LBB2_10
.LBB2_8:                                # %neon_find.exit
    testq	%rdi, %rdi
    je	.LBB2_10
# %bb.9:                                # %next.66
    movq	%r15, %rcx
    movb	$0, (%r14)
    movq	%rsi, %rdx
    callq	asmx_literal
    movb	$46, (%r14)
    testq	%rax, %rax
    je	.LBB2_10
# %bb.12:                               # %next.77
    movq	(%rsi), %rcx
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
    movq	%xmm0, 64(%rsi)
    callq	asmx_arm_fp_name
    jmp	.LBB2_11
.LBB2_10:
    xorl	%eax, %eax
.LBB2_11:                               # %common.ret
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
    .def	neon_memory;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function neon_memory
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
    .globl	neon_memory
    .p2align	4
neon_memory:                            # @neon_memory
.seh_proc neon_memory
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
    subq	$88, %rsp
    .seh_stackalloc 88
    movdqa	%xmm6, 64(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 64
    .seh_endprologue
    movq	%r8, %r15
    movq	%rdx, %rsi
    cmpq	$8, %r9
    je	.LBB3_4
# %bb.1:                                # %entry
    cmpq	$6, %r9
    jne	.LBB3_2
.LBB3_4:                                # %next.102
    movq	8(%r15), %rdx
    movzbl	(%rdx), %r12d
    xorl	%eax, %eax
    leal	-100(%r12), %r8d
    cmpl	$15, %r8d
    ja	.LBB3_3
# %bb.5:                                # %next.102
    movl	$40961, %r10d                   # imm = 0xA001
    btl	%r8d, %r10d
    jae	.LBB3_3
# %bb.6:                                # %next.120
    movq	%r9, %r13
    movq	%rcx, %rbx
    incq	%rdx
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_2
# %bb.7:                                # %next.129
    movq	(%rsi), %rcx
    callq	asmx_arm_fp_name
    testq	%rax, %rax
    je	.LBB3_2
# %bb.8:                                # %next.136
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_2
# %bb.9:                                # %next.144
    movq	24(%r15), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB3_2
# %bb.10:                               # %next.152
    movq	%rax, %rdi
    movq	32(%r15), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB3_2
# %bb.11:                               # %next.162
    cmpq	$6, %r13
    jne	.LBB3_18
# %bb.12:
    movq	%r13, %rdx
    leaq	neon_zero(%rip), %r14
    jmp	.LBB3_13
.LBB3_18:                               # %next.165
    movq	40(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_2
# %bb.19:                               # %next.173
    movq	48(%r15), %rcx
    xorl	%r14d, %r14d
    cmpb	$35, (%rcx)
    sete	%r14b
    addq	%rcx, %r14
    movq	%r14, %rcx
    movq	%rsi, %rdx
    movq	%rax, %rbp
    callq	asmx_literal
    movq	%r13, %rdx
    movq	%rax, %rcx
    movq	%rbp, %rax
    testq	%rcx, %rcx
    je	.LBB3_2
.LBB3_13:                               # %bb.close
    movq	-8(%r15,%rdx,8), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB3_2
# %bb.14:                               # %next.200
    movq	192(%rsp), %r15
    cmpb	$113, %r12b
    jne	.LBB3_15
# %bb.20:                               # %bb.packed
    testq	%r15, %r15
    movq	%rbx, %rcx
    movq	%rdi, %r10
    je	.LBB3_21
# %bb.22:                               # %next.249
    movq	%rsi, %rdx
    movq	%r10, %r8
    xorl	%r9d, %r9d
    movq	%r10, %r12
    movq	%rax, %rbx
    callq	asmx_arm_vector_low
    movq	%rax, %rcx
    movq	%rbx, %r10
    leaq	neon_store(%rip), %r8
    movq	%r12, %rdx
    jmp	.LBB3_23
.LBB3_2:
    xorl	%eax, %eax
.LBB3_3:                                # %common.ret
    movaps	64(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$88, %rsp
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
.LBB3_15:                               # %next.202
    cmpb	$115, %r12b
    leaq	neon_scalar_load_word(%rip), %rcx
    leaq	neon_scalar_load_wide(%rip), %r8
    cmoveq	%rcx, %r8
    leaq	neon_scalar_store_word(%rip), %rcx
    leaq	neon_scalar_store_wide(%rip), %rdx
    cmoveq	%rcx, %rdx
    testq	%r15, %r15
    cmoveq	%r8, %rdx
    movq	%rdi, %rcx
    movd	%ecx, %xmm1
    movq	%rdi, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI3_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%eax, %xmm2
    movq	%rax, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 8(%rsi)
    movd	%r14d, %xmm1
    movq	%r14, %xmm2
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
    movq	%xmm1, 24(%rsi)
    movq	%rbx, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%r15, %r15
    jne	.LBB3_3
# %bb.16:                               # %next.237
    movl	$2, %r9d
    jmp	.LBB3_17
.LBB3_21:
    leaq	neon_load(%rip), %r8
    movq	%r14, %rdx
    movq	%rax, %r14
.LBB3_23:                               # %bb.exchange
    movq	%rdx, 48(%rsp)
    movq	%r14, 40(%rsp)
    movq	%r10, 32(%rsp)
    movq	$0, 56(%rsp)
    leaq	neon_qword(%rip), %r9
    movq	%rcx, %rbx
    movq	%rsi, %rdx
    callq	asmx_expand_native_vector
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    testq	%r15, %r15
    jne	.LBB3_3
# %bb.24:                               # %bb.exchange
    testq	%rcx, %rcx
    je	.LBB3_3
# %bb.25:                               # %next.296
    movq	%rbx, %rcx
    callq	strlen
    addq	%rax, %rbx
    movl	$1, %r9d
    movq	%rbx, %rcx
.LBB3_17:                               # %common.ret
    movq	%rsi, %rdx
    movq	%rdi, %r8
    callq	asmx_arm_vector_low
    movl	$1, %eax
    jmp	.LBB3_3
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm_packed;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_packed           # -- Begin function asmx_lower_arm_packed
    .p2align	4
asmx_lower_arm_packed:                  # @asmx_lower_arm_packed
.seh_proc asmx_lower_arm_packed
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
    subq	$88, %rsp
    .seh_stackalloc 88
    .seh_endprologue
    cmpq	$4, %r9
    jae	.LBB4_1
.LBB4_23:
    xorl	%eax, %eax
    jmp	.LBB4_24
.LBB4_1:                                # %next.320
    movq	%r9, %rdi
    movq	%rcx, %rbx
    movq	%rdx, %rsi
    movq	%r8, %r14
    movq	(%r8), %r15
    leaq	neon_ldr(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_2
# %bb.27:                               # %bb.load
    movq	$0, 32(%rsp)
    jmp	.LBB4_28
.LBB4_2:                                # %next.330
    leaq	neon_str(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_3
# %bb.29:                               # %bb.store
    movq	$1, 32(%rsp)
.LBB4_28:                               # %bb.load
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    movq	%rdi, %r9
    callq	neon_memory
    nop
.LBB4_24:                               # %common.ret
    .seh_startepilogue
    addq	$88, %rsp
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
.LBB4_3:                                # %next.6.i.preheader
    leaq	neon_codes(%rip), %r12
    .p2align	4
.LBB4_4:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_6
# %bb.5:                                # %next.13.i
                                        #   in Loop: Header=BB4_4 Depth=1
    cmpb	$0, 10(%r12)
    leaq	10(%r12), %r12
    jne	.LBB4_4
    jmp	.LBB4_23
.LBB4_6:                                # %neon_find.exit
    testq	%r12, %r12
    je	.LBB4_23
# %bb.7:                                # %next.347
    movzbl	9(%r12), %r15d
    xorl	%ecx, %ecx
    testb	$6, %r15b
    sete	%cl
    leaq	4(,%rcx,2), %rcx
    cmpq	%rcx, %rdi
    jne	.LBB4_23
# %bb.8:                                # %next.369
    movq	%r14, %rax
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB4_23
# %bb.9:                                # %next.377
    movzbl	8(%r12), %r13d
    movq	8(%rax), %rcx
    movq	%rsi, %rdx
    callq	neon_arranged_register
    testq	%rax, %rax
    je	.LBB4_23
# %bb.10:                               # %next.386
    movq	%rax, %rdi
    movq	%rsi, %rdx
    movq	64(%rsi), %rbp
    movq	24(%r14), %rcx
    callq	neon_arranged_register
    testq	%rax, %rax
    je	.LBB4_23
# %bb.11:                               # %next.397
    cmpq	%rbp, 64(%rsi)
    jne	.LBB4_23
# %bb.12:                               # %next.404
    movq	%rsi, %r9
    testb	$6, %r15b
    je	.LBB4_14
# %bb.13:
    movq	%rax, %r14
    cmpl	$5, %r13d
    jne	.LBB4_20
.LBB4_19:                               # %bb.evaluate
    cmpq	%r14, %rax
    jne	.LBB4_20
# %bb.26:                               # %bb.zero
    leaq	neon_clear_both(%rip), %rdx
    movq	%rbx, %rcx
    movq	%r9, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB4_24
.LBB4_14:                               # %next.407
    movq	32(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB4_23
# %bb.15:                               # %next.415
    movq	%rax, %r12
    movq	40(%r14), %rcx
    movq	%r9, %rdx
    callq	neon_arranged_register
    testq	%rax, %rax
    je	.LBB4_23
# %bb.16:                               # %next.424
    cmpq	%rbp, 64(%rsi)
    jne	.LBB4_23
# %bb.17:
    movq	%rax, %r14
    movq	%rsi, %r9
    movq	%r12, %rax
    cmpl	$5, %r13d
    je	.LBB4_19
.LBB4_20:                               # %next.441
    movl	%r15d, %edx
    andl	$2, %edx
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    movl	%r15d, %r12d
    andl	$1, %r12d
    testb	$8, %r15b
    movq	%r14, %r8
    cmoveq	%rax, %r8
    movq	%rax, %r15
    cmoveq	%r14, %r15
    movq	%rbx, %rcx
    movq	%r9, %rdx
    movq	%r8, 72(%rsp)                   # 8-byte Spill
    xorl	%r9d, %r9d
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    callq	asmx_arm_vector_low
    movq	%rax, %rbx
    leaq	neon_portable(%rip), %rax
    leaq	(%rax,%r13,8), %r13
    leaq	4(%rbp,%r12,8), %rbp
    cmpq	%r14, 64(%rsp)                  # 8-byte Folded Reload
    je	.LBB4_22
# %bb.21:                               # %next.470
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    xorl	%r9d, %r9d
    callq	asmx_arm_vector_low
    movq	%rax, %rbx
.LBB4_22:                               # %bb.expand
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	%r15, 48(%rsp)
    movq	72(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	%rdi, 32(%rsp)
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%r13, %r8
    movq	%rbp, %r9
    callq	asmx_expand_native_vector
    testq	%rax, %rax
    je	.LBB4_23
# %bb.25:                               # %next.497
    movq	%rbx, %rcx
    callq	strlen
    addq	%rax, %rbx
    movl	$1, %r9d
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%rdi, %r8
    callq	asmx_arm_vector_low
    movl	$1, %eax
    jmp	.LBB4_24
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	neon_codes                      # @neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"

    .globl	neon_portable                   # @neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"

    .globl	neon_layouts                    # @neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"

    .globl	neon_ldr                        # @neon_ldr
neon_ldr:
    .asciz	"ldr"

    .globl	neon_str                        # @neon_str
neon_str:
    .asciz	"str"

    .globl	neon_load                       # @neon_load
neon_load:
    .asciz	"vload"

    .globl	neon_store                      # @neon_store
neon_store:
    .asciz	"vstore"

    .globl	neon_qword                      # @neon_qword
neon_qword:
    .asciz	"i64x2"

    .globl	neon_zero                       # @neon_zero
neon_zero:
    .asciz	"0"

    .globl	neon_scalar_load_word           # @neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"

    .globl	neon_scalar_load_wide           # @neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"

    .globl	neon_scalar_store_word          # @neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"

    .globl	neon_scalar_store_wide          # @neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"

    .globl	neon_clear_both                 # @neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"

