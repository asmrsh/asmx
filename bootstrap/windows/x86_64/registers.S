    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	compiler_register;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
compiler_register:                      # @compiler_register
.seh_proc compiler_register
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
    subq	$48, %rsp
    .seh_stackalloc 48
    movapd	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r8, %rsi
    movq	%rdx, %rdi
    movq	%rcx, %r14
    callq	asmx_is_identifier
    testq	%rax, %rax
    je	.LBB0_8
# %bb.1:                                # %next.7
    leaq	24(%rdi), %r15
    movq	%r14, %rcx
    movq	%r15, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB0_2
# %bb.6:                                # %bb.found
    movq	(%rax), %rax
    jmp	.LBB0_5
.LBB0_2:                                # %next.16
    movq	%r14, %rcx
    callq	strlen
    movq	%rax, %r12
    leaq	9(%rax), %rcx
    callq	malloc
    testq	%rax, %rax
    je	.LBB0_8
# %bb.3:                                # %next.28
    movq	%rax, %rbx
    incq	%r12
    movq	%rax, %r13
    addq	$8, %r13
    movq	%r13, %rcx
    movq	%r14, %rdx
    movq	%r12, %r8
    callq	memcpy
    movq	%r13, %r14
    movq	%r13, %rcx
    movq	%r15, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB0_7
# %bb.4:                                # %next.44
    movq	48(%rdi), %rax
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
    movq	%xmm0, 48(%rdi)
    leaq	8192(%rsi), %r8
    leaq	new_register_ir(%rip), %rdx
    movq	%rsi, %rcx
    movq	%r14, %r9
    callq	asmx_render
    movq	(%rdi), %rdx
    movq	%rsi, %rcx
    callq	fputs
    movl	%eax, %ecx
    movq	%r14, %rax
    cmpl	$-1, %ecx
    jne	.LBB0_5
    jmp	.LBB0_8
.LBB0_7:                                # %bb.free_key
    movq	%rbx, %rcx
    callq	free
.LBB0_8:                                # %bb.invalid
    xorl	%eax, %eax
.LBB0_5:                                # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$48, %rsp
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
    .def	asmx_write_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_write_register             # -- Begin function asmx_write_register
    .p2align	4
asmx_write_register:                    # @asmx_write_register
.seh_proc asmx_write_register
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
    movq	%rdx, %rsi
    callq	compiler_register
    testq	%rax, %rax
    je	.LBB1_3
# %bb.1:                                # %next.98
    movq	%rax, %rdi
    leaq	32(%rsi), %rbx
    movq	%rax, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_find
    testq	%rax, %rax
    jne	.LBB1_4
# %bb.2:                                # %next.107
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB1_3
# %bb.5:                                # %next.114
    leaq	40(%rsi), %rdx
    movq	%rdi, %rcx
    callq	asmx_symbols_remove
    movq	-8(%rdi), %rcx
    addq	$48, %rsi
    xorl	%edx, %edx
    movq	%rsi, %r8
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_host_graph_effect          # TAILCALL
.LBB1_3:
    xorl	%eax, %eax
.LBB1_4:                                # %common.ret
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_kill_register;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_kill_register              # -- Begin function asmx_kill_register
    .p2align	4
asmx_kill_register:                     # @asmx_kill_register
.seh_proc asmx_kill_register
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
    movq	%rdx, %rsi
    callq	compiler_register
    testq	%rax, %rax
    je	.LBB2_2
# %bb.1:                                # %next.149
    movq	%rax, %rdi
    leaq	32(%rsi), %rdx
    leaq	40(%rsi), %rbx
    movq	%rax, %rcx
    callq	asmx_symbols_remove
    movq	%rdi, %rcx
    movq	%rbx, %rdx
    callq	asmx_symbols_insert
    testq	%rax, %rax
    je	.LBB2_2
# %bb.3:                                # %next.164
    movq	-8(%rdi), %rcx
    addq	$48, %rsi
    movl	$1, %edx
    movq	%rsi, %r8
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_host_graph_effect          # TAILCALL
.LBB2_2:                                # %common.ret
    xorl	%eax, %eax
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_read_operand;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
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
    .p2align	4
