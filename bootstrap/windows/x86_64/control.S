    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_emit_trap_if;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_trap_if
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
.LCPI0_1:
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
.LCPI0_2:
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .globl	asmx_emit_trap_if
    .p2align	4
asmx_emit_trap_if:                      # @asmx_emit_trap_if
.seh_proc asmx_emit_trap_if
# %bb.0:                                # %entry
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
    movapd	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movl	$1, %ebp
    cmpq	$2, %rdx
    jne	.LBB0_3
# %bb.1:                                # %next.8
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	144(%rsp), %r9
    leaq	8224(%rsi), %rbx
    movq	8(%rcx), %rcx
    movq	%rbx, %rdx
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB0_3
# %bb.2:                                # %next.25
    leaq	8192(%rsi), %r8
    movq	16(%rdi), %rax
    movq	%rax, %xmm1
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm0
    pshufd	$68, %xmm0, %xmm3               # xmm3 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm4
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm0, %xmm5
    psrlq	$8, %xmm0
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm0, %xmm6                    # xmm6 = xmm0[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI0_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI0_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%edx, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rcx
    movdqa	.LCPI0_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%rdi)
    movq	$1, 168(%rdi)
    movdqa	%xmm1, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm1, %xmm4               # xmm4 = xmm1[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm1, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm0, %xmm7
    andpd	%xmm0, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm1, %xmm2
    por	%xmm6, %xmm2
    psrlq	$40, %xmm1
    psrlq	$48, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	.LCPI0_5(%rip), %xmm5           # xmm5 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm5, %xmm2
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm1              # xmm1 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm1, %xmm1            # xmm1 = xmm1[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm1, %xmm1              # xmm1 = xmm1[0,1,0,2,4,5,6,7]
    pandn	%xmm1, %xmm5
    por	%xmm2, %xmm5
    shrq	$56, %rax
    pand	%xmm3, %xmm5
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm5, %xmm1
    movd	%ebx, %xmm2
    movq	%rbx, %xmm3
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
    movdqu	%xmm1, 8192(%rsi)
    leaq	ir_trap_branch(%rip), %rdx
    movq	%rsi, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	8(%rdi), %rdx
    movq	%rsi, %rcx
    callq	fputs
    xorl	%ebp, %ebp
    cmpl	$-1, %eax
    sete	%bpl
.LBB0_3:                                # %common.ret
    movl	%ebp, %eax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	control_target;
    .scl	2;
    .type	32;
    .endef
    .globl	control_target                  # -- Begin function control_target
    .p2align	4
control_target:                         # @control_target
.seh_proc control_target
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    leaq	48(%rdx), %rsi
    leaq	88(%rdx), %r8
    leaq	96(%rdx), %r9
    movq	%rsi, 32(%rsp)
    xorl	%edi, %edi
    xorl	%edx, %edx
    callq	asmx_reference_label
    testq	%rax, %rax
    je	.LBB1_2
# %bb.1:                                # %next.81
    movl	$16, %edx
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_host_graph_item
    movq	%rax, %rdi
.LBB1_2:                                # %common.ret
    movq	%rdi, %rax
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_emit_control;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_emit_control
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
.LCPI2_1:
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
.LCPI2_2:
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
.LCPI2_3:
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
.LCPI2_4:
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
.LCPI2_5:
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
    .globl	asmx_emit_control
    .p2align	4
