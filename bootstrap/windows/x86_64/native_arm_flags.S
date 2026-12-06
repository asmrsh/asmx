    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	flag_operand_width;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	flag_operand_width              # -- Begin function flag_operand_width
    .p2align	4
flag_operand_width:                     # @flag_operand_width
# %bb.0:                                # %entry
    movzbl	(%rcx), %eax
    leal	-119(%rax), %ecx
    xorl	%edx, %edx
    cmpb	$2, %cl
    cmovbl	%eax, %edx
    movzbl	%dl, %eax
    retq
                                        # -- End function
    .def	flag_arithmetic_ir;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function flag_arithmetic_ir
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
    .globl	flag_arithmetic_ir
    .p2align	4
flag_arithmetic_ir:                     # @flag_arithmetic_ir
.seh_proc flag_arithmetic_ir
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	168(%rsp), %r13
    leaq	4(,%r13,2), %r10
    xorl	%eax, %eax
    cmpq	%r10, %r9
    jne	.LBB1_20
# %bb.1:                                # %next.29
    movq	8(%r8), %rdi
    movzbl	(%rdi), %r9d
    leal	-119(%r9), %r10d
    cmpb	$2, %r10b
    cmovael	%eax, %r9d
    testb	%r9b, %r9b
    je	.LBB1_20
# %bb.2:                                # %next.40
    movq	16(%r8), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_9
