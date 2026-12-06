    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_compile_ir;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_compile_ir:                        # @asmx_compile_ir
.seh_proc asmx_compile_ir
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
    subq	$264, %rsp                      # imm = 0x108
    .seh_stackalloc 264
    movaps	%xmm7, 240(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm7, 240
    movaps	%xmm6, 224(%rsp)                # 16-byte Spill
    .seh_savexmm %xmm6, 224
    .seh_endprologue
    movq	%r9, 216(%rsp)                  # 8-byte Spill
    movq	%r8, %r14
    movq	%rcx, 208(%rsp)                 # 8-byte Spill
    movq	(%r8), %rdi
    movq	8(%r8), %rsi
    movq	16(%r8), %rax
    movq	%rax, 176(%rsp)                 # 8-byte Spill
    movq	24(%r8), %rax
    movq	%rax, 128(%rsp)                 # 8-byte Spill
    movq	32(%r8), %rax
    movq	%rax, 192(%rsp)                 # 8-byte Spill
    movq	40(%r8), %rax
    movq	%rax, 96(%rsp)                  # 8-byte Spill
    movq	48(%r8), %rax
    movq	%rax, 120(%rsp)                 # 8-byte Spill
    movq	56(%r8), %rax
    movq	%rax, 104(%rsp)                 # 8-byte Spill
    movq	64(%r8), %rax
    movq	%rax, 152(%rsp)                 # 8-byte Spill
    movq	72(%r8), %rax
    movq	%rax, 184(%rsp)                 # 8-byte Spill
    addq	$80, %r14
    leaq	compiler_move(%rip), %rax
    movq	%rax, %xmm7
    movq	8(%rdx), %rax
    movq	%rax, 112(%rsp)                 # 8-byte Spill
    movzbl	72(%rdx), %eax
    movb	%al, 95(%rsp)                   # 1-byte Spill
    movzbl	74(%rdx), %eax
    movq	%rax, 200(%rsp)                 # 8-byte Spill
    movdqa	%xmm7, %xmm0
    psrlq	$32, %xmm0
    pshufd	$68, %xmm7, %xmm1               # xmm1 = xmm7[0,1,0,1]
    movdqa	%xmm1, %xmm2
    psrlq	$40, %xmm2
    movsd	%xmm0, %xmm2                    # xmm2 = xmm0[0],xmm2[1]
    movdqa	%xmm7, %xmm0
    psrlq	$48, %xmm0
    psrlq	$56, %xmm1
    movsd	%xmm0, %xmm1                    # xmm1 = xmm0[0],xmm1[1]
    movapd	.LCPI0_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm1
    andpd	%xmm6, %xmm2
    packuswb	%xmm1, %xmm2
    packuswb	%xmm2, %xmm2
    packuswb	%xmm2, %xmm2
    punpckldq	%xmm2, %xmm7            # xmm7 = xmm7[0],xmm2[0],xmm7[1],xmm2[1]
    movq	368(%rsp), %r12
    movq	(%rdi), %rax
    movq	%rax, 144(%rsp)                 # 8-byte Spill
    movq	$0, 160(%rsp)                   # 8-byte Folded Spill
    leaq	compiler_late_declare(%rip), %rax
    movq	%rax, 136(%rsp)                 # 8-byte Spill
    movq	$0, 168(%rsp)                   # 8-byte Folded Spill
    xorl	%r13d, %r13d
    jmp	.LBB0_1
.LBB0_39:                               # %bb.control
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%r14, 40(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_control
.LBB0_62:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %r13d
.LBB0_63:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    testl	%eax, %eax
    jne	.LBB0_79
.LBB0_1:                                # %bb.next_line
                                        # =>This Inner Loop Header: Depth=1
    movq	%r12, 32(%rsp)
    movq	208(%rsp), %rcx                 # 8-byte Reload
    movq	%rsi, %rdx
    xorl	%r8d, %r8d
    movq	216(%rsp), %r9                  # 8-byte Reload
    callq	asmx_host_tokenize
    cmpq	$-1, %rax
    je	.LBB0_79
# %bb.2:                                # %bb.next_line
                                        #   in Loop: Header=BB0_1 Depth=1
    testq	%rax, %rax
    je	.LBB0_66
# %bb.3:                                # %next.56
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	792(%rsi), %rbp
    movq	24(%rsi), %r15
    movq	%r15, %rcx
    callq	asmx_directive_kind
    movq	%rax, %rbx
    testq	%r13, %r13
    je	.LBB0_12
# %bb.4:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$1, %rbx
    je	.LBB0_11
# %bb.5:                                # %next.65
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbx
    je	.LBB0_77
# %bb.6:                                # %bb.statement
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbp
    jne	.LBB0_8
# %bb.7:                                # %next.158
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%rsi), %rax
    cmpb	$58, (%rax)
    je	.LBB0_39
.LBB0_8:                                # %bb.dispatch
                                        #   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r14), %eax
    testl	%eax, %eax
    jne	.LBB0_9
# %bb.27:                               # %next.174
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%r15, %rcx
    callq	asmx_statement_kind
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
    xorl	%r8d, %r8d
    cmpq	$5, %rax
    sete	%r8b
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 64(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	128(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r9
    callq	asmx_emit_call
    movl	$1, %r13d
    testl	%eax, %eax
    je	.LBB0_1
    jmp	.LBB0_43
    .p2align	4
.LBB0_11:                               # %next.73
                                        #   in Loop: Header=BB0_1 Depth=1
    movzbl	(%r14), %edx
    movq	%rdi, %rcx
    movq	192(%rsp), %r8                  # 8-byte Reload
    callq	asmx_finish_function
    testl	%eax, %eax
    jne	.LBB0_74
.LBB0_12:                               # %bb.read_directive
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbp
    jb	.LBB0_79
# %bb.13:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	-1(%rbx), %rax
    cmpq	$4, %rax
    ja	.LBB0_79
# %bb.14:                               # %next.88
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	.LJTI0_1(%rip), %rcx
    movslq	(%rcx,%rax,4), %rax
    addq	%rcx, %rax
    jmpq	*%rax
.LBB0_16:                               #   in Loop: Header=BB0_1 Depth=1
    movq	%rbx, %r13
    xorl	%ebx, %ebx
    jmp	.LBB0_18
.LBB0_23:                               # %bb.reserve
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %ebx
    jmp	.LBB0_24
.LBB0_15:                               #   in Loop: Header=BB0_1 Depth=1
    xorl	%ebx, %ebx
    leaq	compiler_constant(%rip), %r15
    jmp	.LBB0_25
.LBB0_22:                               # %bb.data
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%ebx, %ebx
.LBB0_24:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	compiler_global(%rip), %r15
.LBB0_25:                               # %bb.initializer
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%rsi), %rcx
    leaq	120(%rdi), %rax
    movq	%rax, 32(%rsp)
    movl	$-1, %edx
    movl	$1, %r8d
    leaq	104(%rdi), %r9
    callq	asmx_reference_function
    testl	%eax, %eax
    je	.LBB0_79
# %bb.26:                               # %next.139
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	%rbp, 32(%rsp)
    movq	144(%rsp), %rcx                 # 8-byte Reload
    movq	%r15, %rdx
    movq	%rbx, %r8
    leaq	24(%rsi), %r9
    callq	asmx_emit_data
    jmp	.LBB0_63
.LBB0_17:                               # %bb.declaration
                                        #   in Loop: Header=BB0_1 Depth=1
    movl	$1, %ebx
    xorl	%r13d, %r13d
.LBB0_18:                               # %bb.function
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	176(%rsp), %r8                  # 8-byte Reload
    callq	asmx_signature
    testq	%rax, %rax
    je	.LBB0_79
# %bb.19:                               # %next.98
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	176(%rsp), %rcx                 # 8-byte Reload
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	128(%rsp), %r9                  # 8-byte Reload
    callq	asmx_begin_function
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.20:                               # %next.117
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	176(%rsp), %rax                 # 8-byte Reload
    movq	8(%rax), %rax
    movq	%rax, 168(%rsp)                 # 8-byte Spill
    xorl	%ecx, %ecx
.LBB0_21:                               # %bb.next_line.backedge.sink.split
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	%cl, (%r14)
    jmp	.LBB0_1
.LBB0_47:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    jne	.LBB0_49
# %bb.48:                               # %bb.address
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$12, %rax
    je	.LBB0_79
.LBB0_49:                               # %next.381
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%ecx, %ecx
    cmpq	$12, %rax
    sete	%cl
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	%rcx, 40(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_address
    jmp	.LBB0_62
.LBB0_45:                               # %bb.indirect
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.46:                               # %next.349
                                        #   in Loop: Header=BB0_1 Depth=1
    xorl	%r8d, %r8d
    cmpq	$11, %rax
    sete	%r8b
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 64(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	128(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r9
    callq	asmx_emit_indirect_call
    jmp	.LBB0_62
.LBB0_60:                               # %bb.fence
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.61:                               # %next.461
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_fence
    jmp	.LBB0_62
.LBB0_64:                               # %bb.trap_if
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.65:                               # %next.474
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_trap_if
    jmp	.LBB0_62
.LBB0_40:                               # %bb.os
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	200(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 72(%rsp)
    movq	152(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 64(%rsp)
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	128(%rsp), %r9                  # 8-byte Reload
    callq	asmx_emit_os
    movl	$1, %r13d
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
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.51:                               # %bb.kill
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbp
    je	.LBB0_52
    jmp	.LBB0_79
.LBB0_35:                               # %bb.return
                                        #   in Loop: Header=BB0_1 Depth=1
    movb	$1, (%r14)
    movq	168(%rsp), %r8                  # 8-byte Reload
    cmpq	$6, %r8
    jbe	.LBB0_36
# %bb.37:                               # %bb.vector_return
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$2, %rbp
    jne	.LBB0_79
# %bb.38:                               # %next.255
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%rsi), %rcx
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 56(%rsp)
    movq	120(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 48(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    movq	168(%rsp), %rdx                 # 8-byte Reload
    movq	%rdi, %r8
    movq	128(%rsp), %r9                  # 8-byte Reload
    callq	asmx_emit_vector_return
    jmp	.LBB0_62
.LBB0_58:                               # %bb.atomic
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.59:                               # %next.446
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_atomic
    jmp	.LBB0_62
.LBB0_53:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    je	.LBB0_79
# %bb.54:                               # %bb.stack_copy
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbp
    jne	.LBB0_79
# %bb.55:                               # %next.419
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	40(%rsi), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_79
# %bb.56:                               # %next.427
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	48(%rsi), %rcx
    leaq	32(%rdi), %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB0_52
# %bb.57:                               # %next.440
                                        #   in Loop: Header=BB0_1 Depth=1
    leaq	24(%rsi), %rax
    movq	%xmm7, (%rax)
    jmp	.LBB0_34
.LBB0_52:                               # %bb.kill_register
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	32(%rsi), %rcx
    movq	%rdi, %rdx
    movq	104(%rsp), %r8                  # 8-byte Reload
    callq	asmx_kill_register
    movl	$1, %r13d
    testq	%rax, %rax
    jne	.LBB0_1
    jmp	.LBB0_79
.LBB0_29:                               # %bb.scalar
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpq	$4, %rbp
    jb	.LBB0_79
# %bb.30:                               # %next.182
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	40(%rsi), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_79
# %bb.31:                               # %next.190
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	%r15, %rcx
    movl	$46, %edx
    callq	strchr
    testq	%rax, %rax
    je	.LBB0_34
# %bb.32:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_float
    movl	$1, %r13d
    testl	%eax, %eax
    je	.LBB0_1
# %bb.33:                               # %next.196
                                        #   in Loop: Header=BB0_1 Depth=1
    cmpl	$2, %eax
    jne	.LBB0_79
.LBB0_34:                               # %bb.integer
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	112(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r8
    movq	96(%rsp), %r9                   # 8-byte Reload
    callq	asmx_emit_scalar
    jmp	.LBB0_62
.LBB0_36:                               # %next.236
                                        #   in Loop: Header=BB0_1 Depth=1
    movq	104(%rsp), %rax                 # 8-byte Reload
    movq	%rax, 40(%rsp)
    movq	96(%rsp), %rax                  # 8-byte Reload
    movq	%rax, 32(%rsp)
    leaq	24(%rsi), %rcx
    movq	%rbp, %rdx
    movq	%rdi, %r9
    callq	asmx_emit_scalar_return
    jmp	.LBB0_62
.LBB0_66:                               # %bb.eof
    testq	%r13, %r13
    je	.LBB0_79
# %bb.67:                               # %next.489
    leaq	120(%rdi), %rax
    cmpq	$0, (%rax)
    jne	.LBB0_79
# %bb.68:                               # %next.493
    movzbl	(%r14), %edx
    movq	%rdi, %rcx
    movq	192(%rsp), %r8                  # 8-byte Reload
    callq	asmx_finish_function
    testl	%eax, %eax
    je	.LBB0_69
.LBB0_74:                               # %bb.graph_error
    movq	128(%rdi), %rcx
    movq	%rcx, 160(%rsp)                 # 8-byte Spill
    testq	%rcx, %rcx
    je	.LBB0_79
# %bb.75:
    leaq	compiler_undefined(%rip), %rax
    jmp	.LBB0_76
.LBB0_9:                                # %bb.dispatch
    cmpl	$2, %eax
    jne	.LBB0_79
# %bb.10:
    leaq	compiler_after_exit(%rip), %rax
.LBB0_76:                               # %bb.diagnostic
    movq	%rax, 136(%rsp)                 # 8-byte Spill
.LBB0_77:                               # %bb.diagnostic
    cmpb	$0, 95(%rsp)                    # 1-byte Folded Reload
    jne	.LBB0_79
# %bb.78:                               # %next.561
    movq	160(%rsp), %rax                 # 8-byte Reload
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
    movq	136(%rsp), %rax                 # 8-byte Reload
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
    movq	152(%rsp), %rax                 # 8-byte Reload
    movdqu	%xmm0, 104(%rax)
.LBB0_79:                               # %common.ret
    movl	$1, %eax
    movaps	224(%rsp), %xmm6                # 16-byte Reload
    movaps	240(%rsp), %xmm7                # 16-byte Reload
    .seh_startepilogue
    addq	$264, %rsp                      # imm = 0x108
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
.LBB0_69:                               # %next.504
    movq	184(%rsp), %rax                 # 8-byte Reload
    movq	(%rax), %rdx
    movq	144(%rsp), %rcx                 # 8-byte Reload
    movq	96(%rsp), %r8                   # 8-byte Reload
    callq	asmx_declare_float
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.70:                               # %next.515
    movq	160(%rdi), %rdx
    movq	144(%rsp), %rcx                 # 8-byte Reload
    movq	96(%rsp), %r8                   # 8-byte Reload
    callq	asmx_declare_atomics
    testl	%eax, %eax
    jne	.LBB0_79
# %bb.71:                               # %next.526
    cmpq	$0, 168(%rdi)
    je	.LBB0_73
# %bb.72:                               # %next.530
    leaq	compiler_trap(%rip), %rcx
    movq	144(%rsp), %rdx                 # 8-byte Reload
    callq	fputs
    cmpl	$-1, %eax
    je	.LBB0_79
.LBB0_73:                               # %bb.declare_os
    movq	%rdi, %rcx
    movq	152(%rsp), %rdx                 # 8-byte Reload
    movq	96(%rsp), %r8                   # 8-byte Reload
    movaps	224(%rsp), %xmm6                # 16-byte Reload
    movaps	240(%rsp), %xmm7                # 16-byte Reload
    .seh_startepilogue
    addq	$264, %rsp                      # imm = 0x108
    popq	%rbx
    popq	%rbp
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r13
    popq	%r14
    popq	%r15
    .seh_endepilogue
    jmp	asmx_declare_os                 # TAILCALL
.LBB0_43:                               # %bb.call
    cmpl	$2, %eax
    jne	.LBB0_79
# %bb.44:                               # %bb.call_error
    movq	128(%rdi), %rax
    movq	%rax, 160(%rsp)                 # 8-byte Spill
    leaq	compiler_bad_call(%rip), %rax
    jmp	.LBB0_76
    .section	.rdata,"dr"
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
    .text
    .seh_endproc
                                        # -- End function
    .def	asmx_compile_source;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_compile_source:                    # @asmx_compile_source
.seh_proc asmx_compile_source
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
    movaps	%xmm6, 96(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 96
    .seh_endprologue
    movq	%r9, %rbp
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %r13
    movq	(%r8), %rbx
    movq	8(%r8), %r15
    movq	16(%r8), %rax
    movq	%rax, 80(%rsp)                  # 8-byte Spill
    movq	24(%r8), %rax
    movq	%rax, 72(%rsp)                  # 8-byte Spill
    movq	40(%r8), %r12
    movq	48(%r8), %r14
    movq	88(%r8), %rax
    movq	%rax, 88(%rsp)                  # 8-byte Spill
    movd	%edi, %xmm0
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
    movapd	.LCPI1_0(%rip), %xmm6           # xmm6 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm6, %xmm2
    andpd	%xmm6, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%ebp, %xmm1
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
    andpd	%xmm6, %xmm3
    andpd	%xmm6, %xmm5
    packuswb	%xmm3, %xmm5
    packuswb	%xmm5, %xmm5
    packuswb	%xmm5, %xmm5
    punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
    punpcklqdq	%xmm1, %xmm0            # xmm0 = xmm0[0],xmm1[0]
    movdqu	%xmm0, 136(%rbx)
    callq	tmpfile
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.597
    movq	%r15, 64(%rsp)                  # 8-byte Spill
    movq	232(%rsp), %rdx
    movq	224(%rsp), %rcx
    movd	%eax, %xmm0
    movq	%rax, 56(%rsp)                  # 8-byte Spill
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
    movq	%xmm0, (%rbx)
    cmpb	$0, 72(%rdi)
    je	.LBB1_4
# %bb.2:                                # %bb.lift
    movq	%rdx, 40(%rsp)
    movq	%rcx, %r15
    movq	%rcx, 32(%rsp)
    movq	%r13, %rcx
    movq	%rdi, %rdx
    movq	%rbp, %r8
    movq	%rsi, %r9
    callq	asmx_lift_native
    jmp	.LBB1_5
.LBB1_3:                                # %bb.close_input
    movq	%r13, %rcx
    jmp	.LBB1_10
.LBB1_4:                                # %next.604
    movq	%rdx, 40(%rsp)
    movq	%rcx, %r15
    movq	%rcx, 32(%rsp)
    movq	%r13, %rcx
    movq	64(%rsp), %rdx                  # 8-byte Reload
    movq	%r14, %r8
    movq	%r12, %r9
    callq	asmx_host_vector_source
.LBB1_5:                                # %bb.prepared
    movq	%rax, %r14
    movq	%r13, %rcx
    callq	fclose
    testq	%r14, %r14
    je	.LBB1_11
# %bb.6:                                # %next.635
    leaq	112(%rbx), %r9
    movq	232(%rsp), %rax
    movq	%rax, 48(%rsp)
    movq	%r15, 40(%rsp)
    movq	88(%rsp), %r12                  # 8-byte Reload
    movq	%r12, 32(%rsp)
    movq	%r14, %rcx
    movq	64(%rsp), %rdx                  # 8-byte Reload
    movq	80(%rsp), %r8                   # 8-byte Reload
    callq	asmx_collect_contracts
    testl	%eax, %eax
    jne	.LBB1_9
# %bb.7:                                # %next.654
    movq	%rdi, %rcx
    movq	%r12, %rdx
    movq	72(%rsp), %r8                   # 8-byte Reload
    callq	asmx_configure_vectors
    testl	%eax, %eax
    jne	.LBB1_9
# %bb.8:                                # %next.663
    movq	232(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%rdi, %rdx
    movq	%rsi, %r8
    movq	%r15, %r9
    callq	asmx_compile_ir
    testl	%eax, %eax
    je	.LBB1_14
.LBB1_9:                                # %next.688
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	fclose
    movq	$0, (%rbx)
    movq	%r14, %rcx
.LBB1_10:                               # %common.ret
    callq	fclose
    jmp	.LBB1_12
.LBB1_11:                               # %bb.invalid.critedge
    movq	56(%rsp), %rcx                  # 8-byte Reload
    callq	fclose
    movq	$0, (%rbx)
.LBB1_12:                               # %common.ret
    xorl	%eax, %eax
.LBB1_13:                               # %common.ret
    movaps	96(%rsp), %xmm6                 # 16-byte Reload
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
.LBB1_14:                               # %next.676
    movq	%r14, %rcx
    callq	fclose
    movq	56(%rsp), %rax                  # 8-byte Reload
    jmp	.LBB1_13
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	compiler_constant               # @compiler_constant
compiler_constant:
    .asciz	"constant"

    .globl	compiler_global                 # @compiler_global
compiler_global:
    .asciz	"global"

    .globl	compiler_after_exit             # @compiler_after_exit
compiler_after_exit:
    .asciz	"asmx: instruction after os_exit\n"

    .globl	compiler_late_declare           # @compiler_late_declare
compiler_late_declare:
    .asciz	"asmx: .extern must precede functions\n"

    .globl	compiler_bad_call               # @compiler_bad_call
compiler_bad_call:
    .asciz	"asmx: invalid call to #s\n"

    .globl	compiler_undefined              # @compiler_undefined
compiler_undefined:
    .asciz	"asmx: undefined register #s\n"

    .globl	compiler_trap                   # @compiler_trap
compiler_trap:
    .asciz	"declare void @llvm.trap()\n"

    .globl	compiler_move                   # @compiler_move
compiler_move:
    .asciz	"mov"

