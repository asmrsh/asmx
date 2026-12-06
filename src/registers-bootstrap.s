    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function compiler_register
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
.LCPI0_3:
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
.LCPI0_4:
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
.LCPI0_5:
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
    .text
    .globl	compiler_register
    .type	compiler_register,@function
compiler_register:                      # @compiler_register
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
    movq	%rdx, %r15
    movq	%rsi, %r14
    movq	%rdi, %r12
    callq	asmx_is_identifier@PLT
    testq	%rax, %rax
    je	.LBB0_8
# %bb.1:                                # %next.7
    leaq	24(%r14), %r13
    movq	%r12, %rdi
    movq	%r13, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB0_2
# %bb.6:                                # %bb.found
    movq	(%rax), %rax
    jmp	.LBB0_5
.LBB0_2:                                # %next.16
    movq	%r12, %rdi
    callq	strlen@PLT
    movq	%rax, %rbp
    leaq	9(%rax), %rdi
    callq	malloc@PLT
    testq	%rax, %rax
    je	.LBB0_8
# %bb.3:                                # %next.28
    movq	%rax, %rbx
    movq	%r15, (%rsp)                    # 8-byte Spill
    incq	%rbp
    movq	%rax, %r15
    addq	$8, %r15
    movq	%r15, %rdi
    movq	%r12, %rsi
    movq	%rbp, %rdx
    callq	memcpy@PLT
    movq	%r15, %r12
    movq	%r15, %rdi
    movq	%r13, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB0_7
# %bb.4:                                # %next.44
    movq	48(%r14), %rax
    movq	%rax, %xmm3
    movdqa	%xmm3, %xmm1
    psrlq	$8, %xmm1
    pshufd	$68, %xmm3, %xmm0               # xmm0 = xmm3[0,1,0,1]
    movdqa	%xmm0, %xmm4
    psrlq	$16, %xmm4
    movsd	%xmm1, %xmm4                    # xmm4 = xmm1[0],xmm4[1]
    movdqa	%xmm3, %xmm1
    psrlq	$24, %xmm1
    movdqa	%xmm0, %xmm2
    psrlq	$32, %xmm2
    movsd	%xmm1, %xmm2                    # xmm2 = xmm1[0],xmm2[1]
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    psllq	$8, %xmm4
    movdqa	.LCPI0_1(%rip), %xmm2           # xmm2 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm2, %xmm5
    pandn	%xmm3, %xmm5
    por	%xmm4, %xmm5
    psrlq	$40, %xmm3
    psrlq	$48, %xmm0
    movsd	%xmm3, %xmm0                    # xmm0 = xmm3[0],xmm0[1]
    movdqa	.LCPI0_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    shufps	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3]
    pshuflw	$232, %xmm0, %xmm0              # xmm0 = xmm0[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm0, %xmm0            # xmm0 = xmm0[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm0, %xmm0              # xmm0 = xmm0[0,1,0,2,4,5,6,7]
    pandn	%xmm0, %xmm3
    por	%xmm5, %xmm3
    movq	%rax, %rcx
    shrq	$56, %rcx
    movdqa	.LCPI0_3(%rip), %xmm0           # xmm0 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm3
    movd	%ecx, %xmm4
    psllq	$56, %xmm4
    por	%xmm3, %xmm4
    movq	%xmm4, (%rbx)
    incq	%rax
    movq	%rax, %xmm4
    pshufd	$68, %xmm4, %xmm5               # xmm5 = xmm4[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$8, %xmm6
    movdqa	%xmm5, %xmm3
    psrlq	$16, %xmm3
    movsd	%xmm6, %xmm3                    # xmm3 = xmm6[0],xmm3[1]
    pandn	%xmm4, %xmm2
    psrlq	$24, %xmm4
    psrlq	$32, %xmm5
    movsd	%xmm4, %xmm5                    # xmm5 = xmm4[0],xmm5[1]
    andpd	%xmm1, %xmm5
    andpd	%xmm1, %xmm3
    packuswb	%xmm5, %xmm3
    packuswb	%xmm3, %xmm3
    packuswb	%xmm3, %xmm3
    psllq	$8, %xmm3
    por	%xmm2, %xmm3
    movq	%rax, %rcx
    shrq	$40, %rcx
    movdqa	.LCPI0_4(%rip), %xmm1           # xmm1 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm1, %xmm3
    movd	%ecx, %xmm2
    psllq	$40, %xmm2
    pandn	%xmm2, %xmm1
    por	%xmm3, %xmm1
    movq	%rax, %rcx
    shrq	$48, %rcx
    movdqa	.LCPI0_5(%rip), %xmm2           # xmm2 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm2, %xmm1
    movd	%ecx, %xmm3
    psllq	$48, %xmm3
    pandn	%xmm3, %xmm2
    por	%xmm1, %xmm2
    shrq	$56, %rax
    pand	%xmm0, %xmm2
    movd	%eax, %xmm0
    psllq	$56, %xmm0
    por	%xmm2, %xmm0
    movq	%xmm0, 48(%r14)
    movq	(%rsp), %r15                    # 8-byte Reload
    leaq	8192(%r15), %rdx
    movq	new_register_ir@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r12, %rcx
    callq	asmx_render@PLT
    movq	(%r14), %rsi
    movq	%r15, %rdi
    callq	fputs@PLT
    movl	%eax, %ecx
    movq	%r12, %rax
    cmpl	$-1, %ecx
    jne	.LBB0_5
    jmp	.LBB0_8
