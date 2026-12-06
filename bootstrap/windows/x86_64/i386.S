    .def	@feat.00;
    .scl	3;
    .type	0;
    .endef
    .globl	@feat.00
@feat.00 = 0
    .att_syntax
    .file	"<stdin>"
    .def	asmx_i386_argument;
    .scl	2;
    .type	32;
    .endef
    .section	.rdata,"dr"
    .p2align	4, 0x0                          # -- Begin function asmx_i386_argument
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
    .globl	asmx_i386_argument
    .p2align	4
asmx_i386_argument:                     # @asmx_i386_argument
.seh_proc asmx_i386_argument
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
    movdqa	%xmm6, 32(%rsp)                 # 16-byte Spill
    .seh_savexmm %xmm6, 32
    .seh_endprologue
    cmpq	$7, %r9
    jne	.LBB0_24
# %bb.1:                                # %next.8
    movq	%r8, %rdi
    movq	%rcx, %rbx
    movq	%rdx, %rsi
    movq	(%r8), %rcx
    leaq	i386_move_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_24
# %bb.2:                                # %next.18
    movq	24(%rdi), %rcx
    leaq	i386_stack_name(%rip), %rdx
    callq	asmx_streq
    testq	%rax, %rax
    je	.LBB0_24
# %bb.3:                                # %next.28
    movq	16(%rdi), %rax
    cmpb	$40, (%rax)
    jne	.LBB0_24
# %bb.4:                                # %next.36
    movq	32(%rdi), %rax
    cmpb	$41, (%rax)
    jne	.LBB0_24
# %bb.5:                                # %next.44
    movq	40(%rdi), %rax
    cmpb	$44, (%rax)
    jne	.LBB0_24
# %bb.6:                                # %next.52
    movq	8(%rdi), %rcx
    movq	%rsi, %rdx
    callq	asmx_literal
    testq	%rax, %rax
    je	.LBB0_24
# %bb.7:                                # %next.61
    movq	(%rsi), %r14
    testb	$3, %r14b
    jne	.LBB0_24
# %bb.16:                               # %next.67
    shrq	$2, %r14
    decq	%r14
    cmpq	128(%rsp), %r14
    jae	.LBB0_24
# %bb.17:                               # %next.76
    movq	48(%rdi), %rcx
    movl	$52, %edx
    callq	asmx_x86_register
    testq	%rax, %rax
    je	.LBB0_24
# %bb.18:                               # %next.84
    cmpb	$120, 2(%rax)
    jne	.LBB0_24
# %bb.19:                               # %next.90
    movq	%rax, %rdx
    movzbl	1(%rax), %ecx
    xorl	%eax, %eax
    addl	$-97, %ecx
    cmpl	$3, %ecx
    ja	.LBB0_25
# %bb.20:                               # %next.90
    cmpl	$1, %ecx
    je	.LBB0_25
# %bb.21:                               # %next.106
    movq	%rbx, %rcx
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
    movapd	.LCPI0_0(%rip), %xmm1           # xmm1 = [255,0,0,0,0,0,0,0,255,0,0,0,0,0,0,0]
    andpd	%xmm1, %xmm2
    andpd	%xmm1, %xmm4
    packuswb	%xmm2, %xmm4
    packuswb	%xmm4, %xmm4
    packuswb	%xmm4, %xmm4
    punpckldq	%xmm4, %xmm0            # xmm0 = xmm0[0],xmm4[0],xmm0[1],xmm4[1]
    movd	%r14d, %xmm2
    movq	%r14, %xmm3
    pshufd	$68, %xmm3, %xmm4               # xmm4 = xmm3[0,1,0,1]
    movdqa	%xmm3, %xmm5
    psrlq	$32, %xmm5
    movdqa	%xmm4, %xmm6
    psrlq	$40, %xmm6
    movsd	%xmm5, %xmm6                    # xmm6 = xmm5[0],xmm6[1]
    psrlq	$48, %xmm3
    psrlq	$56, %xmm4
    movsd	%xmm3, %xmm4                    # xmm4 = xmm3[0],xmm4[1]
    andpd	%xmm1, %xmm4
    andpd	%xmm1, %xmm6
    packuswb	%xmm4, %xmm6
    packuswb	%xmm6, %xmm6
    packuswb	%xmm6, %xmm6
    punpckldq	%xmm6, %xmm2            # xmm2 = xmm2[0],xmm6[0],xmm2[1],xmm6[1]
    punpcklqdq	%xmm2, %xmm0            # xmm0 = xmm0[0],xmm2[0]
    movdqu	%xmm0, (%rsi)
    leaq	i386_stack_load(%rip), %rdx
    movq	%rsi, %r8
    xorl	%r9d, %r9d
    callq	asmx_render
    movl	$1, %eax
    jmp	.LBB0_25