# %bb.3:                                # %next.48
    movq	%r13, %r15
    shlq	$4, %r15
    movq	16(%r8,%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB1_9
# %bb.4:                                # %next.59
    movq	%rcx, %rbx
    movzbl	%r9b, %r14d
    movq	%r8, %rbp
    movq	8(%r8,%r15), %rcx
    movl	$2, %r9d
    movq	%rdx, %r8
    movq	%r14, %rdx
    movq	%r8, %rsi
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB1_9
# %bb.5:                                # %next.72
    movq	%rax, %r12
    movq	24(%rbp,%r15), %rcx
    movl	$2, %r9d
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB1_9
# %bb.6:                                # %next.87
    movq	%rax, %r15
    testq	%r13, %r13
    je	.LBB1_13
# %bb.7:                                # %next.89
    movq	%rdi, %rcx
    movq	%r14, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    movq	%rax, %rdi
    testq	%rax, %rax
    jne	.LBB1_14
.LBB1_9:
    xorl	%eax, %eax
.LBB1_20:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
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
.LBB1_13:
    xorl	%edi, %edi
.LBB1_14:                               # %bb.inputs
    movq	160(%rsp), %rbp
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r15d, %xmm1
    movq	%r15, %xmm2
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
    movdqu	%xmm0, 8(%rsi)
    cmpq	$119, %r14
    setne	%r12b
    leaq	flag_inputs32(%rip), %rax
    leaq	flag_inputs64(%rip), %rdx
    cmoveq	%rax, %rdx
    leaq	flag_width32(%rip), %rax
    leaq	flag_width64(%rip), %r14
    cmoveq	%rax, %r14
    movq	%rbx, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, %rbp
    leaq	flag_add(%rip), %rcx
    leaq	flag_sub(%rip), %rdx
    cmoveq	%rcx, %rdx
    cmpq	$2, %rbp
    leaq	flag_and(%rip), %rcx
    cmovneq	%rdx, %rcx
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
    movq	%xmm0, (%rsi)
    shlb	$5, %r12b
    orb	$31, %r12b
    movzbl	%r12b, %ecx
    movq	%rcx, 24(%rsi)
    leaq	flag_calculate(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    callq	asmx_render
    cmpq	$2, %rbp
    jne	.LBB1_16
# %bb.15:                               # %bb.logical_flags
    leaq	flag_no_overflow(%rip), %rdx
    jmp	.LBB1_17
.LBB1_16:                               # %next.161
    leaq	flag_arithmetic(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$1, %rbp
    leaq	flag_addition(%rip), %rcx
    leaq	flag_subtraction(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	flag_overflow(%rip), %rdx
.LBB1_17:                               # %bb.write_register
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%r13, %r13
    je	.LBB1_20
# %bb.18:                               # %next.204
    cmpb	$48, (%rdi)
    je	.LBB1_20
# %bb.19:                               # %next.210
    leaq	flag_assign(%rip), %rdx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB1_20
    .seh_endproc
                                        # -- End function
    .def	flag_fp_ir;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function flag_fp_ir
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
    .globl	flag_fp_ir
    .p2align	4
flag_fp_ir:                             # @flag_fp_ir
.seh_proc flag_fp_ir
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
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
    subq	$56, %rsp
    .seh_stackalloc 56
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    cmpq	$4, %r9
    jne	.LBB2_7
# %bb.1:                                # %next.230
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	8(%r8), %rcx
    movzbl	(%rcx), %ebp
    xorl	%ebx, %ebx
    cmpb	$115, %bpl
    sete	%bl
    xorq	$5, %rbx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_float_register
    testq	%rax, %rax
    je	.LBB2_7
# %bb.2:                                # %next.247
    movq	16(%r14), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_7
# %bb.3:                                # %next.255
    movq	%rax, %r15
    movq	24(%r14), %r14
    leaq	flag_zero_float(%rip), %rdx
    movq	%r14, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_6
# %bb.4:
    leaq	flag_zero_bits(%rip), %rax
    jmp	.LBB2_5
.LBB2_6:                                # %next.265
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_float_register
    testq	%rax, %rax
    je	.LBB2_7
.LBB2_5:                                # %bb.emit
    cmpb	$115, %bpl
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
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
    movdqu	%xmm0, 8(%rsi)
    leaq	flag_float32(%rip), %rax
    leaq	flag_float64(%rip), %r9
    cmoveq	%rax, %r9
    leaq	flag_fp_compare(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB2_8
.LBB2_7:
    xorl	%eax, %eax
.LBB2_8:                                # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	flag_condition;
    .scl	2;
    .type	32;
    .endef
    .globl	flag_condition                  # -- Begin function flag_condition
    .p2align	4
flag_condition:                         # @flag_condition
.seh_proc flag_condition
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
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	arm_conditions(%rip), %r15
    xorl	%ebx, %ebx
    .p2align	4
.LBB3_1:                                # %next.307
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r14, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_3
# %bb.2:                                # %next.314
                                        #   in Loop: Header=BB3_1 Depth=1
    cmpb	$0, 4(%r15)
    leaq	4(%r15), %r15
    jne	.LBB3_1
    jmp	.LBB3_14
.LBB3_3:                                # %bb.found
    movzbl	3(%r15), %r14d
    decq	%r14
    movq	%r14, %rax
    shrq	%rax
    cmpq	$6, %rax
    ja	.LBB3_4
# %bb.5:                                # %bb.found
    leaq	.LJTI3_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB3_6:
    leaq	flag_condition_z(%rip), %rdx
    jmp	.LBB3_13
.LBB3_10:                               # %bb.hi
    leaq	flag_condition_hi(%rip), %rdx
    jmp	.LBB3_13
.LBB3_8:                                # %bb.n
    leaq	flag_condition_n(%rip), %rdx
    jmp	.LBB3_13
.LBB3_9:                                # %bb.v
    leaq	flag_condition_v(%rip), %rdx
    jmp	.LBB3_13
.LBB3_4:
    xorl	%ebx, %ebx
    jmp	.LBB3_14
.LBB3_7:                                # %bb.c
    leaq	flag_condition_c(%rip), %rdx
    jmp	.LBB3_13
.LBB3_11:                               # %bb.ge
    leaq	flag_condition_ge(%rip), %rdx
    jmp	.LBB3_13
.LBB3_12:                               # %bb.gt
    leaq	flag_condition_gt(%rip), %rdx
.LBB3_13:                               # %bb.emit
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rbx
    testb	$1, %r14b
    jne	.LBB3_15
.LBB3_14:                               # %common.ret
    movq	%rbx, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB3_15:                               # %next.342
    leaq	flag_condition_invert(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_6-.LJTI3_0
    .long	.LBB3_7-.LJTI3_0
    .long	.LBB3_8-.LJTI3_0
    .long	.LBB3_9-.LJTI3_0
    .long	.LBB3_10-.LJTI3_0
    .long	.LBB3_11-.LJTI3_0
    .long	.LBB3_12-.LJTI3_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm_flags;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_arm_flags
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
    .globl	asmx_lower_arm_flags
    .p2align	4
asmx_lower_arm_flags:                   # @asmx_lower_arm_flags
.seh_proc asmx_lower_arm_flags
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
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$64, %rsp
    .seh_stackalloc 64
    movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r15
    leaq	flag_cmp(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_4
# %bb.1:
    xorl	%r12d, %r12d
    jmp	.LBB4_2
.LBB4_4:                                # %next.368
    leaq	flag_subs(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_6
# %bb.5:
    movl	$1, %r12d
.LBB4_2:                                # %bb.arithmetic
    xorl	%r13d, %r13d
.LBB4_3:                                # %bb.arithmetic
    movq	%r12, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r14, %r9
    callq	flag_arithmetic_ir
.LBB4_20:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$64, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB4_6:                                # %next.376
    leaq	flag_cmn(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_8
# %bb.7:
    movl	$1, %r13d
    xorl	%r12d, %r12d
    jmp	.LBB4_3
.LBB4_8:                                # %next.384
    leaq	flag_adds(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$1, %r12d
    testq	%rax, %rax
    je	.LBB4_10
# %bb.9:
    movl	$1, %r13d
    jmp	.LBB4_3
.LBB4_10:                               # %next.392
    leaq	flag_tst(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$2, %r13d
    testq	%rax, %rax
    je	.LBB4_12
# %bb.11:
    xorl	%r12d, %r12d
    jmp	.LBB4_3
.LBB4_12:                               # %next.400
    leaq	flag_ands(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_3
# %bb.13:                               # %next.408
    leaq	flag_fcmp(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_21
# %bb.14:                               # %next.416
    leaq	flag_fcmpe(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_15
.LBB4_21:                               # %bb.fp_compare
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r14, %r9
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$64, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	flag_fp_ir                      # TAILCALL
.LBB4_15:                               # %next.424
    movzwl	(%r15), %eax
    cmpl	$11874, %eax                    # imm = 0x2E62
    jne	.LBB4_16
# %bb.22:                               # %bb.branch_on_condition
    cmpq	$2, %r14
    jne	.LBB4_19
# %bb.23:                               # %next.484
    movq	8(%rbx), %rcx
    callq	asmx_native_label
    testq	%rax, %rax
    je	.LBB4_19
# %bb.24:                               # %next.491
    movq	%rax, %rbx
    addq	$2, %r15
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
    callq	flag_condition
    testq	%rax, %rax
    je	.LBB4_19
# %bb.25:                               # %next.502
    leaq	flag_ir_jump(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
.LBB4_35:                               # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB4_20
.LBB4_16:                               # %next.430
    leaq	flag_cset(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movq	%rax, %r12
    testq	%rax, %rax
    jne	.LBB4_26
# %bb.17:                               # %next.438
    leaq	flag_csetm(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB4_18
.LBB4_26:                               # %bb.set
    cmpq	$4, %r14
    jne	.LBB4_19
# %bb.27:                               # %next.517
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.28:                               # %next.525
    movq	8(%rbx), %rcx
    movzbl	(%rcx), %r15d
    leal	-121(%r15), %eax
    cmpb	$-2, %al
    jb	.LBB4_19
# %bb.29:                               # %next.532
    movzbl	%r15b, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB4_19
# %bb.30:                               # %next.541
    movq	%rax, %r14
    movq	24(%rbx), %r8
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	flag_condition
    testq	%rax, %rax
    je	.LBB4_19
# %bb.31:                               # %next.552
    testq	%r12, %r12
    je	.LBB4_32
# %bb.33:                               # %bb.set_bit
    leaq	flag_ir_set(%rip), %rdx
.LBB4_34:                               # %common.ret
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%r14, %r9
    jmp	.LBB4_35
.LBB4_18:                               # %next.446
    leaq	flag_csel(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    setne	%al
    cmpq	$8, %r14
    sete	%cl
    testb	%cl, %al
    je	.LBB4_19
# %bb.36:                               # %next.591
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.37:                               # %next.607
    movq	32(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB4_19
# %bb.38:                               # %next.607
    movq	48(%rbx), %rax
    cmpb	$44, (%rax)
    movl	$0, %eax
    jne	.LBB4_20
# %bb.39:                               # %next.615
    movq	8(%rbx), %rcx
    movzbl	(%rcx), %eax
    leal	-119(%rax), %edx
    xorl	%r8d, %r8d
    cmpb	$2, %dl
    cmovael	%r8d, %eax
    testb	%al, %al
    je	.LBB4_19
# %bb.40:                               # %next.622
    movzbl	%al, %r15d
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB4_19
# %bb.41:                               # %next.631
    movq	%rax, %r14
    movq	24(%rbx), %rcx
    movl	$2, %r9d
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB4_19
# %bb.42:                               # %next.643
    movq	%rax, %r13
    movq	40(%rbx), %rcx
    movl	$2, %r9d
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_risc_operand
    testq	%rax, %rax
    je	.LBB4_19
# %bb.43:                               # %next.655
    movq	%rax, %r12
    movq	56(%rbx), %r8
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    callq	flag_condition
    testq	%rax, %rax
    je	.LBB4_19
# %bb.44:                               # %next.666
    movd	%r14d, %xmm1
    movq	%r14, %xmm0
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
    movd	%r13d, %xmm2
    movq	%r13, %xmm3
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
    movq	%xmm1, 24(%rsi)
    leaq	flag_ir_select(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpl	$119, %r15d
    jne	.LBB4_45
# %bb.46:                               # %next.688
    leaq	flag_ir_narrow(%rip), %rdx
    jmp	.LBB4_34
.LBB4_19:
    xorl	%eax, %eax
    jmp	.LBB4_20
.LBB4_32:                               # %next.554
    cmpb	$119, %r15b
    leaq	flag_width32(%rip), %rcx
    leaq	flag_width64(%rip), %r9
    cmoveq	%rcx, %r9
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
    movq	%xmm0, 8(%rsi)
    leaq	flag_ir_set_mask(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    jmp	.LBB4_35
.LBB4_45:
    movl	$1, %eax
    jmp	.LBB4_20
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	arm_conditions                  # @arm_conditions
arm_conditions:
    .asciz	"eq\000\001ne\000\002cs\000\003cc\000\004mi\000\005pl\000\006vs\000\007vc\000\bhi\000\tls\000\nge\000\013lt\000\fgt\000\rle\000\016hs\000\003lo\000\004"

    .globl	flag_cmp                        # @flag_cmp
flag_cmp:
    .asciz	"cmp"

    .globl	flag_cmn                        # @flag_cmn
flag_cmn:
    .asciz	"cmn"

    .globl	flag_tst                        # @flag_tst
flag_tst:
    .asciz	"tst"

    .globl	flag_subs                       # @flag_subs
flag_subs:
    .asciz	"subs"

    .globl	flag_adds                       # @flag_adds
flag_adds:
    .asciz	"adds"

    .globl	flag_ands                       # @flag_ands
flag_ands:
    .asciz	"ands"

    .globl	flag_cset                       # @flag_cset
flag_cset:
    .asciz	"cset"

    .globl	flag_csetm                      # @flag_csetm
flag_csetm:
    .asciz	"csetm"

    .globl	flag_csel                       # @flag_csel
flag_csel:
    .asciz	"csel"

    .globl	flag_fcmp                       # @flag_fcmp
flag_fcmp:
    .asciz	"fcmp"

    .globl	flag_fcmpe                      # @flag_fcmpe
flag_fcmpe:
    .asciz	"fcmpe"

    .globl	flag_zero_float                 # @flag_zero_float
flag_zero_float:
    .asciz	"#0.0"

    .globl	flag_zero_bits                  # @flag_zero_bits
flag_zero_bits:
    .asciz	"0"

    .globl	flag_float32                    # @flag_float32
flag_float32:
    .asciz	".f32"

    .globl	flag_float64                    # @flag_float64
flag_float64:
    .asciz	".f64"

    .globl	flag_inputs64                   # @flag_inputs64
flag_inputs64:
    .asciz	"    mov __asmx_a64_l, #b\n    mov __asmx_a64_r, #c\n"

    .globl	flag_inputs32                   # @flag_inputs32
flag_inputs32:
    .asciz	"    mov32 __asmx_a64_l, #b\n    mov32 __asmx_a64_r, #c\n"

    .globl	flag_sub                        # @flag_sub
flag_sub:
    .asciz	"sub"

    .globl	flag_add                        # @flag_add
flag_add:
    .asciz	"add"

    .globl	flag_and                        # @flag_and
flag_and:
    .asciz	"and"

    .globl	flag_width32                    # @flag_width32
flag_width32:
    .asciz	"32"

    .globl	flag_width64                    # @flag_width64
flag_width64:
    .zero	1

    .globl	flag_calculate                  # @flag_calculate
flag_calculate:
    .asciz	"    #a#s __asmx_a64_sum, __asmx_a64_l, __asmx_a64_r\n    lshr __asmx_a64_n, __asmx_a64_sum, #3\n    eq __asmx_a64_z, __asmx_a64_sum, 0\n"

    .globl	flag_arithmetic                 # @flag_arithmetic
flag_arithmetic:
    .asciz	"    xor __asmx_a64_x, __asmx_a64_l, __asmx_a64_r\n    xor __asmx_a64_v, __asmx_a64_l, __asmx_a64_sum\n"

    .globl	flag_addition                   # @flag_addition
flag_addition:
    .asciz	"    ult __asmx_a64_c, __asmx_a64_sum, __asmx_a64_l\n    xor __asmx_a64_x, __asmx_a64_x, -1\n"

    .globl	flag_subtraction                # @flag_subtraction
flag_subtraction:
    .asciz	"    uge __asmx_a64_c, __asmx_a64_l, __asmx_a64_r\n"

    .globl	flag_overflow                   # @flag_overflow
flag_overflow:
    .asciz	"    and __asmx_a64_v, __asmx_a64_v, __asmx_a64_x\n    lshr __asmx_a64_v, __asmx_a64_v, #3\n    and __asmx_a64_v, __asmx_a64_v, 1\n"

    .globl	flag_no_overflow                # @flag_no_overflow
flag_no_overflow:
    .asciz	"    mov __asmx_a64_c, 0\n    mov __asmx_a64_v, 0\n"

    .globl	flag_assign                     # @flag_assign
flag_assign:
    .asciz	"    mov #s, __asmx_a64_sum\n"

    .globl	flag_fp_compare                 # @flag_fp_compare
flag_fp_compare:
    .asciz	"    fcmpeq#s __asmx_a64_z, #b, #c\n    fcmplt#s __asmx_a64_n, #b, #c\n    fcmplt#s __asmx_a64_greater, #c, #b\n    xor __asmx_a64_c, __asmx_a64_n, 1\n    or __asmx_a64_ordered, __asmx_a64_n, __asmx_a64_greater\n    or __asmx_a64_ordered, __asmx_a64_ordered, __asmx_a64_z\n    xor __asmx_a64_v, __asmx_a64_ordered, 1\n"

    .globl	flag_condition_z                # @flag_condition_z
flag_condition_z:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_z\n"

    .globl	flag_condition_c                # @flag_condition_c
flag_condition_c:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_c\n"

    .globl	flag_condition_n                # @flag_condition_n
flag_condition_n:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_n\n"

    .globl	flag_condition_v                # @flag_condition_v
flag_condition_v:
    .asciz	"    mov __asmx_a64_cond, __asmx_a64_v\n"

    .globl	flag_condition_hi               # @flag_condition_hi
flag_condition_hi:
    .asciz	"    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_c, __asmx_a64_not_z\n"

    .globl	flag_condition_ge               # @flag_condition_ge
flag_condition_ge:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n"

    .globl	flag_condition_gt               # @flag_condition_gt
flag_condition_gt:
    .asciz	"    eq __asmx_a64_cond, __asmx_a64_n, __asmx_a64_v\n    xor __asmx_a64_not_z, __asmx_a64_z, 1\n    and __asmx_a64_cond, __asmx_a64_cond, __asmx_a64_not_z\n"

    .globl	flag_condition_invert           # @flag_condition_invert
flag_condition_invert:
    .asciz	"    xor __asmx_a64_cond, __asmx_a64_cond, 1\n"

    .globl	flag_ir_jump                    # @flag_ir_jump
flag_ir_jump:
    .asciz	"    br __asmx_a64_cond, asmx_bb_#s\n"

    .globl	flag_ir_set                     # @flag_ir_set
flag_ir_set:
    .asciz	"    mov #s, __asmx_a64_cond\n"

    .globl	flag_ir_set_mask                # @flag_ir_set_mask
flag_ir_set_mask:
    .asciz	"    sub#s #b, 0, __asmx_a64_cond\n"

    .globl	flag_ir_select                  # @flag_ir_select
flag_ir_select:
    .asciz	"    select #b, __asmx_a64_cond, #c, #d\n"

    .globl	flag_ir_narrow                  # @flag_ir_narrow
flag_ir_narrow:
    .asciz	"    mov32 #s, #s\n"