asmx_read_operand:                      # @asmx_read_operand
.seh_proc asmx_read_operand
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
    subq	$72, %rsp
    .seh_stackalloc 72
    movapd	%xmm7, 48(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm7, 48
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    movq	%r9, %rbx
    movq	%r8, %r14
    movq	%rdx, %rsi
    movq	%rcx, %r15
    leaq	8192(%r9), %rdi
    movq	%rdi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB3_4
# %bb.1:                                # %bb.literal_value
    movq	(%rdi), %rdx
    movq	%rsi, %rcx
    callq	asmx_append_integer
    movb	$0, (%rax)
.LBB3_2:                                # %common.ret
    xorl	%eax, %eax
.LBB3_3:                                # %common.ret
                                        # kill: def $eax killed $eax killed $rax
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    movaps	48(%rsp), %xmm7                 # 16-byte Reload
    .seh_startepilogue
    addq	$72, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r12
    popq	%r14
    popq	%r15
    .seh_endepilogue
    retq
.LBB3_4:                                # %next.192
    movq	%r15, %rcx
    movq	%r14, %rdx
    movq	%rbx, %r8
    callq	compiler_register
    movq	%rax, %r12
    movl	$1, %eax
    testq	%r12, %r12
    je	.LBB3_3
# %bb.5:                                # %next.201
    leaq	32(%r14), %rdx
    movq	%r15, %rcx
    callq	asmx_symbols_find
    testq	%rax, %rax
    jne	.LBB3_9
# %bb.6:                                # %next.210
    leaq	40(%r14), %rdx
    movq	%r15, %rcx
    callq	asmx_symbols_find
    testq	%rax, %rax
    je	.LBB3_8
# %bb.7:                                # %next.219
    movq	80(%r14), %rax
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
    movq	-8(%r12), %rcx
    leaq	48(%r14), %r8
    movq	%r12, %rdx
    callq	asmx_host_graph_read
    testq	%rax, %rax
    je	.LBB3_11
.LBB3_9:                                # %bb.emit_read
    movq	16(%r14), %rax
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
    movq	%xmm5, 16(%r14)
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
    movq	%xmm1, 8192(%rbx)
    leaq	read_register_ir(%rip), %rdx
    movq	%rbx, %rcx
    movq	%rdi, %r8
    movq	%r15, %r9
    callq	asmx_render
    movq	8(%r14), %rdx
    movq	%rbx, %rcx
    callq	fputs
    cmpl	$-1, %eax
    movl	$1, %eax
    je	.LBB3_3
# %bb.10:                               # %next.270
    leaq	temporary_ir(%rip), %rdx
    movq	%rsi, %rcx
    movq	%rdi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    jmp	.LBB3_2
.LBB3_11:
    movl	$1, %eax
    jmp	.LBB3_3
    .seh_endproc
                                        # -- End function
    .def	asmx_clear_defined;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_clear_defined              # -- Begin function asmx_clear_defined
    .p2align	4
asmx_clear_defined:                     # @asmx_clear_defined
.seh_proc asmx_clear_defined
# %bb.0:                                # %entry
    pushq	%rsi
    .seh_pushreg %rsi
    subq	$32, %rsp
    .seh_stackalloc 32
    .seh_endprologue
    movq	%rcx, %rsi
    addq	$32, %rcx
    addq	$40, %rsi
    movq	$-1, %rdx
    callq	asmx_symbols_discard
    movq	%rsi, %rcx
    movq	$-1, %rdx
    .seh_startepilogue
    addq	$32, %rsp
    popq	%rsi
    .seh_endepilogue
    jmp	asmx_symbols_discard            # TAILCALL
    .seh_endproc
                                        # -- End function
    .section	.rdata,"dr"
    .globl	new_register_ir                 # @new_register_ir
new_register_ir:
    .asciz	"  %v.#s = alloca i64\n"

    .globl	read_register_ir                # @read_register_ir
read_register_ir:
    .asciz	"  %t.#0 = load i64, ptr %v.#s\n"

    .globl	temporary_ir                    # @temporary_ir
temporary_ir:
    .asciz	"%t.#0"

