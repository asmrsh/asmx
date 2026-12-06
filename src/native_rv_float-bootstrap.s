    .att_syntax
    .file	"<stdin>"
    .text
    .globl	asmx_rv_fp_name                 # -- Begin function asmx_rv_fp_name
    .type	asmx_rv_fp_name,@function
asmx_rv_fp_name:                        # @asmx_rv_fp_name
# %bb.0:                                # %entry
    leaq	(,%rdi,8), %rcx
    addq	rv_fp_names@GOTPCREL(%rip), %rcx
    subq	%rdi, %rcx
    xorl	%eax, %eax
    cmpq	$32, %rdi
    cmovbq	%rcx, %rax
    retq
.Lfunc_end0:
    .size	asmx_rv_fp_name, .Lfunc_end0-asmx_rv_fp_name
                                        # -- End function
    .globl	asmx_rv_fp_register             # -- Begin function asmx_rv_fp_register
    .type	asmx_rv_fp_register,@function
asmx_rv_fp_register:                    # @asmx_rv_fp_register
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$102, (%rdi)
    jne	.LBB1_15
# %bb.1:                                # %next.21
    movq	%rsi, %rbx
    movzbl	1(%rdi), %eax
    cmpl	$116, %eax
    je	.LBB1_10
# %bb.2:                                # %next.21
    cmpl	$115, %eax
    je	.LBB1_7
# %bb.3:                                # %next.21
    cmpl	$97, %eax
    jne	.LBB1_14
# %bb.4:                                # %bb.argument
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_15
# %bb.5:                                # %next.35
    movq	(%rbx), %rcx
    cmpq	$7, %rcx
    ja	.LBB1_15
# %bb.6:                                # %next.41
    addq	$10, %rcx
    jmp	.LBB1_13
.LBB1_7:                                # %bb.saved
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_15
# %bb.8:                                # %next.52
    movq	(%rbx), %rax
    cmpq	$11, %rax
    ja	.LBB1_15
# %bb.9:                                # %next.58
    xorl	%ecx, %ecx
    cmpq	$2, %rax
    setae	%cl
    leaq	(%rax,%rcx,8), %rcx
    addq	$8, %rcx
    jmp	.LBB1_13
.LBB1_10:                               # %bb.temporary
    addq	$2, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_15
# %bb.11:                               # %next.74
    movq	(%rbx), %rax
    cmpq	$11, %rax
    ja	.LBB1_15
# %bb.12:                               # %next.80
    leaq	20(%rax), %rcx
    cmpq	$8, %rax
    cmovbq	%rax, %rcx
    jmp	.LBB1_13
.LBB1_14:                               # %bb.raw
    incq	%rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB1_15
# %bb.17:                               # %next.94
    movq	(%rbx), %rcx
.LBB1_13:                               # %bb.name
    leaq	(,%rcx,8), %rdx
    addq	rv_fp_names@GOTPCREL(%rip), %rdx
    subq	%rcx, %rdx
    xorl	%eax, %eax
    cmpq	$32, %rcx
    cmovbq	%rdx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB1_15:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_rv_fp_register, .Lfunc_end1-asmx_rv_fp_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_box_float               # -- Begin function asmx_rv_box_float
    .type	asmx_rv_box_float,@function
asmx_rv_box_float:                      # @asmx_rv_box_float
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rcx
    movq	%rsi, %rdx
    movq	rv_fp_box@GOTPCREL(%rip), %rsi
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end2:
    .size	asmx_rv_box_float, .Lfunc_end2-asmx_rv_box_float
    .cfi_endproc
                                        # -- End function
    .globl	asmx_rv_return_float            # -- Begin function asmx_rv_return_float
    .type	asmx_rv_return_float,@function
asmx_rv_return_float:                   # @asmx_rv_return_float
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdx, %rcx
    movq	%rsi, %rbx
    movq	rv_fp_unbox0@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	rv_fp_return@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end3:
    .size	asmx_rv_return_float, .Lfunc_end3-asmx_rv_return_float
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_rounding                  # -- Begin function rv_fp_rounding
    .type	rv_fp_rounding,@function
rv_fp_rounding:                         # @rv_fp_rounding
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    movq	rv_fp_rne@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB4_2
# %bb.1:                                # %common.ret
    movl	$1, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB4_2:                                # %next.150
    .cfi_def_cfa_offset 16
    movq	rv_fp_dyn@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_streq@PLT                  # TAILCALL
.Lfunc_end4:
    .size	rv_fp_rounding, .Lfunc_end4-rv_fp_rounding
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function rv_fp_canonicalize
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
    .globl	rv_fp_canonicalize
    .type	rv_fp_canonicalize,@function
rv_fp_canonicalize:                     # @rv_fp_canonicalize
    .cfi_startproc
# %bb.0:                                # %entry
    movq	%rdx, %rax
    testq	%rcx, %rcx
    movq	rv_fp_f32@GOTPCREL(%rip), %rcx
    cmoveq	rv_fp_f64@GOTPCREL(%rip), %rcx
    movq	rv_fp_nan32@GOTPCREL(%rip), %r8
    cmoveq	rv_fp_nan64@GOTPCREL(%rip), %r8
    movq	%rsi, %rdx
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
    movd	%r8d, %xmm2
    movq	%r8, %xmm3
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
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, 8(%rsi)
    movq	rv_fp_canonical@GOTPCREL(%rip), %rsi
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end5:
    .size	rv_fp_canonicalize, .Lfunc_end5-rv_fp_canonicalize
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function rv_fp_memory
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
    .globl	rv_fp_memory
    .type	rv_fp_memory,@function
rv_fp_memory:                           # @rv_fp_memory
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$7, %rcx
    jne	.LBB6_8
# %bb.1:                                # %next.203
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
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, (%rsp)                    # 8-byte Spill
    movq	%r8, %r15
    movq	%r9, %rbp
    movq	8(%rdx), %rdi
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB6_13
# %bb.2:                                # %next.212
    movq	%rax, %r14
    movq	24(%r13), %r12
    movq	%r12, %rdi
    movq	%rbx, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_13
