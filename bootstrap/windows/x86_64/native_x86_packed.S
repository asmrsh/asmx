    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	packed_operand;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	packed_operand                  # -- Begin function packed_operand
    .p2align	4
packed_operand:                         # @packed_operand
.seh_proc packed_operand
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpb	$37, (%rcx)
    jne	.LBB0_5
# %bb.1:                                # %next.7
    movzbl	1(%rcx), %esi
    addq	$-120, %rsi
    cmpq	$1, %rsi
    ja	.LBB0_5
# %bb.2:                                # %next.15
    movzwl	2(%rcx), %eax
    cmpl	$28013, %eax                    # imm = 0x6D6D
    jne	.LBB0_5
# %bb.3:                                # %next.21
    movzbl	4(%rcx), %eax
    addb	$-58, %al
    cmpb	$-10, %al
    jb	.LBB0_5
# %bb.4:                                # %next.31
    addq	$4, %rcx
    movq	%rdx, %rdi
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_5
# %bb.7:                                # %next.38
    movq	(%rdi), %rcx
    movb	%sil, 64(%rdi)
    callq	asmx_x86_packed_name
    jmp	.LBB0_6
.LBB0_5:
    xorl	%eax, %eax
.LBB0_6:                                # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	packed_copy;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
packed_copy:                            # @packed_copy
.seh_proc packed_copy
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
    subq	$48, %rsp
    .seh_stackalloc 48
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %rax
    xorl	%ecx, %ecx
    cmpq	$0, 128(%rsp)
    setne	%cl
    leaq	2(,%rcx,2), %r14
    movd	%esi, %xmm6
    movq	%r8, %xmm0
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI1_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movd	%r9d, %xmm1
    movq	%r9, %xmm2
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
    punpcklqdq	%xmm1, %xmm6            # xmm6 = xmm6[0],xmm1[0]
    testq	%r9, %r9
    leaq	packed_zero_word(%rip), %rcx
    leaq	packed_copy_word(%rip), %rbx
    cmoveq	%rcx, %rbx
    xorl	%r15d, %r15d
    .p2align	4
.LBB1_1:                                # %next.61
                                        # =>This Inner Loop Header: Depth=1
    movzbl	%r15b, %ecx
    movq	%rcx, (%rdi)
    movdqu	%xmm6, 8(%rdi)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_render
    incq	%r15
    cmpq	%r15, %r14
    jne	.LBB1_1
# %bb.2:                                # %bb.complete
    movl	$1, %eax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	packed_access;
    .scl	2;
    .type	32;
    .endef
    .globl	packed_access                   # -- Begin function packed_access
    .p2align	4
packed_access:                          # @packed_access
.seh_proc packed_access
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$64, %rsp
    .seh_stackalloc 64
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%r8, %rdx
    movq	%r9, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB2_1
# %bb.3:                                # %next.104
    movq	120(%rsp), %rcx
    movq	112(%rsp), %rdx
    movq	16(%rsi), %r10
    movq	24(%rsi), %r11
    cmpq	$0, 128(%rsp)
    leaq	packed_vload(%rip), %r9
    leaq	packed_vstore(%rip), %r8
    cmoveq	%r9, %r8
    leaq	packed_shapes(%rip), %r9
    leaq	48(%r9,%rcx,8), %r9
    movq	%r11, %rcx
    cmoveq	%r10, %rcx
    cmoveq	%rdx, %r10
    cmoveq	%r11, %rdx
    movq	%rdx, 48(%rsp)
    movq	%rcx, 40(%rsp)
    movq	%r10, 32(%rsp)
    movq	$0, 56(%rsp)
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_expand_native_vector
    jmp	.LBB2_2
.LBB2_1:                                # %common.ret
    xorl	%eax, %eax
.LBB2_2:                                # %common.ret
    .seh_startepilogue
    addq	$64, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_packed;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_x86_packed           # -- Begin function asmx_lower_x86_packed
    .p2align	4
