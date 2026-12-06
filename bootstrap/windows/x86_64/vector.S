    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_vector_table;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	asmx_vector_table               # -- Begin function asmx_vector_table
    .p2align	4
asmx_vector_table:                      # @asmx_vector_table
.seh_proc asmx_vector_table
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
    cmpb	$0, (%rcx)
    je	.LBB0_4
# %bb.1:                                # %next.6.preheader
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %rsi
    .p2align	4
.LBB0_2:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%rsi, %rcx
    movq	%rbx, %rdx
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
    .def	asmx_vector_short;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_vector_short               # -- Begin function asmx_vector_short
    .p2align	4
asmx_vector_short:                      # @asmx_vector_short
# %bb.0:                                # %entry
    movl	$96, %edx
    movl	$1, %eax
    cmpb	$0, (%rcx)
    je	.LBB1_4
    .p2align	4
.LBB1_2:                                # %next.25
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB1_3
# %bb.5:                                # %bb.next.1
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB1_4
# %bb.6:                                # %next.25.1
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB1_4
# %bb.7:                                # %next.25.2
                                        #   in Loop: Header=BB1_2 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB1_4
# %bb.8:                                # %next.25.3
                                        #   in Loop: Header=BB1_2 Depth=1
    addq	$4, %rcx
    addq	$-4, %rdx
    cmpb	$0, (%rcx)
    jne	.LBB1_2
.LBB1_4:                                # %common.ret
    retq
.LBB1_3:
    xorl	%eax, %eax
    retq
                                        # -- End function
    .def	asmx_expand_native_vector;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_expand_native_vector:              # @asmx_expand_native_vector