# %bb.3:                                # %next.221
    movq	32(%r13), %rax
    cmpb	$40, (%rax)
    jne	.LBB6_13
# %bb.4:                                # %next.229
    movq	48(%r13), %rax
    cmpb	$41, (%rax)
    jne	.LBB6_13
# %bb.5:                                # %next.237
    movq	40(%r13), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_13
# %bb.6:                                # %next.244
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
    movapd	.LCPI6_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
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
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    testq	%r15, %r15
    movq	rv_fp_load32@GOTPCREL(%rip), %rax
    cmoveq	rv_fp_load64@GOTPCREL(%rip), %rax
    movq	rv_fp_store32@GOTPCREL(%rip), %rsi
    cmoveq	rv_fp_store64@GOTPCREL(%rip), %rsi
    movdqu	%xmm0, 8(%rbx)
    testq	%rbp, %rbp
    cmovneq	%rax, %rsi
    movq	(%rsp), %rdi                    # 8-byte Reload
    movq	%rbx, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    testq	%r15, %rbp
    je	.LBB6_14
# %bb.7:                                # %next.280
    movq	rv_fp_box@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movl	$1, %eax
    jmp	.LBB6_14
.LBB6_8:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB6_13:
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    xorl	%eax, %eax
.LBB6_14:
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
    .cfi_restore %rbx
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    .cfi_restore %rbp
    retq
.Lfunc_end6:
    .size	rv_fp_memory, .Lfunc_end6-rv_fp_memory
    .cfi_endproc
                                        # -- End function
    .globl	rv_fp_integer_type              # -- Begin function rv_fp_integer_type
    .type	rv_fp_integer_type,@function
rv_fp_integer_type:                     # @rv_fp_integer_type
# %bb.0:                                # %entry
    movzbl	(%rdi), %eax
    cmpl	$108, %eax
    je	.LBB7_4
# %bb.1:                                # %entry
    cmpl	$119, %eax
    jne	.LBB7_2
.LBB7_4:                                # %next.301
    xorl	%ecx, %ecx
    cmpb	$119, %al
    setne	%cl
    xorl	%eax, %eax
    cmpb	$117, 1(%rdi)
    sete	%al
    leaq	(%rax,%rcx,2), %rax
    incq	%rax
    retq
.LBB7_2:
    xorl	%eax, %eax
    retq
.Lfunc_end7:
    .size	rv_fp_integer_type, .Lfunc_end7-rv_fp_integer_type
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function rv_fp_integer_convert
.LCPI8_0:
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
    .globl	rv_fp_integer_convert
    .type	rv_fp_integer_convert,@function
rv_fp_integer_convert:                  # @rv_fp_integer_convert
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
    movzbl	5(%r8), %r15d
    xorl	%eax, %eax
    leal	-100(%r15), %r9d
    cmpl	$19, %r9d
    ja	.LBB8_53
# %bb.1:                                # %entry
    leaq	.LJTI8_0(%rip), %r10
    movslq	(%r10,%r9,4), %r9
    addq	%r10, %r9
    jmpq	*%r9
.LBB8_2:                                # %bb.decode_integer_source
    movzbl	7(%r8), %eax
    cmpl	$119, %eax
    je	.LBB8_4
# %bb.3:                                # %bb.decode_integer_source
    cmpl	$108, %eax
    jne	.LBB8_14
.LBB8_4:                                # %rv_fp_integer_type.exit114
    xorl	%r9d, %r9d
    cmpb	$119, %al
    setne	%r9b
    xorl	%eax, %eax
    cmpb	$117, 8(%r8)
    sete	%al
    leaq	(%rax,%r9,2), %rbp
    incq	%rbp
    movl	%r15d, %r13d
    cmpb	$115, %r13b
    jne	.LBB8_7
    jmp	.LBB8_8
.LBB8_5:                                # %rv_fp_integer_type.exit
    xorl	%eax, %eax
    cmpb	$119, %r15b
    setne	%al
    xorl	%r9d, %r9d
    cmpb	$117, 6(%r8)
    sete	%r9b
    leaq	(%r9,%rax,2), %rbp
    incq	%rbp
    movl	%ebp, %eax
    andl	$1, %eax
    movq	%rax, %r9
    xorq	$7, %r9
    cmpb	$46, (%r9,%r8)
    jne	.LBB8_14
# %bb.6:                                # %next.349
    subq	%rax, %r8
    movzbl	8(%r8), %r13d
    cmpb	$115, %r13b
    je	.LBB8_8
.LBB8_7:                                # %bb.precision_kind
    movzbl	%r13b, %eax
    cmpl	$100, %eax
    jne	.LBB8_14
.LBB8_8:                                # %next.371
    cmpb	$115, %r13b
    jne	.LBB8_15
# %bb.9:                                # %next.371
    movq	rv_fp_f32@GOTPCREL(%rip), %r8
    cmpq	$6, %rcx
    je	.LBB8_16
.LBB8_10:                               # %next.385
    cmpb	$115, %r15b
    je	.LBB8_12
# %bb.11:                               # %next.385
    movzbl	%r15b, %eax
    cmpl	$100, %eax
    jne	.LBB8_14
.LBB8_12:                               # %next.387
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    cmpq	$4, %rcx
    je	.LBB8_27
    jmp	.LBB8_14
.LBB8_15:
    movq	rv_fp_f64@GOTPCREL(%rip), %r8
    cmpq	$6, %rcx
    jne	.LBB8_10
