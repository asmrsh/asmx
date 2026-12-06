    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	native_atomic_punct;
    .scl	2;
    .type	32;
    .endef
    .text
    .globl	native_atomic_punct             # -- Begin function native_atomic_punct
    .p2align	4
native_atomic_punct:                    # @native_atomic_punct
# %bb.0:                                # %entry
    movq	(%rcx,%rdx,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %r8
    sete	%al
    retq
                                        # -- End function
    .def	native_atomic_order;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_order             # -- Begin function native_atomic_order
    .p2align	4
native_atomic_order:                    # @native_atomic_order
# %bb.0:                                # %entry
    leaq	-1(%rcx), %rax
    cmpq	$3, %rax
    ja	.LBB1_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_native_atomic_emit(%rip), %rax
    movq	-8(%rax,%rcx,8), %rax
    retq
.LBB1_1:
    leaq	native_atomic_relaxed(%rip), %rax
    retq
                                        # -- End function
    .def	asmx_native_atomic_emit;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_native_atomic_emit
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
    .text
    .globl	asmx_native_atomic_emit
    .p2align	4
asmx_native_atomic_emit:                # @asmx_native_atomic_emit
.seh_proc asmx_native_atomic_emit
# %bb.0:                                # %entry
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
    movq	%r9, %rax
    movq	%rdx, %rsi
    movq	144(%rsp), %rdi
    movq	136(%rsp), %rbx
    movq	128(%rsp), %r10
    movq	112(%rsp), %rdx
    movq	120(%rsp), %r9
    leaq	native_atomic_sizes(%rip), %r11
    leaq	(%r11,%r9,2), %r9
    leaq	-1(%r10), %r11
    cmpq	$3, %r11
    ja	.LBB2_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_native_atomic_emit(%rip), %r11
    movq	-8(%r11,%r10,8), %r10
    jmp	.LBB2_3
.LBB2_1:
    leaq	native_atomic_relaxed(%rip), %r10
.LBB2_3:                                # %native_atomic_order.exit
    movq	%r10, %xmm0
    cmpb	$48, (%r8)
    leaq	native_atomic_ignored(%rip), %r11
    cmovneq	%r8, %r11
    pshufd	$68, %xmm0, %xmm1               # xmm1 = xmm0[0,1,0,1]
    movdqa	%xmm0, %xmm2
    movdqa	.LCPI2_1(%rip), %xmm3           # xmm3 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm0, %xmm3
    psrlq	$8, %xmm0
    movdqa	%xmm1, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    psrlq	$24, %xmm2
    psrlq	$32, %xmm1
    movsd	%xmm2, %xmm1                    # xmm1 = xmm2[0],xmm1[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm4
    packuswb	%xmm1, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    por	%xmm4, %xmm3
    movq	%r10, %r8
    shrq	$40, %r8
    movdqa	.LCPI2_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%r8d, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%r10, %r8
    shrq	$48, %r8
    movdqa	.LCPI2_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%r8d, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %r10
    pand	.LCPI2_4(%rip), %xmm2
    movd	%r10d, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
    movd	%r11d, %xmm2
    movq	%r11, %xmm3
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
    movd	%edx, %xmm2
    movq	%rdx, %xmm3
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
    movdqu	%xmm1, 16(%rsi)
    leaq	native_atomic_head(%rip), %rdx
    movq	%rsi, %r8
    callq	asmx_render
    leaq	native_atomic_argument(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rbx, %r9
    callq	asmx_render
    testq	%rdi, %rdi
    je	.LBB2_5
# %bb.4:                                # %next.92
    leaq	native_atomic_argument(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    movq	%rdi, %r9
    callq	asmx_render
.LBB2_5:                                # %bb.finish
    leaq	native_atomic_newline(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_render                     # TAILCALL
    .seh_endproc
                                        # -- End function
    .def	native_atomic_rv_order;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_rv_order          # -- Begin function native_atomic_rv_order
    .p2align	4
native_atomic_rv_order:                 # @native_atomic_rv_order
.seh_proc native_atomic_rv_order
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    cmpb	$0, (%rcx)
    je	.LBB3_1
# %bb.2:                                # %next.117
    movq	%rcx, %rsi
    leaq	native_atomic_rv_aq(%rip), %rdx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    jne	.LBB3_5
# %bb.3:                                # %next.125
    leaq	native_atomic_rv_rl(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB3_5
# %bb.4:                                # %next.133
    leaq	native_atomic_rv_aqrl(%rip), %rdx
    movq	%rsi, %rcx
    callq	asmx_streq
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    setae	%cl
    leaq	-1(,%rcx,4), %rax
    jmp	.LBB3_5
.LBB3_1:
    xorl	%eax, %eax
.LBB3_5:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	native_atomic_fence_operand;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_operand     # -- Begin function native_atomic_fence_operand
    .p2align	4
native_atomic_fence_operand:            # @native_atomic_fence_operand
.seh_proc native_atomic_fence_operand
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
    movq	%rcx, %rdi
    movl	$1, %esi
    leaq	native_atomic_fence_rv(%rip), %rbx
    .p2align	4
.LBB4_1:                                # %next.152
                                        # =>This Inner Loop Header: Depth=1
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB4_4
# %bb.2:                                # %next.159
                                        #   in Loop: Header=BB4_1 Depth=1
    incq	%rsi
    cmpb	$0, 5(%rbx)
    leaq	5(%rbx), %rbx
    jne	.LBB4_1
# %bb.3:
    xorl	%esi, %esi
.LBB4_4:                                # %common.ret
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
    .def	native_atomic_fence_riscv;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_riscv       # -- Begin function native_atomic_fence_riscv
    .p2align	4
native_atomic_fence_riscv:              # @native_atomic_fence_riscv
.seh_proc native_atomic_fence_riscv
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
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r15
    leaq	native_atomic_rv_tso(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_1
# %bb.18:                               # %bb.ordering_tso
    cmpq	$1, %rbx
    jne	.LBB5_20
# %bb.19:
    leaq	native_atomic_acqrel(%rip), %r9
    jmp	.LBB5_17
.LBB5_1:                                # %next.180
    leaq	native_atomic_fence(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB5_20
# %bb.2:                                # %next.188
    cmpq	$1, %rbx
    je	.LBB5_16
# %bb.3:                                # %next.188
    cmpq	$4, %rbx
    jne	.LBB5_20
# %bb.4:                                # %next.196
    movq	16(%r14), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_20
# %bb.5:                                # %next.203
    movq	8(%r14), %r15
    leaq	native_atomic_fence_rv(%rip), %r12
    xorl	%ebx, %ebx
    xorl	%r13d, %r13d
    .p2align	4
.LBB5_6:                                # %next.152.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rcx
    movq	%r12, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_8
# %bb.7:                                # %next.159.i
                                        #   in Loop: Header=BB5_6 Depth=1
    decq	%r13
    cmpb	$0, 5(%r12)
    leaq	5(%r12), %r12
    jne	.LBB5_6
    jmp	.LBB5_21
.LBB5_8:                                # %native_atomic_fence_operand.exit
    cmpq	$1, %r13
    je	.LBB5_20
# %bb.9:                                # %next.210
    movq	24(%r14), %r14
    leaq	native_atomic_fence_rv(%rip), %r15
    movl	$3, %r12d
    xorl	%ebx, %ebx
.LBB5_10:                               # %next.152.i26
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB5_12
# %bb.11:                               # %next.159.i32
                                        #   in Loop: Header=BB5_10 Depth=1
    decq	%r12
    cmpb	$0, 5(%r15)
    leaq	5(%r15), %r15
    jne	.LBB5_10
    jmp	.LBB5_21
.LBB5_12:                               # %native_atomic_fence_operand.exit39
    cmpq	$4, %r12
    je	.LBB5_20
# %bb.13:                               # %next.217
    cmpq	$-3, %r13
    sete	%al
    testq	%r12, %r12
    setne	%cl
    cmpb	%cl, %al
    je	.LBB5_20
# %bb.14:                               # %next.226
    movq	%r12, %rax
    xorq	$1, %rax
    orq	%r13, %rax
    sete	%al
    xorq	$-2, %r13
    xorq	$2, %r12
    orq	%r13, %r12
    leaq	native_atomic_release(%rip), %rcx
    leaq	native_atomic_acquire(%rip), %r9
    cmoveq	%rcx, %r9
    je	.LBB5_17
# %bb.15:                               # %next.226
    testb	%al, %al
    jne	.LBB5_17
.LBB5_16:                               # %bb.sequential.i
    leaq	native_atomic_seq(%rip), %r9
.LBB5_17:                               # %native_atomic_order.exit
    leaq	native_atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movl	$1, %ebx
    jmp	.LBB5_21
.LBB5_20:
    xorl	%ebx, %ebx
.LBB5_21:                               # %common.ret
    movq	%rbx, %rax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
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
    .def	asmx_lower_rv_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_rv_atomic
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
    .globl	asmx_lower_rv_atomic
    .p2align	4
asmx_lower_rv_atomic:                   # @asmx_lower_rv_atomic
.seh_proc asmx_lower_rv_atomic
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
    .seh_endprologue
    movq	(%r8), %r15
    movzwl	(%r15), %eax
    cmpl	$28001, %eax                    # imm = 0x6D61
    jne	.LBB6_4
# %bb.1:                                # %bb.operation
    leaq	-8(%r9), %rdi
    cmpq	$1, %rdi
    jbe	.LBB6_5
.LBB6_2:
    xorl	%r14d, %r14d
.LBB6_3:                                # %common.ret
    movq	%r14, %rax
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
.LBB6_4:                                # %next.277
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
    jmp	native_atomic_fence_riscv       # TAILCALL
.LBB6_5:                                # %next.299.preheader
    movq	%r8, %rsi
    movq	%r9, %r13
    movq	%rcx, 96(%rsp)                  # 8-byte Spill
    movq	%rdx, 80(%rsp)                  # 8-byte Spill
    movq	208(%rsp), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    leaq	native_atomic_rv(%rip), %rbx
    leaq	native_atomic_rv+8(%rip), %rbp
    xorl	%r14d, %r14d
    jmp	.LBB6_7
    .p2align	4
.LBB6_6:                                # %bb.advance
                                        #   in Loop: Header=BB6_7 Depth=1
    leaq	9(%rbp), %rbx
    cmpb	$0, 9(%rbp)
    leaq	17(%rbp), %rbp
    je	.LBB6_3
.LBB6_7:                                # %next.299
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rcx
    callq	strlen
    movq	%rax, %r12
    movq	%r15, %rcx
    movq	%rbx, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    jne	.LBB6_6
# %bb.8:                                # %next.311
                                        #   in Loop: Header=BB6_7 Depth=1
    cmpb	$46, (%r15,%r12)
    jne	.LBB6_6
# %bb.9:                                # %bb.size
    addq	%r12, %r15
    movzbl	1(%r15), %eax
    xorl	%ebx, %ebx
    addl	$-98, %eax
    cmpl	$21, %eax
    ja	.LBB6_2
# %bb.10:                               # %bb.size
    leaq	.LJTI6_0(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB6_11:                               # %bb.double
    cmpq	$11, 88(%rsp)                   # 8-byte Folded Reload
    je	.LBB6_2
# %bb.33:
    movl	$3, %ebx
    movb	$1, %r12b
    jmp	.LBB6_16
.LBB6_13:                               # %bb.half
    movl	$1, %ebx
    jmp	.LBB6_15
.LBB6_14:                               # %bb.word
    movl	$2, %ebx
.LBB6_15:
    xorl	%r12d, %r12d
.LBB6_16:                               # %bb.syntax
    addq	$2, %r15
    cmpb	$0, (%r15)
    je	.LBB6_21
# %bb.17:                               # %next.117.i
    leaq	native_atomic_rv_aq(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$1, %r14d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.18:                               # %next.125.i
    leaq	native_atomic_rv_rl(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$2, %r14d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.19:                               # %next.133.i
    leaq	native_atomic_rv_aqrl(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    movl	$3, %r14d
    testq	%rax, %rax
    jne	.LBB6_22
    jmp	.LBB6_2
.LBB6_21:
    xorl	%r14d, %r14d
.LBB6_22:                               # %next.339
    movq	16(%rsi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_2
# %bb.23:                               # %next.346
    movq	%rsi, %rax
    movq	32(%rsi), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_2
# %bb.24:                               # %next.353
    movq	-24(%rax,%r13,8), %rdx
    cmpb	$40, (%rdx)
    jne	.LBB6_2
# %bb.25:                               # %next.363
    movq	-8(%rax,%r13,8), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB6_2
# %bb.26:                               # %next.373
    testq	%rdi, %rdi
    je	.LBB6_37
# %bb.27:                               # %next.375
    movq	40(%rax), %rcx
    movq	80(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB6_2
# %bb.28:                               # %next.384
    movq	80(%rsp), %rax                  # 8-byte Reload
    cmpq	$0, (%rax)
    movq	%rsi, %rax
    jne	.LBB6_2
.LBB6_37:                               # %bb.operands
    movq	8(%rax), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_2
# %bb.38:                               # %next.395
    movq	%rax, %r15
    movq	24(%rsi), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_2
# %bb.39:                               # %next.402
    movq	%rax, %rdi
    movq	-16(%rsi,%r13,8), %rcx
    callq	asmx_rv_register
    testq	%rax, %rax
    je	.LBB6_2
# %bb.40:                               # %next.414
    xorl	%ecx, %ecx
    cmpb	$2, 8(%rbp)
    cmoveq	%r15, %rcx
    movq	%rcx, 64(%rsp)
    movq	%rbp, 56(%rsp)
    movq	%r14, 48(%rsp)
    movq	%rbx, 40(%rsp)
    movq	%rdi, 32(%rsp)
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movq	80(%rsp), %rdx                  # 8-byte Reload
    movq	%r15, %r8
    movq	%rax, %r9
    callq	asmx_native_atomic_emit
    cmpb	$48, (%r15)
    sete	%cl
    orb	%cl, %r12b
    movl	$1, %r14d
    jne	.LBB6_3
# %bb.41:                               # %next.452
    movq	$-8, %rdx
    movl	%ebx, %ecx
    shlq	%cl, %rdx
    addb	$64, %dl
    movzbl	%dl, %ecx
    movd	%ecx, %xmm0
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
    movapd	.LCPI6_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movq	80(%rsp), %r8                   # 8-byte Reload
    movdqu	%xmm0, (%r8)
    leaq	native_atomic_extend(%rip), %rdx
    movq	%rax, %rcx
    xorl	%r9d, %r9d
    callq	asmx_render
    cmpq	$11, 88(%rsp)                   # 8-byte Folded Reload
    jne	.LBB6_3
# %bb.42:                               # %next.475
    leaq	native_atomic_32(%rip), %rdx
    movq	%rax, %rcx
    movq	80(%rsp), %r8                   # 8-byte Reload
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB6_3
    .section	.rdata,"dr"
    .p2align	2, 0x0
.LJTI6_0:
    .long	.LBB6_15-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_11-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_13-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_2-.LJTI6_0
    .long	.LBB6_14-.LJTI6_0
    .text
    .seh_endproc
                                        # -- End function
    .def	native_atomic_fence_a64;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_a64         # -- Begin function native_atomic_fence_a64
    .p2align	4
native_atomic_fence_a64:                # @native_atomic_fence_a64
.seh_proc native_atomic_fence_a64
# %bb.0:                                # %entry
    pushq	%r15
    .seh_pushreg %r15
    pushq	%r14
    .seh_pushreg %r14
    pushq	%r12
    .seh_pushreg %r12
    pushq	%rsi
    .seh_pushreg %rsi
    pushq	%rdi
    .seh_pushreg %rdi
    pushq	%rbx
    .seh_pushreg %rbx
    subq	$40, %rsp
    .seh_stackalloc 40
    .seh_endprologue
    cmpq	$2, %r9
    jne	.LBB7_9
# %bb.1:                                # %next.494
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	8(%r8), %rbx
    leaq	native_atomic_fence_arm(%rip), %r14
    leaq	native_atomic_fence_arm+4(%rip), %r12
    .p2align	4
.LBB7_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rcx
    callq	strlen
    movq	%rax, %r15
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    je	.LBB7_3
# %bb.13:                               # %bb.scope
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	%r12, %r14
    cmpb	$0, (%r12)
    leaq	4(%r12), %r12
    jne	.LBB7_2
# %bb.4:                                # %bb.suffix
    cmpb	$0, (%rbx)
    je	.LBB7_5
.LBB7_6:                                # %next.522
    movzwl	(%rbx), %eax
    cmpq	$29811, %rax                    # imm = 0x7473
    je	.LBB7_8
# %bb.7:                                # %next.522
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB7_9
.LBB7_8:                                # %next.533
    cmpb	$0, 2(%rbx)
    je	.LBB7_11
.LBB7_9:
    xorl	%eax, %eax
    jmp	.LBB7_10
.LBB7_3:                                # %bb.scoped
    addq	%r15, %rbx
    cmpb	$0, (%rbx)
    jne	.LBB7_6
.LBB7_5:
    leaq	native_atomic_seq(%rip), %r9
    jmp	.LBB7_12
.LBB7_11:                               # %next.537
    cmpl	$25708, %eax                    # imm = 0x646C
    leaq	native_atomic_acquire(%rip), %rax
    leaq	native_atomic_release(%rip), %r9
    cmoveq	%rax, %r9
.LBB7_12:                               # %native_atomic_order.exit
    leaq	native_atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movl	$1, %eax
.LBB7_10:                               # %common.ret
    .seh_startepilogue
    addq	$40, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_arm_atomic;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_arm_atomic           # -- Begin function asmx_lower_arm_atomic
    .p2align	4
asmx_lower_arm_atomic:                  # @asmx_lower_arm_atomic
.seh_proc asmx_lower_arm_atomic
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
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r15
    leaq	native_atomic_dmb(%rip), %rdx
    movq	%r15, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB8_10
# %bb.1:                                # %bb.fence
    cmpq	$2, %r14
    jne	.LBB8_23
# %bb.2:                                # %next.494.i
    movq	8(%rbx), %rbx
    leaq	native_atomic_fence_arm(%rip), %r14
    leaq	native_atomic_fence_arm+4(%rip), %r12
    .p2align	4
.LBB8_3:                                # %next.501.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rcx
    callq	strlen
    movq	%rax, %r15
    movq	%rbx, %rcx
    movq	%r14, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    je	.LBB8_17
# %bb.4:                                # %bb.scope.i
                                        #   in Loop: Header=BB8_3 Depth=1
    movq	%r12, %r14
    cmpb	$0, (%r12)
    leaq	4(%r12), %r12
    jne	.LBB8_3
# %bb.5:                                # %bb.suffix.i
    cmpb	$0, (%rbx)
    je	.LBB8_18
.LBB8_6:                                # %next.522.i
    movzwl	(%rbx), %eax
    cmpq	$29811, %rax                    # imm = 0x7473
    je	.LBB8_8
# %bb.7:                                # %next.522.i
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB8_23
.LBB8_8:                                # %next.533.i
    cmpb	$0, 2(%rbx)
    jne	.LBB8_23
# %bb.26:                               # %next.537.i
    cmpl	$25708, %eax                    # imm = 0x646C
    leaq	native_atomic_acquire(%rip), %rax
    leaq	native_atomic_release(%rip), %r9
    cmoveq	%rax, %r9
    jmp	.LBB8_27
.LBB8_10:                               # %next.568
    cmpq	$8, %r14
    je	.LBB8_12
# %bb.11:                               # %next.568
    cmpq	$6, %r14
    jne	.LBB8_23
.LBB8_12:                               # %next.577
    leaq	native_atomic_arm(%rip), %r12
    leaq	native_atomic_arm+8(%rip), %rbp
    .p2align	4
.LBB8_13:                               # %next.582
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rcx
    callq	strlen
    movq	%rax, %r13
    movq	%r15, %rcx
    movq	%r12, %rdx
    movq	%rax, %r8
    callq	strncmp
    testl	%eax, %eax
    je	.LBB8_19
# %bb.14:                               # %next.594
                                        #   in Loop: Header=BB8_13 Depth=1
    leaq	9(%rbp), %r12
    cmpb	$0, 9(%rbp)
    leaq	17(%rbp), %rbp
    jne	.LBB8_13
    jmp	.LBB8_23
.LBB8_17:                               # %bb.scoped.i
    addq	%r15, %rbx
    cmpb	$0, (%rbx)
    jne	.LBB8_6
.LBB8_18:
    leaq	native_atomic_seq(%rip), %r9
.LBB8_27:                               # %native_atomic_order.exit.i
    leaq	native_atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
.LBB8_28:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB8_29
.LBB8_19:                               # %bb.suffix
    cmpq	$6, %r14
    sete	%al
    movzbl	8(%rbp), %r12d
    cmpb	$2, %r12b
    sbbb	$0, %al
    je	.LBB8_23
# %bb.20:                               # %next.608
    movq	%r13, %rax
    addq	%r15, %r13
    movzbl	(%r15,%rax), %r8d
    xorl	%ecx, %ecx
    cmpb	$97, %r8b
    sete	%cl
    movzbl	(%rcx,%r13), %r9d
    xorl	%eax, %eax
    cmpb	$108, %r9b
    sete	%dl
    cmpb	$2, %r12b
    jne	.LBB8_30
# %bb.21:                               # %next.608
    cmpb	$97, %r8b
    je	.LBB8_23
.LBB8_30:                               # %next.634
    cmpb	$108, %r9b
    sete	%r9b
    cmpb	$97, %r8b
    sete	%r8b
    cmpb	$3, %r12b
    jb	.LBB8_33
# %bb.31:                               # %next.634
    orb	%r9b, %r8b
    jne	.LBB8_23
.LBB8_33:                               # %next.643
    movb	%dl, %al
    leaq	(%rcx,%rax,2), %rdx
    cmpb	$3, %r12b
    movl	$1, %r8d
    cmovneq	%rdx, %r8
    cmpb	$4, %r12b
    movl	$2, %r9d
    cmovneq	%r8, %r9
    movq	8(%rbx), %r8
    movzbl	(%r8), %r15d
    leal	-121(%r15), %edx
    cmpb	$-2, %dl
    jb	.LBB8_23
# %bb.35:                               # %next.666
    addq	%rcx, %r13
    movzbl	(%r13,%rax), %ecx
    testb	%cl, %cl
    je	.LBB8_38
# %bb.36:                               # %next.670
    cmpl	$120, %r15d
    je	.LBB8_23
# %bb.47:                               # %next.672
    cmpb	$0, 1(%r13,%rax)
    jne	.LBB8_23
# %bb.50:                               # %next.676
    cmpb	$104, %cl
    je	.LBB8_52
# %bb.51:                               # %next.676
    movzbl	%cl, %eax
    cmpl	$98, %eax
    jne	.LBB8_23
.LBB8_52:                               # %next.685
    xorl	%r13d, %r13d
    cmpb	$98, %cl
    setne	%r13b
    jmp	.LBB8_39
.LBB8_38:                               # %bb.natural
    xorl	%r13d, %r13d
    cmpl	$119, %r15d
    sete	%r13b
    xorq	$3, %r13
.LBB8_39:                               # %bb.shape
    movq	16(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB8_23
# %bb.40:                               # %next.696
    xorl	%eax, %eax
    cmpq	$6, %r14
    setne	%al
    shll	$4, %eax
    movq	24(%rax,%rbx), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB8_23
# %bb.41:                               # %next.706
    addq	$24, %rax
    movq	16(%rbx,%rax), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB8_23
# %bb.42:                               # %next.716
    movq	%r8, 96(%rsp)                   # 8-byte Spill
    movq	%r9, 88(%rsp)                   # 8-byte Spill
    movq	8(%rbx,%rax), %rcx
    movl	$120, %edx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB8_23
# %bb.43:                               # %next.731
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	96(%rsp), %rcx                  # 8-byte Reload
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB8_23
# %bb.44:                               # %next.740
    cmpq	$6, %r14
    jne	.LBB8_58
# %bb.45:                               # %bb.short_form
    cmpb	$3, %r12b
    jne	.LBB8_61
# %bb.46:                               # %next.777
    movq	%rax, %r8
    leaq	native_atomic_zero(%rip), %rax
    jmp	.LBB8_62
.LBB8_58:                               # %next.744
    movq	%rax, %r14
    movq	32(%rbx), %rax
    cmpb	$44, (%rax)
    jne	.LBB8_23
# %bb.59:                               # %next.751
    movq	24(%rbx), %rcx
    movq	%r15, %rdx
    movq	%rsi, %r8
    callq	asmx_arm_register
    testq	%rax, %rax
    je	.LBB8_23
# %bb.60:                               # %next.762
    movq	%rax, %r8
    xorl	%ecx, %ecx
    cmpb	$1, %r12b
    movq	%r14, %rax
    cmoveq	%r8, %rax
    cmoveq	%r14, %r8
    cmoveq	%r14, %rcx
    jmp	.LBB8_63
.LBB8_23:
    xorl	%eax, %eax
.LBB8_29:                               # %common.ret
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
.LBB8_61:
    leaq	native_atomic_zero(%rip), %r8
.LBB8_62:                               # %bb.emit
    xorl	%ecx, %ecx
.LBB8_63:                               # %bb.emit
    movq	%rcx, 64(%rsp)
    movq	%rbp, 56(%rsp)
    movq	88(%rsp), %rcx                  # 8-byte Reload
    movq	%rcx, 48(%rsp)
    movq	%r13, 40(%rsp)
    movq	%rax, 32(%rsp)
    movq	%rdi, %rcx
    movq	%rsi, %rdx
    movq	80(%rsp), %r9                   # 8-byte Reload
    callq	asmx_native_atomic_emit
    jmp	.LBB8_28
    .seh_endproc
                                        # -- End function
    .def	native_atomic_fence_x64;
    .scl	2;
    .type	32;
    .endef
    .globl	native_atomic_fence_x64         # -- Begin function native_atomic_fence_x64
    .p2align	4
native_atomic_fence_x64:                # @native_atomic_fence_x64
.seh_proc native_atomic_fence_x64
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
    cmpq	$1, %r9
    jne	.LBB9_8
# %bb.1:                                # %next.821
    movq	%r8, %rbx
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    leaq	native_atomic_mfence(%rip), %rdx
    movq	%r8, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_4
# %bb.2:
    leaq	native_atomic_seq(%rip), %r9
    jmp	.LBB9_3
.LBB9_4:                                # %next.829
    leaq	native_atomic_lfence(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_6
# %bb.5:
    leaq	native_atomic_acquire(%rip), %r9
    jmp	.LBB9_3
.LBB9_6:                                # %next.837
    leaq	native_atomic_sfence(%rip), %rdx
    movq	%rbx, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB9_8
# %bb.7:
    leaq	native_atomic_release(%rip), %r9
.LBB9_3:                                # %bb.emit
    leaq	native_atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB9_9
.LBB9_8:
    xorl	%eax, %eax
.LBB9_9:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_x86_atomic;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_lower_x86_atomic
.LCPI10_0:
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
    .globl	asmx_lower_x86_atomic
    .p2align	4
asmx_lower_x86_atomic:                  # @asmx_lower_x86_atomic
.seh_proc asmx_lower_x86_atomic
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
    .seh_endprologue
    movq	%r9, %r14
    movq	%r8, %r15
    movq	%rdx, %rsi
    movq	%rcx, %rdi
    movq	(%r8), %r12
    leaq	native_atomic_lock(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    movq	%rax, %rbp
    testq	%rax, %rax
    je	.LBB10_3
# %bb.1:                                # %next.875
    cmpq	$2, %r14
    jb	.LBB10_2
# %bb.6:                                # %next.879
    decq	%r14
    movq	8(%r15), %r12
    addq	$8, %r15
    jmp	.LBB10_7
.LBB10_3:                               # %bb.unprefixed
    cmpq	$1, %r14
    jne	.LBB10_7
# %bb.4:                                # %next.821.i
    leaq	native_atomic_mfence(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_17
# %bb.5:
    leaq	native_atomic_seq(%rip), %r9
    jmp	.LBB10_25
.LBB10_7:                               # %bb.opcode
    leaq	native_atomic_x86(%rip), %rbx
    xorl	%r13d, %r13d
    .p2align	4
.LBB10_8:                               # %next.906
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rcx
    movq	%rbx, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB10_10
# %bb.9:                                # %next.913
                                        #   in Loop: Header=BB10_8 Depth=1
    cmpb	$0, 19(%rbx)
    leaq	19(%rbx), %rbx
    jne	.LBB10_8
    jmp	.LBB10_27
.LBB10_10:                              # %bb.decoded
    movzbl	17(%rbx), %r13d
    xorl	%eax, %eax
    cmpb	$2, %r13b
    sete	%al
    orq	%rax, %rbp
    je	.LBB10_2
# %bb.11:                               # %next.924
    movzbl	18(%rbx), %ebp
    cmpb	$4, %r13b
    jne	.LBB10_15
# %bb.12:                               # %bb.unary_operands
    leaq	-10(%r14), %rax
    cmpq	$-6, %rax
    jb	.LBB10_2
# %bb.19:
    leaq	native_atomic_one(%rip), %r12
    movq	$-1, %rax
    movl	$8, %ecx
    jmp	.LBB10_32
.LBB10_15:                              # %next.934
    leaq	-12(%r14), %rax
    cmpq	$-6, %rax
    jb	.LBB10_2
# %bb.20:                               # %next.940
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_2
# %bb.21:                               # %next.947
    leaq	native_atomic_x86_widths(%rip), %rax
    movzbl	(%rbp,%rax), %edx
    movq	8(%r15), %rcx
    testb	%r13b, %r13b
    je	.LBB10_29
# %bb.22:                               # %next.953
    callq	asmx_x86_register
    jmp	.LBB10_30
.LBB10_17:                              # %next.829.i
    leaq	native_atomic_lfence(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_23
# %bb.18:
    leaq	native_atomic_acquire(%rip), %r9
    jmp	.LBB10_25
.LBB10_23:                              # %next.837.i
    leaq	native_atomic_sfence(%rip), %rdx
    movq	%r12, %rcx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB10_2
# %bb.24:
    leaq	native_atomic_release(%rip), %r9
.LBB10_25:                              # %bb.emit.i
    leaq	native_atomic_fence_ir(%rip), %rdx
    movq	%rdi, %rcx
    movq	%rsi, %r8
    callq	asmx_render
.LBB10_26:                              # %common.ret
    movl	$1, %r13d
    jmp	.LBB10_27
.LBB10_29:                              # %bb.literal
    movq	%rsi, %r8
    callq	asmx_x86_operand
.LBB10_30:                              # %bb.memory
    movq	%rax, %r12
    testq	%rax, %rax
    je	.LBB10_2
# %bb.31:
    movq	$-3, %rax
    movl	$24, %ecx
.LBB10_32:                              # %bb.render
    addq	%rcx, %r15
    addq	%rax, %r14
    movq	%rdi, %rcx
    movq	%r15, %rdx
    movq	%r14, %r8
    movq	%rsi, %r9
    callq	asmx_x86_address
    testq	%rax, %rax
    je	.LBB10_2
# %bb.33:                               # %next.993
    leaq	native_atomic_x86_base(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    addq	$9, %rbx
    cmpb	$3, %r13b
    jne	.LBB10_36
# %bb.34:                               # %bb.compare
    leaq	native_atomic_x86_cmp_before(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    leaq	native_atomic_rax(%rip), %r8
    movq	%r8, 64(%rsp)
    movq	%rbx, 56(%rsp)
    movq	%rbp, 40(%rsp)
    movq	%r12, 32(%rsp)
    movq	$3, 48(%rsp)
    leaq	native_atomic_x86_address(%rip), %r9
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_native_atomic_emit
    leaq	native_atomic_x86_cmp_after(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movq	176(%rsp), %rax
    movb	$56, (%rax)
    jmp	.LBB10_26
.LBB10_2:
    xorl	%r13d, %r13d
.LBB10_27:                              # %common.ret
    movq	%r13, %rax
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
.LBB10_36:                              # %next.1060
    leal	-1(%r13), %ecx
    movl	%ebp, %edi
    orb	%cl, %dil
    cmpb	$2, %cl
    leaq	native_atomic_zero(%rip), %rcx
    cmovbq	%r12, %rcx
    cmpb	$2, %dil
    leaq	native_atomic_x86_old(%rip), %r8
    cmovaeq	%rcx, %r8
    movq	%rbx, 56(%rsp)
    movq	%rbp, 40(%rsp)
    movq	%r12, 32(%rsp)
    movq	$0, 64(%rsp)
    movq	$3, 48(%rsp)
    leaq	native_atomic_x86_address(%rip), %r9
    movq	%rax, %rcx
    movq	%rsi, %rdx
    callq	asmx_native_atomic_emit
    cmpb	$2, %r13b
    je	.LBB10_38
# %bb.37:                               # %next.1062
    movq	176(%rsp), %rcx
    movb	$0, (%rcx)
.LBB10_38:                              # %bb.preserve
    movl	$1, %r13d
    cmpb	$1, %dil
    ja	.LBB10_27
# %bb.39:                               # %next.1066
    testq	%rbp, %rbp
    leaq	native_atomic_keep_byte(%rip), %rcx
    leaq	native_atomic_keep_word(%rip), %r9
    cmoveq	%rcx, %r9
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
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%rsi)
    leaq	native_atomic_x86_low(%rip), %rdx
    movq	%rax, %rcx
    movq	%rsi, %r8
    callq	asmx_render
    jmp	.LBB10_27
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	native_atomic_rv                # @native_atomic_rv
native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"

    .globl	native_atomic_arm               # @native_atomic_arm
native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"

    .globl	native_atomic_sizes             # @native_atomic_sizes
native_atomic_sizes:
    .asciz	"1\0002\0004\0008"

    .globl	native_atomic_relaxed           # @native_atomic_relaxed
native_atomic_relaxed:
    .asciz	"monotonic"

    .globl	native_atomic_acquire           # @native_atomic_acquire
native_atomic_acquire:
    .asciz	"acquire"

    .globl	native_atomic_release           # @native_atomic_release
native_atomic_release:
    .asciz	"release"

    .globl	native_atomic_seq               # @native_atomic_seq
native_atomic_seq:
    .asciz	"seq_cst"

    .globl	native_atomic_acqrel            # @native_atomic_acqrel
native_atomic_acqrel:
    .asciz	"acq_rel"

    .globl	native_atomic_ignored           # @native_atomic_ignored
native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"

    .globl	native_atomic_zero              # @native_atomic_zero
native_atomic_zero:
    .asciz	"0"

    .globl	native_atomic_rv_aq             # @native_atomic_rv_aq
native_atomic_rv_aq:
    .asciz	".aq"

    .globl	native_atomic_rv_rl             # @native_atomic_rv_rl
native_atomic_rv_rl:
    .asciz	".rl"

    .globl	native_atomic_rv_aqrl           # @native_atomic_rv_aqrl
native_atomic_rv_aqrl:
    .asciz	".aqrl"

    .globl	native_atomic_rv_tso            # @native_atomic_rv_tso
native_atomic_rv_tso:
    .asciz	"fence.tso"

    .globl	native_atomic_fence             # @native_atomic_fence
native_atomic_fence:
    .asciz	"fence"

    .globl	native_atomic_dmb               # @native_atomic_dmb
native_atomic_dmb:
    .asciz	"dmb"

    .globl	native_atomic_x86               # @native_atomic_x86
native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"

    .globl	native_atomic_lock              # @native_atomic_lock
native_atomic_lock:
    .asciz	"lock"

    .globl	native_atomic_mfence            # @native_atomic_mfence
native_atomic_mfence:
    .asciz	"mfence"

    .globl	native_atomic_lfence            # @native_atomic_lfence
native_atomic_lfence:
    .asciz	"lfence"

    .globl	native_atomic_sfence            # @native_atomic_sfence
native_atomic_sfence:
    .asciz	"sfence"

    .globl	native_atomic_x86_widths        # @native_atomic_x86_widths
native_atomic_x86_widths:
    .ascii	"1248"

    .globl	native_atomic_one               # @native_atomic_one
native_atomic_one:
    .asciz	"1"

    .globl	native_atomic_rax               # @native_atomic_rax
native_atomic_rax:
    .asciz	"rax"

    .globl	native_atomic_x86_address       # @native_atomic_x86_address
native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"

    .globl	native_atomic_x86_old           # @native_atomic_x86_old
native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"

    .globl	native_atomic_x86_base          # @native_atomic_x86_base
native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"

    .globl	native_atomic_x86_cmp_before    # @native_atomic_x86_cmp_before
native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"

    .globl	native_atomic_x86_cmp_after     # @native_atomic_x86_cmp_after
native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"

    .globl	native_atomic_x86_low           # @native_atomic_x86_low
native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"

    .globl	native_atomic_keep_byte         # @native_atomic_keep_byte
native_atomic_keep_byte:
    .asciz	"-256"

    .globl	native_atomic_keep_word         # @native_atomic_keep_word
native_atomic_keep_word:
    .asciz	"-65536"

    .globl	native_atomic_fence_rv          # @native_atomic_fence_rv
native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"

    .globl	native_atomic_fence_arm         # @native_atomic_fence_arm
native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"

    .globl	native_atomic_head              # @native_atomic_head
native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"

    .globl	native_atomic_argument          # @native_atomic_argument
native_atomic_argument:
    .asciz	", #s"

    .globl	native_atomic_newline           # @native_atomic_newline
native_atomic_newline:
    .asciz	"\n"

    .globl	native_atomic_extend            # @native_atomic_extend
native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"

    .globl	native_atomic_32                # @native_atomic_32
native_atomic_32:
    .asciz	"    mov32 #b, #b\n"

    .globl	native_atomic_fence_ir          # @native_atomic_fence_ir
native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"

    .p2align	3, 0x0                          # @switch.table.asmx_native_atomic_emit
.Lswitch.table.asmx_native_atomic_emit:
    .quad	native_atomic_acquire
    .quad	native_atomic_release
    .quad	native_atomic_seq
    .quad	native_atomic_acqrel