.seh_proc asmx_expand_native_vector
# %bb.0:                                # %entry
    pushq	%r14
    .seh_pushreg %r14
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$56, %rsp
    .seh_stackalloc 56
    movaps	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%rdx, %rsi
    movq	%rcx, %rbx
    leaq	80(%rdx), %rdi
    movd	%r8d, %xmm0
    movq	%r8, %xmm1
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
    movq	%xmm0, (%rdx)
    leaq	144(%rdx), %r14
    leaq	vector_native_token(%rip), %rdx
    movq	%r14, %rcx
    movq	%rsi, %r8
    callq	asmx_render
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
    movd	128(%rsp), %xmm1                # xmm1 = mem[0],zero,zero,zero
    movq	128(%rsp), %xmm2                # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 80(%rsi)
    leaq	vector_native_comma(%rip), %rax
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
    movd	136(%rsp), %xmm1                # xmm1 = mem[0],zero,zero,zero
    movq	136(%rsp), %xmm2                # xmm2 = mem[0],zero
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
    movdqu	%xmm2, 96(%rsi)
    movd	144(%rsp), %xmm1                # xmm1 = mem[0],zero,zero,zero
    movq	144(%rsp), %xmm2                # xmm2 = mem[0],zero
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
    movdqu	%xmm0, 112(%rsi)
    xorl	%eax, %eax
    cmpq	$0, 152(%rsp)
    sete	%al
    leaq	4(,%rax,2), %r9
    movq	%rbx, %rcx
    movq	%rsi, %rdx
    movq	%rdi, %r8
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    jmp	asmx_vector_expand              # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	asmx_vector_expand;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_vector_expand:                     # @asmx_vector_expand
.seh_proc asmx_vector_expand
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
    subq	$376, %rsp                      # imm = 0x178
    .seh_stackalloc 376
    movdqa	%xmm14, 352(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm14, 352
    movdqa	%xmm13, 336(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm13, 336
    movdqa	%xmm12, 320(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm12, 320
    movdqa	%xmm11, 304(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 304
    movdqa	%xmm10, 288(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 288
    movdqa	%xmm9, 272(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 272
    movdqa	%xmm8, 256(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 256
    movapd	%xmm7, 240(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 240
    movdqa	%xmm6, 224(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 224
    .seh_endprologue
    movq	(%r8), %r15
    cmpb	$118, (%r15)
    jne	.LBB3_3
# %bb.1:                                # %next.102
    movq	%r9, %r14
    cmpq	$4, %r9
    jae	.LBB3_5
.LBB3_3:
    xorl	%eax, %eax
.LBB3_4:                                # %common.ret
    movaps	224(%rsp), %xmm6                # 16-byte Reload
    movaps	240(%rsp), %xmm7                # 16-byte Reload
    movaps	256(%rsp), %xmm8                # 16-byte Reload
    movaps	272(%rsp), %xmm9                # 16-byte Reload
    movaps	288(%rsp), %xmm10               # 16-byte Reload
    movaps	304(%rsp), %xmm11               # 16-byte Reload
    movaps	320(%rsp), %xmm12               # 16-byte Reload
    movaps	336(%rsp), %xmm13               # 16-byte Reload
    movaps	352(%rsp), %xmm14               # 16-byte Reload
    .seh_startepilogue
    addq	$376, %rsp                      # imm = 0x178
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
.LBB3_5:                                # %next.117.preheader
    movq	8(%r8), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    leaq	1(%r15), %rbx
    xorl	%edi, %edi
    movq	%rdx, 40(%rsp)                  # 8-byte Spill
    .p2align	4
.LBB3_6:                                # %next.117
                                        # =>This Inner Loop Header: Depth=1
    movzbl	(%rbx), %esi
    testb	%sil, %sil
    je	.LBB3_12
# %bb.7:                                # %next.113
                                        #   in Loop: Header=BB3_6 Depth=1
    movq	%rbx, %rax
    incq	%rbx
    cmpb	$46, %sil
    jne	.LBB3_6
# %bb.8:                                # %bb.get_shape
    movq	%r8, %rbp
    movq	%rcx, %r12
    movb	$0, (%rax)
    leaq	vector_shapes+8(%rip), %r13
    .p2align	4
.LBB3_9:                                # %next.6.i
                                        # =>This Inner Loop Header: Depth=1
    leaq	-8(%r13), %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_20
# %bb.10:                               # %next.13.i
                                        #   in Loop: Header=BB3_9 Depth=1
    cmpb	$0, 4(%r13)
    leaq	12(%r13), %r13
    jne	.LBB3_9
    jmp	.LBB3_3
.LBB3_12:
    movq	%r8, %rbp
    movq	%rcx, %r12
    movl	$2, %ebx
    movq	$0, 80(%rsp)                    # 8-byte Folded Spill
    movq	$0, 56(%rsp)                    # 8-byte Folded Spill
    movq	$0, 48(%rsp)                    # 8-byte Folded Spill
.LBB3_13:                               # %bb.get_operation
    leaq	vector_operations(%rip), %r13
    .p2align	4
.LBB3_14:                               # %next.6.i465
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_16
# %bb.15:                               # %next.13.i470
                                        #   in Loop: Header=BB3_14 Depth=1
    cmpb	$0, 48(%r13)
    leaq	48(%r13), %r13
    jne	.LBB3_14
    jmp	.LBB3_17
.LBB3_16:                               # %asmx_vector_table.exit476
    testq	%r13, %r13
    jne	.LBB3_28
.LBB3_17:                               # %next.6.i477.preheader
    leaq	vector_extended(%rip), %r13
    .p2align	4
.LBB3_18:                               # %next.6.i477
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_22
# %bb.19:                               # %next.13.i482
                                        #   in Loop: Header=BB3_18 Depth=1
    cmpb	$0, 48(%r13)
    leaq	48(%r13), %r13
    jne	.LBB3_18
    jmp	.LBB3_23
.LBB3_20:                               # %asmx_vector_table.exit
    cmpq	$8, %r13
    je	.LBB3_3
# %bb.76:                               # %next.132
    movzbl	(%r13), %eax
    movzbl	1(%r13), %ebx
    xorl	%edi, %edi
    cmpb	$102, 2(%r13)
    sete	%dil
    movq	%rbx, 56(%rsp)                  # 8-byte Spill
                                        # kill: def $ebx killed $ebx killed $rbx def $rbx
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    imull	%eax, %ebx
    shrl	$6, %ebx
    movq	%rbx, 80(%rsp)                  # 8-byte Spill
    jmp	.LBB3_13
.LBB3_22:                               # %asmx_vector_table.exit488
    testq	%r13, %r13
    jne	.LBB3_28
.LBB3_23:                               # %next.6.i489.preheader
    leaq	vector_arithmetic(%rip), %r13
    .p2align	4
.LBB3_24:                               # %next.6.i489
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB3_27
# %bb.25:                               # %next.13.i494
                                        #   in Loop: Header=BB3_24 Depth=1
    cmpb	$0, 48(%r13)
    leaq	48(%r13), %r13
    jne	.LBB3_24
    jmp	.LBB3_3
.LBB3_27:                               # %asmx_vector_table.exit500
    testq	%r13, %r13
    je	.LBB3_3
.LBB3_28:                               # %bb.classify
    movzbl	44(%r13), %r15d
    cmpl	$108, %r15d
    je	.LBB3_30
# %bb.29:                               # %bb.classify
    cmpl	$115, %r15d
    jne	.LBB3_56
.LBB3_30:                               # %bb.memory
    cmpq	$6, %r14
    jne	.LBB3_3
# %bb.31:                               # %next.1019
    movq	16(%rbp), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.32:                               # %next.1027
    movq	32(%rbp), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.33:                               # %next.1035
    cmpb	$108, %r15b
    movq	24(%rbp), %rax
    movq	40(%rbp), %r14
    movq	%rax, %rsi
    cmoveq	%r14, %rsi
    movq	88(%rsp), %rdi                  # 8-byte Reload
    cmoveq	%rdi, %r14
    cmoveq	%rax, %rdi
    movq	%r14, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.34:                               # %bb.next.i562.preheader
    movl	$96, %edx
    xorl	%eax, %eax
    movq	%r14, %r9
    movq	40(%rsp), %r8                   # 8-byte Reload
    cmpb	$0, (%r9)
    je	.LBB3_40
.LBB3_35:                               # %next.25.i569
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB3_4
# %bb.36:                               # %bb.next.i562.1
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 1(%r9)
    je	.LBB3_40
# %bb.37:                               # %next.25.i569.1
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 2(%r9)
    je	.LBB3_40
# %bb.38:                               # %next.25.i569.2
                                        #   in Loop: Header=BB3_35 Depth=1
    cmpb	$0, 3(%r9)
    je	.LBB3_40
# %bb.39:                               # %next.25.i569.3
                                        #   in Loop: Header=BB3_35 Depth=1
    addq	$4, %r9
    addq	$-4, %rdx
    cmpb	$0, (%r9)
    jne	.LBB3_35
.LBB3_40:                               # %bb.next.i574.preheader
    movl	$96, %edx
    xorl	%eax, %eax
    movq	%rdi, %r9
    cmpb	$0, (%r9)
    je	.LBB3_46
.LBB3_41:                               # %next.25.i581
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB3_4
# %bb.42:                               # %bb.next.i574.1
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 1(%r9)
    je	.LBB3_46
# %bb.43:                               # %next.25.i581.1
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 2(%r9)
    je	.LBB3_46
# %bb.44:                               # %next.25.i581.2
                                        #   in Loop: Header=BB3_41 Depth=1
    cmpb	$0, 3(%r9)
    je	.LBB3_46
# %bb.45:                               # %next.25.i581.3
                                        #   in Loop: Header=BB3_41 Depth=1
    addq	$4, %r9
    addq	$-4, %rdx
    cmpb	$0, (%r9)
    jne	.LBB3_41
.LBB3_46:                               # %bb.next.i586.preheader
    movl	$96, %edx
    xorl	%eax, %eax
    movq	%rsi, %r9
    cmpb	$0, (%r9)
    je	.LBB3_52
.LBB3_47:                               # %next.25.i593
                                        # =>This Inner Loop Header: Depth=1
    testq	%rdx, %rdx
    je	.LBB3_4
# %bb.48:                               # %bb.next.i586.1
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 1(%r9)
    je	.LBB3_52
# %bb.49:                               # %next.25.i593.1
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 2(%r9)
    je	.LBB3_52
# %bb.50:                               # %next.25.i593.2
                                        #   in Loop: Header=BB3_47 Depth=1
    cmpb	$0, 3(%r9)
    je	.LBB3_52
# %bb.51:                               # %next.25.i593.3
                                        #   in Loop: Header=BB3_47 Depth=1
    addq	$4, %r9
    addq	$-4, %rdx
    cmpb	$0, (%r9)
    jne	.LBB3_47
.LBB3_52:                               # %next.1067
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
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%esi, %xmm1
    movq	%rsi, %xmm2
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
    movdqu	%xmm0, (%r8)
    leaq	vector_pointer(%rip), %rdx
    movq	%r12, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$108, %r15b
    leaq	vector_load(%rip), %rcx
    leaq	vector_store(%rip), %rdi
    cmoveq	%rcx, %rdi
    testq	%rbx, %rbx
    je	.LBB3_186
# %bb.53:                               # %next.1095.lr.ph
    movd	%r14d, %xmm7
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
    punpckldq	%xmm3, %xmm7            # xmm7 = xmm7[0],xmm3[0],xmm7[1],xmm3[1]
    xorl	%esi, %esi
    xorl	%r12d, %r12d
.LBB3_54:                               # %next.1095
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%r12w, %ecx
    movd	%ecx, %xmm0
    movdqa	%xmm7, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm1, (%r8)
    movzbl	%sil, %esi
    movl	%r12d, %ecx
    andl	$8160, %ecx                     # imm = 0x1FE0
    leal	(%rsi,%rcx,8), %ecx
    movq	%rcx, 16(%r8)
    movq	%rax, %rcx
    movq	%rdi, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    incq	%r12
    addb	$8, %sil
    cmpq	%r12, %rbx
    jne	.LBB3_54
    jmp	.LBB3_182
.LBB3_56:                               # %next.182
    testb	%sil, %sil
    je	.LBB3_3
# %bb.57:                               # %next.184
    movq	88(%rsp), %rsi                  # 8-byte Reload
    movq	%rsi, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.58:                               # %bb.next.i.preheader
    movl	$96, %ecx
    xorl	%eax, %eax
    movq	%rbp, %rbx
    movq	48(%rsp), %rbp                  # 8-byte Reload
    cmpb	$0, (%rsi)
    je	.LBB3_64
.LBB3_59:                               # %next.25.i
                                        # =>This Inner Loop Header: Depth=1
    testq	%rcx, %rcx
    je	.LBB3_4
# %bb.60:                               # %bb.next.i.1
                                        #   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 1(%rsi)
    je	.LBB3_64
# %bb.61:                               # %next.25.i.1
                                        #   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 2(%rsi)
    je	.LBB3_64
# %bb.62:                               # %next.25.i.2
                                        #   in Loop: Header=BB3_59 Depth=1
    cmpb	$0, 3(%rsi)
    je	.LBB3_64
# %bb.63:                               # %next.25.i.3
                                        #   in Loop: Header=BB3_59 Depth=1
    addq	$4, %rsi
    addq	$-4, %rcx
    cmpb	$0, (%rsi)
    jne	.LBB3_59
.LBB3_64:                               # %next.194
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.65:                               # %next.202
    movq	24(%rbx), %rsi
    movl	$96, %ecx
    xorl	%eax, %eax
    movq	%rsi, %rdx
    cmpb	$0, (%rdx)
    je	.LBB3_71
.LBB3_66:                               # %next.25.i509
                                        # =>This Inner Loop Header: Depth=1
    testq	%rcx, %rcx
    je	.LBB3_4
# %bb.67:                               # %bb.next.i502.1
                                        #   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 1(%rdx)
    je	.LBB3_71
# %bb.68:                               # %next.25.i509.1
                                        #   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 2(%rdx)
    je	.LBB3_71
# %bb.69:                               # %next.25.i509.2
                                        #   in Loop: Header=BB3_66 Depth=1
    cmpb	$0, 3(%rdx)
    je	.LBB3_71
# %bb.70:                               # %next.25.i509.3
                                        #   in Loop: Header=BB3_66 Depth=1
    addq	$4, %rdx
    addq	$-4, %rcx
    cmpb	$0, (%rdx)
    jne	.LBB3_66
.LBB3_71:                               # %next.209
    cmpb	$112, %r15b
    jne	.LBB3_84
# %bb.72:                               # %bb.splat
    xorl	%eax, %eax
    movl	$0, %r9d
    movl	$0, %r8d
    movl	$0, %r13d
    movl	$0, %ecx
    movq	%rcx, 72(%rsp)                  # 8-byte Spill
    cmpq	$4, %r14
    jne	.LBB3_4
.LBB3_73:                               # %bb.initialize
    movq	%r9, 96(%rsp)                   # 8-byte Spill
    movq	%r8, 104(%rsp)                  # 8-byte Spill
    movq	%rsi, 120(%rsp)                 # 8-byte Spill
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movq	$-1, %rax
    movq	$-1, %rsi
    movl	%ebp, %ecx
    shlq	%cl, %rsi
    cmpq	$64, %rbp
    notq	%rsi
    cmoveq	%rax, %rsi
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_92
# %bb.74:                               # %next.566.lr.ph
    xorl	%ebp, %ebp
    leaq	vector_init(%rip), %r14
    movq	%r12, %rax
    movq	80(%rsp), %r12                  # 8-byte Reload
.LBB3_75:                               # %next.566
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%bp, %ecx
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%rcx, (%r8)
    movq	%rax, %rcx
    movq	%r14, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    incq	%rbp
    cmpq	%rbp, %r12
    jne	.LBB3_75
    jmp	.LBB3_93
.LBB3_84:                               # %next.213
    movq	%rsi, %rcx
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.85:                               # %next.218
    cmpb	$117, %r15b
    jne	.LBB3_90
# %bb.86:                               # %bb.unary_shape
    xorl	%eax, %eax
    movl	$0, %r9d
    movl	$0, %r8d
    movl	$0, %ecx
    movq	%rcx, 72(%rsp)                  # 8-byte Spill
    cmpq	$4, %r14
    jne	.LBB3_4
.LBB3_87:                               # %bb.find_operation
    cmpl	$32, %ebp
    movl	$20, %ecx
    movl	$32, %edx
    cmoveq	%rcx, %rdx
    testq	%rdi, %rdi
    movl	$12, %ecx
    cmovneq	%rdx, %rcx
    cmpb	$0, (%r13,%rcx)
    je	.LBB3_3
# %bb.88:
    addq	%rcx, %r13
    jmp	.LBB3_73
.LBB3_90:                               # %next.222
    cmpq	$6, %r14
    jb	.LBB3_3
# %bb.133:                              # %next.226
    movq	%rbx, %rax
    movq	32(%rbx), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB3_3
# %bb.134:                              # %next.234
    movq	40(%rax), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movzbl	%r15b, %eax
    leal	-101(%rax), %ecx
    cmpl	$4, %ecx
    ja	.LBB3_187
# %bb.135:                              # %next.234
    leaq	.LJTI3_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB3_136:                              # %bb.extract
    cmpq	$6, %r14
    jne	.LBB3_3
# %bb.137:                              # %next.376
    movq	%rsi, %rdi
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_3
# %bb.138:                              # %next.383
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	(%rax), %rax
    cmpq	56(%rsp), %rax                  # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.139:                              # %next.390
    movq	48(%rsp), %rsi                  # 8-byte Reload
    imull	%esi, %eax
    movl	%eax, %ecx
    shrl	$6, %ecx
    movq	88(%rsp), %rdx                  # 8-byte Reload
    movq	%rdx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 160(%rsp)
    movzwl	%dx, %edx
    movzbl	160(%rsp), %r8d
    shll	$16, %r8d
    orl	%edx, %r8d
    movl	168(%rsp), %edx
    shll	$24, %edx
    orl	%r8d, %edx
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
    movq	%rdi, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 176(%rsp)
    movzwl	%di, %edx
    movzbl	176(%rsp), %r8d
    shll	$16, %r8d
    orl	%edx, %r8d
    movl	184(%rsp), %edx
    shll	$24, %edx
    orl	%r8d, %edx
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
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm0, (%r8)
    movzwl	%cx, %ecx
    movd	%ecx, %xmm0
    andl	$63, %eax
    movd	%eax, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 16(%r8)
    leaq	vector_extract(%rip), %rdx
    movq	%r12, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$64, %rsi
    je	.LBB3_186
# %bb.140:                              # %next.422
    movq	$-1, %rdx
    movq	48(%rsp), %rcx                  # 8-byte Reload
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
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%xmm0, 8(%r8)
    leaq	vector_extract_mask(%rip), %rdx
    jmp	.LBB3_185
.LBB3_92:
    movq	%r12, %rax
.LBB3_93:                               # %bb.lane_loop.preheader
    movq	56(%rsp), %r8                   # 8-byte Reload
    testq	%r8, %r8
    je	.LBB3_178
# %bb.94:                               # %next.585.lr.ph
    movq	120(%rsp), %rcx                 # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 144(%rsp)
    movzwl	%cx, %ecx
    movzbl	144(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	152(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm6
    movdqa	%xmm1, %xmm2
    psrlq	$32, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$40, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm0
    andpd	%xmm7, %xmm3
    packuswb	%xmm0, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    movd	%esi, %xmm8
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
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm8            # xmm8 = xmm8[0],xmm3[0],xmm8[1],xmm3[1]
    movl	$64, %ecx
    movq	48(%rsp), %rbp                  # 8-byte Reload
    subq	%rbp, %rcx
    movd	%ecx, %xmm9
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
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm3
    packuswb	%xmm1, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    punpckldq	%xmm3, %xmm9            # xmm9 = xmm9[0],xmm3[0],xmm9[1],xmm3[1]
    movd	%r13d, %xmm10
    movq	%r13, %xmm0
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
    punpckldq	%xmm3, %xmm10           # xmm10 = xmm10[0],xmm3[0],xmm10[1],xmm3[1]
    movq	96(%rsp), %rcx                  # 8-byte Reload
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movd	%ecx, %xmm11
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm11           # xmm11 = xmm11[0],xmm4[0],xmm11[1],xmm4[1]
    cmpb	$113, %r15b
    setne	%cl
    testq	%rdi, %rdi
    setne	%dl
    orb	%cl, %dl
    movb	%dl, 71(%rsp)                   # 1-byte Spill
    movq	104(%rsp), %rcx                 # 8-byte Reload
    movd	%ecx, %xmm12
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm12           # xmm12 = xmm12[0],xmm4[0],xmm12[1],xmm4[1]
    leal	-1(%rbp), %ecx
    movl	$1, %edx
                                        # kill: def $cl killed $cl killed $ecx
    shlq	%cl, %rdx
    movd	%edx, %xmm13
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
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm13           # xmm13 = xmm13[0],xmm4[0],xmm13[1],xmm4[1]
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
    andpd	%xmm7, %xmm3
    andpd	%xmm7, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm13           # xmm13 = xmm13[0],xmm1[0]
    movq	%rbx, %rcx
    addq	$56, %rcx
    leal	(%r8,%r8), %edx
    movq	%rdx, 96(%rsp)                  # 8-byte Spill
    leaq	vector_pack(%rip), %r14
    movdqa	%xmm10, %xmm14
    punpcklqdq	%xmm0, %xmm14           # xmm14 = xmm14[0],xmm0[0]
    xorl	%r12d, %r12d
    xorl	%edi, %edi
    movq	%r8, %rsi
    jmp	.LBB3_98
.LBB3_95:                               # %bb.make_splat
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%xmm6, (%r8)
    movq	%rax, %rcx
    leaq	vector_broadcast(%rip), %rdx
.LBB3_96:                               # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB3_97:                               # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    movd	%ebx, %xmm0
    movdqa	%xmm8, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm1, (%r8)
    movzbl	%r13b, %ecx
    movl	%r12d, %edx
    shrl	$6, %edx
    andl	$65280, %edx                    # imm = 0xFF00
    orl	%ecx, %edx
    movq	%rdx, 16(%r8)
    movq	%rax, %rcx
    movq	%r14, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    incq	%rdi
    movq	104(%rsp), %rcx                 # 8-byte Reload
    addq	$16, %rcx
    addq	%rbp, %r12
    cmpq	%rdi, %rsi
    je	.LBB3_178
.LBB3_98:                               # %next.585
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %r13
    shrq	$6, %r13
    movl	%r12d, %ebx
    andl	$63, %ebx
    cmpb	$112, %r15b
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    je	.LBB3_95
# %bb.99:                               # %next.596
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpb	$104, %r15b
    movq	40(%rsp), %r8                   # 8-byte Reload
    jne	.LBB3_105
# %bb.100:                              # %bb.shuffle_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	-8(%rcx), %rdx
    cmpb	$44, (%rdx)
    jne	.LBB3_3
# %bb.101:                              # %next.888
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rax, %rsi
    movq	(%rcx), %rcx
    movq	%r8, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_3
# %bb.102:                              # %next.900
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	(%r14), %rdx
    cmpq	96(%rsp), %rdx                  # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.103:                              # %next.909
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rsi, %rcx
    movq	56(%rsp), %rsi                  # 8-byte Reload
    cmpq	%rsi, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    cmovbq	120(%rsp), %r8                  # 8-byte Folded Reload
    movq	%rsi, %rax
    movl	$0, %r9d
    cmovbq	%r9, %rax
    subl	%eax, %edx
    movl	%ebp, %eax
    imull	%edx, %eax
    movl	%eax, %edx
    shrl	$6, %edx
    movd	%r8d, %xmm0
    movq	%r8, %xmm1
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
    movzwl	%dx, %edx
    movd	%edx, %xmm1
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, (%r14)
    andl	$63, %eax
    movd	%eax, %xmm0
    punpcklqdq	%xmm8, %xmm0            # xmm0 = xmm0[0],xmm8[0]
    movdqu	%xmm0, 16(%r14)
    leaq	vector_left(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    leaq	vector_shuffle_value(%rip), %rdx
    movq	%r14, %r8
.LBB3_104:                              # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	vector_pack(%rip), %r14
    jmp	.LBB3_97
.LBB3_105:                              # %next.600
                                        #   in Loop: Header=BB3_98 Depth=1
    movzbl	%r13b, %ecx
    movl	%r12d, %edx
    shrl	$6, %edx
    andl	$65280, %edx                    # imm = 0xFF00
    orl	%ecx, %edx
    movd	%edx, %xmm0
    movdqa	%xmm6, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movdqu	%xmm1, (%r8)
    movd	%ebx, %xmm0
    punpcklqdq	%xmm8, %xmm0            # xmm0 = xmm0[0],xmm8[0]
    movdqu	%xmm0, 16(%r8)
    movq	%rax, %rcx
    leaq	vector_left(%rip), %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    movzbl	%r15b, %esi
    cmpl	$81, %esi
    jg	.LBB3_108
# %bb.106:                              # %next.600
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpl	$65, %esi
    movq	112(%rsp), %rcx                 # 8-byte Reload
    je	.LBB3_116
# %bb.107:                              # %next.600
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpl	$76, %esi
    movq	40(%rsp), %r8                   # 8-byte Reload
    je	.LBB3_111
    jmp	.LBB3_113
.LBB3_108:                              # %next.600
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpl	$82, %esi
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	112(%rsp), %rcx                 # 8-byte Reload
    je	.LBB3_111
# %bb.109:                              # %next.600
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpl	$117, %esi
    jne	.LBB3_113
# %bb.110:                              # %bb.unary_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%xmm10, (%r8)
    movq	%rax, %rcx
    leaq	vector_unary(%rip), %rdx
    jmp	.LBB3_115
.LBB3_111:                              # %next.783
                                        #   in Loop: Header=BB3_98 Depth=1
    testq	%rcx, %rcx
    je	.LBB3_117
# %bb.112:                              # %bb.zero_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rax, %rcx
    leaq	vector_zero_lane(%rip), %rdx
    jmp	.LBB3_115
.LBB3_113:                              # %next.639
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%xmm11, (%r8)
    movq	%rax, %rcx
    leaq	vector_right(%rip), %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpb	$110, %r15b
    jne	.LBB3_118
# %bb.114:                              # %next.697.thread
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rax, %rcx
    leaq	vector_invert_right(%rip), %rdx
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%xmm10, (%r14)
    movq	%rax, %rcx
    leaq	vector_binary(%rip), %rdx
    movq	%r14, %r8
    leaq	vector_pack(%rip), %r14
.LBB3_115:                              # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	56(%rsp), %rsi                  # 8-byte Reload
    jmp	.LBB3_97
.LBB3_116:                              # %bb.arithmetic_shift
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%xmm9, (%r14)
    movq	%rax, %rcx
    leaq	vector_extend_left(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r14, %r8
    leaq	vector_pack(%rip), %r14
.LBB3_117:                              # %bb.bounded_shift
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	56(%rsp), %rsi                  # 8-byte Reload
    movdqu	%xmm14, (%r8)
    movq	%rax, %rcx
    leaq	vector_shift(%rip), %rdx
    jmp	.LBB3_96
.LBB3_118:                              # %next.655
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpb	$0, 71(%rsp)                    # 1-byte Folded Reload
    je	.LBB3_121
# %bb.119:                              # %bb.binary_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    cmpb	$102, %r15b
    movq	40(%rsp), %r14                  # 8-byte Reload
    jne	.LBB3_123
# %bb.120:                              # %bb.fused_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%xmm12, (%r14)
    movq	%rax, %rcx
    leaq	vector_third(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%xmm10, (%r14)
    movq	%rax, %rcx
    leaq	vector_fma_lane(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB3_132
.LBB3_121:                              # %next.697.thread701
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%xmm9, (%r14)
    movq	%rax, %rcx
    leaq	vector_extend_left(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    leaq	vector_extend_right(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%xmm10, (%r14)
    movq	%rax, %rcx
    leaq	vector_binary(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB3_122:                              # %bb.compare_lane
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	56(%rsp), %rsi                  # 8-byte Reload
    movq	%rax, %rcx
    leaq	vector_mask_lane(%rip), %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
    jmp	.LBB3_104
.LBB3_123:                              # %next.697
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%xmm10, (%r14)
    movq	%rax, %rcx
    leaq	vector_binary(%rip), %rdx
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    addl	$-83, %esi
    cmpl	$30, %esi
    ja	.LBB3_131
# %bb.124:                              # %next.697
                                        #   in Loop: Header=BB3_98 Depth=1
    leaq	.LJTI3_1(%rip), %rdx
    movslq	(%rdx,%rsi,4), %rcx
    addq	%rdx, %rcx
    leaq	vector_sadd_delta(%rip), %rdx
    jmpq	*%rcx
.LBB3_125:                              #   in Loop: Header=BB3_98 Depth=1
    movq	48(%rsp), %rbp                  # 8-byte Reload
    jmp	.LBB3_122
.LBB3_126:                              # %bb.saturate_uadd
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	40(%rsp), %r8                   # 8-byte Reload
    movq	%xmm8, (%r8)
    movq	%rax, %rcx
    leaq	vector_uadd_sat(%rip), %rdx
    jmp	.LBB3_130
.LBB3_127:                              # %bb.saturate_ssub
                                        #   in Loop: Header=BB3_98 Depth=1
    leaq	vector_ssub_delta(%rip), %rdx
.LBB3_128:                              # %bb.saturate_signed
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rax, %rcx
    movq	40(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movdqu	%xmm13, (%r14)
    movq	%rax, %rcx
    leaq	vector_signed_sat(%rip), %rdx
    movq	%r14, %r8
    jmp	.LBB3_130
.LBB3_129:                              # %bb.saturate_usub
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	%rax, %rcx
    leaq	vector_usub_sat(%rip), %rdx
    movq	40(%rsp), %r8                   # 8-byte Reload
.LBB3_130:                              # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB3_131:                              #   in Loop: Header=BB3_98 Depth=1
    movq	48(%rsp), %rbp                  # 8-byte Reload
.LBB3_132:                              # %bb.pack
                                        #   in Loop: Header=BB3_98 Depth=1
    movq	56(%rsp), %rsi                  # 8-byte Reload
    leaq	vector_pack(%rip), %r14
    jmp	.LBB3_97
.LBB3_146:                              # %bb.shuffle
    movq	56(%rsp), %rax                  # 8-byte Reload
    leaq	6(,%rax,2), %rax
    cmpq	%rax, %r14
    jne	.LBB3_3
# %bb.147:                              # %next.362
    movq	72(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.148:                              # %bb.next.i538.preheader
    movl	$96, %eax
    movq	72(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_154
.LBB3_149:                              # %next.25.i545
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.150:                              # %bb.next.i538.1
                                        #   in Loop: Header=BB3_149 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_154
# %bb.151:                              # %next.25.i545.1
                                        #   in Loop: Header=BB3_149 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_154
# %bb.152:                              # %next.25.i545.2
                                        #   in Loop: Header=BB3_149 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_154
# %bb.153:                              # %next.25.i545.3
                                        #   in Loop: Header=BB3_149 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_149
.LBB3_154:
    xorl	%r9d, %r9d
    xorl	%r8d, %r8d
    xorl	%r13d, %r13d
    xorl	%eax, %eax
    movq	48(%rsp), %rbp                  # 8-byte Reload
    jmp	.LBB3_73
.LBB3_155:                              # %bb.fma_shape
    cmpq	$8, %r14
    jne	.LBB3_3
# %bb.156:                              # %next.278
    movq	48(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.157:                              # %next.286
    movq	56(%rbx), %rcx
    movq	%rcx, %r14
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.158:                              # %bb.next.i514.preheader
    movl	$96, %eax
    movq	%r14, %rcx
    cmpb	$0, (%rcx)
    je	.LBB3_200
.LBB3_159:                              # %next.25.i521
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.160:                              # %bb.next.i514.1
                                        #   in Loop: Header=BB3_159 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_200
# %bb.161:                              # %next.25.i521.1
                                        #   in Loop: Header=BB3_159 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_200
# %bb.162:                              # %next.25.i521.2
                                        #   in Loop: Header=BB3_159 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_200
# %bb.163:                              # %next.25.i521.3
                                        #   in Loop: Header=BB3_159 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_159
    jmp	.LBB3_200
.LBB3_164:                              # %bb.insert
    cmpq	$8, %r14
    jne	.LBB3_3
# %bb.165:                              # %bb.next.i550.preheader
    movl	$96, %eax
    movq	72(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_171
.LBB3_166:                              # %next.25.i557
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.167:                              # %bb.next.i550.1
                                        #   in Loop: Header=BB3_166 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_171
# %bb.168:                              # %next.25.i557.1
                                        #   in Loop: Header=BB3_166 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_171
# %bb.169:                              # %next.25.i557.2
                                        #   in Loop: Header=BB3_166 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_171
# %bb.170:                              # %next.25.i557.3
                                        #   in Loop: Header=BB3_166 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_166
.LBB3_171:                              # %next.447
    movq	48(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_3
# %bb.172:                              # %next.455
    movq	56(%rbx), %rcx
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_3
# %bb.173:                              # %next.464
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	(%rax), %r14
    cmpq	56(%rsp), %r14                  # 8-byte Folded Reload
    jae	.LBB3_3
# %bb.174:                              # %bb.insert_copy.preheader
    cmpq	$0, 80(%rsp)                    # 8-byte Folded Reload
    je	.LBB3_177
# %bb.175:                              # %next.476.lr.ph
    movq	%rsi, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 208(%rsp)
    movzwl	%si, %eax
    movzbl	208(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	216(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm6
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
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    xorl	%esi, %esi
    leaq	vector_insert_copy(%rip), %rdi
.LBB3_176:                              # %next.476
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%si, %eax
    movd	%eax, %xmm0
    movdqa	%xmm6, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm1, (%r8)
    movq	%r12, %rcx
    movq	%rdi, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %r12
    incq	%rsi
    cmpq	%rsi, 80(%rsp)                  # 8-byte Folded Reload
    jne	.LBB3_176
.LBB3_177:                              # %bb.insert_lane
    movq	$-1, %rax
    movq	$-1, %rsi
    movq	48(%rsp), %rcx                  # 8-byte Reload
    shlq	%cl, %rsi
    cmpq	$64, %rcx
    notq	%rsi
    cmoveq	%rax, %rsi
    imull	%ecx, %r14d
    movl	%r14d, %eax
    shrl	$6, %eax
    movq	%rsi, %rdx
    movl	%r14d, %ecx
    shlq	%cl, %rdx
    movzwl	%ax, %eax
    movd	%eax, %xmm6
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
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm2
    andpd	%xmm7, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movdqa	%xmm6, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	40(%rsp), %rbx                  # 8-byte Reload
    movdqu	%xmm1, (%rbx)
    leaq	vector_insert_clear(%rip), %rdx
    movq	%r12, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm0
    psrlq	$16, %xmm0
    movdqa	%xmm1, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movapd	%xmm3, 192(%rsp)
    movzwl	%cx, %ecx
    movzbl	192(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	200(%rsp), %ecx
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
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%esi, %xmm1
    movq	%rsi, %xmm2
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
    movdqu	%xmm0, (%rbx)
    andl	$63, %r14d
    movd	%r14d, %xmm0
    punpcklqdq	%xmm6, %xmm0            # xmm0 = xmm0[0],xmm6[0]
    movdqu	%xmm0, 16(%rbx)
    leaq	vector_insert_value(%rip), %rdx
    movq	%rax, %rcx
    movq	%rbx, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB3_178:                              # %bb.result_start
    movq	80(%rsp), %rdi                  # 8-byte Reload
    testq	%rdi, %rdi
    je	.LBB3_186
# %bb.179:                              # %next.998.lr.ph
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 128(%rsp)
    movzwl	%cx, %ecx
    movzbl	128(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	136(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm6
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
    punpckldq	%xmm3, %xmm6            # xmm6 = xmm6[0],xmm3[0],xmm6[1],xmm3[1]
    xorl	%esi, %esi
    leaq	vector_result(%rip), %rbx
.LBB3_180:                              # %next.998
                                        # =>This Inner Loop Header: Depth=1
    movzwl	%si, %ecx
    movd	%ecx, %xmm0
    movdqa	%xmm6, %xmm1
    punpcklqdq	%xmm0, %xmm1            # xmm1 = xmm1[0],xmm0[0]
    movq	40(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm1, (%r8)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    xorl	%r9d, %r9d
    callq	asmx_render
    incq	%rsi
    cmpq	%rsi, %rdi
    jne	.LBB3_180
# %bb.181:
    movq	88(%rsp), %r14                  # 8-byte Reload
    movq	%rdi, %rbx
.LBB3_182:
    movq	40(%rsp), %r8                   # 8-byte Reload
    cmpb	$115, %r15b
    je	.LBB3_186
# %bb.183:                              # %bb.clear_high
    cmpl	$1, %ebx
    jne	.LBB3_186
# %bb.184:                              # %next.1124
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
    movapd	.LCPI3_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%r8)
    leaq	vector_clear_high(%rip), %rdx
.LBB3_185:                              # %common.ret
    movq	%rax, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
.LBB3_186:                              # %common.ret
    movl	$1, %eax
    jmp	.LBB3_4
.LBB3_187:                              # %next.252
    cmpq	$6, %r14
    jne	.LBB3_3
# %bb.188:                              # %next.256
    xorl	%r14d, %r14d
    addl	$-65, %eax
    cmpl	$17, %eax
    ja	.LBB3_200
# %bb.189:                              # %next.256
    movl	$133121, %ecx                   # imm = 0x20801
    btl	%eax, %ecx
    jae	.LBB3_200
# %bb.190:                              # %bb.shift_shape
    movq	72(%rsp), %rcx                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_3
# %bb.191:                              # %next.315
    movq	40(%rsp), %rax                  # 8-byte Reload
    movq	(%rax), %rcx
    testq	%rcx, %rcx
    je	.LBB3_213
# %bb.192:                              # %next.315
    movq	72(%rsp), %rax                  # 8-byte Reload
    cmpb	$45, (%rax)
    je	.LBB3_3
.LBB3_213:                              # %next.328
    movq	48(%rsp), %rbp                  # 8-byte Reload
    leaq	-1(%rbp), %r9
    xorl	%eax, %eax
    cmpq	%rbp, %rcx
    setae	%al
    cmovbq	%rcx, %r9
    xorl	%r8d, %r8d
    jmp	.LBB3_87
.LBB3_200:                              # %bb.right_register
    movq	72(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB3_3
# %bb.201:                              # %bb.next.i526.preheader
    movl	$96, %eax
    movq	72(%rsp), %rcx                  # 8-byte Reload
    cmpb	$0, (%rcx)
    je	.LBB3_207
.LBB3_202:                              # %next.25.i533
                                        # =>This Inner Loop Header: Depth=1
    testq	%rax, %rax
    je	.LBB3_3
# %bb.203:                              # %bb.next.i526.1
                                        #   in Loop: Header=BB3_202 Depth=1
    cmpb	$0, 1(%rcx)
    je	.LBB3_207
# %bb.204:                              # %next.25.i533.1
                                        #   in Loop: Header=BB3_202 Depth=1
    cmpb	$0, 2(%rcx)
    je	.LBB3_207
# %bb.205:                              # %next.25.i533.2
                                        #   in Loop: Header=BB3_202 Depth=1
    cmpb	$0, 3(%rcx)
    je	.LBB3_207
# %bb.206:                              # %next.25.i533.3
                                        #   in Loop: Header=BB3_202 Depth=1
    addq	$4, %rcx
    addq	$-4, %rax
    cmpb	$0, (%rcx)
    jne	.LBB3_202
.LBB3_207:
    xorl	%r9d, %r9d
    xorl	%eax, %eax
    movq	48(%rsp), %rbp                  # 8-byte Reload
    movq	%r14, %r8
    jmp	.LBB3_87
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI3_0:
    .long	.LBB3_136-.LJTI3_0
    .long	.LBB3_155-.LJTI3_0
    .long	.LBB3_187-.LJTI3_0
    .long	.LBB3_146-.LJTI3_0
    .long	.LBB3_164-.LJTI3_0
.LJTI3_1:
    .long	.LBB3_127-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_128-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_126-.LJTI3_1
    .long	.LBB3_129-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_125-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_131-.LJTI3_1
    .long	.LBB3_125-.LJTI3_1
    .text
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	vector_shapes                   # @vector_shapes
vector_shapes:
    .asciz	"i8x8\000\000\000\000\b\bi\000i8x16\000\000\000\b\020i\000i8x32\000\000\000\b i\000i16x4\000\000\000\020\004i\000i16x8\000\000\000\020\bi\000i16x16\000\000\020\020i\000i32x2\000\000\000 \002i\000i32x4\000\000\000 \004i\000i32x8\000\000\000 \bi\000i64x1\000\000\000@\001i\000i64x2\000\000\000@\002i\000i64x4\000\000\000@\004i\000f32x2\000\000\000 \002f\000f32x4\000\000\000 \004f\000f32x8\000\000\000 \bf\000f64x1\000\000\000@\001f\000f64x2\000\000\000@\002f\000f64x4\000\000\000@\004f\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_operations               # @vector_operations
vector_operations:
    .asciz	"vload\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000l\000\000\000vstore\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000s\000\000\000vsplat\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000p\000\000\000vadd\000\000\000\000\000\000\000\000add\000\000\000\000\000fadd.f32\000\000\000\000fadd.f64\000\000\000\000b\000\000\000vsub\000\000\000\000\000\000\000\000sub\000\000\000\000\000fsub.f32\000\000\000\000fsub.f64\000\000\000\000b\000\000\000vmul\000\000\000\000\000\000\000\000mul\000\000\000\000\000fmul.f32\000\000\000\000fmul.f64\000\000\000\000b\000\000\000vdiv\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fdiv.f32\000\000\000\000fdiv.f64\000\000\000\000b\000\000\000vand\000\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vor\000\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vxor\000\000\000\000\000\000\000\000xor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000b\000\000\000vextract\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000e\000\000\000vinsert\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000i\000\000\000vshuffle\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000h\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_extended                 # @vector_extended
vector_extended:
    .asciz	"vandn\000\000\000\000\000\000\000and\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vorn\000\000\000\000\000\000\000\000or\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000n\000\000\000vcmpeq\000\000\000\000\000\000eq\000\000\000\000\000\000fcmpeq.f32\000\000fcmpeq.f64\000\000c\000\000\000vcmplt\000\000\000\000\000\000slt\000\000\000\000\000fcmplt.f32\000\000fcmplt.f64\000\000q\000\000\000vcmple\000\000\000\000\000\000sle\000\000\000\000\000fcmple.f32\000\000fcmple.f64\000\000q\000\000\000vcmult\000\000\000\000\000\000ult\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vcmule\000\000\000\000\000\000ule\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000c\000\000\000vshl\000\000\000\000\000\000\000\000shl\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000L\000\000\000vlshr\000\000\000\000\000\000\000lshr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000R\000\000\000vashr\000\000\000\000\000\000\000ashr\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000A\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_arithmetic               # @vector_arithmetic
vector_arithmetic:
    .asciz	"vabs\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fabs.f32\000\000\000\000fabs.f64\000\000\000\000u\000\000\000vneg\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fneg.f32\000\000\000\000fneg.f64\000\000\000\000u\000\000\000vsqrt\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000sqrt.f32\000\000\000\000sqrt.f64\000\000\000\000u\000\000\000vfma\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000fma.f32\000\000\000\000\000fma.f64\000\000\000\000\000f\000\000\000vuadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000X\000\000\000vusub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000Y\000\000\000vsadd_sat\000\000\000add\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000U\000\000\000vssub_sat\000\000\000sub\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000S\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"

    .globl	vector_pointer                  # @vector_pointer
vector_pointer:
    .asciz	"    add __asmx_ptr, #a, #b\n"

    .globl	vector_load                     # @vector_load
vector_load:
    .asciz	"    load64 __asmx_v_#a_#1, __asmx_ptr, #2\n"

    .globl	vector_store                    # @vector_store
vector_store:
    .asciz	"    store64 __asmx_ptr, #2, __asmx_v_#a_#1\n"

    .globl	vector_clear_high               # @vector_clear_high
vector_clear_high:
    .asciz	"    mov __asmx_v_#a_1, 0\n"

    .globl	vector_native_token             # @vector_native_token
vector_native_token:
    .asciz	"#a.#s"

    .globl	vector_native_comma             # @vector_native_comma
vector_native_comma:
    .asciz	","

    .globl	vector_init                     # @vector_init
vector_init:
    .asciz	"    mov __asmx_acc_#0, 0\n"

    .globl	vector_left                     # @vector_left
vector_left:
    .asciz	"    lshr __asmx_va, __asmx_v_#a_#1, #2\n    and __asmx_va, __asmx_va, #3\n"

    .globl	vector_right                    # @vector_right
vector_right:
    .asciz	"    lshr __asmx_vb, __asmx_v_#a_#1, #2\n    and __asmx_vb, __asmx_vb, #3\n"

    .globl	vector_binary                   # @vector_binary
vector_binary:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb\n"

    .globl	vector_broadcast                # @vector_broadcast
vector_broadcast:
    .asciz	"    mov __asmx_lane, #a\n"

    .globl	vector_pack                     # @vector_pack
vector_pack:
    .asciz	"    and __asmx_lane, __asmx_lane, #0\n    shl __asmx_lane, __asmx_lane, #1\n    or __asmx_acc_#2, __asmx_acc_#2, __asmx_lane\n"

    .globl	vector_result                   # @vector_result
vector_result:
    .asciz	"    mov __asmx_v_#a_#1, __asmx_acc_#1\n"

    .globl	vector_extract                  # @vector_extract
vector_extract:
    .asciz	"    lshr #a, __asmx_v_#b_#2, #3\n"

    .globl	vector_extract_mask             # @vector_extract_mask
vector_extract_mask:
    .asciz	"    and #a, #a, #1\n"

    .globl	vector_insert_copy              # @vector_insert_copy
vector_insert_copy:
    .asciz	"    mov __asmx_acc_#1, __asmx_v_#a_#1\n"

    .globl	vector_insert_clear             # @vector_insert_clear
vector_insert_clear:
    .asciz	"    and __asmx_acc_#0, __asmx_acc_#0, #1\n"

    .globl	vector_insert_value             # @vector_insert_value
vector_insert_value:
    .asciz	"    and __asmx_lane, #a, #1\n    shl __asmx_lane, __asmx_lane, #2\n    or __asmx_acc_#3, __asmx_acc_#3, __asmx_lane\n"

    .globl	vector_shuffle_value            # @vector_shuffle_value
vector_shuffle_value:
    .asciz	"    mov __asmx_lane, __asmx_va\n"

    .globl	vector_unary                    # @vector_unary
vector_unary:
    .asciz	"    #a __asmx_lane, __asmx_va\n"

    .globl	vector_shift                    # @vector_shift
vector_shift:
    .asciz	"    #a __asmx_lane, __asmx_va, #1\n"

    .globl	vector_zero_lane                # @vector_zero_lane
vector_zero_lane:
    .asciz	"    mov __asmx_lane, 0\n"

    .globl	vector_fma_lane                 # @vector_fma_lane
vector_fma_lane:
    .asciz	"    #a __asmx_lane, __asmx_va, __asmx_vb, __asmx_vc\n"

    .globl	vector_third                    # @vector_third
vector_third:
    .asciz	"    lshr __asmx_vc, __asmx_v_#a_#1, #2\n    and __asmx_vc, __asmx_vc, #3\n"

    .globl	vector_invert_right             # @vector_invert_right
vector_invert_right:
    .asciz	"    xor __asmx_vb, __asmx_vb, -1\n"

    .globl	vector_extend_left              # @vector_extend_left
vector_extend_left:
    .asciz	"    shl __asmx_va, __asmx_va, #0\n    ashr __asmx_va, __asmx_va, #0\n"

    .globl	vector_extend_right             # @vector_extend_right
vector_extend_right:
    .asciz	"    shl __asmx_vb, __asmx_vb, #0\n    ashr __asmx_vb, __asmx_vb, #0\n"

    .globl	vector_mask_lane                # @vector_mask_lane
vector_mask_lane:
    .asciz	"    sub __asmx_lane, 0, __asmx_lane\n"

    .globl	vector_uadd_sat                 # @vector_uadd_sat
vector_uadd_sat:
    .asciz	"    ult __asmx_carry, __asmx_lane, __asmx_va\n    ugt __asmx_over, __asmx_lane, #0\n    or __asmx_over, __asmx_over, __asmx_carry\n    select __asmx_lane, __asmx_over, #0, __asmx_lane\n"

    .globl	vector_usub_sat                 # @vector_usub_sat
vector_usub_sat:
    .asciz	"    ult __asmx_over, __asmx_va, __asmx_vb\n    select __asmx_lane, __asmx_over, 0, __asmx_lane\n"

    .globl	vector_sadd_delta               # @vector_sadd_delta
vector_sadd_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_vb, __asmx_lane\n"

    .globl	vector_ssub_delta               # @vector_ssub_delta
vector_ssub_delta:
    .asciz	"    xor __asmx_d1, __asmx_va, __asmx_lane\n    xor __asmx_d2, __asmx_va, __asmx_vb\n"

    .globl	vector_signed_sat               # @vector_signed_sat
vector_signed_sat:
    .asciz	"    and __asmx_over, __asmx_d1, __asmx_d2\n    and __asmx_over, __asmx_over, #0\n    and __asmx_sign, __asmx_va, #0\n    select __asmx_limit, __asmx_sign, #0, #1\n    select __asmx_lane, __asmx_over, __asmx_limit, __asmx_lane\n"