.LBB0_7:                                # %bb.free_key
    movq	%rbx, %rdi
    callq	free@PLT
.LBB0_8:                                # %bb.invalid
    xorl	%eax, %eax
.LBB0_5:                                # %common.ret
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
.Lfunc_end0:
    .size	compiler_register, .Lfunc_end0-compiler_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_write_register             # -- Begin function asmx_write_register
    .type	asmx_write_register,@function
asmx_write_register:                    # @asmx_write_register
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
    callq	compiler_register@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.98
    movq	%rax, %r14
    leaq	32(%rbx), %r15
    movq	%rax, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.107
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.5:                                # %next.114
    leaq	40(%rbx), %rsi
    movq	%r14, %rdi
    callq	asmx_symbols_remove@PLT
    movq	-8(%r14), %rdi
    addq	$48, %rbx
    xorl	%esi, %esi
    movq	%rbx, %rdx
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_host_graph_effect@PLT      # TAILCALL
.LBB1_3:
    .cfi_def_cfa_offset 32
    xorl	%eax, %eax
.LBB1_4:                                # %common.ret
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end1:
    .size	asmx_write_register, .Lfunc_end1-asmx_write_register
    .cfi_endproc
                                        # -- End function
    .globl	asmx_kill_register              # -- Begin function asmx_kill_register
    .type	asmx_kill_register,@function
asmx_kill_register:                     # @asmx_kill_register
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
    callq	compiler_register@PLT
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %next.149
    movq	%rax, %r14
    leaq	32(%rbx), %rsi
    leaq	40(%rbx), %r15
    movq	%rax, %rdi
    callq	asmx_symbols_remove@PLT
    movq	%r14, %rdi
    movq	%r15, %rsi
    callq	asmx_symbols_insert@PLT
    testq	%rax, %rax
    je	.LBB2_2
# %bb.3:                                # %next.164
    movq	-8(%r14), %rdi
    addq	$48, %rbx
    movl	$1, %esi
    movq	%rbx, %rdx
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    jmp	asmx_host_graph_effect@PLT      # TAILCALL
.LBB2_2:                                # %common.ret
    .cfi_def_cfa_offset 32
    xorl	%eax, %eax
    popq	%rbx
    .cfi_def_cfa_offset 24
    popq	%r14
    .cfi_def_cfa_offset 16
    popq	%r15
    .cfi_def_cfa_offset 8
    retq
.Lfunc_end2:
    .size	asmx_kill_register, .Lfunc_end2-asmx_kill_register
    .cfi_endproc
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_read_operand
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
    .globl	asmx_read_operand
    .type	asmx_read_operand,@function
