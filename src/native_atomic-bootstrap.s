    .att_syntax
    .file	"<stdin>"
    .text
    .globl	native_atomic_punct             # -- Begin function native_atomic_punct
    .type	native_atomic_punct,@function
native_atomic_punct:                    # @native_atomic_punct
# %bb.0:                                # %entry
    movq	(%rdi,%rsi,8), %rax
    movzbl	(%rax), %ecx
    xorl	%eax, %eax
    cmpq	%rcx, %rdx
    sete	%al
    retq
.Lfunc_end0:
    .size	native_atomic_punct, .Lfunc_end0-native_atomic_punct
                                        # -- End function
    .globl	native_atomic_order             # -- Begin function native_atomic_order
    .type	native_atomic_order,@function
native_atomic_order:                    # @native_atomic_order
# %bb.0:                                # %entry
    leaq	-1(%rdi), %rax
    cmpq	$3, %rax
    ja	.LBB1_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_native_atomic_emit(%rip), %rax
    movq	-8(%rax,%rdi,8), %rax
    retq
.LBB1_1:
    movq	native_atomic_relaxed@GOTPCREL(%rip), %rax
    retq
.Lfunc_end1:
    .size	native_atomic_order, .Lfunc_end1-native_atomic_order
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_native_atomic_emit,@function
asmx_native_atomic_emit:                # @asmx_native_atomic_emit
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
    movq	%rsi, %rbx
    movq	32(%rsp), %rax
    addq	%r9, %r9
    leaq	-1(%rax), %rsi
    cmpq	$3, %rsi
    ja	.LBB2_1
# %bb.2:                                # %switch.lookup
    leaq	.Lswitch.table.asmx_native_atomic_emit(%rip), %rsi
    movq	-8(%rsi,%rax,8), %rax
    jmp	.LBB2_3
.LBB2_1:
    movq	native_atomic_relaxed@GOTPCREL(%rip), %rax
.LBB2_3:                                # %native_atomic_order.exit
    movq	48(%rsp), %r14
    addq	native_atomic_sizes@GOTPCREL(%rip), %r9
    movq	40(%rsp), %r15
    movq	%rax, %xmm1
    cmpb	$48, (%rdx)
    jne	.LBB2_5
# %bb.4:                                # %native_atomic_order.exit
    movq	native_atomic_ignored@GOTPCREL(%rip), %rdx
