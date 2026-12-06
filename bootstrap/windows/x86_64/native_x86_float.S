    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_x86_sync_low;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_x86_sync_low               # -- Begin function asmx_x86_sync_low
    .p2align	4
asmx_x86_sync_low:                      # @asmx_x86_sync_low
.seh_proc asmx_x86_sync_low
# %bb.0:                                # %entry
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpq	$5, %r9
    ja	.LBB0_9
# %bb.1:                                # %entry
    movq	%r8, %rax
    movq	%rdx, %r8
    leaq	.LJTI0_0(%rip), %rdx
    movslq	(%rdx,%r9,4), %r9
    addq	%rdx, %r9
    jmpq	*%r9
.LBB0_2:
    leaq	sse_join_low(%rip), %rdx
    jmp	.LBB0_8
.LBB0_3:                                # %bb.clear_high
    leaq	sse_clear_high(%rip), %rdx
    jmp	.LBB0_8
.LBB0_4:                                # %bb.pack
    leaq	sse_join_vector(%rip), %rdx
    jmp	.LBB0_8
.LBB0_5:                                # %bb.unpack
    leaq	sse_split_vector(%rip), %rdx
    jmp	.LBB0_8
.LBB0_6:                                # %bb.split
    leaq	sse_split_low(%rip), %rdx
    jmp	.LBB0_8
.LBB0_7:                                # %bb.clear_mid
    leaq	sse_clear_mid(%rip), %rdx
.LBB0_8:                                # %bb.emit
    movq	%rax, %r9
    callq	asmx_render
    nop
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
.LBB0_9:
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$40, %rsp
    .seh_endepilogue
    retq
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_2-.LJTI0_0
    .long	.LBB0_6-.LJTI0_0
    .long	.LBB0_4-.LJTI0_0
    .long	.LBB0_5-.LJTI0_0
    .long	.LBB0_3-.LJTI0_0
    .long	.LBB0_7-.LJTI0_0
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_packed_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_packed_name            # -- Begin function asmx_x86_packed_name
    .p2align	4
asmx_x86_packed_name:                   # @asmx_x86_packed_name
# %bb.0:                                # %entry
    xorl	%eax, %eax
    cmpq	$16, %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %rcx
    cmovbq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_x86_fp_name;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_x86_fp_name                # -- Begin function asmx_x86_fp_name
    .p2align	4
asmx_x86_fp_name:                       # @asmx_x86_fp_name
# %bb.0:                                # %entry
    cmpq	$16, %rcx
    jb	.LBB2_3
# %bb.1:
    xorl	%eax, %eax
    retq
.LBB2_3:                                # %next.42
    leaq	(%rdx,%rcx,2), %rax
    leaq	(%rax,%rax,2), %rax
    leaq	sse_register_names(%rip), %rcx
    leaq	(%rcx,%rax,4), %rax
    addq	$-48, %rax
    retq
                                        # -- End function
    .def	sse_register_number;
    .scl	2;
    .type	32;
    .endef
    .globl	sse_register_number             # -- Begin function sse_register_number
    .p2align	4
sse_register_number:                    # @sse_register_number
.seh_proc sse_register_number
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               # imm = 0x6D6D7825
    jne	.LBB3_3
# %bb.1:                                # %next.66
    movq	%rdx, %rsi
    addq	$4, %rcx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_3
# %bb.2:                                # %next.75
    movq	(%rsi), %rax
    cmpq	$15, %rax
    jbe	.LBB3_4
.LBB3_3:                                # %bb.invalid
    movq	$-1, %rax
.LBB3_4:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	sse_lower_conversion;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
sse_lower_conversion:                   # @sse_lower_conversion
.seh_proc sse_lower_conversion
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
    subq	$104, %rsp
    .seh_stackalloc 104
    movdqa	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%rdx, %r12
    movq	208(%rsp), %rax
    movzbl	11(%rax), %r13d
    xorl	%esi, %esi
    cmpq	$4, %r13
    leaq	sse_f32(%rip), %rdx
    leaq	sse_f64(%rip), %rdi
    cmoveq	%rdx, %rdi
    sete	%dl
    movq	-16(%r8,%r9,8), %r10
    cmpb	$44, (%r10)
    jne	.LBB4_8
