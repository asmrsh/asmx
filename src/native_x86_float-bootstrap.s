    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_x86_sync_low               # -- Begin function asmx_x86_sync_low
    .type	asmx_x86_sync_low,@function
asmx_x86_sync_low:                      # @asmx_x86_sync_low
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$5, %rcx
    ja	.LBB0_1
# %bb.2:                                # %entry
    movq	%rdx, %rax
    movq	%rsi, %rdx
    leaq	.LJTI0_0(%rip), %rsi
    movslq	(%rsi,%rcx,4), %rcx
    addq	%rsi, %rcx
    jmpq	*%rcx
.LBB0_8:
    movq	sse_join_low@GOTPCREL(%rip), %rsi
    jmp	.LBB0_9
.LBB0_6:                                # %bb.clear_high
    movq	sse_clear_high@GOTPCREL(%rip), %rsi
    jmp	.LBB0_9
.LBB0_4:                                # %bb.pack
    movq	sse_join_vector@GOTPCREL(%rip), %rsi
    jmp	.LBB0_9
.LBB0_5:                                # %bb.unpack
    movq	sse_split_vector@GOTPCREL(%rip), %rsi
    jmp	.LBB0_9
.LBB0_3:                                # %bb.split
    movq	sse_split_low@GOTPCREL(%rip), %rsi
    jmp	.LBB0_9
.LBB0_7:                                # %bb.clear_mid
    movq	sse_clear_mid@GOTPCREL(%rip), %rsi
.LBB0_9:                                # %bb.emit
    pushq	%rax
    .cfi_def_cfa_offset 16
    movq	%rax, %rcx
    callq	asmx_render@PLT
    addq	$8, %rsp
    .cfi_def_cfa_offset 8
    retq
.LBB0_1:
    xorl	%eax, %eax
    retq
.Lfunc_end0:
    .size	asmx_x86_sync_low, .Lfunc_end0-asmx_x86_sync_low
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_8-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_6-.LJTI0_0
    .long	.LBB0_7-.LJTI0_0
                                        # -- End function
    .text
    .globl	asmx_x86_packed_name            # -- Begin function asmx_x86_packed_name
    .type	asmx_x86_packed_name,@function
asmx_x86_packed_name:                   # @asmx_x86_packed_name
# %bb.0:                                # %entry
    leaq	(%rdi,%rdi,2), %rcx
    addq	%rcx, %rcx
    addq	sse_register_roots@GOTPCREL(%rip), %rcx
    xorl	%eax, %eax
    cmpq	$16, %rdi
    cmovbq	%rcx, %rax
    retq
.Lfunc_end1:
    .size	asmx_x86_packed_name, .Lfunc_end1-asmx_x86_packed_name
                                        # -- End function
    .globl	asmx_x86_fp_name                # -- Begin function asmx_x86_fp_name
    .type	asmx_x86_fp_name,@function
