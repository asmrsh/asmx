    .att_syntax
    .file	"<stdin>"
    .text
    .globl	neon_find                       # -- Begin function neon_find
    .type	neon_find,@function
neon_find:                              # @neon_find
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
    cmpb	$0, (%rsi)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%rdx, %r14
    movq	%rsi, %rbx
    movq	%rdi, %r15
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%rbx, %rsi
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
    .size	neon_find, .Lfunc_end0-neon_find
    .cfi_endproc
                                        # -- End function
    .globl	neon_character                  # -- Begin function neon_character
    .type	neon_character,@function
neon_character:                         # @neon_character
# %bb.0:                                # %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %eax
    retq
.Lfunc_end1:
    .size	neon_character, .Lfunc_end1-neon_character
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	neon_arranged_register,@function
neon_arranged_register:                 # @neon_arranged_register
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
    cmpb	$118, (%rdi)
    jne	.LBB2_10
# %bb.1:                                # %next.38
    movzbl	1(%rdi), %ecx
    incq	%rdi
    movq	%rdi, %r12
    cmpb	$46, %cl
    je	.LBB2_5
# %bb.2:                                # %next.47.preheader
    xorl	%eax, %eax
    movq	%rdi, %r12
    .p2align	4
.LBB2_3:                                # %next.47
                                        # =>This Inner Loop Header: Depth=1
    addb	$-58, %cl
    cmpb	$-10, %cl
    jb	.LBB2_11
# %bb.4:                                # %next.53
                                        #   in Loop: Header=BB2_3 Depth=1
    movzbl	1(%r12), %ecx
    incq	%r12
    cmpb	$46, %cl
    jne	.LBB2_3
.LBB2_5:                                # %bb.layout
    movq	%rdi, %r13
    movq	%rsi, %rbx
    movq	%r12, %r15
    incq	%r15
    movq	neon_layouts@GOTPCREL(%rip), %r14
    .p2align	4
.LBB2_6:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    movq	%r14, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB2_8
# %bb.7:                                # %next.13.i
                                        #   in Loop: Header=BB2_6 Depth=1
    cmpb	$0, 20(%r14)
    leaq	20(%r14), %r14
    jne	.LBB2_6
    jmp	.LBB2_10
.LBB2_8:                                # %neon_find.exit
    testq	%r14, %r14
    je	.LBB2_10
# %bb.9:                                # %next.66
    movq	%r13, %rdi
    movb	$0, (%r12)
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    movb	$46, (%r12)
    testq	%rax, %rax
    je	.LBB2_10
# %bb.12:                               # %next.77
    movq	(%rbx), %rdi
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
    movq	%xmm0, 64(%rbx)
    callq	asmx_arm_fp_name@PLT
    jmp	.LBB2_11
.LBB2_10:
    xorl	%eax, %eax
.LBB2_11:                               # %common.ret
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
.Lfunc_end2:
    .size	neon_arranged_register, .Lfunc_end2-neon_arranged_register
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	neon_memory,@function
neon_memory:                            # @neon_memory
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
    movq	%rdx, %r13
    movq	%rsi, %rbx
    cmpq	$8, %rcx
    je	.LBB3_4
# %bb.1:                                # %entry
    cmpq	$6, %rcx
    jne	.LBB3_2
.LBB3_4:                                # %next.102
    movq	8(%r13), %rdx
    movzbl	(%rdx), %r14d
    xorl	%eax, %eax
    leal	-100(%r14), %esi
    cmpl	$15, %esi
    ja	.LBB3_3
# %bb.5:                                # %next.102
    movl	$40961, %r9d                    # imm = 0xA001
    btl	%esi, %r9d
    jae	.LBB3_3
# %bb.6:                                # %next.120
    movq	%rcx, %r12
    movq	%r8, %rbp
    movq	%rdi, %r15
    incq	%rdx
    movq	%rdx, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_2
# %bb.7:                                # %next.129
    movq	(%rbx), %rdi
    callq	asmx_arm_fp_name@PLT
    testq	%rax, %rax
    je	.LBB3_2