.LBB8_16:                               # %bb.rounding
    movq	32(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB8_14
# %bb.17:                               # %next.399
    movq	%r8, 16(%rsp)                   # 8-byte Spill
    movq	%rdi, 8(%rsp)                   # 8-byte Spill
    movq	%rsi, %r12
    movq	%rdx, %rbx
    movq	40(%rdx), %r14
    cmpb	$100, %r15b
    je	.LBB8_19
# %bb.18:                               # %next.399
    movzbl	%r15b, %eax
    cmpl	$115, %eax
    jne	.LBB8_26
.LBB8_19:                               # %bb.nearest
    movq	rv_fp_rne@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	%r12, %rsi
    movq	%rbx, %rdx
    jne	.LBB8_27
# %bb.20:                               # %rv_fp_rounding.exit
    movq	rv_fp_dyn@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rbx, %rdx
    movq	%r12, %rsi
    testq	%rax, %rax
    jne	.LBB8_27
    jmp	.LBB8_14
.LBB8_26:                               # %next.403
    movq	rv_fp_rtz@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    movq	%r12, %rsi
    movq	%rbx, %rdx
    je	.LBB8_14
.LBB8_27:                               # %bb.operands
    movq	8(%rdx), %rdi
    movq	24(%rdx), %r12
    cmpb	$100, %r15b
    je	.LBB8_29
# %bb.28:                               # %bb.operands
    movzbl	%r15b, %eax
    cmpl	$115, %eax
    jne	.LBB8_33
.LBB8_29:                               # %bb.from_integer
    movq	%rsi, %r14
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB8_14
# %bb.30:                               # %next.543
    movq	%rax, %r15
    movq	%r12, %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB8_14
# %bb.31:                               # %next.548
    cmpl	$2, %ebp
    jbe	.LBB8_39
# %bb.32:
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	16(%rsp), %rbx                  # 8-byte Reload
    jmp	.LBB8_46
.LBB8_33:                               # %next.422
    movq	%rsi, %r14
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB8_14
# %bb.34:                               # %next.427
    movq	%rax, %r15
    movq	%r12, %rdi
    movq	%r14, %rsi
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB8_14
# %bb.35:                               # %next.434
    cmpb	$48, (%r15)
    jne	.LBB8_54
# %bb.36:                               # %bb.nop_result
    movq	8(%rsp), %rax                   # 8-byte Reload
    movb	$0, (%rax)
    jmp	.LBB8_52
.LBB8_14:
    xorl	%eax, %eax
.LBB8_53:                               # %common.ret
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
.LBB8_39:                               # %next.550
    .cfi_def_cfa_offset 80
    testb	$1, %bpl
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	16(%rsp), %rbx                  # 8-byte Reload
    jne	.LBB8_44
# %bb.40:                               # %next.550
    movq	rv_fp_zero_integer@GOTPCREL(%rip), %rsi
    jmp	.LBB8_45
.LBB8_44:
    movq	rv_fp_sign_integer@GOTPCREL(%rip), %rsi
.LBB8_45:                               # %next.550
    movq	%r14, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	rv_fp_integer@GOTPCREL(%rip), %rax
.LBB8_46:                               # %bb.to_float
    testb	$1, %bpl
    jne	.LBB8_48
# %bb.47:                               # %bb.to_float
    movq	rv_fp_unsigned@GOTPCREL(%rip), %rcx
    jmp	.LBB8_49
.LBB8_48:
    movq	rv_fp_signed@GOTPCREL(%rip), %rcx
.LBB8_49:                               # %bb.to_float
    movq	%r14, %rdx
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
    movapd	.LCPI8_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm1, (%r14)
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
    movq	%xmm1, 16(%r14)
    movq	rv_fp_arithmetic0@GOTPCREL(%rip), %rsi
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpb	$115, %r13b
    jne	.LBB8_53
# %bb.50:                               # %next.593
    movq	rv_fp_box@GOTPCREL(%rip), %rsi
.LBB8_51:                               # %common.ret
    movq	%r14, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
.LBB8_52:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB8_53
.LBB8_54:                               # %next.440
    cmpb	$115, %r13b
    movq	8(%rsp), %rdi                   # 8-byte Reload
    jne	.LBB8_56
# %bb.55:                               # %next.442
    movq	rv_fp_unbox0@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    movq	%rax, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	rv_fp_value0@GOTPCREL(%rip), %rax
.LBB8_56:                               # %bb.to_integer
    testb	$1, %bpl
    movq	rv_fp_sat_signed32@GOTPCREL(%rip), %rdx
    cmoveq	rv_fp_sat_unsigned32@GOTPCREL(%rip), %rdx
    movq	rv_fp_sat_signed64@GOTPCREL(%rip), %rsi
    cmoveq	rv_fp_sat_unsigned64@GOTPCREL(%rip), %rsi
    movq	rv_fp_signed_max32@GOTPCREL(%rip), %rcx
    cmoveq	rv_fp_unsigned_max32@GOTPCREL(%rip), %rcx
    movq	rv_fp_signed_max64@GOTPCREL(%rip), %r12
    cmoveq	rv_fp_unsigned_max64@GOTPCREL(%rip), %r12
    cmpq	$3, %rbp
    cmovbq	%rdx, %rsi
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
    movapd	.LCPI8_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm1, (%r14)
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
    movq	%xmm1, 16(%r14)
    movq	rv_fp_check_nan@GOTPCREL(%rip), %rsi
    cmovbq	%rcx, %r12
    movq	%r14, %rdx
    movq	16(%rsp), %rbx                  # 8-byte Reload
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	rv_fp_arithmetic0@GOTPCREL(%rip), %rsi
    movq	%r14, %rdx
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	rv_fp_saturate_nan@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movl	$1, %eax
    cmpq	$2, %rbp
    ja	.LBB8_53
# %bb.57:                               # %next.526
    movq	rv_fp_sign_result@GOTPCREL(%rip), %rsi
    jmp	.LBB8_51
.Lfunc_end8:
    .size	rv_fp_integer_convert, .Lfunc_end8-rv_fp_integer_convert
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI8_0:
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_2-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_53-.LJTI8_0
    .long	.LBB8_5-.LJTI8_0
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_lower_rv_float
.LCPI9_0:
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
    .globl	asmx_lower_rv_float
    .type	asmx_lower_rv_float,@function
asmx_lower_rv_float:                    # @asmx_lower_rv_float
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
    cmpq	$4, %rcx
    jb	.LBB9_15
# %bb.2:                                # %next.613
    movq	(%rdx), %rbx
    cmpb	$102, (%rbx)
    jne	.LBB9_15
# %bb.3:                                # %next.621
    movq	16(%rdx), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.4:                                # %next.629
    movq	%rcx, %r14
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	%rsi, 8(%rsp)                   # 8-byte Spill
    movq	8(%rdx), %r12
    movq	%rdx, 24(%rsp)                  # 8-byte Spill
    movq	24(%rdx), %rbp
    movq	rv_fp_to_d@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_8
# %bb.5:
    xorl	%ecx, %ecx
    jmp	.LBB9_9
.LBB9_8:                                # %next.642
    movq	rv_fp_to_s@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$1, %ecx
    testq	%rax, %rax
    je	.LBB9_17
.LBB9_9:                                # %bb.bits_to_float
    cmpq	$4, %r14
    jne	.LBB9_15
# %bb.10:                               # %next.1070
    movq	%rcx, %rbx
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    movq	%rax, %r12
    movq	%rbp, %rdi
    callq	asmx_rv_register@PLT
    movb	$1, %r13b
.LBB9_11:                               # %bb.bit_move
    xorl	%r15d, %r15d
    testq	%r12, %r12
    movq	16(%rsp), %rdi                  # 8-byte Reload
    je	.LBB9_16
# %bb.12:                               # %bb.bit_move
    testq	%rax, %rax
    je	.LBB9_16
# %bb.13:                               # %next.1094
    cmpb	$48, (%r12)
    jne	.LBB9_21
.LBB9_14:                               # %bb.nop_result
    movb	$0, (%rdi)
    movl	$1, %r15d
    jmp	.LBB9_16
.LBB9_17:                               # %next.650
    movq	rv_fp_from_d@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    setne	%r13b
    jne	.LBB9_19
# %bb.18:                               # %next.658
    movq	rv_fp_from_s@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_28
.LBB9_19:                               # %bb.bits_to_integer
    cmpq	$4, %r14
    jne	.LBB9_15
# %bb.20:                               # %next.1082
    movq	%r12, %rdi
    callq	asmx_rv_register@PLT
    movq	%rax, %r12
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    xorl	%ebx, %ebx
    jmp	.LBB9_11
.LBB9_21:                               # %next.1100
    testb	%r13b, %r13b
    je	.LBB9_23
# %bb.22:                               # %next.1100
    movq	rv_fp_mov@GOTPCREL(%rip), %rsi
    jmp	.LBB9_24
.LBB9_23:
    movq	rv_fp_mov32@GOTPCREL(%rip), %rsi
.LBB9_24:                               # %next.1100
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbx, %r13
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rdx)
    movq	%rax, %rcx
    callq	asmx_render@PLT