asmx_x86_fp_name:                       # @asmx_x86_fp_name
# %bb.0:                                # %entry
    cmpq	$16, %rdi
    jb	.LBB2_3
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB2_3:                                # %next.42
    leaq	(%rsi,%rdi,2), %rax
    leaq	(%rax,%rax,2), %rax
    movq	sse_register_names@GOTPCREL(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    addq	$-48, %rax
    retq
.Lfunc_end2:
    .size	asmx_x86_fp_name, .Lfunc_end2-asmx_x86_fp_name
                                        # -- End function
    .globl	sse_register_number             # -- Begin function sse_register_number
    .type	sse_register_number,@function
sse_register_number:                    # @sse_register_number
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               # imm = 0x6D6D7825
    jne	.LBB3_3
# %bb.1:                                # %next.66
    movq	%rsi, %rbx
    addq	$4, %rdi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_3
# %bb.2:                                # %next.75
    movq	(%rbx), %rax
    cmpq	$15, %rax
    jbe	.LBB3_4
.LBB3_3:                                # %bb.invalid
    movq	$-1, %rax
.LBB3_4:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	sse_register_number, .Lfunc_end3-sse_register_number
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function sse_lower_conversion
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
    .globl	sse_lower_conversion
    .type	sse_lower_conversion,@function
sse_lower_conversion:                   # @sse_lower_conversion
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
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rsi, %rbx
    movzbl	11(%r8), %r10d
    xorl	%r14d, %r14d
    cmpq	$4, %r10
    sete	%al
    jne	.LBB4_2
# %bb.1:                                # %entry
    movq	sse_f32@GOTPCREL(%rip), %r9
    jmp	.LBB4_3
.LBB4_2:
    movq	sse_f64@GOTPCREL(%rip), %r9
.LBB4_3:                                # %entry
    movq	-16(%rdx,%rcx,8), %rsi
    cmpb	$44, (%rsi)
    jne	.LBB4_11
# %bb.4:                                # %next.118
    movq	%r10, 24(%rsp)                  # 8-byte Spill
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movzbl	12(%r8), %r13d
    movzbl	13(%r8), %r8d
    movb	%al, %r14b
    movq	-8(%rdx,%rcx,8), %rbp
    movq	8(%rdx), %r15
    cmpq	$4, %rcx
    setne	%al
    testq	%r8, %r8
    setne	%sil
    movq	%rbp, %r12
    cmovneq	%r15, %r12
    testb	%al, %sil
    je	.LBB4_13
# %bb.5:                                # %bb.integer_memory
    testq	%r13, %r13
    je	.LBB4_11
# %bb.6:                                # %bb.operands.thread
    xorl	%r12d, %r12d
    cmpl	$52, %r13d
    sete	%r12b
    movq	sse_temp@GOTPCREL(%rip), %rax
.LBB4_7:                                # %bb.float_register
    testb	%r8b, %r8b
    cmovneq	%rbp, %r15
    movd	(%r15), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %esi
    cmpl	$1835890725, %esi               # imm = 0x6D6D7825
    jne	.LBB4_11
# %bb.8:                                # %next.66.i
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rcx, %r13
    movq	%rdi, %rbp
    addq	$4, %r15
    movq	%r15, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB4_11
# %bb.9:                                # %next.75.i
    movq	(%rbx), %rax
    cmpq	$15, %rax
    ja	.LBB4_11
# %bb.27:                               # %asmx_x86_fp_name.exit
    movq	%rbx, %r8
    leaq	(%rax,%rax,2), %r9
    addq	%r9, %r9
    addq	sse_register_roots@GOTPCREL(%rip), %r9
    movq	24(%rsp), %rcx                  # 8-byte Reload
    leaq	(%rcx,%rax,2), %rax
    leaq	(%rax,%rax,2), %rax
    movq	sse_register_names@GOTPCREL(%rip), %rcx
    leaq	(%rcx,%rax,4), %r15
    addq	$-48, %r15
    cmpq	$4, %r13
    jne	.LBB4_40
# %bb.28:                               # %bb.gather
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	%rcx, %rax
    orq	%r14, %rax
    movq	%rbp, %rdi
    je	.LBB4_47
# %bb.29:
    movq	%r8, %rbx
    movq	%r9, %rbp
    jmp	.LBB4_33
.LBB4_13:                               # %bb.integer_register
    movq	%r8, (%rsp)                     # 8-byte Spill
    movq	%rbx, 40(%rsp)                  # 8-byte Spill
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdi, 48(%rsp)                  # 8-byte Spill
    testq	%r13, %r13
    jne	.LBB4_15
# %bb.14:                               # %next.137
    movl	$52, %esi
    movq	%r12, %rdi
    callq	asmx_x86_register@PLT
    xorl	%ecx, %ecx
    testq	%rax, %rax
    sete	%cl
    leaq	52(,%rcx,4), %r13
.LBB4_15:                               # %bb.explicit
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_x86_register@PLT
    testq	%rax, %rax
    je	.LBB4_11
# %bb.16:                               # %bb.operands
    xorl	%r12d, %r12d
    cmpl	$52, %r13d
    sete	%r12b
    movq	%rbx, %rcx
    cmpq	$4, %rbx
    je	.LBB4_26
# %bb.17:                               # %bb.operands
    movq	(%rsp), %r8                     # 8-byte Reload
    testb	%r8b, %r8b
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	40(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB4_7
# %bb.18:
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    xorl	%ebp, %ebp
    movq	sse_temp@GOTPCREL(%rip), %r15
.LBB4_19:                               # %bb.memory
    addq	$-3, %rcx
    addq	$8, %rdx
    movq	%rdx, %rsi
    movq	%rcx, %rdx
    movq	%rbx, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB4_11
# %bb.20:                               # %next.207
    movq	(%rsp), %rcx                    # 8-byte Reload
    testb	%cl, %cl
    cmovneq	%r12, %r14
    testq	%r14, %r14
    jne	.LBB4_31
# %bb.21:                               # %next.207
    movq	%rcx, %r14
    movq	sse_width64@GOTPCREL(%rip), %rcx
    jmp	.LBB4_32
.LBB4_11:
    xorl	%eax, %eax
.LBB4_12:                               # %common.ret
    addq	$56, %rsp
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
.LBB4_26:
    .cfi_def_cfa_offset 112
    movq	48(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	40(%rsp), %rbx                  # 8-byte Reload
    movq	(%rsp), %r8                     # 8-byte Reload
    jmp	.LBB4_7
.LBB4_31:
    movq	%rcx, %r14
    movq	sse_width32@GOTPCREL(%rip), %rcx
.LBB4_32:                               # %next.207
    movq	sse_load@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%r14, %rcx
.LBB4_33:                               # %bb.convert
    testb	%cl, %cl
    movq	32(%rsp), %rsi                  # 8-byte Reload
    je	.LBB4_38
# %bb.34:                               # %bb.to_float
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
    movapd	.LCPI4_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 16(%rbx)
    testb	%r12b, %r12b
    je	.LBB4_36
# %bb.35:                               # %next.272
    movq	sse_sign_input@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movapd	.LCPI4_0(%rip), %xmm5           # xmm5 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movq	%rax, %rdi
    movq	sse_signed_input@GOTPCREL(%rip), %xmm0 # xmm0 = mem[0],zero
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
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0],xmm0[1],xmm3[1]
    movq	%xmm0, 16(%rbx)
.LBB4_36:                               # %bb.write_float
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
    andpd	%xmm5, %xmm2
    andpd	%xmm5, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbx)
    movq	sse_integer_to_float@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	16(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpl	$4, 24(%rsp)                    # 4-byte Folded Reload
    je	.LBB4_12
# %bb.37:                               # %next.300
    movq	sse_split_low@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%rbp, %rcx
    jmp	.LBB4_46
.LBB4_38:                               # %next.232
    movq	24(%rsp), %rax                  # 8-byte Reload
    cmpl	$4, %eax
    jne	.LBB4_41
# %bb.39:                               # %next.232
    movq	sse_f32_i32_limit@GOTPCREL(%rip), %rdx
    jmp	.LBB4_42
.LBB4_40:
    movq	%r13, %rcx
    movq	%rbp, %rdi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%r8, %rbx
    movq	%r9, %rbp
    jmp	.LBB4_19
.LBB4_41:
    movq	sse_f64_i32_limit@GOTPCREL(%rip), %rdx
.LBB4_42:                               # %next.232
    movq	16(%rsp), %rcx                  # 8-byte Reload
    cmpq	$4, %rax
    jne	.LBB4_44
# %bb.43:                               # %next.232
    movq	sse_f32_i64_limit@GOTPCREL(%rip), %rax
    jmp	.LBB4_45
.LBB4_44:
    movq	sse_f64_i64_limit@GOTPCREL(%rip), %rax
.LBB4_45:                               # %next.232
    testb	%r12b, %r12b
    cmovneq	%rdx, %rax
    movd	%esi, %xmm1
    movq	%rsi, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI4_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, 8(%rbx)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 24(%rbx)
    movq	sse_truncate_integer@GOTPCREL(%rip), %rsi
    cmovneq	sse_truncate_word@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
.LBB4_46:                               # %common.ret
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB4_12
.LBB4_47:                               # %next.222
    movq	sse_join_low@GOTPCREL(%rip), %rsi
    movq	%r8, %rbx
    movq	%r8, %rdx
    movq	%r9, %rbp
    movq	%r9, %rcx
    callq	asmx_render@PLT
    movq	(%rsp), %rcx                    # 8-byte Reload
    movq	%rax, %rdi
    jmp	.LBB4_33
.Lfunc_end4:
    .size	sse_lower_conversion, .Lfunc_end4-sse_lower_conversion
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_float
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
    .globl	asmx_lower_x86_float
    .type	asmx_lower_x86_float,@function
asmx_lower_x86_float:                   # @asmx_lower_x86_float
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
    movq	%r8, %r15
    movq	%rcx, %r13
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    leaq	-6(%rcx), %rax
    cmpq	$6, %rax
    jae	.LBB5_15
.LBB5_1:                                # %next.326
    movq	(%r12), %rbp
    movq	sse_operations@GOTPCREL(%rip), %rsi
    movl	$20, %edx
    movq	%rbp, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    jne	.LBB5_3
# %bb.2:                                # %next.337
    movq	sse_compare_codes@GOTPCREL(%rip), %rsi
    movl	$20, %edx
    movq	%rbp, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB5_19
.LBB5_3:
    movq	%r15, 24(%rsp)                  # 8-byte Spill
    movzbl	17(%rax), %r15d
    movzbl	18(%rax), %edx
    movzbl	19(%rax), %ebp
    movq	8(%r12), %rdi
    cmpq	$4, %r13
    jne	.LBB5_9
# %bb.4:                                # %bb.register_source
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_16
# %bb.5:                                # %next.434
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpl	$1835890725, %ecx               # imm = 0x6D6D7825
    jne	.LBB5_16
# %bb.6:                                # %next.66.i
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    addq	$4, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.7:                                # %next.75.i
    movq	(%rbx), %rax
    cmpq	$15, %rax
    ja	.LBB5_16
# %bb.33:                               # %asmx_x86_fp_name.exit
    leaq	(%r15,%rax,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    movq	sse_register_names@GOTPCREL(%rip), %rdx
    leaq	(%rdx,%rcx,4), %r13
    addq	$-48, %r13
    cmpq	$5, %r15
    jne	.LBB5_35
# %bb.34:                               # %next.452
    leaq	(%rax,%rax,2), %rcx
    addq	%rcx, %rcx
    addq	sse_register_roots@GOTPCREL(%rip), %rcx
    movq	sse_join_low@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %r14
.LBB5_35:                               # %bb.register_target
    movq	24(%r12), %r12
    movb	$1, %r15b
    jmp	.LBB5_36
.LBB5_9:                                # %next.359
    cmpb	$37, (%rdi)
    jne	.LBB5_11
# %bb.10:                               # %next.365
    movd	(%rdi), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %ecx
    cmpq	$7562789, %rcx                  # imm = 0x736625
    jne	.LBB5_22
.LBB5_11:                               # %bb.memory_source
    leaq	8(%r12), %rsi
    movq	-24(%rsi,%r13,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_16
# %bb.12:                               # %next.386
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	-8(%r12,%r13,8), %r12
    addq	$-3, %r13
    movq	%r14, %rdi
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.13:                               # %next.404
    cmpl	$4, %r15d
    jne	.LBB5_30
# %bb.14:                               # %next.404
    movq	sse_width32@GOTPCREL(%rip), %rcx
    jmp	.LBB5_31
.LBB5_15:                               # %entry
    cmpq	$4, %r13
    je	.LBB5_1
    jmp	.LBB5_16
.LBB5_19:                               # %bb.conversion
    movq	sse_conversions@GOTPCREL(%rip), %rsi
    movl	$14, %edx
    movq	%rbp, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.20:                               # %next.695
    movq	%r14, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
    movq	%r13, %rcx
    movq	%rax, %r8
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
    jmp	sse_lower_conversion@PLT        # TAILCALL
.LBB5_22:                               # %bb.store
    .cfi_def_cfa_offset 96
    xorl	%eax, %eax
    cmpb	$1, %bpl
    jne	.LBB5_77
# %bb.23:                               # %next.614
    cmpl	$1835890725, %ecx               # imm = 0x6D6D7825
    jne	.LBB5_77
# %bb.24:                               # %next.614
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_77
# %bb.25:                               # %next.66.i192
    addq	$4, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.26:                               # %next.75.i196
    movq	(%rbx), %rbp
    cmpq	$15, %rbp
    ja	.LBB5_16
# %bb.52:                               # %asmx_x86_fp_name.exit210
    addq	$24, %r12
    addq	$-3, %r13
    movq	%r14, %rdi
    movq	%r12, %rsi
    movq	%r13, %rdx
    movq	%rbx, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.53:                               # %next.651
    leaq	(%r15,%rbp,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    movq	sse_register_names@GOTPCREL(%rip), %rdx
    leaq	(%rdx,%rcx,4), %r14
    addq	$-48, %r14
    cmpl	$4, %r15d
    jne	.LBB5_73
# %bb.54:
    movq	sse_width32@GOTPCREL(%rip), %rcx
    jmp	.LBB5_74
.LBB5_30:
    movq	sse_width64@GOTPCREL(%rip), %rcx
.LBB5_31:                               # %next.404
    movq	sse_load@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %r14
    cmpb	$1, %bpl
    setne	%r15b
    movq	sse_temp@GOTPCREL(%rip), %r13
.LBB5_36:                               # %bb.operands
    movd	(%r12), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               # imm = 0x6D6D7825
    jne	.LBB5_16
# %bb.37:                               # %next.66.i149
    addq	$4, %r12
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB5_16
# %bb.38:                               # %next.75.i153
    movq	(%rbx), %rcx
    cmpq	$15, %rcx
    jbe	.LBB5_42
.LBB5_16:
    xorl	%eax, %eax
.LBB5_77:                               # %common.ret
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
.LBB5_42:                               # %asmx_x86_fp_name.exit167
    .cfi_def_cfa_offset 96
    movb	%r15b, 15(%rsp)                 # 1-byte Spill
    movq	16(%rsp), %rax                  # 8-byte Reload
    addq	$9, %rax
    movq	32(%rsp), %r8                   # 8-byte Reload
    leaq	(%r8,%rcx,2), %rdx
    leaq	(%rdx,%rdx,2), %rdx
    movq	sse_register_names@GOTPCREL(%rip), %rsi
    leaq	(%rsi,%rdx,4), %r15
    addq	$-48, %r15
    leaq	(%rcx,%rcx,2), %r12
    addq	%r12, %r12
    addq	sse_register_roots@GOTPCREL(%rip), %r12
    leal	-2(%rbp), %ecx
    testb	$-3, %cl
    sete	%cl
    cmpq	$5, %r8
    jne	.LBB5_45
# %bb.43:                               # %asmx_x86_fp_name.exit167
    testb	%cl, %cl
    je	.LBB5_45
# %bb.44:                               # %next.496
    movq	sse_join_low@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    movq	%r12, 16(%rsp)                  # 8-byte Spill
    movq	%rax, %r12
    movq	%r8, %r14
    callq	asmx_render@PLT
    movq	%r14, %r8
    movq	%rax, %r14
    movq	%r12, %rax
    movq	16(%rsp), %r12                  # 8-byte Reload
.LBB5_45:                               # %bb.render_scalar
    movd	%eax, %xmm1
    movq	%rax, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI5_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rbx)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rbx)
    cmpb	$4, %bpl
    jne	.LBB5_48
# %bb.46:                               # %bb.compare
    cmpl	$4, %r8d
    jne	.LBB5_55
# %bb.47:                               # %bb.compare
    movq	sse_f32@GOTPCREL(%rip), %rcx
    jmp	.LBB5_56
.LBB5_48:                               # %next.515
    cmpb	$1, %bpl
    jne	.LBB5_57
# %bb.49:                               # %bb.move
    movq	%r8, %r15
    cmpl	$4, %r8d
    jne	.LBB5_60
# %bb.50:                               # %bb.move
    movq	sse_move_word@GOTPCREL(%rip), %rsi
    jmp	.LBB5_61
.LBB5_55:
    movq	sse_f64@GOTPCREL(%rip), %rcx
.LBB5_56:                               # %bb.compare
    movq	24(%rsp), %r15                  # 8-byte Reload
    movq	sse_flag_text@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movb	$1, (%r15)
    jmp	.LBB5_76
.LBB5_57:                               # %next.519
    cmpb	$2, %bpl
    jne	.LBB5_62
# %bb.58:                               # %next.519
    movq	sse_binary@GOTPCREL(%rip), %rsi
    jmp	.LBB5_63
.LBB5_60:
    movq	sse_move@GOTPCREL(%rip), %rsi
.LBB5_61:                               # %bb.move
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    jmp	.LBB5_67
.LBB5_62:
    movq	sse_unary@GOTPCREL(%rip), %rsi
.LBB5_63:                               # %next.519
    movq	%r8, %r15
    cmpl	$4, %r8d
    jne	.LBB5_65
# %bb.64:                               # %next.519
    movq	sse_f32@GOTPCREL(%rip), %rcx
    jmp	.LBB5_66
.LBB5_65:
    movq	sse_f64@GOTPCREL(%rip), %rcx
.LBB5_66:                               # %next.519
    movq	%r14, %rdi
    movq	%rbx, %rdx
.LBB5_67:                               # %bb.alias
    callq	asmx_render@PLT
    movq	%rax, %rdi
    cmpl	$5, %r15d
    jne	.LBB5_70
# %bb.68:                               # %bb.clear_upper
    movq	sse_split_low@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$0, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB5_77
# %bb.69:                               # %next.591
    movq	sse_clear_high@GOTPCREL(%rip), %rsi
    jmp	.LBB5_72
.LBB5_70:                               # %bb.clear_upper.thread
    movl	$1, %eax
    cmpb	$0, 15(%rsp)                    # 1-byte Folded Reload
    jne	.LBB5_77
# %bb.71:                               # %next.601
    movq	sse_clear_high@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	sse_clear_mid@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
.LBB5_72:                               # %common.ret
    movq	%rbx, %rdx
    movq	%r12, %rcx
    jmp	.LBB5_75
.LBB5_73:                               # %next.655
    leaq	(,%rbp,2), %rcx
    addq	%rbp, %rcx
    addq	%rcx, %rcx
    addq	sse_register_roots@GOTPCREL(%rip), %rcx
    movq	sse_join_low@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	sse_width64@GOTPCREL(%rip), %rcx
.LBB5_74:                               # %bb.store_value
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rbx)
    movq	sse_store@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
.LBB5_75:                               # %common.ret
    callq	asmx_render@PLT
.LBB5_76:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_77
.Lfunc_end5:
    .size	asmx_lower_x86_float, .Lfunc_end5-asmx_lower_x86_float
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_x86_float_condition
.LCPI6_0:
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
    .globl	asmx_x86_float_condition
    .type	asmx_x86_float_condition,@function
asmx_x86_float_condition:               # @asmx_x86_float_condition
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
    movq	%rdx, %rax
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	sse_branch_codes@GOTPCREL(%rip), %rsi
    movl	$6, %edx
    movq	%rax, %rdi
    callq	asmx_x86_find@PLT
    testq	%rax, %rax
    je	.LBB6_1
# %bb.3:                                # %next.721
    movzbl	5(%rax), %eax
    leal	(,%rax,8), %ecx
    andl	$-16, %ecx
    andl	$1, %eax
    movd	%eax, %xmm0
    addq	sse_branch_inputs@GOTPCREL(%rip), %rcx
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
    movapd	.LCPI6_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rbx)
    movq	sse_condition@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB6_2
.LBB6_1:
    xorl	%eax, %eax
.LBB6_2:                                # %common.ret
    addq	$8, %rsp
    .cfi_def_cfa_offset 24
    popq	%rbx
    .cfi_def_cfa_offset 16
    popq	%r14
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end6:
    .size	asmx_x86_float_condition, .Lfunc_end6-asmx_x86_float_condition
    .cfi_endproc
                                        # -- End function
    .type	sse_register_names,@object      # @sse_register_names
    .section	.rodata,"a",@progbits
    .globl	sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"
    .size	sse_register_names, 384

    .type	sse_operations,@object          # @sse_operations
    .globl	sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"
    .size	sse_operations, 281

    .type	sse_f32,@object                 # @sse_f32
    .globl	sse_f32
sse_f32:
    .asciz	".f32"
    .size	sse_f32, 5

    .type	sse_f64,@object                 # @sse_f64
    .globl	sse_f64
sse_f64:
    .asciz	".f64"
    .size	sse_f64, 5

    .type	sse_binary,@object              # @sse_binary
    .globl	sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"
    .size	sse_binary, 21

    .type	sse_unary,@object               # @sse_unary
    .globl	sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"
    .size	sse_unary, 17

    .type	sse_move,@object                # @sse_move
    .globl	sse_move
sse_move:
    .asciz	"    mov #b, #c\n"
    .size	sse_move, 16

    .type	sse_move_word,@object           # @sse_move_word
    .globl	sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"
    .size	sse_move_word, 18

    .type	sse_join_low,@object            # @sse_join_low
    .globl	sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"
    .size	sse_join_low, 55

    .type	sse_split_low,@object           # @sse_split_low
    .globl	sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"
    .size	sse_split_low, 52

    .type	sse_join_vector,@object         # @sse_join_vector
    .globl	sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"
    .size	sse_join_vector, 79

    .type	sse_split_vector,@object        # @sse_split_vector
    .globl	sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"
    .size	sse_split_vector, 68

    .type	sse_clear_high,@object          # @sse_clear_high
    .globl	sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"
    .size	sse_clear_high, 26

    .type	sse_clear_mid,@object           # @sse_clear_mid
    .globl	sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"
    .size	sse_clear_mid, 19

    .type	sse_load,@object                # @sse_load
    .globl	sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"
    .size	sse_load, 37

    .type	sse_store,@object               # @sse_store
    .globl	sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"
    .size	sse_store, 24

    .type	sse_temp,@object                # @sse_temp
    .globl	sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"
    .size	sse_temp, 17

    .type	sse_width32,@object             # @sse_width32
    .globl	sse_width32
sse_width32:
    .asciz	"32"
    .size	sse_width32, 3

    .type	sse_width64,@object             # @sse_width64
    .globl	sse_width64
sse_width64:
    .asciz	"64"
    .size	sse_width64, 3

    .type	sse_conversions,@object         # @sse_conversions
    .globl	sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"
    .size	sse_conversions, 169

    .type	sse_sign_input,@object          # @sse_sign_input
    .globl	sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"
    .size	sse_sign_input, 34

    .type	sse_signed_input,@object        # @sse_signed_input
    .globl	sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"
    .size	sse_signed_input, 18

    .type	sse_truncate_integer,@object    # @sse_truncate_integer
    .globl	sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"
    .size	sse_truncate_integer, 153

    .type	sse_truncate_word,@object       # @sse_truncate_word
    .globl	sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"
    .size	sse_truncate_word, 147

    .type	sse_f32_i32_limit,@object       # @sse_f32_i32_limit
    .globl	sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"
    .size	sse_f32_i32_limit, 11

    .type	sse_f32_i64_limit,@object       # @sse_f32_i64_limit
    .globl	sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"
    .size	sse_f32_i64_limit, 11

    .type	sse_f64_i32_limit,@object       # @sse_f64_i32_limit
    .globl	sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"
    .size	sse_f64_i32_limit, 19

    .type	sse_f64_i64_limit,@object       # @sse_f64_i64_limit
    .globl	sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"
    .size	sse_f64_i64_limit, 19

    .type	sse_integer_to_float,@object    # @sse_integer_to_float
    .globl	sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"
    .size	sse_integer_to_float, 21

    .type	sse_compare_codes,@object       # @sse_compare_codes
    .globl	sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"
    .size	sse_compare_codes, 81

    .type	sse_flag_text,@object           # @sse_flag_text
    .globl	sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"
    .size	sse_flag_text, 248

    .type	sse_branch_codes,@object        # @sse_branch_codes
    .globl	sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"
    .size	sse_branch_codes, 181

    .type	sse_branch_inputs,@object       # @sse_branch_inputs
    .globl	sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .size	sse_branch_inputs, 80

    .type	sse_condition,@object           # @sse_condition
    .globl	sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"
    .size	sse_condition, 28

    .type	sse_register_roots,@object      # @sse_register_roots
    .globl	sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"
    .size	sse_register_roots, 96

    .section	".note.GNU-stack","",@progbits