# %bb.1:                                # %next.118
    movzbl	12(%rax), %r15d
    movzbl	13(%rax), %r10d
    movb	%dl, %sil
    movq	-8(%r8,%r9,8), %rbp
    movq	8(%r8), %rbx
    cmpq	$4, %r9
    setne	%al
    testq	%r10, %r10
    setne	%dl
    movq	%rbp, %r14
    cmovneq	%rbx, %r14
    testb	%al, %dl
    je	.LBB4_10
# %bb.2:                                # %bb.integer_memory
    testq	%r15, %r15
    je	.LBB4_8
# %bb.3:                                # %bb.operands.thread
    xorl	%r14d, %r14d
    cmpl	$52, %r15d
    sete	%r14b
    leaq	sse_temp(%rip), %rax
.LBB4_4:                                # %bb.float_register
    testb	%r10b, %r10b
    cmovneq	%rbp, %rbx
    movd	(%rbx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	$1835890725, %edx               # imm = 0x6D6D7825
    jne	.LBB4_8
# %bb.5:                                # %next.66.i
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	%r10, 48(%rsp)                  # 8-byte Spill
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    movq	%r8, %r13
    movq	%r9, %rbp
    movq	%r12, %r15
    movq	%rcx, %r12
    addq	$4, %rbx
    movq	%rbx, %rcx
    movq	%r15, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB4_8
# %bb.6:                                # %next.75.i
    movq	(%r15), %rax
    cmpq	$15, %rax
    ja	.LBB4_8
# %bb.27:                               # %asmx_x86_fp_name.exit
    movq	%r15, %r10
    movq	40(%rsp), %rcx                  # 8-byte Reload
    leaq	(%rcx,%rax,2), %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	sse_register_names(%rip), %rdx
    leaq	-48(%rdx,%rcx,4), %r15
    leaq	(%rax,%rax,2), %rax
    leaq	sse_register_roots(%rip), %rcx
    leaq	(%rcx,%rax,2), %rbx
    cmpq	$4, %rbp
    jne	.LBB4_31
# %bb.28:                               # %bb.gather
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rdx, %rax
    orq	%rsi, %rax
    movq	%r12, %rcx
    je	.LBB4_32
# %bb.29:
    movq	%r10, %r12
    jmp	.LBB4_33
.LBB4_10:                               # %bb.integer_register
    movq	%r10, 48(%rsp)                  # 8-byte Spill
    movq	%r13, 40(%rsp)                  # 8-byte Spill
    movq	%r12, 64(%rsp)                  # 8-byte Spill
    movq	%r8, 72(%rsp)                   # 8-byte Spill
    movq	%r9, %r13
    movq	%rcx, %r12
    testq	%r15, %r15
    jne	.LBB4_12
# %bb.11:                               # %next.137
    movl	$52, %edx
    movq	%r14, %rcx
    callq	asmx_x86_register
    xorl	%ecx, %ecx
    testq	%rax, %rax
    sete	%cl
    leaq	52(,%rcx,4), %r15
.LBB4_12:                               # %bb.explicit
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB4_8
# %bb.13:                               # %bb.operands
    xorl	%r14d, %r14d
    cmpl	$52, %r15d
    sete	%r14b
    movq	%r13, %r9
    cmpq	$4, %r13
    movq	%r12, %rcx
    je	.LBB4_26
# %bb.14:                               # %bb.operands
    movq	48(%rsp), %r10                  # 8-byte Reload
    testb	%r10b, %r10b
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	64(%rsp), %r12                  # 8-byte Reload
    movq	40(%rsp), %r13                  # 8-byte Reload
    jne	.LBB4_4
# %bb.15:
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    xorl	%ebx, %ebx
    leaq	sse_temp(%rip), %r15
.LBB4_16:                               # %bb.memory
    addq	$-3, %r9
    addq	$8, %r8
    movq	%r8, %rdx
    movq	%r9, %r8
    movq	%r12, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB4_8
# %bb.17:                               # %next.207
    movq	48(%rsp), %rbp                  # 8-byte Reload
    testb	%bpl, %bpl
    cmovneq	%r14, %rsi
    testq	%rsi, %rsi
    leaq	sse_width64(%rip), %rcx
    leaq	sse_width32(%rip), %r9
    cmoveq	%rcx, %r9
    leaq	sse_load(%rip), %rdx
    movq	%rax, %rcx
    movq	%r12, %r8
    callq	asmx_render
    movq	%rbp, %rdx
    movq	%rax, %rcx
    testb	%dl, %dl
    je	.LBB4_34
.LBB4_18:                               # %bb.to_float
    movq	56(%rsp), %rax                  # 8-byte Reload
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
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 16(%r12)
    testb	%r14b, %r14b
    je	.LBB4_20
# %bb.19:                               # %next.272
    leaq	sse_sign_input(%rip), %rdx
    movq	%r12, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    leaq	sse_signed_input(%rip), %rax
    movq	%rax, %xmm0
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
    movq	%xmm0, 16(%r12)
.LBB4_20:                               # %bb.write_float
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
    movq	%xmm0, 8(%r12)
    leaq	sse_integer_to_float(%rip), %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    cmpl	$4, %r13d
    je	.LBB4_9
# %bb.21:                               # %next.300
    leaq	sse_split_low(%rip), %rdx
    movq	%r12, %r8
    movq	%rbx, %r9
    jmp	.LBB4_35
.LBB4_8:
    xorl	%eax, %eax
.LBB4_9:                                # %common.ret
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$104, %rsp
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
.LBB4_26:
    movq	72(%rsp), %r8                   # 8-byte Reload
    movq	64(%rsp), %r12                  # 8-byte Reload
    movq	40(%rsp), %r13                  # 8-byte Reload
    movq	48(%rsp), %r10                  # 8-byte Reload
    jmp	.LBB4_4
.LBB4_31:
    movq	%rbp, %r9
    movq	%r12, %rcx
    movq	%r13, %r8
    movq	%r10, %r12
    movq	40(%rsp), %r13                  # 8-byte Reload
    jmp	.LBB4_16
.LBB4_32:                               # %next.222
    leaq	sse_join_low(%rip), %rdx
    movq	%r10, %r12
    movq	%r10, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movq	%rax, %rcx
.LBB4_33:                               # %bb.convert
    movq	40(%rsp), %r13                  # 8-byte Reload
    testb	%dl, %dl
    jne	.LBB4_18
.LBB4_34:                               # %next.232
    cmpl	$4, %r13d
    leaq	sse_f32_i32_limit(%rip), %rax
    leaq	sse_f64_i32_limit(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpq	$4, %r13
    leaq	sse_f32_i64_limit(%rip), %r8
    leaq	sse_f64_i64_limit(%rip), %rax
    cmoveq	%r8, %rax
    testb	%r14b, %r14b
    cmovneq	%rdx, %rax
    movq	56(%rsp), %rdx                  # 8-byte Reload
    movd	%edx, %xmm1
    movq	%rdx, %xmm0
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
    movdqu	%xmm1, 8(%r12)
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
    movq	%xmm1, 24(%r12)
    leaq	sse_truncate_word(%rip), %rax
    leaq	sse_truncate_integer(%rip), %rdx
    cmovneq	%rax, %rdx
    movq	%r12, %r8
    movq	%rdi, %r9
.LBB4_35:                               # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB4_9
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_lower_x86_float:                   # @asmx_lower_x86_float
.seh_proc asmx_lower_x86_float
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movdqa	%xmm6, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 48
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	-6(%r9), %rax
    cmpq	$6, %rax
    jae	.LBB5_14
.LBB5_1:                                # %next.326
    movq	(%rbx), %r15
    leaq	sse_operations(%rip), %rdx
    movl	$20, %r8d
    movq	%r15, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    jne	.LBB5_3
# %bb.2:                                # %next.337
    leaq	sse_compare_codes(%rip), %rdx
    movl	$20, %r8d
    movq	%r15, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB5_18
.LBB5_3:                                # %bb.scalar
    movzbl	17(%rax), %r13d
    movzbl	18(%rax), %r15d
    movzbl	19(%rax), %r12d
    movq	8(%rbx), %rcx
    cmpq	$4, %r14
    jne	.LBB5_9
# %bb.4:                                # %bb.register_source
    movq	16(%rbx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_15
# %bb.5:                                # %next.434
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpl	$1835890725, %edx               # imm = 0x6D6D7825
    jne	.LBB5_15
# %bb.6:                                # %next.66.i
    movq	%rax, %rbp
    addq	$4, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_15
# %bb.7:                                # %next.75.i
    movq	(%rsi), %rax
    cmpq	$15, %rax
    ja	.LBB5_15
# %bb.30:                               # %asmx_x86_fp_name.exit
    leaq	(,%rax,2), %rcx
    addq	%r13, %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	sse_register_names(%rip), %rdx
    leaq	(%rdx,%rcx,4), %r14
    addq	$-48, %r14
    cmpq	$5, %r13
    jne	.LBB5_32
# %bb.31:                               # %next.452
    leaq	(%rax,%rax,2), %rax
    leaq	sse_register_roots(%rip), %rcx
    leaq	(%rcx,%rax,2), %r9
    leaq	sse_join_low(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movq	%rax, %rdi
.LBB5_32:                               # %bb.register_target
    movq	24(%rbx), %rbx
    movb	$1, %r13b
    jmp	.LBB5_33
.LBB5_9:                                # %next.359
    cmpb	$37, (%rcx)
    jne	.LBB5_11
# %bb.10:                               # %next.365
    movd	(%rcx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %edx
    cmpq	$7562789, %rdx                  # imm = 0x736625
    jne	.LBB5_21
.LBB5_11:                               # %bb.memory_source
    leaq	8(%rbx), %rdx
    movq	-24(%rdx,%r14,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB5_15
# %bb.12:                               # %next.386
    movq	%rax, %rbp
    movq	-8(%rbx,%r14,8), %rbx
    addq	$-3, %r14
    movq	%rdi, %rcx
    movq	%r14, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB5_15
# %bb.13:                               # %next.404
    cmpl	$4, %r13d
    leaq	sse_width32(%rip), %rcx
    leaq	sse_width64(%rip), %r9
    cmoveq	%rcx, %r9
    leaq	sse_load(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movq	%rax, %rdi
    cmpb	$1, %r12b
    setne	%r13b
    leaq	sse_temp(%rip), %r14
.LBB5_33:                               # %bb.operands
    movd	(%rbx), %xmm0                   # xmm0 = mem[0],zero,zero,zero
    movd	%xmm0, %eax
    cmpl	$1835890725, %eax               # imm = 0x6D6D7825
    jne	.LBB5_15
# %bb.34:                               # %next.66.i149
    addq	$4, %rbx
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_15
# %bb.35:                               # %next.75.i153
    movq	(%rsi), %rcx
    cmpq	$15, %rcx
    ja	.LBB5_15
# %bb.39:                               # %asmx_x86_fp_name.exit167
    movq	%rbp, %rax
    addq	$9, %rax
    leaq	(%r15,%rcx,2), %rdx
    leaq	(%rdx,%rdx,2), %rdx
    leaq	sse_register_names(%rip), %r8
    leaq	(%r8,%rdx,4), %r8
    addq	$-48, %r8
    leaq	(%rcx,%rcx,2), %rcx
    leaq	sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %rbx
    leal	-2(%r12), %ecx
    testb	$-3, %cl
    sete	%cl
    cmpq	$5, %r15
    jne	.LBB5_42
# %bb.40:                               # %asmx_x86_fp_name.exit167
    testb	%cl, %cl
    je	.LBB5_42
# %bb.41:                               # %next.496
    leaq	sse_join_low(%rip), %rdx
    movq	%rdi, %rcx
    movq	%r8, %rdi
    movq	%rsi, %r8
    movq	%rbx, %r9
    movl	%r13d, %ebp
    movq	%rbx, %r13
    movq	%rax, %rbx
    callq	asmx_render
    movq	%rdi, %r8
    movq	%rax, %rdi
    movq	%rbx, %rax
    movq	%r13, %rbx
    movl	%ebp, %r13d
.LBB5_42:                               # %bb.render_scalar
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
    andpd	%xmm0, %xmm4
    andpd	%xmm0, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movdqu	%xmm1, (%rsi)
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
    movq	%xmm1, 16(%rsi)
    cmpb	$4, %r12b
    jne	.LBB5_44
# %bb.43:                               # %bb.compare
    movq	176(%rsp), %rbx
    cmpl	$4, %r15d
    leaq	sse_f32(%rip), %rax
    leaq	sse_f64(%rip), %r9
    cmoveq	%rax, %r9
    leaq	sse_flag_text(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movb	$1, (%rbx)
    jmp	.LBB5_61
.LBB5_14:                               # %entry
    cmpq	$4, %r14
    je	.LBB5_1
    jmp	.LBB5_15
.LBB5_18:                               # %bb.conversion
    leaq	sse_conversions(%rip), %rdx
    movl	$14, %r8d
    movq	%r15, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB5_15
# %bb.19:                               # %next.695
    movq	%rax, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rbx, %r8
    movq	%r14, %r9
    callq	sse_lower_conversion
    jmp	.LBB5_62
.LBB5_21:                               # %bb.store
    xorl	%eax, %eax
    cmpb	$1, %r12b
    jne	.LBB5_62
# %bb.22:                               # %next.614
    cmpl	$1835890725, %edx               # imm = 0x6D6D7825
    jne	.LBB5_62
# %bb.23:                               # %next.614
    movq	16(%rbx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB5_62
# %bb.24:                               # %next.66.i192
    addq	$4, %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB5_15
# %bb.25:                               # %next.75.i196
    movq	(%rsi), %r15
    cmpq	$15, %r15
    ja	.LBB5_15
# %bb.47:                               # %asmx_x86_fp_name.exit210
    addq	$24, %rbx
    addq	$-3, %r14
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%r14, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB5_15
# %bb.48:                               # %next.651
    leaq	(,%r15,2), %rcx
    addq	%r13, %rcx
    leaq	(%rcx,%rcx,2), %rcx
    leaq	sse_register_names(%rip), %rdx
    leaq	(%rdx,%rcx,4), %rdi
    addq	$-48, %rdi
    cmpl	$4, %r13d
    jne	.LBB5_58
# %bb.49:
    leaq	sse_width32(%rip), %r9
    jmp	.LBB5_59
.LBB5_15:
    xorl	%eax, %eax
.LBB5_62:                               # %common.ret
    movaps	48(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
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
.LBB5_44:                               # %next.515
    cmpb	$1, %r12b
    jne	.LBB5_50
# %bb.45:                               # %bb.move
    cmpl	$4, %r15d
    leaq	sse_move_word(%rip), %rax
    leaq	sse_move(%rip), %rdx
    cmoveq	%rax, %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    jmp	.LBB5_51
.LBB5_50:                               # %next.519
    cmpb	$2, %r12b
    leaq	sse_binary(%rip), %rax
    leaq	sse_unary(%rip), %rdx
    cmoveq	%rax, %rdx
    cmpl	$4, %r15d
    leaq	sse_f32(%rip), %rax
    leaq	sse_f64(%rip), %r9
    cmoveq	%rax, %r9
    movq	%rdi, %rcx
    movq	%rsi, %r8
.LBB5_51:                               # %bb.alias
    callq	asmx_render
    movq	%rax, %rcx
    cmpl	$5, %r15d
    jne	.LBB5_54
# %bb.52:                               # %bb.clear_upper
    leaq	sse_split_low(%rip), %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movl	$1, %eax
    testb	%r13b, %r13b
    jne	.LBB5_62
# %bb.53:                               # %next.591
    leaq	sse_clear_high(%rip), %rdx
    jmp	.LBB5_56
.LBB5_54:                               # %bb.clear_upper.thread
    movl	$1, %eax
    testb	%r13b, %r13b
    jne	.LBB5_62
# %bb.55:                               # %next.601
    leaq	sse_clear_high(%rip), %rdx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    leaq	sse_clear_mid(%rip), %rdx
    movq	%rax, %rcx
.LBB5_56:                               # %common.ret
    movq	%rsi, %r8
    movq	%rbx, %r9
    jmp	.LBB5_60
.LBB5_58:                               # %next.655
    leaq	(%r15,%r15,2), %rcx
    leaq	sse_register_roots(%rip), %rdx
    leaq	(%rdx,%rcx,2), %r9
    leaq	sse_join_low(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    leaq	sse_width64(%rip), %r9
.LBB5_59:                               # %bb.store_value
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
    movapd	.LCPI5_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    leaq	sse_store(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
.LBB5_60:                               # %common.ret
    callq	asmx_render
.LBB5_61:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB5_62
    .seh_endproc
                                        # -- End function
    .def	asmx_x86_float_condition;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_x86_float_condition:               # @asmx_x86_float_condition
.seh_proc asmx_x86_float_condition
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%r8, %rax
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	sse_branch_codes(%rip), %rdx
    movl	$6, %r8d
    movq	%rax, %rcx
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB6_1
# %bb.3:                                # %next.721
    movzbl	5(%rax), %eax
    movl	%eax, %ecx
    andl	$-2, %ecx
    andl	$1, %eax
    movd	%eax, %xmm0
    leaq	sse_branch_inputs(%rip), %rax
    leaq	(%rax,%rcx,8), %rax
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
    movapd	.LCPI6_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%rsi)
    leaq	sse_condition(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB6_2
.LBB6_1:
    xorl	%eax, %eax
.LBB6_2:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	sse_register_names              # @sse_register_names
sse_register_names:
    .asciz	"xmm0_f32\000\000\000\000xmm0_lo\000\000\000\000\000xmm1_f32\000\000\000\000xmm1_lo\000\000\000\000\000xmm2_f32\000\000\000\000xmm2_lo\000\000\000\000\000xmm3_f32\000\000\000\000xmm3_lo\000\000\000\000\000xmm4_f32\000\000\000\000xmm4_lo\000\000\000\000\000xmm5_f32\000\000\000\000xmm5_lo\000\000\000\000\000xmm6_f32\000\000\000\000xmm6_lo\000\000\000\000\000xmm7_f32\000\000\000\000xmm7_lo\000\000\000\000\000xmm8_f32\000\000\000\000xmm8_lo\000\000\000\000\000xmm9_f32\000\000\000\000xmm9_lo\000\000\000\000\000xmm10_f32\000\000\000xmm10_lo\000\000\000\000xmm11_f32\000\000\000xmm11_lo\000\000\000\000xmm12_f32\000\000\000xmm12_lo\000\000\000\000xmm13_f32\000\000\000xmm13_lo\000\000\000\000xmm14_f32\000\000\000xmm14_lo\000\000\000\000xmm15_f32\000\000\000xmm15_lo\000\000\000"

    .globl	sse_operations                  # @sse_operations
sse_operations:
    .asciz	"movss\000\000\000\000\000\000\000\000\000\000\000\000\004\004\001movsd\000\000\000\000\000\000\000\000\000\000\000\000\005\005\001addss\000\000\000\000fadd\000\000\000\000\004\004\002addsd\000\000\000\000fadd\000\000\000\000\005\005\002subss\000\000\000\000fsub\000\000\000\000\004\004\002subsd\000\000\000\000fsub\000\000\000\000\005\005\002mulss\000\000\000\000fmul\000\000\000\000\004\004\002mulsd\000\000\000\000fmul\000\000\000\000\005\005\002divss\000\000\000\000fdiv\000\000\000\000\004\004\002divsd\000\000\000\000fdiv\000\000\000\000\005\005\002sqrtss\000\000\000sqrt\000\000\000\000\004\004\003sqrtsd\000\000\000sqrt\000\000\000\000\005\005\003cvtss2sd\000fpext\000\000\000\004\005\003cvtsd2ss\000fptrunc\000\005\004\003"

    .globl	sse_f32                         # @sse_f32
sse_f32:
    .asciz	".f32"

    .globl	sse_f64                         # @sse_f64
sse_f64:
    .asciz	".f64"

    .globl	sse_binary                      # @sse_binary
sse_binary:
    .asciz	"    #a#s #b, #b, #c\n"

    .globl	sse_unary                       # @sse_unary
sse_unary:
    .asciz	"    #a#s #b, #c\n"

    .globl	sse_move                        # @sse_move
sse_move:
    .asciz	"    mov #b, #c\n"

    .globl	sse_move_word                   # @sse_move_word
sse_move_word:
    .asciz	"    mov32 #b, #c\n"

    .globl	sse_join_low                    # @sse_join_low
sse_join_low:
    .asciz	"    shl #s_lo, #s_mid, 32\n    or #s_lo, #s_lo, #s_f32\n"

    .globl	sse_split_low                   # @sse_split_low
sse_split_low:
    .asciz	"    lshr #s_mid, #s_lo, 32\n    mov32 #s_f32, #s_lo\n"

    .globl	sse_join_vector                 # @sse_join_vector
sse_join_vector:
    .asciz	"    shl __asmx_v_#s_0, #s_mid, 32\n    or __asmx_v_#s_0, __asmx_v_#s_0, #s_f32\n"

    .globl	sse_split_vector                # @sse_split_vector
sse_split_vector:
    .asciz	"    lshr #s_mid, __asmx_v_#s_0, 32\n    mov32 #s_f32, __asmx_v_#s_0\n"

    .globl	sse_clear_high                  # @sse_clear_high
sse_clear_high:
    .asciz	"    mov __asmx_v_#s_1, 0\n"

    .globl	sse_clear_mid                   # @sse_clear_mid
sse_clear_mid:
    .asciz	"    mov #s_mid, 0\n"

    .globl	sse_load                        # @sse_load
sse_load:
    .asciz	"    load#s __asmx_sse_input, #c, #d\n"

    .globl	sse_store                       # @sse_store
sse_store:
    .asciz	"    store#s #c, #d, #b\n"

    .globl	sse_temp                        # @sse_temp
sse_temp:
    .asciz	"__asmx_sse_input"

    .globl	sse_width32                     # @sse_width32
sse_width32:
    .asciz	"32"

    .globl	sse_width64                     # @sse_width64
sse_width64:
    .asciz	"64"

    .globl	sse_conversions                 # @sse_conversions
sse_conversions:
    .asciz	"cvttss2si\000\000\004\000\000cvttss2sil\000\0044\000cvttss2siq\000\0048\000cvttsd2si\000\000\005\000\000cvttsd2sil\000\0054\000cvttsd2siq\000\0058\000cvtsi2ss\000\000\000\004\000\001cvtsi2ssl\000\000\0044\001cvtsi2ssq\000\000\0048\001cvtsi2sd\000\000\000\005\000\001cvtsi2sdl\000\000\0054\001cvtsi2sdq\000\000\0058\001"

    .globl	sse_sign_input                  # @sse_sign_input
sse_sign_input:
    .asciz	"    mov32s __asmx_sse_signed, #c\n"

    .globl	sse_signed_input                # @sse_signed_input
sse_signed_input:
    .asciz	"__asmx_sse_signed"

    .globl	sse_truncate_integer            # @sse_truncate_integer
sse_truncate_integer:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x8000000000000000\n"

    .globl	sse_truncate_word               # @sse_truncate_word
sse_truncate_word:
    .asciz	"    fcmplt#s __asmx_sse_in_range, #c, #d\n    fptosi32#s __asmx_sse_integer, #c\n    select #b, __asmx_sse_in_range, __asmx_sse_integer, 0x80000000\n"

    .globl	sse_f32_i32_limit               # @sse_f32_i32_limit
sse_f32_i32_limit:
    .asciz	"0x4f000000"

    .globl	sse_f32_i64_limit               # @sse_f32_i64_limit
sse_f32_i64_limit:
    .asciz	"0x5f000000"

    .globl	sse_f64_i32_limit               # @sse_f64_i32_limit
sse_f64_i32_limit:
    .asciz	"0x41e0000000000000"

    .globl	sse_f64_i64_limit               # @sse_f64_i64_limit
sse_f64_i64_limit:
    .asciz	"0x43e0000000000000"

    .globl	sse_integer_to_float            # @sse_integer_to_float
sse_integer_to_float:
    .asciz	"    sitofp#s #b, #c\n"

    .globl	sse_compare_codes               # @sse_compare_codes
sse_compare_codes:
    .asciz	"comiss\000\000\000\000\000\000\000\000\000\000\000\004\004\004ucomiss\000\000\000\000\000\000\000\000\000\000\004\004\004comisd\000\000\000\000\000\000\000\000\000\000\000\005\005\004ucomisd\000\000\000\000\000\000\000\000\000\000\005\005\004"

    .globl	sse_flag_text                   # @sse_flag_text
sse_flag_text:
    .asciz	"    fcmpuno#s __asmx_sse_p, #b, #c\n    fcmpeq#s __asmx_sse_z, #b, #c\n    fcmplt#s __asmx_sse_c, #b, #c\n    or __asmx_sse_z, __asmx_sse_z, __asmx_sse_p\n    or __asmx_sse_c, __asmx_sse_c, __asmx_sse_p\n    or __asmx_sse_b, __asmx_sse_z, __asmx_sse_c\n"

    .globl	sse_branch_codes                # @sse_branch_codes
sse_branch_codes:
    .asciz	"je\000\000\000\000jz\000\000\000\000jle\000\000\000jng\000\000\000jne\000\000\001jnz\000\000\001jg\000\000\000\001jnle\000\001jb\000\000\000\002jnae\000\002jc\000\000\000\002jae\000\000\003jnb\000\000\003jnc\000\000\003jbe\000\000\004jna\000\000\004ja\000\000\000\005jnbe\000\005jp\000\000\000\006jpe\000\000\006jnp\000\000\007jpo\000\000\007js\000\000\000\bjo\000\000\000\bjl\000\000\000\bjnge\000\bjns\000\000\tjno\000\000\tjge\000\000\tjnl\000\000\t"

    .globl	sse_branch_inputs               # @sse_branch_inputs
sse_branch_inputs:
    .asciz	"__asmx_sse_z\000\000\000\000__asmx_sse_c\000\000\000\000__asmx_sse_b\000\000\000\000__asmx_sse_p\000\000\000\0000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	sse_condition                   # @sse_condition
sse_condition:
    .asciz	"    xor _asmx_cond, #b, #0\n"

    .globl	sse_register_roots              # @sse_register_roots
sse_register_roots:
    .asciz	"xmm0\000\000xmm1\000\000xmm2\000\000xmm3\000\000xmm4\000\000xmm5\000\000xmm6\000\000xmm7\000\000xmm8\000\000xmm9\000\000xmm10\000xmm11\000xmm12\000xmm13\000xmm14\000xmm15"

