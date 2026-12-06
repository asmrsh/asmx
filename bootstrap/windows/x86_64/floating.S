    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	floating_record;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function floating_record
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
    .globl	floating_record
    .p2align	4
floating_record:                        # @floating_record
.seh_proc floating_record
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
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    movq	%rdx, 32(%rsp)                  # 8-byte Spill
    movq	%rcx, %rbx
    leaq	floating_operations(%rip), %r13
    xorl	%esi, %esi
    leaq	floating_suffix32(%rip), %r15
    leaq	floating_suffix64(%rip), %r12
    movq	%r13, %rdi
    jmp	.LBB0_1
    .p2align	4
.LBB0_11:                               # %bb.advance
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	6(%rdi), %r13
    incq	%rsi
    cmpb	$0, 6(%rdi)
    movq	%r13, %rdi
    je	.LBB0_8
.LBB0_1:                                # %next.6
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rcx
    callq	strlen
    movq	%rax, %rbp
    leaq	(%rdi,%rax), %r14
    incq	%r14
    addq	%rax, %rdi
    movq	%r14, %rcx
    callq	strlen
    addq	%rax, %rdi
    incq	%rdi
    movq	%rbx, %rcx
    movq	%r13, %rdx
    movq	%rbp, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB0_11
# %bb.2:                                # %next.31
                                        #   in Loop: Header=BB0_1 Depth=1
    addq	%rbx, %rbp
    movq	%rbp, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB0_3
# %bb.4:                                # %next.42
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_11
# %bb.5:
    movl	$5, %eax
    jmp	.LBB0_6
.LBB0_3:
    movl	$4, %eax
.LBB0_6:                                # %bb.matched
    movzbl	5(%rdi), %ecx
    testq	%rcx, %rcx
    je	.LBB0_10
# %bb.7:                                # %bb.matched
    cmpl	%ecx, %eax
    je	.LBB0_10
.LBB0_8:
    xorl	%edi, %edi
    jmp	.LBB0_9