.LBB9_25:                               # %bb.box
    movl	$1, %r15d
    testq	%r13, %r13
    je	.LBB9_16
# %bb.26:                               # %next.993
    movq	rv_fp_box@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%r12, %rcx
    callq	asmx_render@PLT
    jmp	.LBB9_16
.LBB9_28:                               # %next.666
    movq	rv_fp_ext@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %r15
    testq	%rax, %rax
    je	.LBB9_30
# %bb.29:
    xorl	%r13d, %r13d
    jmp	.LBB9_31
.LBB9_30:                               # %next.674
    movq	rv_fp_trunc@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movl	$1, %r13d
    testq	%rax, %rax
    je	.LBB9_42
.LBB9_31:                               # %bb.extend
    cmpq	$4, %r14
    je	.LBB9_35
# %bb.32:                               # %bb.extend
    cmpq	$6, %r14
    jne	.LBB9_15
# %bb.33:                               # %next.1126
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB9_15
# %bb.34:                               # %next.1134
    movq	40(%rax), %rdi
    callq	rv_fp_rounding@PLT
    testq	%rax, %rax
    je	.LBB9_15
.LBB9_35:                               # %bb.cast
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB9_15
# %bb.36:                               # %next.1148
    movq	%rax, %r12
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB9_15
# %bb.37:                               # %next.1155
    movq	%rax, %rcx
    testq	%r15, %r15
    je	.LBB9_46
# %bb.38:                               # %next.1157
    movq	rv_fp_unbox0@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	rv_fp_value0@GOTPCREL(%rip), %rcx
    movq	rv_fp_extend@GOTPCREL(%rip), %rsi
    jmp	.LBB9_47
.LBB9_42:                               # %next.682
    movq	rv_fp_convert@GOTPCREL(%rip), %rsi
    movl	$5, %edx
    movq	%rbx, %rdi
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB9_50
# %bb.43:                               # %next.691
    movq	rv_fp_flw@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_51
# %bb.44:                               # %bb.load_single
    movl	$1, %r8d
    movl	$1, %r9d
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    jmp	.LBB9_58
.LBB9_46:
    movq	rv_fp_narrow@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
.LBB9_47:                               # %bb.cast_conversion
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
    movapd	.LCPI9_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	8(%rsp), %rbx                   # 8-byte Reload
    movq	%xmm0, 8(%rbx)
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movq	%rax, %rdi
    movq	%rbx, %rsi
    movq	%r12, %rdx
.LBB9_48:                               # %bb.box
    movq	%r13, %rcx
    callq	rv_fp_canonicalize@PLT
    jmp	.LBB9_25
.LBB9_50:                               # %bb.conversion
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    movq	%rbx, %r8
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
    jmp	rv_fp_integer_convert@PLT       # TAILCALL
.LBB9_51:                               # %next.699
    .cfi_def_cfa_offset 112
    movq	rv_fp_fld@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_53
# %bb.52:                               # %bb.load_double
    movl	$1, %r9d
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    xorl	%r8d, %r8d
    jmp	.LBB9_58