asmx_read_operand:                      # @asmx_read_operand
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
    movq	%rdi, %r13
    leaq	8192(%rcx), %r14
    movq	%r14, %rsi
    callq	asmx_literal@PLT
    testq	%rax, %rax
    je	.LBB3_4
# %bb.1:                                # %bb.literal_value
    movq	(%r14), %rsi
    movq	%rbx, %rdi
    callq	asmx_append_integer@PLT
    movb	$0, (%rax)
.LBB3_2:                                # %common.ret
    xorl	%eax, %eax
.LBB3_3:                                # %common.ret
                                        # kill: def $eax killed $eax killed $rax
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
.LBB3_4:                                # %next.192
    .cfi_def_cfa_offset 64
    movq	%r13, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    callq	compiler_register@PLT
    movq	%rax, %rbp
    movl	$1, %eax
    testq	%rbp, %rbp
    je	.LBB3_3
# %bb.5:                                # %next.201
    leaq	32(%r12), %rsi
    movq	%r13, %rdi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    jne	.LBB3_9
# %bb.6:                                # %next.210
    leaq	40(%r12), %rsi
    movq	%r13, %rdi
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB3_8
# %bb.7:                                # %next.219
    movq	80(%r12), %rax
    movd	%ebp, %xmm0
    movq	%rbp, %xmm1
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
    movq	%xmm0, 48(%rax)
    jmp	.LBB3_9
.LBB3_8:                                # %bb.require_register
    movq	-8(%rbp), %rdi
    leaq	48(%r12), %rdx
    movq	%rbp, %rsi
    callq	asmx_host_graph_read@PLT
    testq	%rax, %rax
    je	.LBB3_11
.LBB3_9:                                # %bb.emit_read
    movq	16(%r12), %rax
    movq	%rax, %xmm0
    leaq	1(%rax), %rcx
    movq	%rcx, %xmm2
    pshufd	$68, %xmm2, %xmm3               # xmm3 = xmm2[0,1,0,1]
    movdqa	%xmm2, %xmm4
    movdqa	.LCPI3_1(%rip), %xmm1           # xmm1 = [0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255]
    movdqa	%xmm1, %xmm5
    pandn	%xmm2, %xmm5
    psrlq	$8, %xmm2
    movdqa	%xmm3, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm2, %xmm6                    # xmm6 = xmm2[0],xmm6[1]
    psrlq	$24, %xmm4
    psrlq	$32, %xmm3
    movsd	%xmm4, %xmm3                    # xmm3 = xmm4[0],xmm3[1]
    movapd	.LCPI3_0(%rip), %xmm2           # xmm2 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm2, %xmm3
    andpd	%xmm2, %xmm6
    packuswb	%xmm3, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    por	%xmm6, %xmm5
    movq	%rcx, %rdx
    shrq	$40, %rdx
    movdqa	.LCPI3_2(%rip), %xmm3           # xmm3 = [255,255,255,255,255,0,255,255,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm5
    movd	%edx, %xmm4
    psllq	$40, %xmm4
    pandn	%xmm4, %xmm3
    por	%xmm5, %xmm3
    movq	%rcx, %rdx
    shrq	$48, %rdx
    movdqa	.LCPI3_3(%rip), %xmm4           # xmm4 = [255,255,255,255,255,255,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm4, %xmm3
    movd	%edx, %xmm5
    psllq	$48, %xmm5
    pandn	%xmm5, %xmm4
    por	%xmm3, %xmm4
    shrq	$56, %rcx
    movdqa	.LCPI3_4(%rip), %xmm3           # xmm3 = [255,255,255,255,255,255,255,0,255,255,255,255,255,255,255,255]
    pand	%xmm3, %xmm4
    movd	%ecx, %xmm5
    psllq	$56, %xmm5
    por	%xmm4, %xmm5
    movq	%xmm5, 16(%r12)
    movdqa	%xmm0, %xmm5
    psrlq	$8, %xmm5
    pshufd	$68, %xmm0, %xmm4               # xmm4 = xmm0[0,1,0,1]
    movdqa	%xmm4, %xmm6
    psrlq	$16, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    movdqa	%xmm0, %xmm5
    psrlq	$24, %xmm5
    movdqa	%xmm4, %xmm7
    psrlq	$32, %xmm7
    movsd	%xmm5, %xmm7                    # xmm7 = xmm5[0],xmm7[1]
    andpd	%xmm2, %xmm7
    andpd	%xmm2, %xmm6
    packuswb	%xmm7, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    psllq	$8, %xmm6
    pandn	%xmm0, %xmm1
    por	%xmm6, %xmm1
    psrlq	$40, %xmm0
    psrlq	$48, %xmm4
    movsd	%xmm0, %xmm4                    # xmm4 = xmm0[0],xmm4[1]
    movdqa	.LCPI3_5(%rip), %xmm0           # xmm0 = [255,255,255,255,255,0,0,255,255,255,255,255,255,255,255,255]
    pand	%xmm0, %xmm1
    shufps	$232, %xmm4, %xmm4              # xmm4 = xmm4[0,2,2,3]
    pshuflw	$232, %xmm4, %xmm2              # xmm2 = xmm4[0,2,2,3,4,5,6,7]
    punpcklbw	%xmm2, %xmm2            # xmm2 = xmm2[0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7]
    pshuflw	$132, %xmm2, %xmm2              # xmm2 = xmm2[0,1,0,2,4,5,6,7]
    pandn	%xmm2, %xmm0
    por	%xmm1, %xmm0
    shrq	$56, %rax
    pand	%xmm3, %xmm0
    movd	%eax, %xmm1
    psllq	$56, %xmm1
    por	%xmm0, %xmm1
    movq	%xmm1, 8192(%r15)
    movq	read_register_ir@GOTPCREL(%rip), %rsi
    movq	%r15, %rdi
    movq	%r14, %rdx
    movq	%r13, %rcx
    callq	asmx_render@PLT
    movq	8(%r12), %rsi
    movq	%r15, %rdi
    callq	fputs@PLT
    cmpl	$-1, %eax
    movl	$1, %eax
    je	.LBB3_3