asmx_emit_control:                      # @asmx_emit_control
.seh_proc asmx_emit_control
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
    subq	$184, %rsp
    .seh_stackalloc 184
    movdqa	%xmm9, 160(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm9, 160
    movapd	%xmm8, 144(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm8, 144
    movdqa	%xmm7, 128(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 128
    movapd	%xmm6, 112(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 112
    .seh_endprologue
    movq	%r9, %rsi
    movq	%r8, %rbx
    movq	%rdx, %r13
    movq	%rcx, %r12
    movq	296(%rsp), %rdi
    movq	(%rcx), %rbp
    movq	8(%r8), %r14
    leaq	48(%r8), %r15
    cmpq	$2, %rdx
    jne	.LBB2_7
# %bb.1:                                # %next.110
    movq	8(%r12), %rax
    cmpb	$58, (%rax)
    jne	.LBB2_8
# %bb.2:                                # %bb.label
    leaq	88(%rbx), %r8
    leaq	96(%rbx), %r9
    movq	%r15, 32(%rsp)
    movq	%rbp, %rcx
    movl	$1, %edx
    callq	asmx_reference_label
    testq	%rax, %rax
    je	.LBB2_23
# %bb.3:                                # %next.166
    cmpb	$0, (%rdi)
    movq	%rsi, %rcx
    jne	.LBB2_6
# %bb.4:                                # %next.171
    movq	%r14, %r12
    movl	$16, %edx
    movq	%rax, %r14
    movq	%rax, %rcx
    movq	%r15, %r8
    callq	asmx_host_graph_item
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB2_24
# %bb.5:                                # %next.179
    leaq	ir_jump(%rip), %rdx
    movq	%rsi, %rcx
    leaq	8192(%rsi), %r8
    movq	%rbp, %r9
    callq	asmx_render
    movq	%rax, %rcx
    movq	%r14, %rax
    movq	%r12, %r14
.LBB2_6:                                # %bb.bind_label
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
    movapd	.LCPI2_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 80(%rbx)
    leaq	ir_label(%rip), %rdx
    leaq	8192(%rsi), %r8
    movq	%rbp, %r9
    callq	asmx_render
    movb	$0, (%rdi)
    movq	%rbx, %rcx
    callq	asmx_clear_defined
    jmp	.LBB2_14
.LBB2_7:                                # %bb.classify.thread
    movq	%r14, 48(%rsp)                  # 8-byte Spill
    leaq	control_jump(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB2_24
    jmp	.LBB2_15
.LBB2_8:                                # %bb.classify
    movq	%r14, 48(%rsp)                  # 8-byte Spill
    leaq	control_jump(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_15
# %bb.9:                                # %next.210
    movq	8(%r12), %r14
    leaq	88(%rbx), %r8
    addq	$96, %rbx
    movq	%r15, 32(%rsp)
    movq	%r14, %rcx
    xorl	%edx, %edx
    movq	%rbx, %r9
    callq	asmx_reference_label
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB2_24
# %bb.10:                               # %control_target.exit
    movl	$16, %edx
    movq	%r15, %r8
    callq	asmx_host_graph_item
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB2_24
# %bb.11:                               # %next.219
    leaq	ir_jump(%rip), %rdx
    movq	%rsi, %rcx
    leaq	8192(%rsi), %r8
    movq	%r14, %r9
.LBB2_12:                               # %bb.write
    callq	asmx_render
    movb	$1, (%rdi)
.LBB2_13:                               # %bb.write
    movq	48(%rsp), %r14                  # 8-byte Reload
.LBB2_14:                               # %bb.write
    movq	%rsi, %rcx
    movq	%r14, %rdx
    callq	fputs
    movl	%eax, %ecx
    xorl	%eax, %eax
    cmpl	$-1, %ecx
    sete	%al
    jmp	.LBB2_24
.LBB2_15:                               # %next.126
    leaq	8224(%rsi), %r14
    leaq	control_branch(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB2_17
# %bb.16:                               # %next.134
    leaq	control_branch_zero(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB2_25
.LBB2_17:                               # %bb.branch
    movl	$1, %eax
    cmpq	$4, %r13
    jne	.LBB2_24
# %bb.18:                               # %next.235
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_24
# %bb.19:                               # %next.243
    movq	24(%r12), %r13
    leaq	88(%rbx), %r8
    leaq	96(%rbx), %r9
    movq	%r15, 32(%rsp)
    movq	%r13, %rcx
    xorl	%edx, %edx
    callq	asmx_reference_label
    testq	%rax, %rax
    je	.LBB2_23
# %bb.20:                               # %control_target.exit172
    movl	$16, %edx
    movq	%rax, %rcx
    movq	%r15, %r8
    callq	asmx_host_graph_item
    testq	%rax, %rax
    je	.LBB2_23
# %bb.21:                               # %next.252
    movq	8(%r12), %rcx
    movq	%r14, %rdx
    movq	%rbx, %r8
    movq	288(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    jne	.LBB2_23
# %bb.34:                               # %next.265
    movq	16(%rbx), %rdi
    leaq	1(%rdi), %rax
    movq	%rax, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    movdqa	.LCPI2_1(%rip), %xmm7           # xmm7 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm7, %xmm3
    pandn	%xmm1, %xmm3
    psrlq	$8, %xmm1
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movq	%rdi, %xmm8
    psrlq	$24, %xmm2
    psrlq	$32, %xmm0
    movsd	%xmm2, %xmm0                    # xmm0 = xmm2[0],xmm0[1]
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI2_2(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm1
    psllq	$40, %xmm1
    pandn	%xmm1, %xmm0
    por	%xmm3, %xmm0
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI2_3(%rip), %xmm1           # xmm1 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm0
    movd	%ecx, %xmm2
    psllq	$48, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm0, %xmm1
    shrq	$56, %rax
    movdqa	.LCPI2_4(%rip), %xmm9           # xmm9 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm9, %xmm1
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
    movq	%xmm0, 16(%rbx)
    leaq	control_branch_zero(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    leaq	ir_branch_nonzero(%rip), %rcx
    leaq	ir_branch_zero(%rip), %rax
    cmoveq	%rcx, %rax
    movdqa	%xmm8, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm8, %xmm0               # xmm0 = xmm8[0,1,0,1]
    movdqa	%xmm0, %xmm2
    psrlq	$16, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movdqa	%xmm8, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm3
    psrlq	$32, %xmm3
    movsd	%xmm1, %xmm3                    # xmm3 = xmm1[0],xmm3[1]
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm2
    packuswb	%xmm3, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    psllq	$8, %xmm2
    pandn	%xmm8, %xmm7
    por	%xmm2, %xmm7
    psrlq	$40, %xmm8
    psrlq	$48, %xmm0
    movsd	%xmm8, %xmm0                    # xmm0 = xmm8[0],xmm0[1]
    movdqa	.LCPI2_5(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm7
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm1
    por	%xmm7, %xmm1
    shrq	$56, %rdi
    pand	%xmm9, %xmm1
    movd	%edi, %xmm0
    psllq	$56, %xmm0
    por	%xmm1, %xmm0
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 8192(%rsi)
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
    movq	%r13, %xmm2
    pshufd	$68, %xmm2, %xmm1               # xmm1 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movdqa	%xmm1, %xmm4
    psrlq	$24, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    movapd	%xmm4, 96(%rsp)
    movzwl	%r13w, %eax
    movzbl	96(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	104(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm3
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
    movdqu	%xmm0, 8208(%rsi)
    leaq	ir_branch(%rip), %rdx
    movq	%rsi, %rcx
    leaq	8192(%rsi), %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	%r15, %rcx
    callq	asmx_host_graph_block
    testq	%rax, %rax
    je	.LBB2_23
# %bb.35:                               # %next.310
    movq	%rax, %r14
    movl	$16, %edx
    movq	%rax, %rcx
    movq	%r15, %r8
    callq	asmx_host_graph_item
    testq	%rax, %rax
    movl	$1, %eax
    je	.LBB2_24
# %bb.36:                               # %next.318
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
    movq	%xmm0, 80(%rbx)
    movq	%rbx, %rcx
    callq	asmx_clear_defined
    jmp	.LBB2_13
.LBB2_25:                               # %next.142
    leaq	control_switch(%rip), %rdx
    movq	%rbp, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testb	$3, %r13b
    jne	.LBB2_24
# %bb.26:                               # %next.142
    cmpq	$4, %r13
    jb	.LBB2_24
# %bb.27:                               # %next.142
    testq	%rcx, %rcx
    je	.LBB2_24
# %bb.28:                               # %next.331
    movq	16(%r12), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB2_24
# %bb.29:                               # %next.339
    movq	24(%r12), %r15
    movq	%r15, %rcx
    movq	%rbx, %rdx
    callq	control_target
    testq	%rax, %rax
    je	.LBB2_23
# %bb.30:                               # %next.348
    movq	8(%r12), %rcx
    movq	%r14, %rdx
    movq	%rbx, %r8
    movq	288(%rsp), %r9
    callq	asmx_read_operand
    testl	%eax, %eax
    je	.LBB2_39
.LBB2_23:
    movl	$1, %eax
.LBB2_24:                               # %common.ret
    movaps	112(%rsp), %xmm6                # 16-byte Reload
    movaps	128(%rsp), %xmm7                # 16-byte Reload
    movaps	144(%rsp), %xmm8                # 16-byte Reload
    movaps	160(%rsp), %xmm9                # 16-byte Reload
    .seh_startepilogue
    addq	$184, %rsp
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
.LBB2_39:                               # %next.361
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
    movapd	.LCPI2_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8200(%rsi)
    leaq	ir_switch_header(%rip), %rdx
    movq	%rsi, %rcx
    leaq	8192(%rsi), %r8
    movq	%r15, %r9
    callq	asmx_render
    movq	%rax, %rcx
    cmpq	$5, %r13
    jb	.LBB2_50
# %bb.40:                               # %next.381.lr.ph
    leaq	8256(%rsi), %r15
    movl	$4, %ebp
    xorl	%r14d, %r14d
    jmp	.LBB2_42
.LBB2_41:                               # %bb.new_case
                                        #   in Loop: Header=BB2_42 Depth=1
    movq	%rcx, %xmm1
    pshufd	$68, %xmm1, %xmm0               # xmm0 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$16, %xmm2
    movdqa	%xmm0, %xmm3
    psrlq	$24, %xmm3
    movsd	%xmm2, %xmm3                    # xmm3 = xmm2[0],xmm3[1]
    movapd	%xmm3, 80(%rsp)
    movzwl	%cx, %eax
    movzbl	80(%rsp), %ecx
    shll	$16, %ecx
    orl	%eax, %ecx
    movl	88(%rsp), %eax
    shll	$24, %eax
    orl	%ecx, %eax
    movd	%eax, %xmm2
    movdqa	%xmm1, %xmm3
    psrlq	$32, %xmm3
    movdqa	%xmm0, %xmm4
    psrlq	$40, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    psrlq	$48, %xmm1
    psrlq	$56, %xmm0
    movsd	%xmm1, %xmm0                    # xmm0 = xmm1[0],xmm0[1]
    andpd	%xmm6, %xmm0
    andpd	%xmm6, %xmm4
    packuswb	%xmm0, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm2            # xmm2 = xmm2[0],xmm4[0],xmm2[1],xmm4[1]
    leaq	8192(%rsi), %r8
    movq	%xmm2, (%r8)
    movq	64(%rsp), %rcx                  # 8-byte Reload
    leaq	ir_switch_case(%rip), %rdx
    movq	56(%rsp), %r9                   # 8-byte Reload
    callq	asmx_render
    movq	%rax, %rcx
    addq	$8, %r14
    addq	$4, %rbp
    cmpq	%r13, %rbp
    jae	.LBB2_50
.LBB2_42:                               # %next.381
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_48 Depth 2
    movq	(%r12,%rbp,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.43:                               # %next.394
                                        #   in Loop: Header=BB2_42 Depth=1
    movq	%rcx, 64(%rsp)                  # 8-byte Spill
    movq	16(%r12,%rbp,8), %rax
    cmpb	$44, (%rax)
    jne	.LBB2_23
# %bb.44:                               # %next.402
                                        #   in Loop: Header=BB2_42 Depth=1
    movq	24(%r12,%rbp,8), %rcx
    movq	%rcx, 56(%rsp)                  # 8-byte Spill
    movq	%rbx, %rdx
    callq	control_target
    testq	%rax, %rax
    je	.LBB2_23
# %bb.45:                               # %next.411
                                        #   in Loop: Header=BB2_42 Depth=1
    movq	%rbp, 72(%rsp)                  # 8-byte Spill
    movq	8(%r12,%rbp,8), %rcx
    movq	%r15, %rbp
    addq	%r14, %r15
    movq	%r15, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB2_23
# %bb.46:                               # %next.423
                                        #   in Loop: Header=BB2_42 Depth=1
    movq	(%r15), %rcx
    testq	%r14, %r14
    movl	$1, %eax
    movq	%rbp, %r15
    movq	72(%rsp), %rbp                  # 8-byte Reload
    je	.LBB2_41
# %bb.47:                               # %next.430.preheader
                                        #   in Loop: Header=BB2_42 Depth=1
    xorl	%edx, %edx
.LBB2_48:                               # %next.430
                                        #   Parent Loop BB2_42 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
    cmpq	%rcx, (%r15,%rdx)
    je	.LBB2_24
# %bb.49:                               # %bb.duplicate
                                        #   in Loop: Header=BB2_48 Depth=2
    addq	$8, %rdx
    cmpq	%r14, %rdx
    jb	.LBB2_48
    jmp	.LBB2_41
.LBB2_50:                               # %bb.close_switch
    leaq	ir_switch_end(%rip), %rdx
    leaq	8192(%rsi), %r8
    xorl	%r9d, %r9d
    jmp	.LBB2_12
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	control_jump                    # @control_jump
control_jump:
    .asciz	"jmp"

    .globl	control_branch                  # @control_branch
control_branch:
    .asciz	"br"

    .globl	control_branch_zero             # @control_branch_zero
control_branch_zero:
    .asciz	"brz"

    .globl	control_switch                  # @control_switch
control_switch:
    .asciz	"switch"

    .globl	ir_jump                         # @ir_jump
ir_jump:
    .asciz	"  br label %bb.#s\n"

    .globl	ir_label                        # @ir_label
ir_label:
    .asciz	"bb.#s:\n"

    .globl	ir_branch                       # @ir_branch
ir_branch:
    .asciz	"  %cond.#0 = icmp #b i64 #c, 0\n  br i1 %cond.#0, label %bb.#d, label %next.#0\nnext.#0:\n"

    .globl	ir_branch_zero                  # @ir_branch_zero
ir_branch_zero:
    .asciz	"eq"

    .globl	ir_branch_nonzero               # @ir_branch_nonzero
ir_branch_nonzero:
    .asciz	"ne"

    .globl	ir_switch_header                # @ir_switch_header
ir_switch_header:
    .asciz	"  switch i64 #b, label %bb.#s [\n"

    .globl	ir_switch_case                  # @ir_switch_case
ir_switch_case:
    .asciz	"    i64 #0, label %bb.#s\n"

    .globl	ir_switch_end                   # @ir_switch_end
ir_switch_end:
    .asciz	"  ]\n"

    .globl	ir_trap_branch                  # @ir_trap_branch
ir_trap_branch:
    .asciz	"  %trap_cond.#0 = icmp ne i64 #b, 0\n  br i1 %trap_cond.#0, label %trap.#0, label %trap_next.#0\ntrap.#0:\n  call void @llvm.trap()\n  unreachable\ntrap_next.#0:\n"