# %bb.8:                                # %next.136
    movq	16(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_2
# %bb.9:                                # %next.144
    movq	24(%r13), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB3_2
# %bb.10:                               # %next.152
    movq	%rax, (%rsp)                    # 8-byte Spill
    movq	32(%r13), %rdi
    movl	$120, %esi
    movq	%rbx, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB3_2
# %bb.11:                               # %next.162
    cmpq	$6, %r12
    jne	.LBB3_18
# %bb.12:
    movq	%r12, %rdx
    movq	neon_zero@GOTPCREL(%rip), %r12
    jmp	.LBB3_13
.LBB3_18:                               # %next.165
    movq	40(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_2
# %bb.19:                               # %next.173
    movq	48(%r13), %rcx
    xorl	%edi, %edi
    cmpb	$35, (%rcx)
    sete	%dil
    addq	%rcx, %rdi
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rbx, %rsi
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    callq	asmx_literal@PLT
    movq	%r12, %rdx
    movq	8(%rsp), %r12                   # 8-byte Reload
    movq	%rax, %rcx
    movq	16(%rsp), %rax                  # 8-byte Reload
    testq	%rcx, %rcx
    je	.LBB3_2
.LBB3_13:                               # %bb.close
    movq	-8(%r13,%rdx,8), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB3_2
# %bb.14:                               # %next.200
    cmpb	$113, %r14b
    jne	.LBB3_15
# %bb.20:                               # %bb.packed
    testq	%rbp, %rbp
    movq	%r15, %rdi
    movq	(%rsp), %r8                     # 8-byte Reload
    je	.LBB3_21
# %bb.22:                               # %next.249
    movq	%rbx, %rsi
    movq	%r8, %rdx
    xorl	%ecx, %ecx
    movq	%r8, %r15
    movq	%rax, %r14
    callq	asmx_arm_vector_low@PLT
    movq	%rax, %rdi
    movq	%r14, %r8
    movq	neon_store@GOTPCREL(%rip), %rdx
    movq	%r15, %r10
    jmp	.LBB3_23
.LBB3_2:
    xorl	%eax, %eax
.LBB3_3:                                # %common.ret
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
.LBB3_15:                               # %next.202
    .cfi_def_cfa_offset 80
    cmpb	$115, %r14b
    movq	neon_scalar_load_wide@GOTPCREL(%rip), %rcx
    cmoveq	neon_scalar_load_word@GOTPCREL(%rip), %rcx
    movq	neon_scalar_store_wide@GOTPCREL(%rip), %rsi
    cmoveq	neon_scalar_store_word@GOTPCREL(%rip), %rsi
    testq	%rbp, %rbp
    cmoveq	%rcx, %rsi
    movq	(%rsp), %rcx                    # 8-byte Reload
    movd	%ecx, %xmm1
    movq	%rcx, %xmm0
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
    movdqu	%xmm1, 8(%rbx)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 24(%rbx)
    movq	%r15, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%rbp, %rbp
    jne	.LBB3_3
# %bb.16:                               # %next.237
    movl	$2, %ecx
    jmp	.LBB3_17
.LBB3_21:
    movq	neon_load@GOTPCREL(%rip), %rdx
    movq	%r12, %r10
    movq	%rax, %r12
.LBB3_23:                               # %bb.exchange
    movq	neon_qword@GOTPCREL(%rip), %rcx
    movq	%rdi, %r14
    movq	%rbx, %rsi
    movq	%r12, %r9
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    callq	asmx_expand_native_vector@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    testq	%rbp, %rbp
    jne	.LBB3_3
# %bb.24:                               # %bb.exchange
    testq	%rcx, %rcx
    je	.LBB3_3
# %bb.25:                               # %next.296
    movq	%r14, %r15
    movq	%r14, %rdi
    callq	strlen@PLT
    addq	%rax, %r15
    movl	$1, %ecx
    movq	%r15, %rdi
.LBB3_17:                               # %common.ret
    movq	%rbx, %rsi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	asmx_arm_vector_low@PLT
    movl	$1, %eax
    jmp	.LBB3_3
.Lfunc_end3:
    .size	neon_memory, .Lfunc_end3-neon_memory
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_packed           # -- Begin function asmx_lower_arm_packed
    .type	asmx_lower_arm_packed,@function
asmx_lower_arm_packed:                  # @asmx_lower_arm_packed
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
    cmpq	$4, %rcx
    jae	.LBB4_1
.LBB4_23:
    xorl	%eax, %eax
.LBB4_24:                               # %common.ret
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
.LBB4_1:                                # %next.320
    .cfi_def_cfa_offset 96
    movq	%rcx, %r14
    movq	%rdi, %r15
    movq	%rsi, %rbx
    movq	%rdx, %r13
    movq	(%rdx), %r12
    movq	neon_ldr@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_2
# %bb.27:                               # %bb.load
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    jmp	.LBB4_28
.LBB4_2:                                # %next.330
    movq	neon_str@GOTPCREL(%rip), %rsi
    movq	%r12, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_3
# %bb.29:                               # %bb.store
    movl	$1, %r8d
    movq	%r15, %rdi
    movq	%rbx, %rsi
    movq	%r13, %rdx
    movq	%r14, %rcx
.LBB4_28:                               # %bb.load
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
    jmp	neon_memory@PLT                 # TAILCALL
.LBB4_3:                                # %next.6.i.preheader
    .cfi_def_cfa_offset 96
    movq	neon_codes@GOTPCREL(%rip), %rbp
    .p2align	4
.LBB4_4:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_6
# %bb.5:                                # %next.13.i
                                        #   in Loop: Header=BB4_4 Depth=1
    cmpb	$0, 10(%rbp)
    leaq	10(%rbp), %rbp
    jne	.LBB4_4
    jmp	.LBB4_23
.LBB4_6:                                # %neon_find.exit
    testq	%rbp, %rbp
    je	.LBB4_23
# %bb.7:                                # %next.347
    movzbl	9(%rbp), %r12d
    xorl	%ecx, %ecx
    testb	$6, %r12b
    sete	%cl
    leaq	4(,%rcx,2), %rcx
    cmpq	%rcx, %r14
    jne	.LBB4_23
# %bb.8:                                # %next.369
    movq	%r13, %rax
    movq	16(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB4_23
# %bb.9:                                # %next.377
    movzbl	8(%rbp), %ebp
    movq	8(%rax), %rdi
    movq	%rbx, %rsi
    callq	neon_arranged_register@PLT
    testq	%rax, %rax
    je	.LBB4_23
# %bb.10:                               # %next.386
    movq	%rax, %r14
    movq	%rbp, (%rsp)                    # 8-byte Spill
    movq	%rbx, %rsi
    movq	64(%rbx), %rbp
    movq	24(%r13), %rdi
    callq	neon_arranged_register@PLT
    testq	%rax, %rax
    je	.LBB4_23
# %bb.11:                               # %next.397
    cmpq	%rbp, 64(%rbx)
    jne	.LBB4_23
# %bb.12:                               # %next.404
    movq	%rbx, %r9
    movq	%rbp, %rsi
    testb	$6, %r12b
    je	.LBB4_14
# %bb.13:
    movq	%rax, %r13
.LBB4_18:                               # %bb.evaluate
    movq	(%rsp), %rcx                    # 8-byte Reload
    cmpl	$5, %ecx
    movq	%r15, %rdi
    jne	.LBB4_20
# %bb.19:                               # %bb.evaluate
    cmpq	%r13, %rax
    jne	.LBB4_20
# %bb.26:                               # %bb.zero
    movq	neon_clear_both@GOTPCREL(%rip), %rsi
    movq	%r9, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB4_24
.LBB4_14:                               # %next.407
    movq	32(%r13), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB4_23
# %bb.15:                               # %next.415
    movq	%rsi, %rbp
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	40(%r13), %rdi
    movq	%r9, %rsi
    callq	neon_arranged_register@PLT
    testq	%rax, %rax
    je	.LBB4_23
# %bb.16:                               # %next.424
    cmpq	%rbp, 64(%rbx)
    jne	.LBB4_23
# %bb.17:
    movq	%rax, %r13
    movq	%rbx, %r9
    movq	%rbp, %rsi
    movq	8(%rsp), %rax                   # 8-byte Reload
    jmp	.LBB4_18
.LBB4_20:                               # %next.441
    movl	%r12d, %r8d
    andl	$2, %r8d
    movq	%r8, 32(%rsp)                   # 8-byte Spill
    shll	$3, %ecx
    addq	neon_portable@GOTPCREL(%rip), %rcx
    movq	%rcx, (%rsp)                    # 8-byte Spill
    movl	%r12d, %ebp
    andl	$1, %ebp
    testb	$8, %r12b
    movq	%r13, %rdx
    cmoveq	%rax, %rdx
    movq	%rax, %r15
    cmoveq	%r13, %r15
    movq	%rsi, 16(%rsp)                  # 8-byte Spill
    movq	%r9, %rsi
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    xorl	%ecx, %ecx
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    callq	asmx_arm_vector_low@PLT
    movq	%rax, %r12
    movq	16(%rsp), %rax                  # 8-byte Reload
    leaq	(%rax,%rbp,8), %rbp
    addq	$4, %rbp
    cmpq	%r13, 8(%rsp)                   # 8-byte Folded Reload
    je	.LBB4_22
# %bb.21:                               # %next.470
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r15, %rdx
    xorl	%ecx, %ecx
    callq	asmx_arm_vector_low@PLT
    movq	%rax, %r12
.LBB4_22:                               # %bb.expand
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	(%rsp), %rdx                    # 8-byte Reload
    movq	%rbp, %rcx
    movq	%r14, %r8
    movq	24(%rsp), %r9                   # 8-byte Reload
    pushq	32(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	%r15
    .cfi_adjust_cfa_offset 8
    callq	asmx_expand_native_vector@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testq	%rax, %rax
    je	.LBB4_23
# %bb.25:                               # %next.497
    movq	%r12, %rdi
    callq	strlen@PLT
    addq	%rax, %r12
    movl	$1, %ecx
    movq	%r12, %rdi
    movq	%rbx, %rsi
    movq	%r14, %rdx
    callq	asmx_arm_vector_low@PLT
    movl	$1, %eax
    jmp	.LBB4_24
.Lfunc_end4:
    .size	asmx_lower_arm_packed, .Lfunc_end4-asmx_lower_arm_packed
    .cfi_endproc
                                        # -- End function
    .type	neon_codes,@object              # @neon_codes
    .section	.rodata,"a",@progbits
    .globl	neon_codes
neon_codes:
    .asciz	"add\000\000\000\000\000\000\000sub\000\000\000\000\000\001\000mul\000\000\000\000\000\002\000and\000\000\000\000\000\003\000orr\000\000\000\000\000\004\000eor\000\000\000\000\000\005\000bic\000\000\000\000\000\006\000mov\000\000\000\000\000\004\004cmeq\000\000\000\000\t\000cmgt\000\000\000\000\n\bfadd\000\000\000\000\000\001fsub\000\000\000\000\001\001fmul\000\000\000\000\002\001fdiv\000\000\000\000\007\001fsqrt\000\000\000\b\003fcmeq\000\000\000\t\001fcmgt\000\000\000\n\t"
    .size	neon_codes, 171

    .type	neon_portable,@object           # @neon_portable
    .globl	neon_portable
neon_portable:
    .asciz	"vadd\000\000\000\000vsub\000\000\000\000vmul\000\000\000\000vand\000\000\000\000vor\000\000\000\000\000vxor\000\000\000\000vandn\000\000\000vdiv\000\000\000\000vsqrt\000\000\000vcmpeq\000\000vcmplt\000"
    .size	neon_portable, 88

    .type	neon_layouts,@object            # @neon_layouts
    .globl	neon_layouts
neon_layouts:
    .asciz	"8b\000\000i8x8\000\000\000\000\000\000\000\000\000\000\000\00016b\000i8x16\000\000\000\000\000\000\000\000\000\000\0004h\000\000i16x4\000\000\000\000\000\000\000\000\000\000\0008h\000\000i16x8\000\000\000\000\000\000\000\000\000\000\0002s\000\000i32x2\000\000\000f32x2\000\000\0004s\000\000i32x4\000\000\000f32x4\000\000\0001d\000\000i64x1\000\000\000f64x1\000\000\0002d\000\000i64x2\000\000\000f64x2\000\000\000"
    .size	neon_layouts, 161

    .type	neon_ldr,@object                # @neon_ldr
    .globl	neon_ldr
neon_ldr:
    .asciz	"ldr"
    .size	neon_ldr, 4

    .type	neon_str,@object                # @neon_str
    .globl	neon_str
neon_str:
    .asciz	"str"
    .size	neon_str, 4

    .type	neon_load,@object               # @neon_load
    .globl	neon_load
neon_load:
    .asciz	"vload"
    .size	neon_load, 6

    .type	neon_store,@object              # @neon_store
    .globl	neon_store
neon_store:
    .asciz	"vstore"
    .size	neon_store, 7

    .type	neon_qword,@object              # @neon_qword
    .globl	neon_qword
neon_qword:
    .asciz	"i64x2"
    .size	neon_qword, 6

    .type	neon_zero,@object               # @neon_zero
    .globl	neon_zero
neon_zero:
    .asciz	"0"
    .size	neon_zero, 2

    .type	neon_scalar_load_word,@object   # @neon_scalar_load_word
    .globl	neon_scalar_load_word
neon_scalar_load_word:
    .asciz	"    load32 #b, #c, #d\n"
    .size	neon_scalar_load_word, 23

    .type	neon_scalar_load_wide,@object   # @neon_scalar_load_wide
    .globl	neon_scalar_load_wide
neon_scalar_load_wide:
    .asciz	"    load64 #b, #c, #d\n"
    .size	neon_scalar_load_wide, 23

    .type	neon_scalar_store_word,@object  # @neon_scalar_store_word
    .globl	neon_scalar_store_word
neon_scalar_store_word:
    .asciz	"    store32 #c, #d, #b\n"
    .size	neon_scalar_store_word, 24

    .type	neon_scalar_store_wide,@object  # @neon_scalar_store_wide
    .globl	neon_scalar_store_wide
neon_scalar_store_wide:
    .asciz	"    store64 #c, #d, #b\n"
    .size	neon_scalar_store_wide, 24

    .type	neon_clear_both,@object         # @neon_clear_both
    .globl	neon_clear_both
neon_clear_both:
    .asciz	"    mov #s, 0\n    mov __asmx_v_#s_1, 0\n"
    .size	neon_clear_both, 40

    .section	".note.GNU-stack","",@progbits