.LBB9_53:                               # %next.707
    movq	rv_fp_fsw@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_55
# %bb.54:                               # %bb.store_single
    movl	$1, %r8d
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    jmp	.LBB9_57
.LBB9_55:                               # %next.715
    movq	rv_fp_fsd@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_59
# %bb.56:                               # %bb.store_double
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %rcx
    xorl	%r8d, %r8d
.LBB9_57:                               # %bb.store_single
    xorl	%r9d, %r9d
.LBB9_58:                               # %bb.store_single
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
    jmp	rv_fp_memory@PLT                # TAILCALL
.LBB9_59:                               # %next.728.preheader
    .cfi_def_cfa_offset 112
    movq	rv_fp_operations@GOTPCREL(%rip), %rcx
    leaq	18(%rcx), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    xorl	%r15d, %r15d
    jmp	.LBB9_61
.LBB9_60:                               # %bb.advance
                                        #   in Loop: Header=BB9_61 Depth=1
    movq	48(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %rcx
    cmpb	$0, (%r13)
    leaq	18(%r13), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    je	.LBB9_16
.LBB9_61:                               # %next.728
                                        # =>This Inner Loop Header: Depth=1
    movq	%rcx, %r13
    movq	%rcx, %rdi
    callq	strlen@PLT
    movq	%rbx, %rdi
    movq	%r13, %rsi
    movq	%rax, %r13
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB9_60
# %bb.62:                               # %next.740
                                        #   in Loop: Header=BB9_61 Depth=1
    addq	%rbx, %r13
    movq	%r13, %rdi
    movq	rv_fp_s@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    jne	.LBB9_64
# %bb.63:                               # %next.751
                                        #   in Loop: Header=BB9_61 Depth=1
    movq	%r13, %rdi
    movq	rv_fp_d@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_60
.LBB9_64:                               # %bb.prepare
    movq	48(%rsp), %rax                  # 8-byte Reload
    movzbl	-2(%rax), %ebx
    movzbl	-1(%rax), %eax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    leal	(%rbx,%rbx), %eax
    leaq	2(%rax), %rcx
    cmpq	%rcx, %r14
    jne	.LBB9_67
.LBB9_65:                               # %bb.destination
    testb	$8, 32(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_72
# %bb.66:                               # %next.812
    movq	%r12, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    jmp	.LBB9_73
.LBB9_67:                               # %next.776
    leaq	4(%rax), %rcx
    xorl	%r15d, %r15d
    cmpq	%rcx, %r14
    jne	.LBB9_16
# %bb.68:                               # %next.776
    movq	32(%rsp), %rcx                  # 8-byte Reload
                                        # kill: def $ecx killed $ecx killed $rcx
    andl	$2, %ecx
    je	.LBB9_16
# %bb.69:                               # %next.787
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	16(%rcx,%rax,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB9_15
# %bb.70:                               # %next.798
    movq	24(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rcx,%rax,8), %rdi
    callq	rv_fp_rounding@PLT
    testq	%rax, %rax
    jne	.LBB9_65
    jmp	.LBB9_15
.LBB9_72:                               # %bb.integer_result
    movq	%r12, %rdi
    callq	asmx_rv_register@PLT
.LBB9_73:                               # %bb.first_operand
    movq	%rax, %r12
    testq	%rax, %rax
    je	.LBB9_15
# %bb.74:                               # %next.822
    cmpb	$48, (%r12)
    movq	16(%rsp), %rdi                  # 8-byte Reload
    je	.LBB9_14
# %bb.75:                               # %next.828
    movq	%rbp, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB9_15
# %bb.76:                               # %next.835
    movq	%rax, %rbp
    cmpb	$1, %bl
    jne	.LBB9_86
# %bb.77:                               # %bb.normalize.thread
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    je	.LBB9_79
# %bb.78:                               # %next.879.thread
    movq	rv_fp_unbox0@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	rv_fp_value0@GOTPCREL(%rip), %rbp
.LBB9_79:
    xorl	%ebx, %ebx
    xorl	%r14d, %r14d
.LBB9_80:                               # %bb.arithmetic
    movq	48(%rsp), %r13                  # 8-byte Reload
    addq	$-10, %r13
    movd	%r13d, %xmm1
    movq	%r13, %xmm0
    pshufd	$68, %xmm0, %xmm2               # xmm2 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI9_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movq	8(%rsp), %rax                   # 8-byte Reload
    movdqu	%xmm1, (%rax)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movd	%r14d, %xmm2
    movq	%r14, %xmm3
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
    movdqu	%xmm1, 16(%rax)
    testb	$4, 32(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_90
# %bb.81:                               # %next.938
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    jne	.LBB9_92
# %bb.82:                               # %next.938
    movq	rv_fp_f64@GOTPCREL(%rip), %rcx
    jmp	.LBB9_93
.LBB9_86:                               # %next.839
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	32(%rax), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.87:                               # %next.847
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	40(%rax), %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    testq	%rax, %rax
    je	.LBB9_15
# %bb.88:                               # %next.856
    movq	%rax, %r14
    cmpb	$2, %bl
    jne	.LBB9_106
# %bb.89:
    xorl	%ebx, %ebx
    jmp	.LBB9_108
.LBB9_90:                               # %bb.same_precision_move
    movq	rv_fp_mov@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbp, %rcx
    jmp	.LBB9_100
.LBB9_92:
    movq	rv_fp_f32@GOTPCREL(%rip), %rcx
.LBB9_93:                               # %next.938
    testq	%rbx, %rbx
    jne	.LBB9_95
# %bb.94:                               # %next.938
    movq	rv_fp_arithmetic1@GOTPCREL(%rip), %rsi
    jmp	.LBB9_96
.LBB9_95:
    movq	rv_fp_arithmetic2@GOTPCREL(%rip), %rsi
.LBB9_96:                               # %next.938
    testq	%r14, %r14
    jne	.LBB9_98
# %bb.97:                               # %next.938
    movq	rv_fp_arithmetic0@GOTPCREL(%rip), %rsi
.LBB9_98:                               # %next.938
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    callq	asmx_render@PLT
    testq	%rbx, %rbx
    je	.LBB9_101
# %bb.99:                               # %next.956
    movq	rv_fp_arithmetic3@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbx, %rcx
.LBB9_100:                              # %bb.finalize
    callq	asmx_render@PLT
.LBB9_101:                              # %bb.finalize
    movl	$1, %r15d
    testb	$8, 32(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_16
# %bb.102:                              # %next.978
    testb	$1, 32(%rsp)                    # 1-byte Folded Reload
    jne	.LBB9_104
# %bb.103:
    movq	40(%rsp), %r13                  # 8-byte Reload
    jmp	.LBB9_25
.LBB9_104:                              # %next.982
    movq	%rax, %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%r12, %rdx
    movq	40(%rsp), %r13                  # 8-byte Reload
    jmp	.LBB9_48
.LBB9_106:                              # %next.860
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	48(%rax), %rax
    cmpb	$44, (%rax)
    jne	.LBB9_15
# %bb.107:                              # %next.868
    movq	24(%rsp), %rax                  # 8-byte Reload
    movq	56(%rax), %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    callq	asmx_rv_fp_register@PLT
    movq	%rax, %rbx
    testq	%rax, %rax
    je	.LBB9_15
.LBB9_108:                              # %bb.normalize
    cmpq	$0, 40(%rsp)                    # 8-byte Folded Reload
    je	.LBB9_80
# %bb.109:                              # %next.879
    movq	rv_fp_unbox0@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %r15                   # 8-byte Reload
    movq	%r15, %rdx
    movq	%rbp, %rcx
    callq	asmx_render@PLT
    movq	rv_fp_unbox1@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r15, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	rv_fp_value0@GOTPCREL(%rip), %rbp
    movq	rv_fp_value1@GOTPCREL(%rip), %r14
    testq	%rbx, %rbx
    je	.LBB9_112
# %bb.110:                              # %next.905
    movq	rv_fp_unbox2@GOTPCREL(%rip), %rsi
    movq	16(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	%rbx, %rcx
    callq	asmx_render@PLT
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	rv_fp_value2@GOTPCREL(%rip), %rbx
    jmp	.LBB9_80
.LBB9_15:
    xorl	%r15d, %r15d
.LBB9_16:                               # %common.ret
    movq	%r15, %rax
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
.LBB9_112:
    .cfi_def_cfa_offset 112
    xorl	%ebx, %ebx
    jmp	.LBB9_80
.Lfunc_end9:
    .size	asmx_lower_rv_float, .Lfunc_end9-asmx_lower_rv_float
    .cfi_endproc
                                        # -- End function
    .type	rv_fp_operations,@object        # @rv_fp_operations
    .section	.rodata,"a",@progbits
    .globl	rv_fp_operations
rv_fp_operations:
    .asciz	"fadd\000\000\000\000fadd\000\000\000\000\002\003fsub\000\000\000\000fsub\000\000\000\000\002\003fmul\000\000\000\000fmul\000\000\000\000\002\003fdiv\000\000\000\000fdiv\000\000\000\000\002\003fsqrt\000\000\000sqrt\000\000\000\000\001\003fmadd\000\000\000fma\000\000\000\000\000\003\003fabs\000\000\000\000fabs\000\000\000\000\001\000fneg\000\000\000\000fneg\000\000\000\000\001\000fmv\000\000\000\000\000mov\000\000\000\000\000\001\004feq\000\000\000\000\000fcmpeq\000\000\002\bflt\000\000\000\000\000fcmplt\000\000\002\bfle\000\000\000\000\000fcmple\000\000\002\b"
    .size	rv_fp_operations, 217

    .type	rv_fp_names,@object             # @rv_fp_names
    .globl	rv_fp_names
rv_fp_names:
    .asciz	"freg0\000\000freg1\000\000freg2\000\000freg3\000\000freg4\000\000freg5\000\000freg6\000\000freg7\000\000freg8\000\000freg9\000\000freg10\000freg11\000freg12\000freg13\000freg14\000freg15\000freg16\000freg17\000freg18\000freg19\000freg20\000freg21\000freg22\000freg23\000freg24\000freg25\000freg26\000freg27\000freg28\000freg29\000freg30\000freg31"
    .size	rv_fp_names, 224

    .type	rv_fp_rne,@object               # @rv_fp_rne
    .globl	rv_fp_rne
rv_fp_rne:
    .asciz	"rne"
    .size	rv_fp_rne, 4

    .type	rv_fp_dyn,@object               # @rv_fp_dyn
    .globl	rv_fp_dyn
rv_fp_dyn:
    .asciz	"dyn"
    .size	rv_fp_dyn, 4

    .type	rv_fp_f32,@object               # @rv_fp_f32
    .globl	rv_fp_f32
rv_fp_f32:
    .asciz	".f32"
    .size	rv_fp_f32, 5

    .type	rv_fp_f64,@object               # @rv_fp_f64
    .globl	rv_fp_f64
rv_fp_f64:
    .asciz	".f64"
    .size	rv_fp_f64, 5

    .type	rv_fp_s,@object                 # @rv_fp_s
    .globl	rv_fp_s
rv_fp_s:
    .asciz	".s"
    .size	rv_fp_s, 3

    .type	rv_fp_d,@object                 # @rv_fp_d
    .globl	rv_fp_d
rv_fp_d:
    .asciz	".d"
    .size	rv_fp_d, 3

    .type	rv_fp_box,@object               # @rv_fp_box
    .globl	rv_fp_box
rv_fp_box:
    .asciz	"    or #s, #s, 0xffffffff00000000\n"
    .size	rv_fp_box, 35

    .type	rv_fp_unbox0,@object            # @rv_fp_unbox0
    .globl	rv_fp_unbox0
rv_fp_unbox0:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp0, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox0, 140

    .type	rv_fp_unbox1,@object            # @rv_fp_unbox1
    .globl	rv_fp_unbox1
rv_fp_unbox1:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp1, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox1, 140

    .type	rv_fp_unbox2,@object            # @rv_fp_unbox2
    .globl	rv_fp_unbox2
rv_fp_unbox2:
    .asciz	"    lshr __asmx_rv_top, #s, 32\n    eq __asmx_rv_boxed, __asmx_rv_top, 0xffffffff\n    select __asmx_rv_fp2, __asmx_rv_boxed, #s, 0x7fc00000\n"
    .size	rv_fp_unbox2, 140

    .type	rv_fp_value0,@object            # @rv_fp_value0
    .globl	rv_fp_value0
rv_fp_value0:
    .asciz	"__asmx_rv_fp0"
    .size	rv_fp_value0, 14

    .type	rv_fp_value1,@object            # @rv_fp_value1
    .globl	rv_fp_value1
rv_fp_value1:
    .asciz	"__asmx_rv_fp1"
    .size	rv_fp_value1, 14

    .type	rv_fp_value2,@object            # @rv_fp_value2
    .globl	rv_fp_value2
rv_fp_value2:
    .asciz	"__asmx_rv_fp2"
    .size	rv_fp_value2, 14

    .type	rv_fp_arithmetic0,@object       # @rv_fp_arithmetic0
    .globl	rv_fp_arithmetic0
rv_fp_arithmetic0:
    .asciz	"    #a#s #b, #c\n"
    .size	rv_fp_arithmetic0, 17

    .type	rv_fp_arithmetic1,@object       # @rv_fp_arithmetic1
    .globl	rv_fp_arithmetic1
rv_fp_arithmetic1:
    .asciz	"    #a#s #b, #c, #d\n"
    .size	rv_fp_arithmetic1, 21

    .type	rv_fp_arithmetic2,@object       # @rv_fp_arithmetic2
    .globl	rv_fp_arithmetic2
rv_fp_arithmetic2:
    .asciz	"    #a#s #b, #c, #d, "
    .size	rv_fp_arithmetic2, 22

    .type	rv_fp_arithmetic3,@object       # @rv_fp_arithmetic3
    .globl	rv_fp_arithmetic3
rv_fp_arithmetic3:
    .asciz	"#s\n"
    .size	rv_fp_arithmetic3, 4

    .type	rv_fp_canonical,@object         # @rv_fp_canonical
    .globl	rv_fp_canonical
rv_fp_canonical:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #b, #b\n    select #b, __asmx_rv_nan, #c, #b\n"
    .size	rv_fp_canonical, 74

    .type	rv_fp_nan32,@object             # @rv_fp_nan32
    .globl	rv_fp_nan32
rv_fp_nan32:
    .asciz	"0x7fc00000"
    .size	rv_fp_nan32, 11

    .type	rv_fp_nan64,@object             # @rv_fp_nan64
    .globl	rv_fp_nan64
rv_fp_nan64:
    .asciz	"0x7ff8000000000000"
    .size	rv_fp_nan64, 19

    .type	rv_fp_mov,@object               # @rv_fp_mov
    .globl	rv_fp_mov
rv_fp_mov:
    .asciz	"    mov #b, #s\n"
    .size	rv_fp_mov, 16

    .type	rv_fp_mov32,@object             # @rv_fp_mov32
    .globl	rv_fp_mov32
rv_fp_mov32:
    .asciz	"    mov32s #b, #s\n"
    .size	rv_fp_mov32, 19

    .type	rv_fp_to_d,@object              # @rv_fp_to_d
    .globl	rv_fp_to_d
rv_fp_to_d:
    .asciz	"fmv.d.x"
    .size	rv_fp_to_d, 8

    .type	rv_fp_to_s,@object              # @rv_fp_to_s
    .globl	rv_fp_to_s
rv_fp_to_s:
    .asciz	"fmv.w.x"
    .size	rv_fp_to_s, 8

    .type	rv_fp_from_d,@object            # @rv_fp_from_d
    .globl	rv_fp_from_d
rv_fp_from_d:
    .asciz	"fmv.x.d"
    .size	rv_fp_from_d, 8

    .type	rv_fp_from_s,@object            # @rv_fp_from_s
    .globl	rv_fp_from_s
rv_fp_from_s:
    .asciz	"fmv.x.w"
    .size	rv_fp_from_s, 8

    .type	rv_fp_ext,@object               # @rv_fp_ext
    .globl	rv_fp_ext
rv_fp_ext:
    .asciz	"fcvt.d.s"
    .size	rv_fp_ext, 9

    .type	rv_fp_trunc,@object             # @rv_fp_trunc
    .globl	rv_fp_trunc
rv_fp_trunc:
    .asciz	"fcvt.s.d"
    .size	rv_fp_trunc, 9

    .type	rv_fp_extend,@object            # @rv_fp_extend
    .globl	rv_fp_extend
rv_fp_extend:
    .asciz	"    fpext.f64 #b, #s\n"
    .size	rv_fp_extend, 22

    .type	rv_fp_narrow,@object            # @rv_fp_narrow
    .globl	rv_fp_narrow
rv_fp_narrow:
    .asciz	"    fptrunc.f32 #b, #s\n"
    .size	rv_fp_narrow, 24

    .type	rv_fp_return,@object            # @rv_fp_return
    .globl	rv_fp_return
rv_fp_return:
    .asciz	"    ret __asmx_rv_fp0\n"
    .size	rv_fp_return, 23

    .type	rv_fp_flw,@object               # @rv_fp_flw
    .globl	rv_fp_flw
rv_fp_flw:
    .asciz	"flw"
    .size	rv_fp_flw, 4

    .type	rv_fp_fld,@object               # @rv_fp_fld
    .globl	rv_fp_fld
rv_fp_fld:
    .asciz	"fld"
    .size	rv_fp_fld, 4

    .type	rv_fp_fsw,@object               # @rv_fp_fsw
    .globl	rv_fp_fsw
rv_fp_fsw:
    .asciz	"fsw"
    .size	rv_fp_fsw, 4

    .type	rv_fp_fsd,@object               # @rv_fp_fsd
    .globl	rv_fp_fsd
rv_fp_fsd:
    .asciz	"fsd"
    .size	rv_fp_fsd, 4

    .type	rv_fp_load32,@object            # @rv_fp_load32
    .globl	rv_fp_load32
rv_fp_load32:
    .asciz	"    load32 #b, #c, #s\n"
    .size	rv_fp_load32, 23

    .type	rv_fp_load64,@object            # @rv_fp_load64
    .globl	rv_fp_load64
rv_fp_load64:
    .asciz	"    load64 #b, #c, #s\n"
    .size	rv_fp_load64, 23

    .type	rv_fp_store32,@object           # @rv_fp_store32
    .globl	rv_fp_store32
rv_fp_store32:
    .asciz	"    store32 #c, #s, #b\n"
    .size	rv_fp_store32, 24

    .type	rv_fp_store64,@object           # @rv_fp_store64
    .globl	rv_fp_store64
rv_fp_store64:
    .asciz	"    store64 #c, #s, #b\n"
    .size	rv_fp_store64, 24

    .type	rv_fp_convert,@object           # @rv_fp_convert
    .globl	rv_fp_convert
rv_fp_convert:
    .asciz	"fcvt."
    .size	rv_fp_convert, 6

    .type	rv_fp_rtz,@object               # @rv_fp_rtz
    .globl	rv_fp_rtz
rv_fp_rtz:
    .asciz	"rtz"
    .size	rv_fp_rtz, 4

    .type	rv_fp_signed,@object            # @rv_fp_signed
    .globl	rv_fp_signed
rv_fp_signed:
    .asciz	"sitofp"
    .size	rv_fp_signed, 7

    .type	rv_fp_unsigned,@object          # @rv_fp_unsigned
    .globl	rv_fp_unsigned
rv_fp_unsigned:
    .asciz	"uitofp"
    .size	rv_fp_unsigned, 7

    .type	rv_fp_sat_signed32,@object      # @rv_fp_sat_signed32
    .globl	rv_fp_sat_signed32
rv_fp_sat_signed32:
    .asciz	"fptosi32"
    .size	rv_fp_sat_signed32, 9

    .type	rv_fp_sat_unsigned32,@object    # @rv_fp_sat_unsigned32
    .globl	rv_fp_sat_unsigned32
rv_fp_sat_unsigned32:
    .asciz	"fptoui32"
    .size	rv_fp_sat_unsigned32, 9

    .type	rv_fp_sat_signed64,@object      # @rv_fp_sat_signed64
    .globl	rv_fp_sat_signed64
rv_fp_sat_signed64:
    .asciz	"fptosi"
    .size	rv_fp_sat_signed64, 7

    .type	rv_fp_sat_unsigned64,@object    # @rv_fp_sat_unsigned64
    .globl	rv_fp_sat_unsigned64
rv_fp_sat_unsigned64:
    .asciz	"fptoui"
    .size	rv_fp_sat_unsigned64, 7

    .type	rv_fp_signed_max32,@object      # @rv_fp_signed_max32
    .globl	rv_fp_signed_max32
rv_fp_signed_max32:
    .asciz	"0x7fffffff"
    .size	rv_fp_signed_max32, 11

    .type	rv_fp_unsigned_max32,@object    # @rv_fp_unsigned_max32
    .globl	rv_fp_unsigned_max32
rv_fp_unsigned_max32:
    .asciz	"0xffffffff"
    .size	rv_fp_unsigned_max32, 11

    .type	rv_fp_signed_max64,@object      # @rv_fp_signed_max64
    .globl	rv_fp_signed_max64
rv_fp_signed_max64:
    .asciz	"0x7fffffffffffffff"
    .size	rv_fp_signed_max64, 19

    .type	rv_fp_unsigned_max64,@object    # @rv_fp_unsigned_max64
    .globl	rv_fp_unsigned_max64
rv_fp_unsigned_max64:
    .asciz	"-1"
    .size	rv_fp_unsigned_max64, 3

    .type	rv_fp_zero_integer,@object      # @rv_fp_zero_integer
    .globl	rv_fp_zero_integer
rv_fp_zero_integer:
    .asciz	"    mov32 __asmx_rv_int, #s\n"
    .size	rv_fp_zero_integer, 29

    .type	rv_fp_sign_integer,@object      # @rv_fp_sign_integer
    .globl	rv_fp_sign_integer
rv_fp_sign_integer:
    .asciz	"    mov32s __asmx_rv_int, #s\n"
    .size	rv_fp_sign_integer, 30

    .type	rv_fp_integer,@object           # @rv_fp_integer
    .globl	rv_fp_integer
rv_fp_integer:
    .asciz	"__asmx_rv_int"
    .size	rv_fp_integer, 14

    .type	rv_fp_check_nan,@object         # @rv_fp_check_nan
    .globl	rv_fp_check_nan
rv_fp_check_nan:
    .asciz	"    fcmpuno#s __asmx_rv_nan, #c, #c\n"
    .size	rv_fp_check_nan, 37

    .type	rv_fp_saturate_nan,@object      # @rv_fp_saturate_nan
    .globl	rv_fp_saturate_nan
rv_fp_saturate_nan:
    .asciz	"    select #b, __asmx_rv_nan, #s, #b\n"
    .size	rv_fp_saturate_nan, 38

    .type	rv_fp_sign_result,@object       # @rv_fp_sign_result
    .globl	rv_fp_sign_result
rv_fp_sign_result:
    .asciz	"    mov32s #s, #s\n"
    .size	rv_fp_sign_result, 19

    .section	".note.GNU-stack","",@progbits
