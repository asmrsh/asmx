    .att_syntax
    .file	"<stdin>"
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_compile_ir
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
    .globl	asmx_compile_ir
    .type	asmx_compile_ir,@function
asmx_compile_ir:                        # @asmx_compile_ir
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
    subq	$200, %rsp
    .cfi_def_cfa_offset 256
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r8, 168(%rsp)                  # 8-byte Spill
    movq	%rcx, 160(%rsp)                 # 8-byte Spill
    movq	%rdx, %r13
    movq	%rdi, 152(%rsp)                 # 8-byte Spill
    movq	(%rdx), %rcx
    movq	8(%rdx), %r15
    movq	16(%rdx), %rax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movq	24(%rdx), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	32(%rdx), %rax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movq	40(%rdx), %rax
    movq	%rax, 16(%rsp)                  # 8-byte Spill
    movq	48(%rdx), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	56(%rdx), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	64(%rdx), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	72(%rdx), %rax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    addq	$80, %r13
    movzbl	72(%rsi), %eax
    movb	%al, 7(%rsp)                    # 1-byte Spill
    movq	8(%rsi), %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movzbl	74(%rsi), %eax
    movq	%rax, 136(%rsp)                 # 8-byte Spill
    movq	compiler_move@GOTPCREL(%rip), %xmm3 # xmm3 = mem[0],zero
    movdqa	%xmm3, %xmm0
    psrlq	$32, %xmm0
    pshufd	$68, %xmm3, %xmm1               # xmm1 = xmm3[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$40, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movdqa	%xmm3, %xmm0
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI0_0(%rip), %xmm0           # xmm0 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm0, %xmm1
    andpd	%xmm0, %xmm2
    packuswb	%xmm1, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    punpckldq	%xmm2, %xmm3            # xmm3 = xmm3[0],xmm2[0],xmm3[1],xmm2[1]
    movdqa	%xmm3, 176(%rsp)                # 16-byte Spill
    movq	(%rcx), %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    leaq	104(%rcx), %rax
    movq	%rax, 144(%rsp)                 # 8-byte Spill
    leaq	120(%rcx), %rax
    movq	%rax, 120(%rsp)                 # 8-byte Spill
    movq	%rcx, 8(%rsp)                   # 8-byte Spill
    leaq	32(%rcx), %rax
    movq	%rax, 128(%rsp)                 # 8-byte Spill
    movq	$0, 80(%rsp)                    # 8-byte Folded Spill
    movq	compiler_late_declare@GOTPCREL(%rip), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	$0, 88(%rsp)                    # 8-byte Folded Spill
    xorl	%r14d, %r14d
    jmp	.LBB0_1
.LBB0_39:                               # %bb.control
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    movq	%r13, %r9
    callq	asmx_emit_control@PLT
.LBB0_62:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r14d
.LBB0_63:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    testl	%eax, %eax
    jne	.LBB0_79
.LBB0_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	152(%rsp), %rdi                 # 8-byte Reload
    movq	%r15, %rsi
    xorl	%edx, %edx
    movq	160(%rsp), %rcx                 # 8-byte Reload
    movq	168(%rsp), %r8                  # 8-byte Reload
    callq	asmx_host_tokenize@PLT
    cmpq	$-1, %rax
    je	.LBB0_79
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB0_1 Depth=1
    testq	%rax, %rax
    je	.LBB0_66
# %bb.3:                                # %next.56
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	792(%r15), %rbx
    movq	24(%r15), %rbp
    movq	%rbp, %rdi
    callq	asmx_directive_kind@PLT
    movq	%rax, %r12
    testq	%r14, %r14
    je	.LBB0_12
# %bb.4:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$1, %r12
    je	.LBB0_11
# %bb.5:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %r12
    je	.LBB0_77
# %bb.6:                                # %bb.statement
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbx
    jne	.LBB0_8
# %bb.7:                                # %next.158
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rax
    cmpb	$58, (%rax)
    je	.LBB0_39
.LBB0_8:                                # %bb.dispatch
                                        #   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r13), %eax
    testl	%eax, %eax
    jne	.LBB0_9
# %bb.27:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rdi
    callq	asmx_statement_kind@PLT
    leaq	-1(%rax), %rcx
    cmpq	$13, %rcx
    ja	.LBB0_29
# %bb.28:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	.LJTI0_0(%rip), %rdx
    movslq	(%rdx,%rcx,4), %rcx
    addq	%rdx, %rcx
    jmpq	*%rcx