asmx_lower_x86_packed:                  # @asmx_lower_x86_packed
.seh_proc asmx_lower_x86_packed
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
    subq	$120, %rsp
    .seh_stackalloc 120
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %rbx
    leaq	packed_vzero(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB3_4
# %bb.1:                                # %bb.zero_all_upper
    cmpq	$1, %r14
    jne	.LBB3_6
# %bb.2:                                # %next.635.preheader
    xorl	%ecx, %ecx
    callq	asmx_x86_packed_name
    leaq	packed_zero_upper(%rip), %rbx
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$1, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$2, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$3, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$4, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$5, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$6, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$7, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$8, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$9, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$10, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$11, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$12, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$13, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$14, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rdi
    movl	$15, %ecx
    callq	asmx_x86_packed_name
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    movq	%rsi, %r8
    movq	%rax, %r9
.LBB3_3:                                # %common.ret
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB3_7
.LBB3_4:                                # %next.167
    cmpq	$4, %r14
    jb	.LBB3_6
# %bb.8:                                # %next.171
    movzbl	(%rbx), %ebp
    xorl	%ecx, %ecx
    cmpb	$118, %bpl
    sete	%cl
    addq	%rbx, %rcx
    leaq	packed_operations(%rip), %rdx
    movl	$10, %r8d
    callq	asmx_x86_find
    testq	%rax, %rax
    je	.LBB3_6
# %bb.9:                                # %next.187
    movzbl	8(%rax), %r13d
    testq	%r13, %r13
    je	.LBB3_13
# %bb.10:                               # %next.193
    cmpb	$118, %bpl
    sete	%cl
    cmpq	$9, %r13
    setne	%bl
    sete	%dl
    andb	%cl, %bl
    movl	%ebx, %ecx
    xorb	$1, %cl
    movzbl	%cl, %ecx
    leaq	(%r14,%rcx,2), %r12
    addq	$-6, %r12
    cmpq	$7, %r12
    ja	.LBB3_6
# %bb.19:                               # %next.209
    movq	16(%r15,%r12,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.20:                               # %next.226
    movb	%dl, 79(%rsp)                   # 1-byte Spill
    movzbl	9(%rax), %eax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    movq	-8(%r15,%r14,8), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    testq	%rax, %rax
    je	.LBB3_6
# %bb.21:                               # %next.240
    movzbl	64(%rsi), %ecx
    movzbl	%cl, %edx
    cmpb	$118, %bpl
    je	.LBB3_34
# %bb.22:                               # %next.240
    movl	%edx, %eax
    andl	$1, %eax
    jne	.LBB3_6
.LBB3_34:                               # %next.249
    leaq	8(%r15), %r8
    testq	%r12, %r12
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    je	.LBB3_50
# %bb.35:
    leaq	packed_memory_input(%rip), %r9
.LBB3_36:                               # %bb.second_operand
    cmpl	$9, %r13d
    movq	96(%rsp), %rax                  # 8-byte Reload
    cmoveq	%r9, %rax
    testb	%bl, %bl
    je	.LBB3_40
# %bb.37:                               # %next.274
    movq	-16(%r15,%r14,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_6
# %bb.38:                               # %next.287
    movl	%ecx, %ebx
    movq	%r9, 112(%rsp)                  # 8-byte Spill
    movq	%r8, 88(%rsp)                   # 8-byte Spill
    movq	-24(%r15,%r14,8), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    testq	%rax, %rax
    je	.LBB3_6
# %bb.39:                               # %next.299
    cmpb	%bl, 64(%rsi)
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	88(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %r9                  # 8-byte Reload
    jne	.LBB3_6
.LBB3_40:                               # %bb.arithmetic
    cmpl	$5, %r13d
    jne	.LBB3_57
# %bb.41:                               # %bb.arithmetic
    cmpq	%r9, %rax
    jne	.LBB3_57
# %bb.42:                               # %bb.zero_vector
    movq	%rdx, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	96(%rsp), %r13                  # 8-byte Reload
    movq	%r13, %r8
    xorl	%r9d, %r9d
    jmp	.LBB3_43
.LBB3_13:                               # %bb.move
    cmpq	$4, %r14
    jne	.LBB3_24
# %bb.14:                               # %bb.move_register
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_6
# %bb.15:                               # %next.544
    movq	8(%r15), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    testq	%rax, %rax
    je	.LBB3_6
# %bb.16:                               # %next.553
    movq	%rax, %r14
    movzbl	64(%rsi), %ebx
    movq	24(%r15), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    movq	%rax, %r13
    xorl	%eax, %eax
    testq	%r13, %r13
    je	.LBB3_7
# %bb.17:                               # %next.564
    movzbl	%bl, %r8d
    cmpb	%r8b, 64(%rsi)
    setne	%cl
    movl	%r8d, %edx
    andl	$1, %edx
    cmpb	$118, %bpl
    cmovel	%eax, %edx
    orb	%cl, %dl
    jne	.LBB3_7
# %bb.18:                               # %next.579
    movl	$2, %r9d
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r8, %rbx
    movq	%r14, %r8
    callq	asmx_x86_sync_low
    movq	%rbx, 80(%rsp)                  # 8-byte Spill
    movq	%rbx, 32(%rsp)
    movq	%rax, %rcx
    movq	%rsi, %rdx
    movq	%r13, %r8
    movq	%r14, %r9
.LBB3_43:                               # %bb.updated
    callq	packed_copy
    jmp	.LBB3_70
.LBB3_24:                               # %next.438
    leaq	-12(%r14), %rax
    cmpq	$-6, %rax
    jb	.LBB3_6
# %bb.28:                               # %next.444
    movq	8(%r15), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    testq	%rax, %rax
    je	.LBB3_45
# %bb.29:                               # %bb.store
    movq	16(%r15), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.30:                               # %bb.memory.thread
    movzbl	64(%rsi), %edx
    cmpb	$118, %bpl
    je	.LBB3_54
# %bb.31:                               # %bb.memory.thread
    movl	%edx, %ecx
    andl	$1, %ecx
    jne	.LBB3_6
.LBB3_54:                               # %next.509
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    addq	$24, %r15
    addq	$-3, %r14
    movl	$2, %r9d
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%rax, %r8
    movq	%rax, %r13
    callq	asmx_x86_sync_low
    movq	%rax, %rcx
    movl	$1, %eax
    movq	%r13, %rbx
    movq	%r15, %r12
.LBB3_55:                               # %bb.transferred
    movq	%rax, 48(%rsp)
    movq	80(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	%r13, 32(%rsp)
    movq	%rsi, %rdx
    movq	%r12, %r8
    movq	%r14, %r9
    callq	packed_access
    movq	%rax, %rcx
    xorl	%eax, %eax
    testq	%rcx, %rcx
    setne	%al
    testq	%rbx, %rbx
    jne	.LBB3_7
# %bb.56:                               # %bb.transferred
    testq	%rcx, %rcx
    jne	.LBB3_70
    jmp	.LBB3_7
.LBB3_45:                               # %next.453
    leaq	8(%r15), %r12
    movq	-24(%r12,%r14,8), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_6
# %bb.46:                               # %next.468
    movq	%rax, %rbx
    movq	-8(%r15,%r14,8), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    testq	%rax, %rax
    je	.LBB3_6
# %bb.47:                               # %bb.memory
    movq	%rax, %r13
    addq	$-3, %r14
    movzbl	64(%rsi), %ecx
    xorl	%eax, %eax
    cmpb	$118, %bpl
    movq	%rcx, 80(%rsp)                  # 8-byte Spill
    je	.LBB3_76
# %bb.48:                               # %bb.memory
    movl	%ecx, %edx
    movq	%rdi, %rcx
    andl	$1, %edx
    jne	.LBB3_7
    jmp	.LBB3_55
.LBB3_50:                               # %next.252
    movb	%cl, 88(%rsp)                   # 1-byte Spill
    movq	(%r8), %rcx
    movq	%rsi, %rdx
    callq	packed_operand
    testq	%rax, %rax
    je	.LBB3_6
# %bb.51:                               # %next.261
    movq	%rax, %r9
    movzbl	88(%rsp), %ecx                  # 1-byte Folded Reload
    cmpb	%cl, 64(%rsi)
    movq	80(%rsp), %rdx                  # 8-byte Reload
    leaq	8(%r15), %r8
    jne	.LBB3_6
    jmp	.LBB3_36
.LBB3_57:                               # %next.316
    cmpq	$6, %r13
    sete	%r10b
    cmpq	$15, %r13
    sete	%cl
    orb	%r10b, %cl
    movq	%rax, %r14
    cmovneq	%r9, %r14
    movq	%r9, %r15
    cmovneq	%rax, %r15
    testq	%r12, %r12
    je	.LBB3_66
# %bb.58:                               # %next.351
    incq	%r12
    movq	%rdx, 40(%rsp)
    movq	%r9, 32(%rsp)
    movq	$0, 48(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r12, %r9
    callq	packed_access
    testq	%rax, %rax
    je	.LBB3_6
# %bb.59:                               # %next.369
    movq	%rdi, %rcx
    callq	strlen
    addq	%rdi, %rax
    cmpl	$9, %r13d
    movq	104(%rsp), %rbx                 # 8-byte Reload
    je	.LBB3_69
# %bb.60:                               # %next.377
    cmpq	$6, %r13
    je	.LBB3_67
# %bb.61:                               # %next.377
    cmpl	$15, %r13d
    je	.LBB3_67
# %bb.62:                               # %next.379
    movl	$2, %r9d
    movq	%rax, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    jmp	.LBB3_68
.LBB3_66:                               # %bb.join_first
    movq	%r9, %rbx
    movl	$2, %r9d
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r14, %r8
    movq	%rax, %r12
    callq	asmx_x86_sync_low
    cmpq	%rbx, %r12
    movq	104(%rsp), %rbx                 # 8-byte Reload
    je	.LBB3_69
.LBB3_67:                               # %bb.join_second
    movl	$2, %r9d
    movq	%rax, %rcx
    movq	%rsi, %rdx
    movq	%r15, %r8
.LBB3_68:                               # %bb.expanded
    callq	asmx_x86_sync_low
.LBB3_69:                               # %bb.expanded
    xorl	%r10d, %r10d
    movzbl	79(%rsp), %ecx                  # 1-byte Folded Reload
    movb	%cl, %r10b
    shll	$4, %ebx
    leaq	packed_shapes(%rip), %rcx
    addq	%rbx, %rcx
    leaq	(,%r13,2), %rdx
    addq	%r13, %rdx
    leaq	packed_portable(%rip), %r8
    leaq	(%r8,%rdx,4), %r8
    movq	80(%rsp), %rdx                  # 8-byte Reload
    leaq	(%rcx,%rdx,8), %r9
    movq	%r10, 56(%rsp)
    movq	%r15, 48(%rsp)
    movq	%r14, 40(%rsp)
    movq	96(%rsp), %r13                  # 8-byte Reload
    movq	%r13, 32(%rsp)
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_expand_native_vector
    testq	%rax, %rax
    je	.LBB3_6
.LBB3_70:                               # %bb.updated
    movq	%rdi, %rcx
    callq	strlen
    addq	%rax, %rdi
    movl	$3, %r9d
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	%r13, %r8
    callq	asmx_x86_sync_low
    movq	%rax, %rcx
    movl	$1, %eax
    cmpb	$118, %bpl
    jne	.LBB3_7
# %bb.71:                               # %bb.updated
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    jne	.LBB3_7
# %bb.72:                               # %next.616
    leaq	packed_zero_upper(%rip), %rdx
    movq	%rsi, %r8
    movq	%r13, %r9
    jmp	.LBB3_3
.LBB3_6:
    xorl	%eax, %eax
.LBB3_7:                                # %common.ret
    .seh_startepilogue
    addq	$120, %rsp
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
.LBB3_76:
    movq	%rdi, %rcx
    jmp	.LBB3_55
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	packed_operations               # @packed_operations
packed_operations:
    .asciz	"movdqa\000\000\000\003movdqu\000\000\000\003movaps\000\000\000\003movups\000\000\000\003movapd\000\000\000\003movupd\000\000\000\003paddb\000\000\000\001\000paddw\000\000\000\001\001paddd\000\000\000\001\002paddq\000\000\000\001\003psubb\000\000\000\002\000psubw\000\000\000\002\001psubd\000\000\000\002\002psubq\000\000\000\002\003pand\000\000\000\000\003\003por\000\000\000\000\000\004\003pxor\000\000\000\000\005\003pandn\000\000\000\006\003andps\000\000\000\003\003orps\000\000\000\000\004\003xorps\000\000\000\005\003andnps\000\000\006\003andpd\000\000\000\003\003orpd\000\000\000\000\004\003xorpd\000\000\000\005\003andnpd\000\000\006\003addps\000\000\000\001\004addpd\000\000\000\001\005subps\000\000\000\002\004subpd\000\000\000\002\005mulps\000\000\000\007\004mulpd\000\000\000\007\005divps\000\000\000\b\004divpd\000\000\000\b\005sqrtps\000\000\t\004sqrtpd\000\000\t\005paddusb\000\n\000paddusw\000\n\001psubusb\000\013\000psubusw\000\013\001paddsb\000\000\f\000paddsw\000\000\f\001psubsb\000\000\r\000psubsw\000\000\r\001pcmpeqb\000\016\000pcmpeqw\000\016\001pcmpeqd\000\016\002pcmpeqq\000\016\003pcmpgtb\000\017\000pcmpgtw\000\017\001pcmpgtd\000\017\002pcmpgtq\000\017\003pmullw\000\000\007\001pmulld\000\000\007\002"

    .globl	packed_portable                 # @packed_portable
packed_portable:
    .asciz	"vmov\000\000\000\000\000\000\000\000vadd\000\000\000\000\000\000\000\000vsub\000\000\000\000\000\000\000\000vand\000\000\000\000\000\000\000\000vor\000\000\000\000\000\000\000\000\000vxor\000\000\000\000\000\000\000\000vandn\000\000\000\000\000\000\000vmul\000\000\000\000\000\000\000\000vdiv\000\000\000\000\000\000\000\000vsqrt\000\000\000\000\000\000\000vuadd_sat\000\000\000vusub_sat\000\000\000vsadd_sat\000\000\000vssub_sat\000\000\000vcmpeq\000\000\000\000\000\000vcmplt\000\000\000\000\000"

    .globl	packed_shapes                   # @packed_shapes
packed_shapes:
    .asciz	"i8x16\000\000\000i8x32\000\000\000i16x8\000\000\000i16x16\000\000i32x4\000\000\000i32x8\000\000\000i64x2\000\000\000i64x4\000\000\000f32x4\000\000\000f32x8\000\000\000f64x2\000\000\000f64x4\000\000"

    .globl	packed_vzero                    # @packed_vzero
packed_vzero:
    .asciz	"vzeroupper"

    .globl	packed_vload                    # @packed_vload
packed_vload:
    .asciz	"vload"

    .globl	packed_vstore                   # @packed_vstore
packed_vstore:
    .asciz	"vstore"

    .globl	packed_memory_input             # @packed_memory_input
packed_memory_input:
    .asciz	"sse_packed_mem"

    .globl	packed_copy_word                # @packed_copy_word
packed_copy_word:
    .asciz	"    mov __asmx_v_#b_#0, __asmx_v_#c_#0\n"

    .globl	packed_zero_word                # @packed_zero_word
packed_zero_word:
    .asciz	"    mov __asmx_v_#s_#0, 0\n"

    .globl	packed_zero_upper               # @packed_zero_upper
packed_zero_upper:
    .asciz	"    mov __asmx_v_#s_2, 0\n    mov __asmx_v_#s_3, 0\n"