.LBB0_10:                               # %bb.write
    incq	%rdi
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
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm1            # xmm1 = xmm1[0],xmm4[0],xmm1[1],xmm4[1]
    movd	%eax, %xmm2
    punpcklqdq	%xmm2, %xmm1            # xmm1 = xmm1[0],xmm2[0]
    movq	32(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm1, (%rax)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    movq	%xmm1, 16(%rax)
.LBB0_9:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$40, %rsp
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
    .seh_endproc
                                        # -- End function
    .def	floating_type;
    .scl	2;
    .type	32;
    .endef
    .globl	floating_type                   # -- Begin function floating_type
    .p2align	4
floating_type:                          # @floating_type
# %bb.0:                                # %entry
    movq	%rdx, %rax
    testq	%rcx, %rcx
    cmovneq	%rcx, %rax
    retq
                                        # -- End function
    .def	floating_suffix;
    .scl	2;
    .type	32;
    .endef
    .globl	floating_suffix                 # -- Begin function floating_suffix
    .p2align	4
floating_suffix:                        # @floating_suffix
# %bb.0:                                # %entry
    cmpq	$4, %rcx
    leaq	floating_ir32(%rip), %rcx
    leaq	floating_ir64(%rip), %rax
    cmoveq	%rcx, %rax
    retq
                                        # -- End function
    .def	asmx_emit_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_float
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
.LCPI3_1:
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI3_2:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI3_3:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI3_4:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
.LCPI3_5:
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	0                               # 0x0
    .byte	0                               # 0x0
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .byte	255                             # 0xff
    .text
    .globl	asmx_emit_float
    .p2align	4
asmx_emit_float:                        # @asmx_emit_float
.seh_proc asmx_emit_float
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
    subq	$328, %rsp                      # imm = 0x148
    .seh_stackalloc 328
    movdqa	%xmm11, 304(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm11, 304
    movdqa	%xmm10, 288(%rsp)               # 16-byte Spill
    .seh_savexmm %xmm10, 288
    movdqa	%xmm9, 272(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 272
    movdqa	%xmm8, 256(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 256
    movdqa	%xmm7, 240(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 240
    movapd	%xmm6, 224(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 224
    .seh_endprologue
    movq	%r9, %r15
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    leaq	64(%r9), %rdx
    movq	(%rcx), %rcx
    callq	floating_record
    testq	%rax, %rax
    je	.LBB3_9
# %bb.1:                                # %next.116
    movzbl	2(%rax), %esi
    leaq	2(,%rsi,2), %rdx
    movl	$1, %ecx
    cmpq	%rdx, %rbx
    jne	.LBB3_25
# %bb.2:                                # %next.139
    movq	%r14, 72(%rsp)                  # 8-byte Spill
    movq	%rdi, 80(%rsp)                  # 8-byte Spill
    leaq	96(%r15), %rbx
    movq	64(%r15), %rcx
    movq	%rcx, 104(%rsp)                 # 8-byte Spill
    movq	72(%r15), %rdx
    movq	%r15, 88(%rsp)                  # 8-byte Spill
    movq	80(%r15), %rcx
    movq	%rcx, 128(%rsp)                 # 8-byte Spill
    movzbl	3(%rax), %ecx
    movb	%cl, 63(%rsp)                   # 1-byte Spill
    movzbl	(%rax), %ebp
    testq	%rbp, %rbp
    cmoveq	%rdx, %rbp
    movzbl	1(%rax), %eax
    testq	%rax, %rax
    movq	%rdx, 96(%rsp)                  # 8-byte Spill
    cmoveq	%rdx, %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movq	%rbp, %rcx
    callq	asmx_llvm_type
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movq	%rbx, 136(%rsp)                 # 8-byte Spill
    testq	%rsi, %rsi
    je	.LBB3_7
# %bb.3:                                # %next.158.preheader
    movq	88(%rsp), %rcx                  # 8-byte Reload
    leaq	32(%rcx), %r13
    movq	72(%rsp), %rax                  # 8-byte Reload
    leaq	16(%rax), %r14
    movapd	.LCPI3_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    movdqa	.LCPI3_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_2(%rip), %xmm8           # xmm8 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_3(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_4(%rip), %xmm10          # xmm10 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    movdqa	.LCPI3_5(%rip), %xmm11          # xmm11 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    movq	%rsi, %r15
    leaq	96(%rcx), %rbx
    movq	88(%rsp), %r12                  # 8-byte Reload
    movq	80(%rsp), %rdi                  # 8-byte Reload
    .p2align	4
.LBB3_4:                                # %next.158
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB3_24
# %bb.5:                                # %next.171
                                        #   in Loop: Header=BB3_4 Depth=1
    movq	8(%r14), %rcx
    movq	%r12, %rdx
    movq	%rdi, %r8
    movq	432(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB3_24
# %bb.6:                                # %next.184
                                        #   in Loop: Header=BB3_4 Depth=1
    movq	16(%rdi), %rax
    movq	%rax, %xmm0
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm1
    psrlq	$16, %xmm1
    movsd	%xmm4, %xmm1                    # xmm1 = xmm4[0],xmm1[1]
    movdqa	%xmm7, %xmm4
    pandn	%xmm2, %xmm4
    psrlq	$24, %xmm2
    psrlq	$32, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm1
    packuswb	%xmm3, %xmm1
    packuswb	%xmm1, %xmm1
    packuswb	%xmm1, %xmm1
    psllq	$8, %xmm1
    por	%xmm4, %xmm1
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm8, %xmm1
    movd	%edx, %xmm2
    psllq	$40, %xmm2
    movdqa	%xmm8, %xmm3
    pandn	%xmm2, %xmm3
    por	%xmm1, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm9, %xmm3
    movd	%edx, %xmm1
    psllq	$48, %xmm1
    movdqa	%xmm9, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    shrq	$56, %rcx
    pand	%xmm10, %xmm2
    movd	%ecx, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movq	%xmm1, 16(%rdi)
    movdqa	%xmm0, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm1, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm0, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm1, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm6, %xmm4
    andpd	%xmm6, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm7, %xmm2
    pandn	%xmm0, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm0
    psrlq	$48, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    pand	%xmm11, %xmm2
    shufps	$232, %xmm1, %xmm1              # xmm1 = xmm1[0,2,2,3]
    pshuflw	$232, %xmm1, %xmm0              # xmm0 = xmm1[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm11, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    movq	%rax, %rcx
    shrq	$56, %rcx
    pand	%xmm10, %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%r13)
    movq	%rax, 32(%rsp)
    movq	$1, 40(%rsp)
    movq	%rbx, %rcx
    leaq	64(%r12), %rdx
    movq	%rbp, %r8
    movq	%r12, %r9
    callq	asmx_render_cast
    movq	%rax, %rbx
    addq	$8, %r13
    addq	$16, %r14
    decq	%r15
    jne	.LBB3_4
.LBB3_7:                                # %bb.instruction
    movq	80(%rsp), %r15                  # 8-byte Reload
    movq	16(%r15), %r8
    movq	%r8, %xmm2
    leaq	1(%r8), %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm3
    movdqa	.LCPI3_1(%rip), %xmm6           # xmm6 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm6, %xmm4
    pandn	%xmm1, %xmm4
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm5
    psrlq	$16, %xmm5
    movsd	%xmm1, %xmm5                    # xmm5 = xmm1[0],xmm5[1]
    psrlq	$24, %xmm3
    psrlq	$32, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movapd	.LCPI3_0(%rip), %xmm7           # xmm7 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm7, %xmm0
    andpd	%xmm7, %xmm5
    packuswb	%xmm0, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    psllq	$8, %xmm5
    por	%xmm5, %xmm4
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI3_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm4
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    movdqa	%xmm0, %xmm3
    pandn	%xmm1, %xmm3
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI3_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%ecx, %xmm4
    psllq	$48, %xmm4
    movdqa	%xmm1, %xmm5
    pandn	%xmm4, %xmm5
    por	%xmm3, %xmm5
    shrq	$56, %rax
    movdqa	.LCPI3_4(%rip), %xmm8           # xmm8 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm8, %xmm5
    movd	%eax, %xmm3
    psllq	$56, %xmm3
    por	%xmm5, %xmm3
    movq	%xmm3, 16(%r15)
    movdqa	%xmm2, %xmm4
    psrlq	$24, %xmm4
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    movdqa	%xmm2, %xmm4
    psrlq	$8, %xmm4
    movdqa	%xmm3, %xmm9
    psrlq	$16, %xmm9
    movsd	%xmm4, %xmm9                    # xmm9 = xmm4[0],xmm9[1]
    movapd	%xmm9, 192(%rsp)
    movapd	%xmm5, 208(%rsp)
    andpd	%xmm7, %xmm5
    andpd	%xmm7, %xmm9
    packuswb	%xmm5, %xmm9
    packuswb	%xmm9, %xmm9
    packuswb	%xmm9, %xmm9
    movzbl	200(%rsp), %eax
    movzbl	192(%rsp), %ecx
    movzbl	216(%rsp), %edx
    psllq	$8, %xmm9
    movdqa	%xmm6, %xmm4
    pandn	%xmm2, %xmm4
    por	%xmm9, %xmm4
    psrlq	$40, %xmm2
    psrlq	$48, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 176(%rsp)
    movzbl	184(%rsp), %r9d
    movdqa	.LCPI3_5(%rip), %xmm10          # xmm10 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm10, %xmm4
    shufps	$232, %xmm3, %xmm3              # xmm3 = xmm3[0,2,2,3]
    pshuflw	$232, %xmm3, %xmm2              # xmm2 = xmm3[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm2, %xmm2            # xmm2 = xmm2[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm2, %xmm3              # xmm3 = xmm2[0,1,0,2,4,5,6,7]
    movdqa	%xmm10, %xmm2
    pandn	%xmm3, %xmm2
    por	%xmm4, %xmm2
    movq	%r8, %r13
    shrq	$56, %r13
    movl	176(%rsp), %ebp
    shll	$8, %ebp
    orl	%edx, %ebp
    movzbl	%r8b, %edx
    shll	$8, %ecx
    orl	%edx, %ecx
    shll	$16, %eax
    orl	%ecx, %eax
    movl	208(%rsp), %ecx
    shll	$24, %ecx
    orl	%eax, %ecx
    movd	%ecx, %xmm9
    pand	%xmm8, %xmm2
    movd	%r13d, %xmm3
    shll	$8, %r13d
    psllq	$56, %xmm3
    por	%xmm2, %xmm3
    movq	88(%rsp), %r12                  # 8-byte Reload
    leaq	64(%r12), %rdi
    movq	%xmm3, (%rdi)
    movzbl	63(%rsp), %r14d                 # 1-byte Folded Reload
    cmpb	$2, %r14b
    movq	%r8, 120(%rsp)                  # 8-byte Spill
    jne	.LBB3_10
# %bb.8:                                # %bb.call_intrinsic
    movq	440(%rsp), %rax
    movq	128(%rsp), %rcx                 # 8-byte Reload
    movq	96(%rsp), %rdx                  # 8-byte Reload
    leal	(%rdx,%rcx,2), %edx
    addb	$60, %dl
    movq	(%rax), %rcx
    btsq	%rdx, %rcx
    movq	%rcx, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$8, %xmm5
    movdqa	%xmm4, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm5, %xmm2                    # xmm2 = xmm5[0],xmm2[1]
    movdqa	%xmm6, %xmm5
    pandn	%xmm3, %xmm5
    psrlq	$24, %xmm3
    psrlq	$32, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm2
    packuswb	%xmm4, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    por	%xmm5, %xmm2
    movq	%rcx, %rdx
    shrq	$40, %rdx
    pand	%xmm0, %xmm2
    movd	%edx, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm0
    por	%xmm2, %xmm0
    movq	%rcx, %rdx
    shrq	$48, %rdx
    pand	%xmm1, %xmm0
    movd	%edx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rcx
    pand	.LCPI3_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, (%rax)
    movq	64(%rsp), %rcx                  # 8-byte Reload
    movl	%r14d, %r15d
    movl	%r9d, %r14d
    callq	asmx_llvm_type
    movl	%r14d, %r9d
    movl	%r15d, %r14d
    cmpq	$4, 96(%rsp)                    # 8-byte Folded Reload
    movq	80(%rsp), %r15                  # 8-byte Reload
    leaq	floating_ir32(%rip), %rdx
    leaq	floating_ir64(%rip), %rcx
    cmoveq	%rdx, %rcx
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
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 144(%rsp)
    movzwl	%ax, %eax
    movzbl	144(%rsp), %edx
    shll	$16, %edx
    orl	%eax, %edx
    movl	152(%rsp), %eax
    shll	$24, %eax
    orl	%edx, %eax
    movd	%eax, %xmm3
    movdqa	%xmm2, %xmm4
    psrlq	$32, %xmm4
    movdqa	%xmm1, %xmm5
    psrlq	$40, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    psrlq	$48, %xmm2
    psrlq	$56, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    andpd	%xmm7, %xmm1
    andpd	%xmm7, %xmm5
    packuswb	%xmm1, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm3            # xmm3 = xmm3[0],xmm5[0],xmm3[1],xmm5[1]
    punpcklqdq	%xmm3, %xmm0            # xmm0 = xmm0[0],xmm3[0]
    movdqu	%xmm0, 72(%r12)
    leaq	88(%r12), %rax
    leaq	floating_ir_call(%rip), %rdx
    jmp	.LBB3_11
.LBB3_9:
    movl	$2, %ecx
    jmp	.LBB3_25
.LBB3_24:
    movl	$1, %ecx
    jmp	.LBB3_25
.LBB3_10:                               # %next.225
    leaq	80(%r12), %rax
    movq	104(%rsp), %rcx                 # 8-byte Reload
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 160(%rsp)
    movzwl	%cx, %ecx
    movzbl	160(%rsp), %edx
    shll	$16, %edx
    orl	%ecx, %edx
    movl	168(%rsp), %ecx
    shll	$24, %ecx
    orl	%edx, %ecx
    movd	%ecx, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm7, %xmm0
    andpd	%xmm7, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    movq	%xmm2, 72(%r12)
    leaq	floating_ir_plain(%rip), %rdx
    movq	112(%rsp), %rcx                 # 8-byte Reload
.LBB3_11:                               # %bb.parameters
    pinsrw	$2, %ebp, %xmm9
    orl	%r9d, %r13d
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
    movq	%xmm0, (%rax)
    movq	%rbx, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testq	%rsi, %rsi
    je	.LBB3_15
# %bb.12:                               # %next.286.lr.ph
    cmpb	$2, %r14b
    movq	112(%rsp), %rcx                 # 8-byte Reload
    movd	%ecx, %xmm11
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
    punpckldq	%xmm3, %xmm11           # xmm11 = xmm11[0],xmm3[0],xmm11[1],xmm3[1]
    leaq	floating_ir_parameter(%rip), %rcx
    leaq	floating_ir_operand(%rip), %rbx
    cmoveq	%rcx, %rbx
    movq	32(%r12), %rcx
    movq	%rcx, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm6, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    pand	%xmm10, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm10, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	.LCPI3_4(%rip), %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    punpcklqdq	%xmm11, %xmm0           # xmm0 = xmm0[0],xmm11[0]
    movdqu	%xmm0, 64(%r12)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpl	$1, %esi
    je	.LBB3_15
# %bb.13:                               # %next.286.preheader
    leaq	40(%r12), %r14
    decq	%rsi
    leaq	floating_ir_comma(%rip), %rbp
    .p2align	4
.LBB3_14:                               # %next.286
                                        # =>This Inner Loop Header: Depth=1
    movq	%rax, %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	(%r14), %rcx
    movq	%rcx, %xmm1
    movdqa	%xmm1, %xmm2
    psrlq	$8, %xmm2
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm0, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movdqa	%xmm1, %xmm2
    psrlq	$24, %xmm2
    movdqa	%xmm0, %xmm4
    psrlq	$32, %xmm4
    movsd	%xmm2, %xmm4                    # xmm4 = xmm2[0],xmm4[1]
    andpd	%xmm7, %xmm4
    andpd	%xmm7, %xmm3
    packuswb	%xmm4, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	%xmm6, %xmm2
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    pand	%xmm10, %xmm2
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    movdqa	%xmm10, %xmm1
    pandn	%xmm0, %xmm1
    por	%xmm2, %xmm1
    shrq	$56, %rcx
    pand	%xmm8, %xmm1
    movd	%ecx, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    punpcklqdq	%xmm11, %xmm0           # xmm0 = xmm0[0],xmm11[0]
    movdqu	%xmm0, 64(%r12)
    movq	%rax, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    addq	$8, %r14
    decq	%rsi
    jne	.LBB3_14
.LBB3_15:                               # %bb.close
    pinsrw	$3, %r13d, %xmm9
    movzbl	63(%rsp), %ecx                  # 1-byte Folded Reload
    cmpb	$1, %cl
    jne	.LBB3_17
# %bb.16:                               # %next.334
    movq	64(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rcx
    movq	%rax, %rbx
    callq	asmx_llvm_type
    leaq	floating_ir_conversion(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%rax, %r9
    callq	asmx_render
    movq	%rax, %rbx
    movq	72(%rsp), %rsi                  # 8-byte Reload
    jmp	.LBB3_18
.LBB3_17:                               # %bb.complete
    cmpb	$2, %cl
    leaq	floating_ir_close(%rip), %rcx
    leaq	floating_ir_nl(%rip), %rdx
    cmoveq	%rcx, %rdx
    movq	%rax, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rbx
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	64(%rsp), %r14                  # 8-byte Reload
.LBB3_18:                               # %bb.result_value
    movq	%xmm9, (%rdi)
    cmpq	$7, %r14
    jne	.LBB3_20
# %bb.19:                               # %bb.comparison
    leaq	floating_ir_boolean(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB3_21
.LBB3_20:                               # %next.362
    leaq	floating_ir_result(%rip), %rdx
    movq	%r12, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	$0, 40(%rsp)
    movq	%rbx, %rcx
    movq	%rdi, %rdx
    movq	%r14, %r8
    movq	%r12, %r9
    callq	asmx_render_cast
.LBB3_21:                               # %bb.assign
    movq	%rax, %rbx
    movq	8(%rsi), %r14
    movq	%r14, %rcx
    movq	%r15, %rdx
    movq	432(%rsp), %r8
    callq	asmx_write_register
    testq	%rax, %rax
    movl	$1, %ecx
    je	.LBB3_25
# %bb.22:                               # %next.403
    leaq	floating_ir_store(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%r14, %r9
    callq	asmx_render
    movq	8(%r15), %rdx
    movq	136(%rsp), %rcx                 # 8-byte Reload
    callq	fputs
    xorl	%ecx, %ecx
    cmpl	$-1, %eax
    sete	%cl
.LBB3_25:                               # %common.ret
    movl	%ecx, %eax
    movaps	224(%rsp), %xmm6                # 16-byte Reload
    movaps	240(%rsp), %xmm7                # 16-byte Reload
    movaps	256(%rsp), %xmm8                # 16-byte Reload
    movaps	272(%rsp), %xmm9                # 16-byte Reload
    movaps	288(%rsp), %xmm10               # 16-byte Reload
    movaps	304(%rsp), %xmm11               # 16-byte Reload
    .seh_startepilogue
    addq	$328, %rsp                      # imm = 0x148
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
    .seh_endproc
                                        # -- End function
    .def	asmx_declare_float;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_declare_float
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
    .globl	asmx_declare_float
    .p2align	4
asmx_declare_float:                     # @asmx_declare_float
.seh_proc asmx_declare_float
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
    movdqa	%xmm7, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 96
    movaps	%xmm6, 80(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 80
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, 72(%rsp)                  # 8-byte Spill
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    leaq	96(%r8), %rbp
    leaq	floating_operations(%rip), %r15
    movl	$2, 44(%rsp)                    # 4-byte Folded Spill
    xorl	%ebx, %ebx
    movapd	.LCPI4_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    leaq	floating_ir_text(%rip), %r13
    jmp	.LBB4_1
    .p2align	4
.LBB4_10:                               # %next.559
                                        #   in Loop: Header=BB4_1 Depth=1
    movq	48(%rsp), %rax                  # 8-byte Reload
    leaq	6(%rax), %r15
    movq	56(%rsp), %rbx                  # 8-byte Reload
    incq	%rbx
    addl	$2, 44(%rsp)                    # 4-byte Folded Spill
    cmpb	$0, 6(%rax)
    je	.LBB4_11
.LBB4_1:                                # %next.437
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_2 Depth 2
                                        #       Child Loop BB4_6 Depth 3
    movq	%r15, %rcx
    callq	strlen
    leaq	(%r15,%rax), %rdi
    movq	%rbx, 56(%rsp)                  # 8-byte Spill
    addq	%rbx, %rbx
    addq	%rax, %r15
    incq	%r15
    movq	%r15, %rcx
    callq	strlen
    addq	%rdi, %rax
    incq	%rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movd	%r15d, %xmm7
    movq	%r15, %xmm0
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
    movl	$4, %eax
    movb	$1, %r12b
    jmp	.LBB4_2
    .p2align	4
.LBB4_7:                                # %bb.close
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rcx
    leaq	floating_ir_close(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rbp, %rcx
    movq	64(%rsp), %rdx                  # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB4_8
.LBB4_9:                                # %bb.next_precision
                                        #   in Loop: Header=BB4_2 Depth=2
    incq	%rbx
    movl	$5, %eax
    xorl	%r12d, %r12d
    cmpl	%ebx, 44(%rsp)                  # 4-byte Folded Reload
    je	.LBB4_10
.LBB4_2:                                # %bb.precision_entry
                                        #   Parent Loop BB4_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_6 Depth 3
    movq	72(%rsp), %rcx                  # 8-byte Reload
    btq	%rbx, %rcx
    jae	.LBB4_9
# %bb.3:                                # %next.462
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	48(%rsp), %rdx                  # 8-byte Reload
    movzbl	1(%rdx), %ecx
    testq	%rcx, %rcx
    movzbl	2(%rdx), %r14d
    cmoveq	%rax, %rcx
    testq	%r14, %r14
    movzbl	3(%rdx), %edi
    cmoveq	%rax, %r14
    callq	asmx_llvm_type
    movq	%rax, %r15
    movq	%r14, %rcx
    callq	asmx_llvm_type
    testb	$1, %r12b
    leaq	floating_ir64(%rip), %rcx
    leaq	floating_ir32(%rip), %rdx
    cmovneq	%rdx, %rcx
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
    punpcklqdq	%xmm7, %xmm0            # xmm0 = xmm0[0],xmm7[0]
    movdqu	%xmm0, 8(%rsi)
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
    movq	%xmm0, 24(%rsi)
    movq	%rbp, %rcx
    leaq	floating_ir_declaration(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    testq	%rdi, %rdi
    je	.LBB4_7
# %bb.4:                                # %bb.parameter_type.peel
                                        #   in Loop: Header=BB4_2 Depth=2
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_render
    cmpl	$1, %edi
    leaq	floating_ir_comma(%rip), %r12
    je	.LBB4_7
# %bb.5:                                # %bb.parameter_type.preheader
                                        #   in Loop: Header=BB4_2 Depth=2
    decq	%rdi
    .p2align	4
.LBB4_6:                                # %bb.parameter_type
                                        #   Parent Loop BB4_1 Depth=1
                                        #     Parent Loop BB4_2 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
    movq	%rax, %rcx
    movq	%r12, %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r13, %rdx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_render
    decq	%rdi
    jne	.LBB4_6
    jmp	.LBB4_7
.LBB4_8:
    movl	$1, %r12d
.LBB4_11:                               # %common.ret
    movl	%r12d, %eax
    movaps	80(%rsp), %xmm6                 # 16-byte Reload
    movaps	96(%rsp), %xmm7                 # 16-byte Reload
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
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	floating_operations             # @floating_operations
floating_operations:
    .asciz	"fadd\000fadd\000\000\000\002\000\000fsub\000fsub\000\000\000\002\000\000fmul\000fmul\000\000\000\002\000\000fdiv\000fdiv\000\000\000\002\000\000fneg\000fneg\000\000\000\001\000\000fabs\000llvm.fabs.\000\000\000\001\002\000sqrt\000llvm.sqrt.\000\000\000\001\002\000fma\000llvm.fma.\000\000\000\003\002\000sitofp\000sitofp\000\001\000\001\001\000uitofp\000uitofp\000\001\000\001\001\000fptosi\000llvm.fptosi.sat.i64.\000\000\001\001\002\000fptoui\000llvm.fptoui.sat.i64.\000\000\001\001\002\000fcmpeq\000fcmp oeq\000\000\007\002\000\000fcmplt\000fcmp olt\000\000\007\002\000\000fcmple\000fcmp ole\000\000\007\002\000\000fpext\000fpext\000\004\005\001\001\005fptrunc\000fptrunc\000\005\004\001\001\004fcmpuno\000fcmp uno\000\000\007\002\000\000fptosi32\000llvm.fptosi.sat.i32.\000\000\002\001\002\000fptoui32\000llvm.fptoui.sat.i32.\000\000\002\001\002\000"

    .globl	floating_suffix32               # @floating_suffix32
floating_suffix32:
    .asciz	".f32"

    .globl	floating_suffix64               # @floating_suffix64
floating_suffix64:
    .asciz	".f64"

    .globl	floating_ir32                   # @floating_ir32
floating_ir32:
    .asciz	"f32"

    .globl	floating_ir64                   # @floating_ir64
floating_ir64:
    .asciz	"f64"

    .globl	floating_ir_plain               # @floating_ir_plain
floating_ir_plain:
    .asciz	"  %fp.#0 = #b #c "

    .globl	floating_ir_call                # @floating_ir_call
floating_ir_call:
    .asciz	"  %fp.#0 = call #b @#c#d("

    .globl	floating_ir_declaration         # @floating_ir_declaration
floating_ir_declaration:
    .asciz	"declare #b @#c#d("

    .globl	floating_ir_parameter           # @floating_ir_parameter
floating_ir_parameter:
    .asciz	"#b %out.#0"

    .globl	floating_ir_operand             # @floating_ir_operand
floating_ir_operand:
    .asciz	"%out.#0"

    .globl	floating_ir_text                # @floating_ir_text
floating_ir_text:
    .asciz	"#s"

    .globl	floating_ir_nl                  # @floating_ir_nl
floating_ir_nl:
    .asciz	"\n"

    .globl	floating_ir_close               # @floating_ir_close
floating_ir_close:
    .asciz	")\n"

    .globl	floating_ir_comma               # @floating_ir_comma
floating_ir_comma:
    .asciz	", "

    .globl	floating_ir_conversion          # @floating_ir_conversion
floating_ir_conversion:
    .asciz	" to #s\n"

    .globl	floating_ir_result              # @floating_ir_result
floating_ir_result:
    .asciz	"%fp.#0"

    .globl	floating_ir_boolean             # @floating_ir_boolean
floating_ir_boolean:
    .asciz	"  %r.#0 = zext i1 %fp.#0 to i64\n"

    .globl	floating_ir_store               # @floating_ir_store
floating_ir_store:
    .asciz	"  store i64 %r.#0, ptr %v.#s\n"