.LBB0_24:
    xorl	%eax, %eax
.LBB0_25:                               # %common.ret
    movaps	32(%rsp), %xmm6                 # 16-byte Reload
    .seh_startepilogue
    addq	$56, %rsp
    popq	%rbx
    popq	%rdi
    popq	%rsi
    popq	%r14
    .seh_endepilogue
    retq
    .seh_endproc
                                        # -- End function
    .def	asmx_lower_i386;
    .scl	2;
    .type	32;
    .endef
    .globl	asmx_lower_i386                 # -- Begin function asmx_lower_i386
    .p2align	4
asmx_lower_i386:                        # @asmx_lower_i386
.seh_proc asmx_lower_i386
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
    movq	%r9, %rsi
    movq	%r8, %rdi
    movq	%rdx, %rbx
    movq	%rcx, %r14
    movq	144(%rsp), %rax
    movq	%rax, 32(%rsp)
    callq	asmx_i386_argument
    movl	$1, %r15d
    testq	%rax, %rax
    je	.LBB1_1
.LBB1_10:                               # %common.ret
    movq	%r15, %rax
    jmp	.LBB1_11
.LBB1_1:                                # %bb.check.preheader
    cmpq	$2, %rsi
    jb	.LBB1_9
# %bb.2:                                # %next.147.preheader
    leaq	8(%rdi), %r13
    leaq	-1(%rsi), %r12
    xorl	%r15d, %r15d
    jmp	.LBB1_3
    .p2align	4
.LBB1_8:                                # %bb.next
                                        #   in Loop: Header=BB1_3 Depth=1
    addq	$8, %r13
    decq	%r12
    je	.LBB1_9
.LBB1_3:                                # %next.147
                                        # =>This Inner Loop Header: Depth=1
    movq	(%r13), %rbp
    cmpb	$37, (%rbp)
    jne	.LBB1_8
# %bb.4:                                # %next.158
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	i386_eax(%rip), %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_8
# %bb.5:                                # %next.166
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	i386_ecx(%rip), %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_8
# %bb.6:                                # %next.174
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	i386_edx(%rip), %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_8
# %bb.7:                                # %next.182
                                        #   in Loop: Header=BB1_3 Depth=1
    leaq	i386_cl(%rip), %rcx
    movq	%rbp, %rdx
    callq	asmx_streq
    testq	%rax, %rax
    jne	.LBB1_8
    jmp	.LBB1_10
.LBB1_9:                                # %bb.lower
    movq	152(%rsp), %rax
    movq	%rax, 32(%rsp)
    movq	%r14, %rcx
    movq	%rbx, %rdx
    movq	%rdi, %r8
    movq	%rsi, %r9
    callq	asmx_lower_x86_full
    nop
.LBB1_11:                               # %common.ret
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
    .section	.rdata,"dr"
    .globl	i386_move_name                  # @i386_move_name
i386_move_name:
    .asciz	"movl"

    .globl	i386_stack_name                 # @i386_stack_name
i386_stack_name:
    .asciz	"%esp"

    .globl	i386_stack_load                 # @i386_stack_load
i386_stack_load:
    .asciz	"    mov32 #a, ia#1\n"

    .globl	i386_eax                        # @i386_eax
i386_eax:
    .asciz	"%eax"

    .globl	i386_ecx                        # @i386_ecx
i386_ecx:
    .asciz	"%ecx"

    .globl	i386_edx                        # @i386_edx
i386_edx:
    .asciz	"%edx"

    .globl	i386_cl                         # @i386_cl
i386_cl:
    .asciz	"%cl"