.LBB0_42:                               # %bb.call
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%edx, %edx
    cmpq	$5, %rax
    sete	%dl
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	24(%rsp), %r9                   # 8-byte Reload
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	64(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_call@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movl	$1, %r14d
    testl	%eax, %eax
    je	.LBB0_1
    jmp	.LBB0_43
    .p2align	4
.LBB0_11:                               # %next.73
                                        #   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r13), %esi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	112(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_finish_function@PLT
    testl	%eax, %eax
    jne	.LBB0_74
.LBB0_12:                               # %bb.read_directive
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbx
    jb	.LBB0_79
# %bb.13:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	-1(%r12), %rax
    cmpq	$4, %rax
    ja	.LBB0_79
# %bb.14:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	.LJTI0_1(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
    movq	%r12, %r14
    xorl	%r12d, %r12d
    jmp	.LBB0_18
.LBB0_23:                               # %bb.reserve
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r12d
    jmp	.LBB0_24
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
    xorl	%r12d, %r12d
    movq	compiler_constant@GOTPCREL(%rip), %rbp
    jmp	.LBB0_25
.LBB0_22:                               # %bb.data
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%r12d, %r12d
.LBB0_24:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	compiler_global@GOTPCREL(%rip), %rbp
.LBB0_25:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movl	$-1, %esi
    movl	$1, %edx
    movq	144(%rsp), %rcx                 # 8-byte Reload
    movq	120(%rsp), %r8                  # 8-byte Reload
    callq	asmx_reference_function@PLT
    testl	%eax, %eax
    je	.LBB0_79
# %bb.26:                               # %next.139
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movq	%rbp, %rsi
    movq	%r12, %rdx
    leaq	24(%r15), %rcx
    movq	%rbx, %r8
    movq	16(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_data@PLT
    jmp	.LBB0_63
.LBB0_17:                               # %bb.declaration
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r12d
    xorl	%r14d, %r14d
.LBB0_18:                               # %bb.function
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	96(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_signature@PLT
    testq	%rax, %rax
    je	.LBB0_79
# %bb.19:                               # %next.98
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	96(%rsp), %rdi                  # 8-byte Reload
    movq	%r12, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    pushq	24(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	48(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_begin_function@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.20:                               # %next.117
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    xorl	%ecx, %ecx
.LBB0_21:                               # %bb.next_line.backedge.sink.split
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	%cl, (%r13)
    jmp	.LBB0_1
.LBB0_47:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    jne	.LBB0_49
# %bb.48:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$12, %rax
    je	.LBB0_79
.LBB0_49:                               # %next.381
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%r9d, %r9d
    cmpq	$12, %rax
    sete	%r9b
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    callq	asmx_emit_address@PLT
    jmp	.LBB0_62
.LBB0_45:                               # %bb.indirect
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.46:                               # %next.349
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%edx, %edx
    cmpq	$11, %rax
    sete	%dl
    subq	$8, %rsp
    .cfi_adjust_cfa_offset 8
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	56(%rsp), %r8                   # 8-byte Reload
    movq	24(%rsp), %r9                   # 8-byte Reload
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	40(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	64(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_indirect_call@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    jmp	.LBB0_62
.LBB0_60:                               # %bb.fence
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.61:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    callq	asmx_emit_fence@PLT
    jmp	.LBB0_62
.LBB0_64:                               # %bb.trap_if
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.65:                               # %next.474
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    callq	asmx_emit_trap_if@PLT
    jmp	.LBB0_62
.LBB0_40:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	16(%rsp), %r8                   # 8-byte Reload
    movq	40(%rsp), %r9                   # 8-byte Reload
    pushq	136(%rsp)                       # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	80(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	48(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	48(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_os@PLT
    addq	$32, %rsp
    .cfi_adjust_cfa_offset -32
    movl	$1, %r14d
    testl	%eax, %eax
    je	.LBB0_1
# %bb.41:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	$2, %cl
    cmpl	$2, %eax
    je	.LBB0_21
    jmp	.LBB0_79
.LBB0_50:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.51:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbx
    je	.LBB0_52
    jmp	.LBB0_79
.LBB0_35:                               # %bb.return
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	$1, (%r13)
    movq	88(%rsp), %rdx                  # 8-byte Reload
    cmpq	$6, %rdx
    jbe	.LBB0_36
# %bb.37:                               # %bb.vector_return
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbx
    jne	.LBB0_79
# %bb.38:                               # %next.255
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movq	88(%rsp), %rsi                  # 8-byte Reload
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	32(%rsp), %r8                   # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    pushq	24(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    pushq	48(%rsp)                        # 8-byte Folded Reload
    .cfi_adjust_cfa_offset 8
    callq	asmx_emit_vector_return@PLT
    addq	$16, %rsp
    .cfi_adjust_cfa_offset -16
    jmp	.LBB0_62
.LBB0_58:                               # %bb.atomic
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.59:                               # %next.446
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    callq	asmx_emit_atomic@PLT
    jmp	.LBB0_62
.LBB0_53:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    je	.LBB0_79
# %bb.54:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbx
    jne	.LBB0_79
# %bb.55:                               # %next.419
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_79
# %bb.56:                               # %next.427
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	48(%r15), %rdi
    movq	128(%rsp), %rsi                 # 8-byte Reload
    callq	asmx_symbols_find@PLT
    testq	%rax, %rax
    je	.LBB0_52
# %bb.57:                               # %next.440
                                        #   in Loop: Header=BB0_1 Depth=1
    movapd	176(%rsp), %xmm0                # 16-byte Reload
    leaq	24(%r15), %rax
    movlpd	%xmm0, (%rax)
    jmp	.LBB0_34
.LBB0_52:                               # %bb.kill_register
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%r15), %rdi
    movq	8(%rsp), %rsi                   # 8-byte Reload
    movq	24(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_kill_register@PLT
    movl	$1, %r14d
    testq	%rax, %rax
    jne	.LBB0_1
    jmp	.LBB0_79
.LBB0_29:                               # %bb.scalar
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbx
    jb	.LBB0_79
# %bb.30:                               # %next.182
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	40(%r15), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_79
# %bb.31:                               # %next.190
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%rbp, %rdi
    movl	$46, %esi
    callq	strchr@PLT
    testq	%rax, %rax
    je	.LBB0_34
# %bb.32:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    movq	104(%rsp), %r9                  # 8-byte Reload
    callq	asmx_emit_float@PLT
    movl	$1, %r14d
    testl	%eax, %eax
    je	.LBB0_1
# %bb.33:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpl	$2, %eax
    jne	.LBB0_79
.LBB0_34:                               # %bb.integer
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rdx                   # 8-byte Reload
    movq	16(%rsp), %rcx                  # 8-byte Reload
    movq	24(%rsp), %r8                   # 8-byte Reload
    movq	32(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_scalar@PLT
    jmp	.LBB0_62
.LBB0_36:                               # %next.236
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%r15), %rdi
    movq	%rbx, %rsi
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	16(%rsp), %r8                   # 8-byte Reload
    movq	24(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_scalar_return@PLT
    jmp	.LBB0_62
.LBB0_66:                               # %bb.eof
    testq	%r14, %r14
    je	.LBB0_79
# %bb.67:                               # %next.489
    movq	120(%rsp), %rax                 # 8-byte Reload
    cmpq	$0, (%rax)
    jne	.LBB0_79
# %bb.68:                               # %next.493
    movzbl	(%r13), %esi
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	112(%rsp), %rdx                 # 8-byte Reload
    callq	asmx_finish_function@PLT
    testl	%eax, %eax
    je	.LBB0_69
.LBB0_74:                               # %bb.graph_error
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	128(%rax), %rcx
    movq	%rcx, 80(%rsp)                  # 8-byte Spill
    testq	%rcx, %rcx
    je	.LBB0_79
# %bb.75:
    movq	compiler_undefined@GOTPCREL(%rip), %rax
    jmp	.LBB0_76
.LBB0_9:                                # %bb.dispatch
    cmpl	$2, %eax
    jne	.LBB0_79
# %bb.10:
    movq	compiler_after_exit@GOTPCREL(%rip), %rax
.LBB0_76:                               # %bb.diagnostic
    movq	%rax, 56(%rsp)                  # 8-byte Spill
.LBB0_77:                               # %bb.diagnostic
    cmpb	$0, 7(%rsp)                     # 1-byte Folded Reload
    jne	.LBB0_79
# %bb.78:                               # %next.561
    movq	80(%rsp), %rax                  # 8-byte Reload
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
    movapd	.LCPI0_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	56(%rsp), %rax                  # 8-byte Reload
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
    movq	72(%rsp), %rax                  # 8-byte Reload
    movdqu	%xmm0, 104(%rax)
.LBB0_79:                               # %common.ret
    movl	$1, %eax
    addq	$200, %rsp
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
.LBB0_69:                               # %next.504
    .cfi_def_cfa_offset 256
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	(%rax), %rsi
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_declare_float@PLT
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.70:                               # %next.515
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	160(%rax), %rsi
    movq	64(%rsp), %rdi                  # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_declare_atomics@PLT
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.71:                               # %next.526
    movq	8(%rsp), %rax                   # 8-byte Reload
    cmpq	$0, 168(%rax)
    je	.LBB0_73
# %bb.72:                               # %next.530
    movq	compiler_trap@GOTPCREL(%rip), %rdi
    movq	64(%rsp), %rsi                  # 8-byte Reload
    callq	fputs@PLT
    cmpl	$-1, %eax
    je	.LBB0_79
.LBB0_73:                               # %bb.declare_os
    movq	8(%rsp), %rdi                   # 8-byte Reload
    movq	72(%rsp), %rsi                  # 8-byte Reload
    movq	16(%rsp), %rdx                  # 8-byte Reload
    addq	$200, %rsp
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
    jmp	asmx_declare_os@PLT             # TAILCALL
.LBB0_43:                               # %bb.call
    .cfi_def_cfa_offset 256
    cmpl	$2, %eax
    jne	.LBB0_79
# %bb.44:                               # %bb.call_error
    movq	8(%rsp), %rax                   # 8-byte Reload
    movq	128(%rax), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	compiler_bad_call@GOTPCREL(%rip), %rax
    jmp	.LBB0_76
.Lfunc_end0:
    .size	asmx_compile_ir, .Lfunc_end0-asmx_compile_ir
    .cfi_endproc
    .section	.rodata,"a",@progbits
    .p2align	2, 0x0
.LJTI0_0:
    .long	.LBB0_35-.LJTI0_0
    .long	.LBB0_39-.LJTI0_0
    .long	.LBB0_40-.LJTI0_0
    .long	.LBB0_42-.LJTI0_0
    .long	.LBB0_42-.LJTI0_0
    .long	.LBB0_47-.LJTI0_0
    .long	.LBB0_50-.LJTI0_0
    .long	.LBB0_58-.LJTI0_0
    .long	.LBB0_60-.LJTI0_0
    .long	.LBB0_45-.LJTI0_0
    .long	.LBB0_45-.LJTI0_0
    .long	.LBB0_47-.LJTI0_0
    .long	.LBB0_64-.LJTI0_0
    .long	.LBB0_53-.LJTI0_0
.LJTI0_1:
    .long	.LBB0_16-.LJTI0_1
    .long	.LBB0_17-.LJTI0_1
    .long	.LBB0_15-.LJTI0_1
    .long	.LBB0_22-.LJTI0_1
    .long	.LBB0_23-.LJTI0_1
                                        # -- End function
    .section	.rodata.cst16,"aM",@progbits,16
    .p2align	4, 0x0                          # -- Begin function asmx_compile_source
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
    .globl	asmx_compile_source
    .type	asmx_compile_source,@function
asmx_compile_source:                    # @asmx_compile_source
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
    subq	$72, %rsp
    .cfi_def_cfa_offset 128
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%r9, 16(%rsp)                   # 8-byte Spill
    movq	%r8, 8(%rsp)                    # 8-byte Spill
    movq	%rcx, %rbx
    movq	%rdx, %r15
    movq	%rsi, %r12
    movq	%rdi, %rbp
    movq	(%rdx), %r14
    movq	8(%rdx), %rax
    movq	%rax, 24(%rsp)                  # 8-byte Spill
    movq	16(%rdx), %rax
    movq	%rax, 56(%rsp)                  # 8-byte Spill
    movq	24(%rdx), %rax
    movq	%rax, 32(%rsp)                  # 8-byte Spill
    movq	40(%rdx), %rax
    movq	%rax, 48(%rsp)                  # 8-byte Spill
    movq	48(%rdx), %rax
    movq	%rax, 40(%rsp)                  # 8-byte Spill
    movq	88(%rdx), %rax
    movq	%rax, 64(%rsp)                  # 8-byte Spill
    movd	%r12d, %xmm0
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ebx, %xmm1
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 136(%r14)
    callq	tmpfile@PLT
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.597
    movq	%rax, %r13
    movd	%r13d, %xmm0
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
    movapd	.LCPI1_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movq	%xmm0, (%r14)
    cmpb	$0, 72(%r12)
    je	.LBB1_4
# %bb.2:                                # %bb.lift
    movq	%rbp, %rdi
    movq	%r12, %rsi
    movq	%rbx, %rdx
    movq	%r15, %rcx
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    callq	asmx_lift_native@PLT
    jmp	.LBB1_5
.LBB1_3:                                # %bb.close_input
    movq	%rbp, %rdi
    jmp	.LBB1_10
.LBB1_4:                                # %next.604
    movq	%rbp, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	40(%rsp), %rdx                  # 8-byte Reload
    movq	48(%rsp), %rcx                  # 8-byte Reload
    movq	8(%rsp), %r8                    # 8-byte Reload
    movq	16(%rsp), %r9                   # 8-byte Reload
    callq	asmx_host_vector_source@PLT
.LBB1_5:                                # %bb.prepared
    movq	%rax, %rbx
    movq	%rbp, %rdi
    callq	fclose@PLT
    testq	%rbx, %rbx
    je	.LBB1_11
# %bb.6:                                # %next.635
    leaq	112(%r14), %rcx
    movq	16(%rsp), %rax                  # 8-byte Reload
    movq	%rax, (%rsp)
    movq	%rbx, %rdi
    movq	24(%rsp), %rsi                  # 8-byte Reload
    movq	56(%rsp), %rdx                  # 8-byte Reload
    movq	64(%rsp), %rbp                  # 8-byte Reload
    movq	%rbp, %r8
    movq	8(%rsp), %r9                    # 8-byte Reload
    callq	asmx_collect_contracts@PLT
    testl	%eax, %eax
    jne	.LBB1_9
# %bb.7:                                # %next.654
    movq	%r12, %rdi
    movq	%rbp, %rsi
    movq	32(%rsp), %rdx                  # 8-byte Reload
    callq	asmx_configure_vectors@PLT
    testl	%eax, %eax
    jne	.LBB1_9
# %bb.8:                                # %next.663
    movq	%rbx, %rdi
    movq	%r12, %rsi
    movq	%r15, %rdx
    movq	8(%rsp), %rcx                   # 8-byte Reload
    movq	16(%rsp), %r8                   # 8-byte Reload
    callq	asmx_compile_ir@PLT
    testl	%eax, %eax
    je	.LBB1_14
.LBB1_9:                                # %next.688
    movq	%r13, %rdi
    callq	fclose@PLT
    movq	$0, (%r14)
    movq	%rbx, %rdi
.LBB1_10:                               # %common.ret
    callq	fclose@PLT
    jmp	.LBB1_12
.LBB1_11:                               # %bb.invalid.critedge
    movq	%r13, %rdi
    callq	fclose@PLT
    movq	$0, (%r14)
.LBB1_12:                               # %common.ret
    xorl	%r13d, %r13d
.LBB1_13:                               # %common.ret
    movq	%r13, %rax
    addq	$72, %rsp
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
.LBB1_14:                               # %next.676
    .cfi_def_cfa_offset 128
    movq	%rbx, %rdi
    callq	fclose@PLT
    jmp	.LBB1_13
.Lfunc_end1:
    .size	asmx_compile_source, .Lfunc_end1-asmx_compile_source
    .cfi_endproc
                                        # -- End function
    .type	compiler_constant,@object       # @compiler_constant
    .section	.rodata,"a",@progbits
    .globl	compiler_constant
compiler_constant:
    .asciz	"constant"
    .size	compiler_constant, 9

    .type	compiler_global,@object         # @compiler_global
    .globl	compiler_global
compiler_global:
    .asciz	"global"
    .size	compiler_global, 7

    .type	compiler_after_exit,@object     # @compiler_after_exit
    .globl	compiler_after_exit
compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"
    .size	compiler_after_exit, 33

    .type	compiler_late_declare,@object   # @compiler_late_declare
    .globl	compiler_late_declare
compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"
    .size	compiler_late_declare, 38

    .type	compiler_bad_call,@object       # @compiler_bad_call
    .globl	compiler_bad_call
compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"
    .size	compiler_bad_call, 26

    .type	compiler_undefined,@object      # @compiler_undefined
    .globl	compiler_undefined
compiler_undefined:
    .asciz	"asmx: undefined register #s\n"
    .size	compiler_undefined, 29

    .type	compiler_trap,@object           # @compiler_trap
    .globl	compiler_trap
compiler_trap:
    .asciz	"declare void @llvm.trap()\n"
    .size	compiler_trap, 27

    .type	compiler_move,@object           # @compiler_move
    .globl	compiler_move
compiler_move:
    .asciz	"mov"
    .size	compiler_move, 4

    .section	".note.GNU-stack","",@progbits