.LBB2_5:                                # %native_atomic_order.exit
    pshufd	$68, %xmm1, %xmm2               # xmm2 = xmm1[0,1,0,1]
    movdqa	%xmm1, %xmm0
    psrlq	$8, %xmm0
    movdqa	%xmm2, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm0, %xmm3                    # xmm3 = xmm0[0],xmm3[1]
    movdqa	%xmm1, %xmm0
    psrlq	$24, %xmm0
    psrlq	$32, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movapd	.LCPI2_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm2
    andpd	%xmm0, %xmm3
    packuswb	%xmm2, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    movdqa	.LCPI2_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    pandn	%xmm1, %xmm2
    por	%xmm3, %xmm2
    movq	%rax, %rsi
    shrq	$40, %rsi
    movdqa	.LCPI2_2(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm2
    movd	%esi, %xmm3
    psllq	$40, %xmm3
    pandn	%xmm3, %xmm1
    por	%xmm2, %xmm1
    movq	%rax, %rsi
    shrq	$48, %rsi
    movdqa	.LCPI2_3(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%esi, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	.LCPI2_4(%rip), %xmm2
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm2, %xmm1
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
    movdqu	%xmm1, (%rbx)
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
    andpd	%xmm0, %xmm3
    andpd	%xmm0, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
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
    movdqu	%xmm1, 16(%rbx)
    movq	native_atomic_head@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdx
    movq	%r9, %rcx
    callq	asmx_render@PLT
    movq	native_atomic_argument@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    callq	asmx_render@PLT
    testq	%r14, %r14
    je	.LBB2_7
# %bb.6:                                # %next.92
    movq	native_atomic_argument@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    movq	%r14, %rcx
    callq	asmx_render@PLT
.LBB2_7:                                # %bb.finish
    movq	native_atomic_newline@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%rbx, %rdx
    xorl	%ecx, %ecx
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_render@PLT                 # TAILCALL
.Lfunc_end2:
    .size	asmx_native_atomic_emit, .Lfunc_end2-asmx_native_atomic_emit
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_rv_order          # -- Begin function native_atomic_rv_order
    .type	native_atomic_rv_order,@function
native_atomic_rv_order:                 # @native_atomic_rv_order
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    cmpb	$0, (%rdi)
    je	.LBB3_1
# %bb.2:                                # %next.117
    movq	%rdi, %rbx
    movq	native_atomic_rv_aq@GOTPCREL(%rip), %rsi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$1, %eax
    testq	%rcx, %rcx
    je	.LBB3_3
.LBB3_5:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB3_1:
    .cfi_def_cfa_offset 16
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.LBB3_3:                                # %next.125
    .cfi_def_cfa_offset 16
    movq	native_atomic_rv_rl@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %rcx
    movl	$2, %eax
    testq	%rcx, %rcx
    jne	.LBB3_5
# %bb.4:                                # %next.133
    movq	native_atomic_rv_aqrl@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    callq	asmx_streq@PLT
    xorl	%ecx, %ecx
    cmpq	$1, %rax
    setae	%cl
    leaq	-1(,%rcx,4), %rax
    popq	%rbx
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end3:
    .size	native_atomic_rv_order, .Lfunc_end3-native_atomic_rv_order
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_operand     # -- Begin function native_atomic_fence_operand
    .type	native_atomic_fence_operand,@function
native_atomic_fence_operand:            # @native_atomic_fence_operand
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
    movq	%rdi, %r14
    movl	$1, %ebx
    movq	native_atomic_fence_rv@GOTPCREL(%rip), %r15
    .p2align	4
.LBB4_1:                                # %next.152
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB4_4
# %bb.2:                                # %next.159
                                        #   in Loop: Header=BB4_1 Depth=1
    incq	%rbx
    cmpb	$0, 5(%r15)
    leaq	5(%r15), %r15
    jne	.LBB4_1
# %bb.3:
    xorl	%ebx, %ebx
.LBB4_4:                                # %common.ret
    movq	%rbx, %rax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end4:
    .size	native_atomic_fence_operand, .Lfunc_end4-native_atomic_fence_operand
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_riscv       # -- Begin function native_atomic_fence_riscv
    .type	native_atomic_fence_riscv,@function
native_atomic_fence_riscv:              # @native_atomic_fence_riscv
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
    pushq	%rax
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rcx, %r15
    movq	%rdx, %r12
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	(%rdx), %r13
    movq	native_atomic_rv_tso@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_1
# %bb.21:                               # %bb.ordering_tso
    cmpq	$1, %r15
    jne	.LBB5_23
# %bb.22:
    movq	native_atomic_acqrel@GOTPCREL(%rip), %rcx
    jmp	.LBB5_20
.LBB5_1:                                # %next.180
    movq	native_atomic_fence@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB5_23
# %bb.2:                                # %next.188
    cmpq	$1, %r15
    je	.LBB5_19
# %bb.3:                                # %next.188
    cmpq	$4, %r15
    jne	.LBB5_23
# %bb.4:                                # %next.196
    movq	16(%r12), %rax
    cmpb	$44, (%rax)
    jne	.LBB5_23
# %bb.5:                                # %next.203
    movq	%rbx, (%rsp)                    # 8-byte Spill
    movq	8(%r12), %r13
    movq	native_atomic_fence_rv@GOTPCREL(%rip), %rbp
    xorl	%r15d, %r15d
    xorl	%ebx, %ebx
    .p2align	4
.LBB5_6:                                # %next.152.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r13, %rdi
    movq	%rbp, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_8
# %bb.7:                                # %next.159.i
                                        #   in Loop: Header=BB5_6 Depth=1
    decq	%rbx
    cmpb	$0, 5(%rbp)
    leaq	5(%rbp), %rbp
    jne	.LBB5_6
    jmp	.LBB5_24
.LBB5_8:                                # %native_atomic_fence_operand.exit
    cmpq	$1, %rbx
    je	.LBB5_23
# %bb.9:                                # %next.210
    movq	24(%r12), %r12
    movq	native_atomic_fence_rv@GOTPCREL(%rip), %r13
    movl	$3, %ebp
    xorl	%r15d, %r15d
.LBB5_10:                               # %next.152.i26
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB5_12
# %bb.11:                               # %next.159.i32
                                        #   in Loop: Header=BB5_10 Depth=1
    decq	%rbp
    cmpb	$0, 5(%r13)
    leaq	5(%r13), %r13
    jne	.LBB5_10
    jmp	.LBB5_24
.LBB5_12:                               # %native_atomic_fence_operand.exit39
    cmpq	$4, %rbp
    je	.LBB5_23
# %bb.13:                               # %next.217
    cmpq	$-3, %rbx
    sete	%al
    testq	%rbp, %rbp
    setne	%cl
    cmpb	%cl, %al
    je	.LBB5_23
# %bb.14:                               # %next.226
    movq	%rbp, %rax
    xorq	$1, %rax
    orq	%rbx, %rax
    sete	%al
    xorq	$-2, %rbx
    xorq	$2, %rbp
    orq	%rbx, %rbp
    jne	.LBB5_15
# %bb.16:                               # %next.226
    movq	native_atomic_release@GOTPCREL(%rip), %rcx
    jmp	.LBB5_17
.LBB5_23:
    xorl	%r15d, %r15d
    jmp	.LBB5_24
.LBB5_15:
    movq	native_atomic_acquire@GOTPCREL(%rip), %rcx
.LBB5_17:                               # %next.226
    movq	(%rsp), %rbx                    # 8-byte Reload
    je	.LBB5_20
# %bb.18:                               # %next.226
    testb	%al, %al
    jne	.LBB5_20
.LBB5_19:                               # %bb.sequential.i
    movq	native_atomic_seq@GOTPCREL(%rip), %rcx
.LBB5_20:                               # %native_atomic_order.exit
    movq	native_atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %r15d
.LBB5_24:                               # %common.ret
    movq	%r15, %rax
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
    retq
.Lfunc_end5:
    .size	native_atomic_fence_riscv, .Lfunc_end5-native_atomic_fence_riscv
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_rv_atomic,@function
asmx_lower_rv_atomic:                   # @asmx_lower_rv_atomic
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
    movq	(%rdx), %r13
    movzwl	(%r13), %eax
    cmpl	$28001, %eax                    # imm = 0x6D61
    jne	.LBB6_4
# %bb.1:                                # %bb.operation
    leaq	-8(%rcx), %r14
    cmpq	$1, %r14
    jbe	.LBB6_5
.LBB6_2:
    xorl	%r12d, %r12d
.LBB6_3:                                # %common.ret
    movq	%r12, %rax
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
.LBB6_4:                                # %next.277
    .cfi_def_cfa_offset 96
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
    jmp	native_atomic_fence_riscv@PLT   # TAILCALL
.LBB6_5:                                # %next.299.preheader
    .cfi_def_cfa_offset 96
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rcx, 16(%rsp)                  # 8-byte Spill
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	%r8, 24(%rsp)                   # 8-byte Spill
    movq	%rsi, (%rsp)                    # 8-byte Spill
    movq	native_atomic_rv@GOTPCREL(%rip), %r15
    leaq	8(%r15), %rbx
    xorl	%r12d, %r12d
    jmp	.LBB6_7
    .p2align	4
.LBB6_6:                                # %bb.advance
                                        #   in Loop: Header=BB6_7 Depth=1
    leaq	9(%rbx), %r15
    cmpb	$0, 9(%rbx)
    leaq	17(%rbx), %rbx
    je	.LBB6_3
.LBB6_7:                                # %next.299
                                        # =>This Inner Loop Header: Depth=1
    movq	%r15, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    movq	%r13, %rdi
    movq	%r15, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    jne	.LBB6_6
# %bb.8:                                # %next.311
                                        #   in Loop: Header=BB6_7 Depth=1
    cmpb	$46, (%r13,%rbp)
    jne	.LBB6_6
# %bb.9:                                # %bb.size
    addq	%rbp, %r13
    movzbl	1(%r13), %eax
    xorl	%r15d, %r15d
    addl	$-98, %eax
    cmpl	$21, %eax
    movq	24(%rsp), %rcx                  # 8-byte Reload
    ja	.LBB6_2
# %bb.10:                               # %bb.size
    leaq	.LJTI6_0(%rip), %rdx
    movslq	(%rdx,%rax,4), %rax
    addq	%rdx, %rax
    jmpq	*%rax
.LBB6_11:                               # %bb.double
    cmpq	$11, %rcx
    je	.LBB6_2
# %bb.33:
    movl	$3, %r15d
    movb	$1, %bpl
    jmp	.LBB6_16
.LBB6_13:                               # %bb.half
    movl	$1, %r15d
    jmp	.LBB6_15
.LBB6_14:                               # %bb.word
    movl	$2, %r15d
.LBB6_15:
    xorl	%ebp, %ebp
.LBB6_16:                               # %bb.syntax
    addq	$2, %r13
    cmpb	$0, (%r13)
    je	.LBB6_21
# %bb.17:                               # %next.117.i
    movq	native_atomic_rv_aq@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$1, %r12d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.18:                               # %next.125.i
    movq	native_atomic_rv_rl@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$2, %r12d
    testq	%rax, %rax
    jne	.LBB6_22
# %bb.19:                               # %next.133.i
    movq	native_atomic_rv_aqrl@GOTPCREL(%rip), %rsi
    movq	%r13, %rdi
    callq	asmx_streq@PLT
    movl	$3, %r12d
    testq	%rax, %rax
    jne	.LBB6_22
    jmp	.LBB6_2
.LBB6_21:
    xorl	%r12d, %r12d
.LBB6_22:                               # %next.339
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	16(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_2
# %bb.23:                               # %next.346
    movq	32(%rax), %rcx
    cmpb	$44, (%rcx)
    jne	.LBB6_2
# %bb.24:                               # %next.353
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	-24(%rax,%rcx,8), %rdx
    cmpb	$40, (%rdx)
    jne	.LBB6_2
# %bb.25:                               # %next.363
    movq	-8(%rax,%rcx,8), %rcx
    cmpb	$41, (%rcx)
    jne	.LBB6_2
# %bb.26:                               # %next.373
    testq	%r14, %r14
    je	.LBB6_37
# %bb.27:                               # %next.375
    movq	40(%rax), %rdi
    movq	(%rsp), %rsi                    # 8-byte Reload
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB6_2
# %bb.28:                               # %next.384
    movq	(%rsp), %rax                    # 8-byte Reload
    cmpq	$0, (%rax)
    movq	8(%rsp), %rax                   # 8-byte Reload
    jne	.LBB6_2
.LBB6_37:                               # %bb.operands
    movq	8(%rax), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_2
# %bb.38:                               # %next.395
    movq	%rax, %r13
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	24(%rax), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_2
# %bb.39:                               # %next.402
    movq	%rax, %r14
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	-16(%rcx,%rax,8), %rdi
    callq	asmx_rv_register@PLT
    testq	%rax, %rax
    je	.LBB6_2
# %bb.40:                               # %next.414
    xorl	%r10d, %r10d
    cmpb	$2, 8(%rbx)
    cmoveq	%r13, %r10
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%r13, %rdx
    movq	%rax, %rcx
    movq	%r14, %r8
    movq	%r15, %r9
    pushq	%r10
    .cfi_adjust_cfa_offset 8
    pushq	%rbx
    .cfi_adjust_cfa_offset 8
    pushq	%r12
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    cmpb	$48, (%r13)
    sete	%cl
    orb	%cl, %bpl
    movl	$1, %r12d
    jne	.LBB6_3
# %bb.41:                               # %next.452
    movq	$-8, %rdx
    movl	%r15d, %ecx
    shlq	%cl, %rdx
    addb	$64, %dl
    movzbl	%dl, %ecx
    movd	%ecx, %xmm0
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
    movapd	.LCPI6_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movq	(%rsp), %rdx                    # 8-byte Reload
    movdqu	%xmm0, (%rdx)
    movq	native_atomic_extend@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    cmpq	$11, 24(%rsp)                   # 8-byte Folded Reload
    jne	.LBB6_3
# %bb.42:                               # %next.475
    movq	native_atomic_32@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	(%rsp), %rdx                    # 8-byte Reload
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB6_3
.Lfunc_end6:
    .size	asmx_lower_rv_atomic, .Lfunc_end6-asmx_lower_rv_atomic
    .cfi_endproc
    .section	.rodata,"a",@progbits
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
                                        # -- End function
    .text
    .globl	native_atomic_fence_a64         # -- Begin function native_atomic_fence_a64
    .type	native_atomic_fence_a64,@function
native_atomic_fence_a64:                # @native_atomic_fence_a64
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$2, %rcx
    jne	.LBB7_9
# %bb.1:                                # %next.494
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
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	native_atomic_fence_arm@GOTPCREL(%rip), %r12
    leaq	4(%r12), %rbp
    movq	8(%rdx), %r15
    .p2align	4
.LBB7_2:                                # %next.501
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %r13
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB7_10
# %bb.3:                                # %bb.scope
                                        #   in Loop: Header=BB7_2 Depth=1
    movq	%rbp, %r12
    cmpb	$0, (%rbp)
    leaq	4(%rbp), %rbp
    jne	.LBB7_2
# %bb.4:                                # %bb.suffix
    cmpb	$0, (%r15)
    je	.LBB7_11
.LBB7_5:                                # %next.522
    movzwl	(%r15), %eax
    cmpq	$29811, %rax                    # imm = 0x7473
    je	.LBB7_7
# %bb.6:                                # %next.522
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB7_13
.LBB7_7:                                # %next.533
    cmpb	$0, 2(%r15)
    je	.LBB7_15
.LBB7_13:
    xorl	%eax, %eax
    jmp	.LBB7_14
.LBB7_9:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %rbp
    .cfi_restore %r12
    .cfi_restore %r13
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB7_10:                               # %bb.scoped
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    addq	%r13, %r15
    cmpb	$0, (%r15)
    jne	.LBB7_5
.LBB7_11:
    movq	native_atomic_seq@GOTPCREL(%rip), %rcx
.LBB7_12:                               # %native_atomic_order.exit
    movq	native_atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
.LBB7_14:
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
.LBB7_15:                               # %next.537
    .cfi_def_cfa_offset 64
    .cfi_offset %rbx, -56
    .cfi_offset %rbp, -16
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB7_17
# %bb.16:                               # %next.537
    movq	native_atomic_acquire@GOTPCREL(%rip), %rcx
    jmp	.LBB7_12
.LBB7_17:
    movq	native_atomic_release@GOTPCREL(%rip), %rcx
    jmp	.LBB7_12
.Lfunc_end7:
    .size	native_atomic_fence_a64, .Lfunc_end7-native_atomic_fence_a64
    .cfi_endproc
                                        # -- End function
    .globl	asmx_lower_arm_atomic           # -- Begin function asmx_lower_arm_atomic
    .type	asmx_lower_arm_atomic,@function
asmx_lower_arm_atomic:                  # @asmx_lower_arm_atomic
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
    movq	%rcx, %r12
    movq	%rdx, %r15
    movq	%rsi, %r13
    movq	%rdi, %rbx
    movq	(%rdx), %rbp
    movq	native_atomic_dmb@GOTPCREL(%rip), %rsi
    movq	%rbp, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB8_5
# %bb.1:                                # %bb.fence
    cmpq	$2, %r12
    jne	.LBB8_27
# %bb.2:                                # %next.494.i
    movq	%rbx, %rbp
    movq	native_atomic_fence_arm@GOTPCREL(%rip), %r12
    leaq	4(%r12), %r14
    movq	8(%r15), %r15
    .p2align	4
.LBB8_3:                                # %next.501.i
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %rbx
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB8_12
# %bb.4:                                # %bb.scope.i
                                        #   in Loop: Header=BB8_3 Depth=1
    movq	%r14, %r12
    cmpb	$0, (%r14)
    leaq	4(%r14), %r14
    jne	.LBB8_3
    jmp	.LBB8_13
.LBB8_5:                                # %next.568
    cmpq	$8, %r12
    je	.LBB8_7
# %bb.6:                                # %next.568
    cmpq	$6, %r12
    jne	.LBB8_27
.LBB8_7:                                # %next.577
    movq	%rbx, 32(%rsp)                  # 8-byte Spill
    movq	%r13, (%rsp)                    # 8-byte Spill
    movq	native_atomic_arm@GOTPCREL(%rip), %rbx
    leaq	8(%rbx), %r14
    .p2align	4
.LBB8_8:                                # %next.582
                                        # =>This Inner Loop Header: Depth=1
    movq	%rbx, %rdi
    callq	strlen@PLT
    movq	%rax, %r13
    movq	%rbp, %rdi
    movq	%rbx, %rsi
    movq	%rax, %rdx
    callq	strncmp@PLT
    testl	%eax, %eax
    je	.LBB8_18
# %bb.9:                                # %next.594
                                        #   in Loop: Header=BB8_8 Depth=1
    leaq	9(%r14), %rbx
    cmpb	$0, 9(%r14)
    leaq	17(%r14), %r14
    jne	.LBB8_8
    jmp	.LBB8_27
.LBB8_12:                               # %bb.scoped.i
    addq	%rbx, %r15
.LBB8_13:                               # %bb.suffix.i
    cmpb	$0, (%r15)
    movq	%rbp, %rdi
    je	.LBB8_23
# %bb.14:                               # %next.522.i
    movzwl	(%r15), %eax
    cmpq	$29811, %rax                    # imm = 0x7473
    je	.LBB8_16
# %bb.15:                               # %next.522.i
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB8_27
.LBB8_16:                               # %next.533.i
    cmpb	$0, 2(%r15)
    jne	.LBB8_27
# %bb.29:                               # %next.537.i
    cmpl	$25708, %eax                    # imm = 0x646C
    jne	.LBB8_34
# %bb.30:                               # %next.537.i
    movq	native_atomic_acquire@GOTPCREL(%rip), %rcx
    jmp	.LBB8_24
.LBB8_18:                               # %bb.suffix
    cmpq	$6, %r12
    sete	%al
    movzbl	8(%r14), %ebx
    cmpb	$2, %bl
    sbbb	$0, %al
    je	.LBB8_27
# %bb.19:                               # %next.608
    movq	%r13, %rax
    addq	%rbp, %r13
    movzbl	(%rbp,%rax), %esi
    xorl	%ecx, %ecx
    cmpb	$97, %sil
    sete	%cl
    movzbl	(%rcx,%r13), %edi
    xorl	%eax, %eax
    cmpb	$108, %dil
    sete	%dl
    cmpb	$2, %bl
    jne	.LBB8_31
# %bb.20:                               # %next.608
    cmpb	$97, %sil
    je	.LBB8_27
.LBB8_31:                               # %next.634
    cmpb	$108, %dil
    sete	%dil
    cmpb	$97, %sil
    sete	%sil
    cmpb	$3, %bl
    jb	.LBB8_35
# %bb.32:                               # %next.634
    orb	%dil, %sil
    jne	.LBB8_27
.LBB8_35:                               # %next.643
    movb	%dl, %al
    leaq	(%rcx,%rax,2), %rdx
    cmpb	$3, %bl
    movl	$1, %esi
    cmovneq	%rdx, %rsi
    cmpb	$4, %bl
    movl	$2, %edi
    cmovneq	%rsi, %rdi
    movq	8(%r15), %rsi
    movzbl	(%rsi), %ebp
    leal	-121(%rbp), %edx
    cmpb	$-2, %dl
    jb	.LBB8_27
# %bb.37:                               # %next.666
    addq	%rcx, %r13
    movzbl	(%r13,%rax), %ecx
    testb	%cl, %cl
    je	.LBB8_40
# %bb.38:                               # %next.670
    cmpl	$120, %ebp
    je	.LBB8_27
# %bb.49:                               # %next.672
    cmpb	$0, 1(%r13,%rax)
    jne	.LBB8_27
# %bb.52:                               # %next.676
    cmpb	$104, %cl
    je	.LBB8_54
# %bb.53:                               # %next.676
    movzbl	%cl, %eax
    cmpl	$98, %eax
    jne	.LBB8_27
.LBB8_54:                               # %next.685
    xorl	%edx, %edx
    cmpb	$98, %cl
    setne	%dl
    jmp	.LBB8_41
.LBB8_23:
    movq	native_atomic_seq@GOTPCREL(%rip), %rcx
.LBB8_24:                               # %native_atomic_order.exit.i
    movq	native_atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	%r13, %rdx
    callq	asmx_render@PLT
.LBB8_25:                               # %common.ret
    movl	$1, %eax
    jmp	.LBB8_28
.LBB8_34:
    movq	native_atomic_release@GOTPCREL(%rip), %rcx
    jmp	.LBB8_24
.LBB8_40:                               # %bb.natural
    xorl	%edx, %edx
    cmpl	$119, %ebp
    sete	%dl
    xorq	$3, %rdx
.LBB8_41:                               # %bb.shape
    movq	16(%r15), %rax
    cmpb	$44, (%rax)
    movq	(%rsp), %r13                    # 8-byte Reload
    jne	.LBB8_27
# %bb.42:                               # %next.696
    xorl	%eax, %eax
    cmpq	$6, %r12
    setne	%al
    shll	$4, %eax
    movq	24(%rax,%r15), %rcx
    cmpb	$91, (%rcx)
    jne	.LBB8_27
# %bb.43:                               # %next.706
    addq	$24, %rax
    movq	16(%r15,%rax), %rcx
    cmpb	$93, (%rcx)
    jne	.LBB8_27
# %bb.44:                               # %next.716
    movq	%rsi, 24(%rsp)                  # 8-byte Spill
    movq	%rdx, 8(%rsp)                   # 8-byte Spill
    movq	%rdi, 16(%rsp)                  # 8-byte Spill
    movq	8(%r15,%rax), %rdi
    movl	$120, %esi
    movq	%r13, %rdx
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.45:                               # %next.731
    movq	%r13, %rdx
    movq	%rax, %r13
    movq	24(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.46:                               # %next.740
    movq	%rax, %r8
    cmpq	$6, %r12
    jne	.LBB8_60
# %bb.47:                               # %bb.short_form
    cmpb	$3, %bl
    jne	.LBB8_63
# %bb.48:                               # %next.777
    movq	%r8, %rdx
    movq	native_atomic_zero@GOTPCREL(%rip), %r8
    jmp	.LBB8_64
.LBB8_60:                               # %next.744
    movq	32(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB8_27
# %bb.61:                               # %next.751
    movq	%r8, %r12
    movq	24(%r15), %rdi
    movq	%rbp, %rsi
    movq	(%rsp), %rdx                    # 8-byte Reload
    callq	asmx_arm_register@PLT
    testq	%rax, %rax
    je	.LBB8_27
# %bb.62:                               # %next.762
    movq	%rax, %rdx
    xorl	%eax, %eax
    cmpb	$1, %bl
    movq	%r12, %rcx
    cmoveq	%rdx, %rcx
    cmoveq	%r12, %rdx
    cmoveq	%r12, %rax
    movq	%rcx, %r8
    jmp	.LBB8_65
.LBB8_27:
    xorl	%eax, %eax
.LBB8_28:                               # %common.ret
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
.LBB8_63:
    .cfi_def_cfa_offset 96
    movq	native_atomic_zero@GOTPCREL(%rip), %rdx
.LBB8_64:                               # %bb.emit
    xorl	%eax, %eax
.LBB8_65:                               # %bb.emit
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	40(%rsp), %rdi                  # 8-byte Reload
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	%r13, %rcx
    movq	16(%rsp), %r9                   # 8-byte Reload
    pushq	%rax
    .cfi_adjust_cfa_offset 8
    pushq	%r14
    .cfi_adjust_cfa_offset 8
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    jmp	.LBB8_25
.Lfunc_end8:
    .size	asmx_lower_arm_atomic, .Lfunc_end8-asmx_lower_arm_atomic
    .cfi_endproc
                                        # -- End function
    .globl	native_atomic_fence_x64         # -- Begin function native_atomic_fence_x64
    .type	native_atomic_fence_x64,@function
native_atomic_fence_x64:                # @native_atomic_fence_x64
    .cfi_startproc
# %bb.0:                                # %entry
    cmpq	$1, %rcx
    jne	.LBB9_1
# %bb.3:                                # %next.821
    pushq	%r15
    .cfi_def_cfa_offset 16
    pushq	%r14
    .cfi_def_cfa_offset 24
    pushq	%rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	%rdx, %r15
    movq	%rsi, %rbx
    movq	%rdi, %r14
    movq	native_atomic_mfence@GOTPCREL(%rip), %rsi
    movq	%rdx, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_6
# %bb.4:
    movq	native_atomic_seq@GOTPCREL(%rip), %rcx
    jmp	.LBB9_5
.LBB9_1:
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r14
    .cfi_restore %r15
    xorl	%eax, %eax
    retq
.LBB9_6:                                # %next.829
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq	native_atomic_lfence@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_8
# %bb.7:
    movq	native_atomic_acquire@GOTPCREL(%rip), %rcx
    jmp	.LBB9_5
.LBB9_8:                                # %next.837
    movq	native_atomic_sfence@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB9_10
# %bb.9:
    movq	native_atomic_release@GOTPCREL(%rip), %rcx
.LBB9_5:                                # %bb.emit
    movq	native_atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    movq	%rbx, %rdx
    callq	asmx_render@PLT
    movl	$1, %eax
.LBB9_11:
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    .cfi_restore %rbx
    .cfi_restore %r14
    .cfi_restore %r15
    retq
.LBB9_10:
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    xorl	%eax, %eax
    jmp	.LBB9_11
.Lfunc_end9:
    .size	native_atomic_fence_x64, .Lfunc_end9-native_atomic_fence_x64
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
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
    .type	asmx_lower_x86_atomic,@function
asmx_lower_x86_atomic:                  # @asmx_lower_x86_atomic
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
    movq	%rcx, %rbp
    movq	%rdx, %r13
    movq	%rsi, %rbx
    movq	%rdi, 32(%rsp)                  # 8-byte Spill
    movq	(%rdx), %r14
    movq	native_atomic_lock@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    movq	%rax, %r12
    testq	%rax, %rax
    je	.LBB10_3
# %bb.1:                                # %next.875
    cmpq	$2, %rbp
    jb	.LBB10_2
# %bb.6:                                # %next.879
    movq	%r15, 16(%rsp)                  # 8-byte Spill
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
    decq	%rbp
    movq	8(%r13), %r14
    addq	$8, %r13
    jmp	.LBB10_8
.LBB10_3:                               # %bb.unprefixed
    cmpq	$1, %rbp
    jne	.LBB10_7
# %bb.4:                                # %next.821.i
    movq	native_atomic_mfence@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_18
# %bb.5:
    movq	native_atomic_seq@GOTPCREL(%rip), %rcx
    jmp	.LBB10_26
.LBB10_7:
    movq	%r15, 16(%rsp)                  # 8-byte Spill
    movq	%rbx, 24(%rsp)                  # 8-byte Spill
.LBB10_8:                               # %bb.opcode
    movq	native_atomic_x86@GOTPCREL(%rip), %r15
    xorl	%ebx, %ebx
    .p2align	4
.LBB10_9:                               # %next.906
                                        # =>This Inner Loop Header: Depth=1
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    jne	.LBB10_11
# %bb.10:                               # %next.913
                                        #   in Loop: Header=BB10_9 Depth=1
    cmpb	$0, 19(%r15)
    leaq	19(%r15), %r15
    jne	.LBB10_9
    jmp	.LBB10_28
.LBB10_11:                              # %bb.decoded
    movzbl	17(%r15), %ebx
    xorl	%eax, %eax
    cmpb	$2, %bl
    sete	%al
    orq	%rax, %r12
    je	.LBB10_2
# %bb.12:                               # %next.924
    movzbl	18(%r15), %r12d
    cmpb	$4, %bl
    jne	.LBB10_16
# %bb.13:                               # %bb.unary_operands
    leaq	-10(%rbp), %rax
    cmpq	$-6, %rax
    jb	.LBB10_2
# %bb.20:
    movq	native_atomic_one@GOTPCREL(%rip), %rax
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	$-1, %rax
    movl	$8, %ecx
    jmp	.LBB10_33
.LBB10_16:                              # %next.934
    leaq	-12(%rbp), %rax
    cmpq	$-6, %rax
    jb	.LBB10_2
# %bb.21:                               # %next.940
    movq	16(%r13), %rax
    cmpb	$44, (%rax)
    jne	.LBB10_2
# %bb.22:                               # %next.947
    movq	native_atomic_x86_widths@GOTPCREL(%rip), %rax
    movzbl	(%r12,%rax), %esi
    movq	8(%r13), %rdi
    testb	%bl, %bl
    je	.LBB10_30
# %bb.23:                               # %next.953
    callq	asmx_x86_register@PLT
    jmp	.LBB10_31
.LBB10_18:                              # %next.829.i
    movq	native_atomic_lfence@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_24
# %bb.19:
    movq	native_atomic_acquire@GOTPCREL(%rip), %rcx
    jmp	.LBB10_26
.LBB10_24:                              # %next.837.i
    movq	native_atomic_sfence@GOTPCREL(%rip), %rsi
    movq	%r14, %rdi
    callq	asmx_streq@PLT
    testq	%rax, %rax
    je	.LBB10_2
# %bb.25:
    movq	native_atomic_release@GOTPCREL(%rip), %rcx
.LBB10_26:                              # %bb.emit.i
    movq	native_atomic_fence_ir@GOTPCREL(%rip), %rsi
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%rbx, %rdx
    callq	asmx_render@PLT
.LBB10_27:                              # %common.ret
    movl	$1, %ebx
    jmp	.LBB10_28
.LBB10_30:                              # %bb.literal
    movq	24(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_x86_operand@PLT
.LBB10_31:                              # %bb.memory
    testq	%rax, %rax
    je	.LBB10_2
# %bb.32:
    movq	%rax, 8(%rsp)                   # 8-byte Spill
    movq	$-3, %rax
    movl	$24, %ecx
.LBB10_33:                              # %bb.render
    addq	%rcx, %r13
    addq	%rax, %rbp
    movq	32(%rsp), %rdi                  # 8-byte Reload
    movq	%r13, %rsi
    movq	%rbp, %rdx
    movq	24(%rsp), %r14                  # 8-byte Reload
    movq	%r14, %rcx
    callq	asmx_x86_address@PLT
    testq	%rax, %rax
    je	.LBB10_2
# %bb.34:                               # %next.993
    movq	native_atomic_x86_base@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    addq	$9, %r15
    cmpb	$3, %bl
    jne	.LBB10_37
# %bb.35:                               # %bb.compare
    movq	native_atomic_x86_cmp_before@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	native_atomic_rax@GOTPCREL(%rip), %rdx
    movq	native_atomic_x86_address@GOTPCREL(%rip), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	16(%rsp), %r8                   # 8-byte Reload
    movq	%r12, %r9
    pushq	%rdx
    .cfi_adjust_cfa_offset 8
    pushq	%r15
    .cfi_adjust_cfa_offset 8
    pushq	$3
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movq	native_atomic_x86_cmp_after@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    movq	16(%rsp), %rax                  # 8-byte Reload
    movb	$56, (%rax)
    jmp	.LBB10_27
.LBB10_2:
    xorl	%ebx, %ebx
.LBB10_28:                              # %common.ret
    movq	%rbx, %rax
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
.LBB10_37:                              # %next.1060
    .cfi_def_cfa_offset 96
    leal	-1(%rbx), %ecx
    movl	%r12d, %ebp
    orb	%cl, %bpl
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	%r8, %rdx
    cmpb	$2, %cl
    jb	.LBB10_39
# %bb.38:                               # %next.1060
    movq	native_atomic_zero@GOTPCREL(%rip), %rdx
.LBB10_39:                              # %next.1060
    cmpb	$2, %bpl
    jae	.LBB10_41
# %bb.40:                               # %next.1060
    movq	native_atomic_x86_old@GOTPCREL(%rip), %rdx
.LBB10_41:                              # %next.1060
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    movq	native_atomic_x86_address@GOTPCREL(%rip), %rcx
    movq	%rax, %rdi
    movq	%r14, %rsi
    movq	%r12, %r9
    pushq	$0
    .cfi_adjust_cfa_offset 8
    pushq	%r15
    .cfi_adjust_cfa_offset 8
    pushq	$3
    .cfi_adjust_cfa_offset 8
    callq	asmx_native_atomic_emit@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    cmpb	$2, %bl
    je	.LBB10_43
# %bb.42:                               # %next.1062
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movb	$0, (%rcx)
.LBB10_43:                              # %bb.preserve
    movl	$1, %ebx
    cmpb	$1, %bpl
    ja	.LBB10_28
# %bb.44:                               # %next.1066
    testq	%r12, %r12
    jne	.LBB10_47
# %bb.45:                               # %next.1066
    movq	native_atomic_keep_byte@GOTPCREL(%rip), %rcx
    jmp	.LBB10_48
.LBB10_47:
    movq	native_atomic_keep_word@GOTPCREL(%rip), %rcx
.LBB10_48:                              # %next.1066
    movq	%r14, %rdx
    movq	8(%rsp), %rsi                   # 8-byte Reload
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
    movapd	.LCPI10_0(%rip), %xmm1          # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, 8(%r14)
    movq	native_atomic_x86_low@GOTPCREL(%rip), %rsi
    movq	%rax, %rdi
    callq	asmx_render@PLT
    jmp	.LBB10_28
.Lfunc_end10:
    .size	asmx_lower_x86_atomic, .Lfunc_end10-asmx_lower_x86_atomic
    .cfi_endproc
                                        # -- End function
    .type	native_atomic_rv,@object        # @native_atomic_rv
    .section	.rodata,"a",@progbits
    .globl	native_atomic_rv
native_atomic_rv:
    .asciz	"amoswap\000xchg\000\000\000\000\001amoadd\000\000add\000\000\000\000\000\001amoxor\000\000xor\000\000\000\000\000\001amoand\000\000and\000\000\000\000\000\001amoor\000\000\000or\000\000\000\000\000\000\001amominu\000umin\000\000\000\000\001amomaxu\000umax\000\000\000\000\001amomin\000\000min\000\000\000\000\000\001amomax\000\000max\000\000\000\000\000\001amocas\000\000cas\000\000\000\000\000\002"
    .size	native_atomic_rv, 171

    .type	native_atomic_arm,@object       # @native_atomic_arm
    .globl	native_atomic_arm
native_atomic_arm:
    .asciz	"ldadd\000\000\000add\000\000\000\000\000\000ldclr\000\000\000clear\000\000\000\000ldeor\000\000\000xor\000\000\000\000\000\000ldset\000\000\000or\000\000\000\000\000\000\000ldsmin\000\000min\000\000\000\000\000\000ldsmax\000\000max\000\000\000\000\000\000ldumin\000\000umin\000\000\000\000\000ldumax\000\000umax\000\000\000\000\000swp\000\000\000\000\000xchg\000\000\000\000\000cas\000\000\000\000\000cas\000\000\000\000\000\001stadd\000\000\000add\000\000\000\000\000\002stclr\000\000\000clear\000\000\000\002steor\000\000\000xor\000\000\000\000\000\002stset\000\000\000or\000\000\000\000\000\000\002stsmin\000\000min\000\000\000\000\000\002stsmax\000\000max\000\000\000\000\000\002stumin\000\000umin\000\000\000\000\002stumax\000\000umax\000\000\000\000\002ldapr\000\000\000load\000\000\000\000\003ldar\000\000\000\000load\000\000\000\000\003stlr\000\000\000\000store\000\000\000\004"
    .size	native_atomic_arm, 358

    .type	native_atomic_sizes,@object     # @native_atomic_sizes
    .globl	native_atomic_sizes
native_atomic_sizes:
    .asciz	"1\0002\0004\0008"
    .size	native_atomic_sizes, 8

    .type	native_atomic_relaxed,@object   # @native_atomic_relaxed
    .globl	native_atomic_relaxed
native_atomic_relaxed:
    .asciz	"monotonic"
    .size	native_atomic_relaxed, 10

    .type	native_atomic_acquire,@object   # @native_atomic_acquire
    .globl	native_atomic_acquire
native_atomic_acquire:
    .asciz	"acquire"
    .size	native_atomic_acquire, 8

    .type	native_atomic_release,@object   # @native_atomic_release
    .globl	native_atomic_release
native_atomic_release:
    .asciz	"release"
    .size	native_atomic_release, 8

    .type	native_atomic_seq,@object       # @native_atomic_seq
    .globl	native_atomic_seq
native_atomic_seq:
    .asciz	"seq_cst"
    .size	native_atomic_seq, 8

    .type	native_atomic_acqrel,@object    # @native_atomic_acqrel
    .globl	native_atomic_acqrel
native_atomic_acqrel:
    .asciz	"acq_rel"
    .size	native_atomic_acqrel, 8

    .type	native_atomic_ignored,@object   # @native_atomic_ignored
    .globl	native_atomic_ignored
native_atomic_ignored:
    .asciz	"__asmx_atomic_discard"
    .size	native_atomic_ignored, 22

    .type	native_atomic_zero,@object      # @native_atomic_zero
    .globl	native_atomic_zero
native_atomic_zero:
    .asciz	"0"
    .size	native_atomic_zero, 2

    .type	native_atomic_rv_aq,@object     # @native_atomic_rv_aq
    .globl	native_atomic_rv_aq
native_atomic_rv_aq:
    .asciz	".aq"
    .size	native_atomic_rv_aq, 4

    .type	native_atomic_rv_rl,@object     # @native_atomic_rv_rl
    .globl	native_atomic_rv_rl
native_atomic_rv_rl:
    .asciz	".rl"
    .size	native_atomic_rv_rl, 4

    .type	native_atomic_rv_aqrl,@object   # @native_atomic_rv_aqrl
    .globl	native_atomic_rv_aqrl
native_atomic_rv_aqrl:
    .asciz	".aqrl"
    .size	native_atomic_rv_aqrl, 6

    .type	native_atomic_rv_tso,@object    # @native_atomic_rv_tso
    .globl	native_atomic_rv_tso
native_atomic_rv_tso:
    .asciz	"fence.tso"
    .size	native_atomic_rv_tso, 10

    .type	native_atomic_fence,@object     # @native_atomic_fence
    .globl	native_atomic_fence
native_atomic_fence:
    .asciz	"fence"
    .size	native_atomic_fence, 6

    .type	native_atomic_dmb,@object       # @native_atomic_dmb
    .globl	native_atomic_dmb
native_atomic_dmb:
    .asciz	"dmb"
    .size	native_atomic_dmb, 4

    .type	native_atomic_x86,@object       # @native_atomic_x86
    .globl	native_atomic_x86
native_atomic_x86:
    .asciz	"xaddb\000\000\000\000add\000\000\000\000\000\001\000xaddw\000\000\000\000add\000\000\000\000\000\001\001xaddl\000\000\000\000add\000\000\000\000\000\001\002xaddq\000\000\000\000add\000\000\000\000\000\001\003xchgb\000\000\000\000xchg\000\000\000\000\002\000xchgw\000\000\000\000xchg\000\000\000\000\002\001xchgl\000\000\000\000xchg\000\000\000\000\002\002xchgq\000\000\000\000xchg\000\000\000\000\002\003cmpxchgq\000cas\000\000\000\000\000\003\003addb\000\000\000\000\000add\000\000\000\000\000\000\000addw\000\000\000\000\000add\000\000\000\000\000\000\001addl\000\000\000\000\000add\000\000\000\000\000\000\002addq\000\000\000\000\000add\000\000\000\000\000\000\003subb\000\000\000\000\000sub\000\000\000\000\000\000\000subw\000\000\000\000\000sub\000\000\000\000\000\000\001subl\000\000\000\000\000sub\000\000\000\000\000\000\002subq\000\000\000\000\000sub\000\000\000\000\000\000\003andb\000\000\000\000\000and\000\000\000\000\000\000\000andw\000\000\000\000\000and\000\000\000\000\000\000\001andl\000\000\000\000\000and\000\000\000\000\000\000\002andq\000\000\000\000\000and\000\000\000\000\000\000\003orb\000\000\000\000\000\000or\000\000\000\000\000\000\000\000orw\000\000\000\000\000\000or\000\000\000\000\000\000\000\001orl\000\000\000\000\000\000or\000\000\000\000\000\000\000\002orq\000\000\000\000\000\000or\000\000\000\000\000\000\000\003xorb\000\000\000\000\000xor\000\000\000\000\000\000\000xorw\000\000\000\000\000xor\000\000\000\000\000\000\001xorl\000\000\000\000\000xor\000\000\000\000\000\000\002xorq\000\000\000\000\000xor\000\000\000\000\000\000\003incb\000\000\000\000\000add\000\000\000\000\000\004\000incw\000\000\000\000\000add\000\000\000\000\000\004\001incl\000\000\000\000\000add\000\000\000\000\000\004\002incq\000\000\000\000\000add\000\000\000\000\000\004\003decb\000\000\000\000\000sub\000\000\000\000\000\004\000decw\000\000\000\000\000sub\000\000\000\000\000\004\001decl\000\000\000\000\000sub\000\000\000\000\000\004\002decq\000\000\000\000\000sub\000\000\000\000\000\004\003"
    .size	native_atomic_x86, 704

    .type	native_atomic_lock,@object      # @native_atomic_lock
    .globl	native_atomic_lock
native_atomic_lock:
    .asciz	"lock"
    .size	native_atomic_lock, 5

    .type	native_atomic_mfence,@object    # @native_atomic_mfence
    .globl	native_atomic_mfence
native_atomic_mfence:
    .asciz	"mfence"
    .size	native_atomic_mfence, 7

    .type	native_atomic_lfence,@object    # @native_atomic_lfence
    .globl	native_atomic_lfence
native_atomic_lfence:
    .asciz	"lfence"
    .size	native_atomic_lfence, 7

    .type	native_atomic_sfence,@object    # @native_atomic_sfence
    .globl	native_atomic_sfence
native_atomic_sfence:
    .asciz	"sfence"
    .size	native_atomic_sfence, 7

    .type	native_atomic_x86_widths,@object # @native_atomic_x86_widths
    .globl	native_atomic_x86_widths
native_atomic_x86_widths:
    .ascii	"1248"
    .size	native_atomic_x86_widths, 4

    .type	native_atomic_one,@object       # @native_atomic_one
    .globl	native_atomic_one
native_atomic_one:
    .asciz	"1"
    .size	native_atomic_one, 2

    .type	native_atomic_rax,@object       # @native_atomic_rax
    .globl	native_atomic_rax
native_atomic_rax:
    .asciz	"rax"
    .size	native_atomic_rax, 4

    .type	native_atomic_x86_address,@object # @native_atomic_x86_address
    .globl	native_atomic_x86_address
native_atomic_x86_address:
    .asciz	"__asmx_x86_atomic_address"
    .size	native_atomic_x86_address, 26

    .type	native_atomic_x86_old,@object   # @native_atomic_x86_old
    .globl	native_atomic_x86_old
native_atomic_x86_old:
    .asciz	"__asmx_x86_atomic_old"
    .size	native_atomic_x86_old, 22

    .type	native_atomic_x86_base,@object  # @native_atomic_x86_base
    .globl	native_atomic_x86_base
native_atomic_x86_base:
    .asciz	"    add __asmx_x86_atomic_address, #c, #d\n"
    .size	native_atomic_x86_base, 43

    .type	native_atomic_x86_cmp_before,@object # @native_atomic_x86_cmp_before
    .globl	native_atomic_x86_cmp_before
native_atomic_x86_cmp_before:
    .asciz	"    mov _asmx_left, rax\n"
    .size	native_atomic_x86_cmp_before, 25

    .type	native_atomic_x86_cmp_after,@object # @native_atomic_x86_cmp_after
    .globl	native_atomic_x86_cmp_after
native_atomic_x86_cmp_after:
    .asciz	"    mov _asmx_right, rax\n"
    .size	native_atomic_x86_cmp_after, 26

    .type	native_atomic_x86_low,@object   # @native_atomic_x86_low
    .globl	native_atomic_x86_low
native_atomic_x86_low:
    .asciz	"    and #b, #b, #s\n    or #b, #b, __asmx_x86_atomic_old\n"
    .size	native_atomic_x86_low, 57

    .type	native_atomic_keep_byte,@object # @native_atomic_keep_byte
    .globl	native_atomic_keep_byte
native_atomic_keep_byte:
    .asciz	"-256"
    .size	native_atomic_keep_byte, 5

    .type	native_atomic_keep_word,@object # @native_atomic_keep_word
    .globl	native_atomic_keep_word
native_atomic_keep_word:
    .asciz	"-65536"
    .size	native_atomic_keep_word, 7

    .type	native_atomic_fence_rv,@object  # @native_atomic_fence_rv
    .globl	native_atomic_fence_rv
native_atomic_fence_rv:
    .asciz	"r\000\000\000\000w\000\000\000\000rw\000\000\000iorw\000"
    .size	native_atomic_fence_rv, 21

    .type	native_atomic_fence_arm,@object # @native_atomic_fence_arm
    .globl	native_atomic_fence_arm
native_atomic_fence_arm:
    .asciz	"ish\000osh\000nsh\000sy\000\000"
    .size	native_atomic_fence_arm, 17

    .type	native_atomic_head,@object      # @native_atomic_head
    .globl	native_atomic_head
native_atomic_head:
    .asciz	"    .asmx_atom #b, #c, #d, #s, #a"
    .size	native_atomic_head, 34

    .type	native_atomic_argument,@object  # @native_atomic_argument
    .globl	native_atomic_argument
native_atomic_argument:
    .asciz	", #s"
    .size	native_atomic_argument, 5

    .type	native_atomic_newline,@object   # @native_atomic_newline
    .globl	native_atomic_newline
native_atomic_newline:
    .asciz	"\n"
    .size	native_atomic_newline, 2

    .type	native_atomic_extend,@object    # @native_atomic_extend
    .globl	native_atomic_extend
native_atomic_extend:
    .asciz	"    shl #b, #b, #0\n    ashr #b, #b, #0\n"
    .size	native_atomic_extend, 40

    .type	native_atomic_32,@object        # @native_atomic_32
    .globl	native_atomic_32
native_atomic_32:
    .asciz	"    mov32 #b, #b\n"
    .size	native_atomic_32, 18

    .type	native_atomic_fence_ir,@object  # @native_atomic_fence_ir
    .globl	native_atomic_fence_ir
native_atomic_fence_ir:
    .asciz	"    .asmx_fence #s\n"
    .size	native_atomic_fence_ir, 20

    .type	.Lswitch.table.asmx_native_atomic_emit,@object # @switch.table.asmx_native_atomic_emit
    .section	.data.rel.ro,"aw",@progbits
    .p2align	3, 0x0
.Lswitch.table.asmx_native_atomic_emit:
    .quad	native_atomic_acquire
    .quad	native_atomic_release
    .quad	native_atomic_seq
    .quad	native_atomic_acqrel
    .size	.Lswitch.table.asmx_native_atomic_emit, 32

    .section	".note.GNU-stack","",@progbits