# %bb.10:                               # %next.270
    movq	temporary_ir@GOTPCREL(%rip), %rsi
    movq	%rbx, %rdi
    movq	%r14, %rdx
    xorl	%ecx, %ecx
    callq	asmx_render@PLT
    jmp	.LBB3_2
.LBB3_11:
    movl	$1, %eax
    jmp	.LBB3_3
.Lfunc_end3:
    .size	asmx_read_operand, .Lfunc_end3-asmx_read_operand
    .cfi_endproc
                                        # -- End function
    .globl	asmx_clear_defined              # -- Begin function asmx_clear_defined
    .type	asmx_clear_defined,@function
asmx_clear_defined:                     # @asmx_clear_defined
    .cfi_startproc
# %bb.0:                                # %entry
    pushq	%rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq	%rdi, %rbx
    addq	$32, %rdi
    addq	$40, %rbx
    movq	$-1, %rsi
    callq	asmx_symbols_discard@PLT
    movq	%rbx, %rdi
    movq	$-1, %rsi
    popq	%rbx
    .cfi_def_cfa_offset 8
    jmp	asmx_symbols_discard@PLT        # TAILCALL
.Lfunc_end4:
    .size	asmx_clear_defined, .Lfunc_end4-asmx_clear_defined
    .cfi_endproc
                                        # -- End function
    .type	new_register_ir,@object         # @new_register_ir
    .section	.rodata,"a",@progbits
    .globl	new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"
    .size	new_register_ir, 22

    .type	read_register_ir,@object        # @read_register_ir
    .globl	read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"
    .size	read_register_ir, 31

    .type	temporary_ir,@object            # @temporary_ir
    .globl	temporary_ir
temporary_ir:
    .asciz	"%t.#0"
    .size	temporary_ir, 6

    .section	".note.GNU-stack","",@progbits
